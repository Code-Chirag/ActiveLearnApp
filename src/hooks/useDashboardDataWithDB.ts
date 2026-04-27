import { useAuth } from "@/context/AuthContext";
import { classLevels } from "@/data/seed";
import { useEffect, useMemo, useState } from "react";
import { supabase } from "@/lib/supabase";
import {
  fetchDashboardData,
  fetchRecentActivityDates,
  SubjectProgress,
  WeakChapter,
  ActiveSession,
} from "@/services/api";

function getLocalDateKey(date: Date): string {
  const year = date.getFullYear();
  const month = String(date.getMonth() + 1).padStart(2, "0");
  const day = String(date.getDate()).padStart(2, "0");
  return `${year}-${month}-${day}`;
}

function getConsecutiveDayStreak(activityDates: string[]): number {
  if (activityDates.length === 0) return 0;

  const normalizedActivityDates = new Set(
    activityDates
      .map((value) => {
        if (/^\d{4}-\d{2}-\d{2}$/.test(value)) {
          return value;
        }

        return getLocalDateKey(new Date(value));
      })
      .filter(Boolean)
  );

  const cursor = new Date();
  cursor.setHours(0, 0, 0, 0);

  if (!normalizedActivityDates.has(getLocalDateKey(cursor))) {
    cursor.setDate(cursor.getDate() - 1);
  }

  let streak = 0;

  while (normalizedActivityDates.has(getLocalDateKey(cursor))) {
    streak += 1;
    cursor.setDate(cursor.getDate() - 1);
  }

  return streak;
}

interface LegacyProgressRow {
  subject: string;
  xp: number;
  streak: number;
  mastery_percent: number;
}

function normalizeSubjectKey(value: string | null | undefined): string {
  return (value ?? "").trim().toLowerCase();
}

interface DashboardStats {
  streak: number;
  totalXp: number;
  masteryPercent: number;
  selectedClassSlug: string;
  lastConceptData: {
    id: string;
    name: string;
    path: string;
    progress: number;
  } | null;
  weakConceptsCount: number;
  subjects: Array<{
    id: string;
    name: string;
    icon: string;
    xp: number;
    completionPercent: number;
    completed_chapters_count: number;
    total_chapters_count: number;
  }>;
  isLoading: boolean;
}

export function useDashboardData(): DashboardStats {
  const { user } = useAuth();
  const selectedClassSlug = user?.selectedClassSlug ?? "class-11";

  const [subjectProgress, setSubjectProgress] = useState<SubjectProgress[]>([]);
  const [allSubjectStats, setAllSubjectStats] = useState<Record<string, { completed: number; total: number }>>({});
  const [weakChapters, setWeakChapters] = useState<WeakChapter[]>([]);
  const [activeSession, setActiveSession] = useState<ActiveSession | null>(null);
  const [legacyProgress, setLegacyProgress] = useState<LegacyProgressRow[]>([]);
  const [activityDates, setActivityDates] = useState<string[]>([]);
  const [isLoading, setIsLoading] = useState(false);
  const [refreshTick, setRefreshTick] = useState(0);

  useEffect(() => {
    const handleRefresh = () => setRefreshTick((prev) => prev + 1);
    window.addEventListener("dashboard:refresh", handleRefresh);
    return () => window.removeEventListener("dashboard:refresh", handleRefresh);
  }, []);

  useEffect(() => {
    if (!user?.id) {
      setSubjectProgress([]);
      setAllSubjectStats({});
      setWeakChapters([]);
      setActiveSession(null);
      setLegacyProgress([]);
      setActivityDates([]);
      return;
    }

    setIsLoading(true);
    Promise.all([
      fetchDashboardData(user.id),
      fetchRecentActivityDates(user.id),
      supabase
        .from("user_progress")
        .select("subject,xp,streak,mastery_percent")
        .eq("user_id", user.id),
    ])
      .then(([dashboard, recentActivityDates, legacyRes]) => {
        const { subjectProgress, weakChapters, activeSession, allSubjectStats } = dashboard;
        setSubjectProgress(subjectProgress);
        setAllSubjectStats(allSubjectStats);
        setWeakChapters(weakChapters);
        setActiveSession(activeSession);
        setActivityDates(recentActivityDates);

        if (legacyRes.error) {
          console.error("[useDashboardData] user_progress fallback", legacyRes.error);
          setLegacyProgress([]);
        } else {
          setLegacyProgress((legacyRes.data ?? []) as LegacyProgressRow[]);
        }
      })
      .catch((err) => console.error("[useDashboardData]", err))
      .finally(() => setIsLoading(false));
  }, [user?.id, refreshTick]);

  const { totalXp, masteryPercent, streak } = useMemo(() => {
    const totalXp =
      subjectProgress.reduce((sum, s) => sum + (s.xp || 0), 0) +
      legacyProgress.reduce((sum, s) => sum + (s.xp || 0), 0);

    const masterySources = [
      ...subjectProgress.map((s) => s.mastery_percent || 0),
      ...legacyProgress.map((s) => s.mastery_percent || 0),
    ];

    const masteryPercent = masterySources.length
      ? Math.round(masterySources.reduce((sum, value) => sum + value, 0) / masterySources.length)
      : 0;

    const streak = getConsecutiveDayStreak(activityDates);

    return { totalXp, masteryPercent, streak };
  }, [subjectProgress, legacyProgress, activityDates]);

  const lastConceptData = useMemo(() => {
    if (!activeSession) return null;
    return {
      id: activeSession.chapter_id,
      name: activeSession.chapters?.name ?? "Continue Learning",
      path: activeSession.chapters?.subjects?.name ?? "",
      progress: activeSession.mastery_percent ?? 0,
    };
  }, [activeSession]);

  const subjects = useMemo(() => {
    const selectedClass =
      classLevels.find((c) => c.id === selectedClassSlug) ??
      classLevels.find((c) => c.id === "class-11");

    return (selectedClass?.subjects ?? []).map((subject) => {
      const subjectKeys = new Set([
        normalizeSubjectKey(subject.id),
        normalizeSubjectKey(subject.name),
      ]);
      const dbRow = subjectProgress.find(
        (p) => normalizeSubjectKey(p.subjects?.slug) === normalizeSubjectKey(subject.id) || p.subject_id === subject.id
      );
      const legacyRows = legacyProgress.filter((progressRow) =>
        subjectKeys.has(normalizeSubjectKey(progressRow.subject))
      );
      const legacyXp = legacyRows.reduce((sum, row) => sum + (row.xp || 0), 0);
      const legacyMastery = legacyRows.length
        ? Math.max(...legacyRows.map((row) => row.mastery_percent || 0))
        : 0;

      // Use stats, attempting lookup by slug (if key is slug) or fallback to ID
      const stats = allSubjectStats[subject.id] || Object.values(allSubjectStats).find((s: any) => s.slug === subject.id);

      const total = stats?.total ?? 0;
      const completed = stats?.completed ?? 0;
      const chapterCompletionPercent = total > 0 ? Math.round((completed / total) * 100) : 0;

      return {
        id: subject.id,
        name: subject.name,
        icon: subject.icon,
        xp: (dbRow?.xp ?? 0) + legacyXp,
        completionPercent: chapterCompletionPercent,
        completed_chapters_count: completed,
        total_chapters_count: total,
      };
    });
  }, [selectedClassSlug, subjectProgress, legacyProgress, allSubjectStats]);

  return {
    streak,
    totalXp,
    masteryPercent,
    selectedClassSlug,
    lastConceptData,
    weakConceptsCount: (weakChapters || []).length,
    subjects,
    isLoading,
  };
}
