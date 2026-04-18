import { useAuth } from "@/context/AuthContext";
import { getUserProgress, DEFAULT_PROGRESS } from "@/services/userProgress";
import { classLevels } from "@/data/seed";
import { useMemo } from "react";

interface DashboardStats {
  streak: number;
  totalXp: number;
  masteryPercent: number;
  lastConceptData: { id: string; name: string; path: string; progress: number; } | null;
  weakConceptsCount: number;
  subjects: Array<{
    id: string;
    name: string;
    icon: string;
    completionPercent: number;
  }>;
}

export function useDashboardData(): DashboardStats {
  const { user } = useAuth();
  const progress = user ? getUserProgress(user.id) : DEFAULT_PROGRESS;
  const streak = progress.streak;
  const totalXp = progress.xp;
  const masteryPercent = progress.mastery;

  const lastConceptData = useMemo(() => {
    if (!progress.lastConcept) return null;
    // Mock data for demo - replace with real lookup
    return {
      id: progress.lastConcept,
      name: "Periodic Table Trends",
      path: "Class 11 · Chemistry · Inorganic",
      progress: 65,
    };
  }, [progress.lastConcept]);
  const weakConceptsCount = progress.weakConcepts.length;

  const subjects = useMemo(() => 
    classLevels[0].subjects.map(sub => ({
      id: sub.id,
      name: sub.name,
      icon: sub.icon,
      completionPercent: 45 // placeholder - compute from concepts
    }))
  , []);

  return {
    streak,
    totalXp,
    masteryPercent,
    lastConceptData,
    weakConceptsCount,
    subjects,
  };
}

