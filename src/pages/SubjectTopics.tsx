import { motion } from "framer-motion";
import { ArrowLeft, BookOpen, CheckCircle2, FileText, PlayCircle, Star, Target } from "lucide-react";
import { useEffect, useMemo, useState } from "react";
import { useNavigate, useParams } from "react-router-dom";

import { useAuth } from "@/context/AuthContext";
import { useToast } from "@/hooks/use-toast";
import { getSubjectById, getSubjectChapters } from "@/data/subjectCatalog";
import { fetchChaptersWithProgress, ChapterRow, toggleChapterCompletion } from "@/services/api";
import { supabase } from "@/lib/supabase";

export default function SubjectTopics() {
  const { subject: subjectId = "chemistry" } = useParams<{ subject?: string }>();
  const navigate = useNavigate();
  const { user } = useAuth();
  const { toast } = useToast();

  const [dbChapters, setDbChapters] = useState<ChapterRow[]>([]);
  const [isLoading, setIsLoading] = useState(true);

  const selectedClassId = user?.selectedClassSlug || "class-11";
  const subject = useMemo(
    () => getSubjectById(subjectId, selectedClassId),
    [selectedClassId, subjectId]
  );
  
  useEffect(() => {
    if (!user?.id || !subjectId) return;

    let cancelled = false;
    setIsLoading(true);

    const loadData = async () => {
      try {
        const [chapters, { data: progress, error: progErr }] = await Promise.all([
          fetchChaptersWithProgress(subjectId, user.id, selectedClassId),
          supabase
            .from("user_chapter_progress")
            .select("*")
            .eq("user_id", user.id)
        ]);

        if (progErr) console.error("[SubjectTopics] Progress fetch error:", progErr);

        if (!cancelled) {
          const merged = chapters.map(ch => ({
            ...ch,
            user_chapter_progress: progress?.filter(p => p.chapter_id === ch.id) || []
          }));
          setDbChapters(merged);
        }
      } catch (err) {
        console.error("[SubjectTopics] Error loading data:", err);
      } finally {
        if (!cancelled) setIsLoading(false);
      }
    };

    void loadData();
    return () => { cancelled = true; };
  }, [user?.id, subjectId, selectedClassId]);

  const chaptersWithProgress = useMemo(() => {
    return dbChapters.map((dbChapter, index) => {
      const dbProgress = dbChapter.user_chapter_progress?.[0];
      const isCompleted = dbProgress 
        ? (dbProgress.is_completed ?? dbProgress.mastery_percent === 100)
        : false;

      const progress = {
        mastery_percent: dbProgress?.mastery_percent ?? 0,
        best_score: dbProgress?.best_score ?? 0,
        times_attempted: dbProgress?.times_attempted ?? 0,
        is_completed: !!isCompleted
      };
      return { 
        concept: { 
          id: dbChapter.slug, 
          name: dbChapter.name, 
          description: dbChapter.description ?? "", 
          videoUrl: dbChapter.video_url ?? "", 
          videoDuration: dbChapter.video_duration_seconds ?? 0, 
          mastered: isCompleted 
        },
        group: { name: "NCERT Chapter" }, // Database-driven chapters are currently flat
        dbId: dbChapter.id, 
        progress 
      };
    });
  }, [dbChapters]);

  const classLabel = user?.selectedClassName || selectedClassId.replace("class-", "Class ");

  const subjectStyles: Record<string, { bg: string; text: string }> = {
    Chemistry: { bg: "bg-[#dff1e6] dark:bg-emerald-950", text: "text-[#4f725d] dark:text-emerald-300" },
    Physics: { bg: "bg-[#f7e6d3] dark:bg-amber-950", text: "text-[#8c673f] dark:text-amber-300" },
    Biology: { bg: "bg-[#e2f3dc] dark:bg-green-950", text: "text-[#4f7448] dark:text-green-300" },
    Mathematics: { bg: "bg-[#e6def7] dark:bg-indigo-950", text: "text-[#5d4a95] dark:text-indigo-300" },
    English: { bg: "bg-[#deebf9] dark:bg-sky-950", text: "text-[#4d739c] dark:text-sky-300" },
    "Physical Education": { bg: "bg-[#e4f3ee] dark:bg-teal-950", text: "text-[#3f6f61] dark:text-teal-300" },
    "Computer Programming": { bg: "bg-[#e8ebf8] dark:bg-blue-950", text: "text-[#4b5c95] dark:text-blue-300" },
    Default: { bg: "bg-card dark:bg-slate-900", text: "text-foreground dark:text-slate-200" }
  };

  const currentBg = subjectStyles[subject?.name ?? ""] || subjectStyles.Default;

  const navigateToPath = (chapterId: string, path: "learn" | "quiz") => {
    if (path === "learn") navigate(`/learn/${subjectId}/${chapterId}/content`);
    else navigate(`/learn/${subjectId}/${chapterId}/quiz`);
  };

  const [updatingChapterIds, setUpdatingChapterIds] = useState<Set<string>>(new Set());

  const handleToggleCompletion = async (chapterId: string, currentStatus: boolean) => {
    if (!user?.id || updatingChapterIds.has(chapterId)) return;
    
    // Find the chapter in dbChapters based on slug
    const dbMatch = dbChapters.find(ch => ch.slug === chapterId);
    if (!dbMatch) return;

    // Track this specific ID as updating
    setUpdatingChapterIds(prev => new Set(prev).add(chapterId));
    
    try {
        const nextStatus = !currentStatus;
        if (await toggleChapterCompletion(user.id, dbMatch.id, nextStatus)) {
            // Update local state without full re-fetch for snappier performance
            setDbChapters(prev => prev.map(ch => 
              ch.id === dbMatch.id 
                ? { ...ch, user_chapter_progress: [{ ...(ch.user_chapter_progress?.[0] || {}), is_completed: nextStatus }] }
                : ch
            ));
            window.dispatchEvent(new CustomEvent("dashboard:refresh"));
        }
    } finally {
        setUpdatingChapterIds(prev => {
            const next = new Set(prev);
            next.delete(chapterId);
            return next;
        });
    }
  };

  if (isLoading) {
    return (
      <div className="flex min-h-svh items-center justify-center bg-background">
        <div className="h-12 w-12 animate-spin rounded-full border-4 border-primary border-t-transparent" />
      </div>
    );
  }

  if (!subject) return null;

  return (
    <div className="relative min-h-svh bg-background px-4 pb-[110px] pt-4 sm:px-6 md:pb-8">
      <div className="relative mx-auto max-w-[1400px] rounded-[34px] border border-border bg-card p-5 shadow-sm sm:p-6 lg:p-8">
        <div className="rounded-[28px] border border-border bg-muted p-5 sm:p-6">
          <div className="flex flex-col gap-5 lg:flex-row lg:items-end lg:justify-between">
            <div>
              <button
                onClick={() => navigate("/", { replace: true })}
                className="mb-4 inline-flex items-center gap-2 rounded-full border border-border bg-card px-4 py-2 text-sm font-semibold text-foreground hover:bg-muted"
              >
                <ArrowLeft className="h-4 w-4" />
                Back
              </button>
              <h1 className="text-3xl font-display font-black text-foreground">{subject.name} Chapters</h1>
            </div>
            <div className="rounded-[22px] border border-border bg-background px-4 py-4">
              <p className="text-xs font-semibold uppercase tracking-[0.24em] text-muted-foreground">Subject</p>
              <p className="mt-2 text-lg font-display font-bold text-foreground">{subject.name}</p>
            </div>
          </div>
        </div>

        <div className="mt-6 grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
          {chaptersWithProgress.map((chapter, index) => (
            <motion.article
              key={chapter.concept.id}
              initial={{ opacity: 0, y: 18 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: index * 0.06 }}
              className={`group relative flex flex-col h-full rounded-[28px] border border-border p-5 shadow-sm transition-all hover:-translate-y-1 ${currentBg.bg}`}
            >
              <div className="flex items-start justify-between gap-3">
                <div className="h-10 w-10 rounded-2xl bg-primary/10 text-primary flex items-center justify-center">
                  <BookOpen className="h-5 w-5" />
                </div>
                <div className="flex flex-col items-end gap-2">
                  <button
                    onClick={(e) => { e.stopPropagation(); handleToggleCompletion(chapter.concept.id, chapter.progress.is_completed); }}
                    disabled={updatingChapterIds.has(chapter.concept.id)}
                    className={`h-7 w-7 rounded-full border flex items-center justify-center transition-opacity ${updatingChapterIds.has(chapter.concept.id) ? "opacity-50 cursor-not-allowed" : ""} ${chapter.progress.is_completed ? "bg-emerald-500 border-emerald-500 text-white" : "bg-card border-border text-muted-foreground"}`}
                  >
                    <CheckCircle2 className="h-4 w-4" />
                  </button>
                  <span className="text-[10px] font-bold uppercase text-primary">Chapter {index + 1}</span>
                </div>
              </div>

              <div className="mt-4 flex-grow">
                <p className="text-[10px] font-semibold uppercase text-muted-foreground">{chapter.group.name}</p>
                <h2 className="mt-1 text-xl font-display font-black text-foreground">{chapter.concept.name}</h2>
                <p className="mt-1 text-xs text-muted-foreground line-clamp-2">{chapter.concept.description}</p>
                <div className={`mt-2 text-[10px] font-bold uppercase tracking-wider ${chapter.progress.is_completed ? "text-emerald-600 dark:text-emerald-400" : "text-amber-600 dark:text-amber-400"}`}>
                  {chapter.progress.is_completed ? "✓ Completed" : "Not Started"}
                </div>
              </div>

              <div className="mt-6 mt-auto flex gap-2">
                <button
                  onClick={(e) => { e.stopPropagation(); navigateToPath(chapter.concept.id, "learn"); }}
                  className="flex-1 rounded-full bg-primary py-2 text-xs font-semibold text-primary-foreground hover:bg-primary/90"
                >Learn</button>
                <button
                  onClick={(e) => { e.stopPropagation(); navigateToPath(chapter.concept.id, "quiz"); }}
                  className="flex-1 rounded-full border border-border bg-card dark:bg-slate-800 py-2 text-xs font-semibold text-foreground dark:text-slate-200 hover:bg-muted"
                >Quiz</button>
              </div>
            </motion.article>
          ))}
        </div>
      </div>
    </div>
  );
}
