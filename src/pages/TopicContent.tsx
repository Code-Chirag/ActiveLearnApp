import { motion } from "framer-motion";
import { ArrowLeft, BookOpenText, Clock3, PlayCircle } from "lucide-react";
import { useEffect, useMemo, useState } from "react";
import { useNavigate, useParams } from "react-router-dom";

import { useAuth } from "@/context/AuthContext";
import { ChapterContent, Lesson } from "@/data/lessonTypes";
import { findConceptBySubject } from "@/data/subjectCatalog";
import { getChapterContent, getLessonContent } from "@/services/contentRepository";

export default function TopicContent() {
  const { subject = "chemistry", topic = "periodic-table" } = useParams<{
    subject?: string;
    topic?: string;
  }>();
  const navigate = useNavigate();
  const { user } = useAuth();

  const [lesson, setLesson] = useState<Lesson | null>(null);
  const [chapterContent, setChapterContent] = useState<ChapterContent | null>(null);
  const [isLoading, setIsLoading] = useState(true);

  const classSlug = user?.selectedClassSlug ?? "class-11";

  useEffect(() => {
    let cancelled = false;

    const loadContent = async () => {
      setIsLoading(true);
      try {
        const [lessonData, chapterData] = await Promise.all([
          getLessonContent(subject, topic, classSlug),
          getChapterContent(classSlug, subject, topic),
        ]);

        if (!cancelled) {
          setLesson(lessonData);
          setChapterContent(chapterData ?? lessonData.chapterContent ?? null);
        }
      } catch (error) {
        console.error("[TopicContent] Failed to load chapter content", error);
        if (!cancelled) {
          setLesson(null);
          setChapterContent(null);
        }
      } finally {
        if (!cancelled) setIsLoading(false);
      }
    };

    void loadContent();

    return () => {
      cancelled = true;
    };
  }, [classSlug, subject, topic]);

  const conceptMeta = useMemo(() => findConceptBySubject(subject, topic), [subject, topic]);
  const title = chapterContent?.title ?? lesson?.topic ?? conceptMeta?.concept.name ?? "Chapter";
  const summary =
    chapterContent?.summary ?? lesson?.description ?? conceptMeta?.concept.description ?? "";

  if (isLoading) {
    return (
      <div className="min-h-svh bg-gradient-to-b from-indigo-50 via-purple-50 to-pink-50 px-4 py-10">
        <div className="mx-auto max-w-4xl space-y-4">
          <div className="h-10 w-44 animate-pulse rounded-full bg-slate-200" />
          <div className="h-48 animate-pulse rounded-3xl bg-slate-200" />
          <div className="h-64 animate-pulse rounded-3xl bg-slate-200" />
        </div>
      </div>
    );
  }

  if (!lesson) {
    return (
      <div className="min-h-svh flex items-center justify-center bg-gradient-to-b from-indigo-50 via-purple-50 to-pink-50 px-4">
        <div className="max-w-lg rounded-3xl border border-indigo-100 bg-white/90 p-8 text-center shadow-[0_24px_60px_rgba(165,180,252,0.18)]">
          <h1 className="text-3xl font-display font-black text-slate-900">Content Not Found</h1>
          <p className="mt-3 text-slate-600">
            We could not load this chapter content right now. You can still continue with quiz practice.
          </p>
          <div className="mt-6 flex flex-wrap items-center justify-center gap-3">
            <button
              type="button"
              onClick={() => navigate(`/learn/subject/${subject}`)}
              className="rounded-full border border-indigo-100 bg-white px-5 py-2.5 text-sm font-semibold text-indigo-600 transition-colors hover:bg-indigo-50"
            >
              Back to Chapters
            </button>
            <button
              type="button"
              onClick={() => navigate(`/learn/${subject}/${topic}/quiz`)}
              className="rounded-full bg-violet-600 px-5 py-2.5 text-sm font-semibold text-white transition-colors hover:bg-violet-700"
            >
              Start Quiz
            </button>
          </div>
        </div>
      </div>
    );
  }

  return (
    <div className="relative min-h-svh overflow-hidden bg-gradient-to-b from-indigo-50 via-purple-50 to-pink-50 px-4 pb-[100px] pt-4 sm:px-6 md:pb-8">
      <div className="pointer-events-none absolute inset-0">
        <div className="absolute left-[8%] top-12 h-48 w-48 rounded-full bg-fuchsia-300/18 blur-3xl" />
        <div className="absolute right-[10%] top-20 h-64 w-64 rounded-full bg-sky-300/18 blur-3xl" />
      </div>

      <div className="relative mx-auto max-w-6xl rounded-[34px] border border-indigo-100/80 bg-[linear-gradient(180deg,rgba(245,247,255,0.98),rgba(231,236,255,0.98))] p-5 shadow-[0_35px_80px_rgba(165,180,252,0.18)] sm:p-6 lg:p-8">
        <div className="space-y-5 rounded-[28px] border border-white/70 bg-white/72 p-5 shadow-[inset_0_1px_0_rgba(255,255,255,0.75)] sm:p-6">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <button
            type="button"
            onClick={() => navigate(`/learn/subject/${subject}`)}
            className="inline-flex items-center gap-2 rounded-full border border-indigo-100 bg-white/90 px-4 py-2 text-sm font-semibold text-indigo-600 shadow-sm transition-colors hover:bg-indigo-50"
          >
            <ArrowLeft className="h-4 w-4" />
            Back to Chapters
          </button>

          <button
            type="button"
            onClick={() => navigate(`/learn/${subject}/${topic}/quiz`)}
            className="inline-flex items-center gap-2 rounded-full bg-gradient-to-r from-violet-600 to-indigo-600 px-4 py-2 text-sm font-semibold text-white shadow-sm transition-all hover:shadow-md hover:shadow-violet-300/30"
          >
            <PlayCircle className="h-4.5 w-4.5" />
            Start Quiz
          </button>
        </div>

          <motion.section
            initial={{ opacity: 0, y: 12 }}
            animate={{ opacity: 1, y: 0 }}
            className="rounded-[30px] border border-indigo-100/80 bg-white/88 p-6 shadow-[0_24px_60px_rgba(165,180,252,0.16)]"
          >
            <div className="flex flex-wrap items-center gap-2 text-xs font-semibold uppercase tracking-[0.22em] text-indigo-500">
              <BookOpenText className="h-4 w-4" />
              Learning Content
            </div>
            <h1 className="mt-3 text-3xl font-display font-black text-slate-900 sm:text-4xl">{title}</h1>
            <p className="mt-3 max-w-3xl text-sm leading-relaxed text-slate-600 sm:text-base">{summary}</p>

            <div className="mt-5 flex flex-wrap items-center justify-between gap-3 rounded-[22px] border border-slate-100 bg-slate-50/90 px-4 py-3">
              <div className="inline-flex items-center gap-2 rounded-full border border-slate-200 bg-white px-3 py-1.5 text-xs font-semibold text-slate-600">
                <Clock3 className="h-3.5 w-3.5 text-indigo-500" />
                {(chapterContent?.estimatedReadSeconds ?? 120) > 59
                  ? `${Math.ceil((chapterContent?.estimatedReadSeconds ?? 120) / 60)} min read`
                  : `${chapterContent?.estimatedReadSeconds ?? 120} sec read`}
              </div>

              <div className="flex items-center gap-2">
                <button
                  type="button"
                  onClick={() => navigate(`/learn/subject/${subject}`)}
                  className="rounded-full border border-indigo-200 bg-white px-3 py-2 text-xs font-semibold text-indigo-700 transition-colors hover:bg-indigo-50"
                >
                  All Chapters
                </button>
                <button
                  type="button"
                  onClick={() => navigate(`/learn/${subject}/${topic}/quiz`)}
                  className="inline-flex items-center gap-1.5 rounded-full bg-violet-600 px-3 py-2 text-xs font-semibold text-white transition-colors hover:bg-violet-700"
                >
                  <PlayCircle className="h-3.5 w-3.5" />
                  Start Quiz
                </button>
              </div>
            </div>
          </motion.section>

          <section className="space-y-3">
            {(chapterContent?.sections ?? []).map((section, index) => (
              <motion.article
                key={section.id}
                initial={{ opacity: 0, y: 10 }}
                animate={{ opacity: 1, y: 0 }}
                transition={{ delay: index * 0.04 }}
                className="rounded-2xl border border-indigo-100/80 bg-white/86 p-5 shadow-[0_14px_34px_rgba(165,180,252,0.12)]"
              >
                <div className="flex items-start justify-between gap-2">
                  <h2 className="text-xl font-display font-bold text-slate-900">{section.title}</h2>
                  <span className="rounded-full bg-indigo-50 px-2.5 py-1 text-[10px] font-semibold uppercase tracking-[0.18em] text-indigo-600">
                    {section.type}
                  </span>
                </div>
                <p className="mt-2 text-sm leading-relaxed text-slate-600 sm:text-base">{section.body}</p>
                {section.bullets?.length ? (
                  <ul className="mt-3 space-y-1 text-sm text-slate-600">
                    {section.bullets.map((bullet) => (
                      <li key={bullet} className="flex items-start gap-2">
                        <span className="mt-1 h-1.5 w-1.5 rounded-full bg-indigo-400" />
                        <span>{bullet}</span>
                      </li>
                    ))}
                  </ul>
                ) : null}
              </motion.article>
            ))}
          </section>
        </div>
      </div>
    </div>
  );
}
