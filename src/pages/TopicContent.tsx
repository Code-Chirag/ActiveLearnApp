import { motion, AnimatePresence } from "framer-motion";
import { ArrowLeft, BookOpenText, ChevronRight, Clock3, FileSearch, Image, PlayCircle, ScrollText, CheckCircle2, HelpCircle, Eye, EyeOff } from "lucide-react";
import { useEffect, useMemo, useState } from "react";
import { useNavigate, useParams } from "react-router-dom";

import { useAuth } from "@/context/AuthContext";
import { ChapterContent, Lesson, SolvedQuestion } from "@/data/lessonTypes";
import { findConceptBySubject } from "@/data/subjectCatalog";
import { getChapterContent, getLessonContent } from "@/services/contentRepository";

function SolvedQuestionView({ question }: { question: SolvedQuestion }) {
  const [showAnswer, setShowAnswer] = useState(false);

  return (
    <div className="group rounded-2xl border border-slate-100 bg-white p-4 shadow-sm transition-all hover:border-indigo-100 hover:shadow-md">
      <div className="flex items-start gap-3">
        <div className="mt-1 rounded-full bg-indigo-50 p-1.5 text-indigo-600">
          <HelpCircle className="h-4 w-4" />
        </div>
        <div className="flex-1">
          <p className="text-sm font-bold text-slate-800 sm:text-base">{question.question}</p>
          
          <AnimatePresence>
            {showAnswer && (
              <motion.div
                initial={{ opacity: 0, height: 0 }}
                animate={{ opacity: 1, height: "auto" }}
                exit={{ opacity: 0, height: 0 }}
                className="mt-4 overflow-hidden"
              >
                <div className="rounded-xl bg-emerald-50/50 p-4 border border-emerald-100">
                  <p className="text-xs font-bold uppercase tracking-wider text-emerald-600 mb-2">Solution</p>
                  <p className="text-sm leading-relaxed text-slate-700 font-medium">{question.answer}</p>
                  {question.explanation && (
                    <div className="mt-3 border-t border-emerald-100 pt-3">
                      <p className="text-[11px] leading-relaxed text-slate-500 italic">
                        {question.explanation}
                      </p>
                    </div>
                  )}
                </div>
              </motion.div>
            )}
          </AnimatePresence>

          <button
            onClick={() => setShowAnswer(!showAnswer)}
            className={`mt-4 inline-flex items-center gap-2 rounded-lg px-3 py-1.5 text-xs font-bold transition-all ${
              showAnswer 
                ? "bg-slate-100 text-slate-600 hover:bg-slate-200" 
                : "bg-indigo-600 text-white hover:bg-indigo-700 shadow-sm shadow-indigo-100"
            }`}
          >
            {showAnswer ? (
              <>
                <EyeOff className="h-3.5 w-3.5" />
                Hide Answer
              </>
            ) : (
              <>
                <Eye className="h-3.5 w-3.5" />
                Show Answer
              </>
            )}
          </button>
        </div>
      </div>
    </div>
  );
}

export default function TopicContent() {
  const { subject = "chemistry", topic } = useParams<{
    subject?: string;
    topic?: string;
  }>();
  const navigate = useNavigate();
  const { user } = useAuth();

  const currentTopic = topic || "periodic-table";
  const [lesson, setLesson] = useState<Lesson | null>(null);
  const [chapterContent, setChapterContent] = useState<ChapterContent | null>(null);
  const [isLoading, setIsLoading] = useState(true);

  // Hub States
  const [hubMode, setHubMode] = useState<null | "deep-dive" | "notes" | "visuals">(null);
  const [activeSectionId, setActiveSectionId] = useState<string | null>(null);

  const classSlug = user?.selectedClassSlug ?? "class-11";

  useEffect(() => {
    let cancelled = false;

    const loadContent = async () => {
      setIsLoading(true);
      try {
        const [lessonData, chapterData] = await Promise.all([
          getLessonContent(subject, currentTopic, classSlug),
          getChapterContent(classSlug, subject, currentTopic),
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
  }, [classSlug, subject, currentTopic]);

  const conceptMeta = useMemo(() => findConceptBySubject(subject, currentTopic), [subject, currentTopic]);
  const title = chapterContent?.title ?? lesson?.topic ?? conceptMeta?.concept.name ?? "Chapter";
  const summary =
    chapterContent?.summary ?? lesson?.description ?? conceptMeta?.concept.description ?? "";

  const handleDriveLink = (url: string | undefined, label: string) => {
    if (!url) {
      alert(`Resource for ${label} will be available soon!`);
      return;
    }
    window.open(url, "_blank");
  };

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
              onClick={() => navigate(`/learn/${subject}/${currentTopic}/quiz`)}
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
    <div className="relative min-h-svh overflow-hidden bg-gradient-to-b from-indigo-50 via-purple-50 to-pink-50 dark:from-slate-950 dark:via-slate-900 dark:to-slate-950 px-4 pb-[100px] pt-4 sm:px-6 md:pb-8">
      <div className="pointer-events-none absolute inset-0">
        <div className="absolute left-[8%] top-12 h-48 w-48 rounded-full bg-fuchsia-300/18 dark:bg-fuchsia-900/20 blur-3xl" />
        <div className="absolute right-[10%] top-20 h-64 w-64 rounded-full bg-sky-300/18 dark:bg-sky-900/20 blur-3xl" />
      </div>

      <div className="relative mx-auto max-w-6xl rounded-[34px] border border-indigo-100/80 dark:border-slate-800 bg-[linear-gradient(180deg,rgba(245,247,255,0.98),rgba(231,236,255,0.98))] dark:bg-[linear-gradient(180deg,rgba(15,23,42,0.98),rgba(30,41,59,0.98))] p-5 shadow-[0_35px_80px_rgba(165,180,252,0.18)] dark:shadow-none sm:p-6 lg:p-8">
        <div className="space-y-5 rounded-[28px] border border-white/70 dark:border-slate-800 bg-white/72 dark:bg-slate-900/80 p-5 shadow-[inset_0_1px_0_rgba(255,255,255,0.75)] dark:shadow-none sm:p-6">
        <div className="flex flex-wrap items-center justify-between gap-3">
          <button
            type="button"
            onClick={() => navigate(`/learn/subject/${subject}`)}
            className="inline-flex items-center gap-2 rounded-full border border-indigo-100 dark:border-slate-700 bg-white/90 dark:bg-slate-800 px-4 py-2 text-sm font-semibold text-indigo-600 dark:text-indigo-400 shadow-sm transition-colors hover:bg-indigo-50 dark:hover:bg-slate-700"
          >
            <ArrowLeft className="h-4 w-4" />
            Back to Chapters
          </button>

          <button
            type="button"
            onClick={() => navigate(`/learn/${subject}/${currentTopic}/quiz`)}
            className="inline-flex items-center gap-2 rounded-full bg-gradient-to-r from-violet-600 to-indigo-600 px-4 py-2 text-sm font-semibold text-white shadow-sm transition-all hover:shadow-md hover:shadow-violet-300/30"
          >
            <PlayCircle className="h-4.5 w-4.5" />
            Start Quiz
          </button>
        </div>

          <motion.section
          initial={{ opacity: 0, y: 12 }}
          animate={{ opacity: 1, y: 0 }}
          className="rounded-[30px] border border-indigo-100/80 dark:border-slate-800 bg-white/88 dark:bg-slate-900/60 p-6 shadow-[0_24px_60px_rgba(165,180,252,0.16)] dark:shadow-none"
          >
          <div className="flex flex-wrap items-center gap-2 text-xs font-semibold uppercase tracking-[0.22em] text-indigo-500 dark:text-indigo-400">
            <BookOpenText className="h-4 w-4" />
            Learning Content
          </div>
          <h1 className="mt-3 text-3xl font-display font-black text-slate-900 dark:text-slate-100 sm:text-4xl">{title}</h1>
          <p className="mt-3 max-w-3xl text-sm leading-relaxed text-slate-600 dark:text-slate-400 sm:text-base">{summary}</p>
            {/* Study Hub Section */}
            {!hubMode && (
              <div className="mt-8 space-y-4">
                <p className="text-[10px] font-bold uppercase tracking-[0.2em] text-indigo-400">Study Hub</p>
                <div className="grid grid-cols-3 gap-3">
                  <button
                    type="button"
                    onClick={() => setHubMode("deep-dive")}
                    className="flex flex-col items-center gap-2 rounded-2xl border border-indigo-50 dark:border-slate-700 bg-indigo-50/30 dark:bg-slate-800 py-4 transition-all hover:border-indigo-200 dark:hover:border-indigo-800 hover:bg-white dark:hover:bg-slate-700 hover:shadow-md group/hub"
                  >
                    <div className="rounded-full bg-white dark:bg-slate-900 p-2.5 shadow-sm group-hover/hub:bg-indigo-50 transition-colors">
                      <FileSearch className="h-5 w-5 text-indigo-600 dark:text-indigo-400" />
                    </div>
                    <span className="text-[11px] font-bold text-slate-700 dark:text-slate-200">Deep Dive</span>
                  </button>
                  <button
                    type="button"
                    onClick={() => setHubMode("notes")}
                    className="flex flex-col items-center gap-2 rounded-2xl border border-violet-50 dark:border-slate-700 bg-violet-50/30 dark:bg-slate-800 py-4 transition-all hover:border-violet-200 dark:hover:border-violet-800 hover:bg-white dark:hover:bg-slate-700 hover:shadow-md group/hub"
                  >
                    <div className="rounded-full bg-white dark:bg-slate-900 p-2.5 shadow-sm group-hover/hub:bg-violet-50 transition-colors">
                      <ScrollText className="h-5 w-5 text-violet-600 dark:text-violet-400" />
                    </div>
                    <span className="text-[11px] font-bold text-slate-700 dark:text-slate-200">Notes</span>
                  </button>
                  <button
                    type="button"
                    onClick={() => setHubMode("visuals")}
                    className="flex flex-col items-center gap-2 rounded-2xl border border-fuchsia-50 dark:border-slate-700 bg-fuchsia-50/30 dark:bg-slate-800 py-4 transition-all hover:border-fuchsia-200 dark:hover:border-fuchsia-800 hover:bg-white dark:hover:bg-slate-700 hover:shadow-md group/hub"
                  >
                    <div className="rounded-full bg-white dark:bg-slate-900 p-2.5 shadow-sm group-hover/hub:bg-fuchsia-50 transition-colors">
                      <Image className="h-5 w-5 text-fuchsia-600 dark:text-fuchsia-400" />
                    </div>
                    <span className="text-[11px] font-bold text-slate-700 dark:text-slate-200">Visuals</span>
                  </button>
                </div>
              </div>
            )}

            <div className="mt-5 flex flex-wrap items-center justify-between gap-3 rounded-[22px] border border-slate-100 dark:border-slate-800 bg-slate-50/90 dark:bg-slate-800/50 px-4 py-3">
              <div className="inline-flex items-center gap-2 rounded-full border border-slate-200 dark:border-slate-700 bg-white dark:bg-slate-900 px-3 py-1.5 text-xs font-semibold text-slate-600 dark:text-slate-300">
                <Clock3 className="h-3.5 w-3.5 text-indigo-500 dark:text-indigo-400" />
                {(chapterContent?.estimatedReadSeconds ?? 120) > 59
                  ? `${Math.ceil((chapterContent?.estimatedReadSeconds ?? 120) / 60)} min read`
                  : `${chapterContent?.estimatedReadSeconds ?? 120} sec read`}
              </div>

              <div className="flex items-center gap-2">
                <button
                  type="button"
                  onClick={() => navigate(`/learn/subject/${subject}`)}
                  className="rounded-full border border-indigo-200 dark:border-slate-700 bg-white dark:bg-slate-900 px-3 py-2 text-xs font-semibold text-indigo-700 dark:text-indigo-300 transition-colors hover:bg-indigo-50 dark:hover:bg-slate-800"
                >
                  All Chapters
                </button>
                <button
                  type="button"
                  onClick={() => navigate(`/learn/${subject}/${currentTopic}/quiz`)}
                  className="inline-flex items-center gap-1.5 rounded-full bg-violet-600 px-3 py-2 text-xs font-semibold text-white transition-colors hover:bg-violet-700"
                >
                  <PlayCircle className="h-3.5 w-3.5" />
                  Start Quiz
                </button>
              </div>
            </div>
          </motion.section>

          {!hubMode && (
            <section className="space-y-3">
              {(chapterContent?.sections ?? []).map((section, index) => (
                <motion.article
                  key={section.id}
                  initial={{ opacity: 0, y: 10 }}
                  animate={{ opacity: 1, y: 0 }}
                  transition={{ delay: index * 0.04 }}
                  className="rounded-2xl border border-indigo-100/80 dark:border-slate-800 bg-white/86 dark:bg-slate-900/60 p-5 shadow-[0_14px_34px_rgba(165,180,252,0.12)] dark:shadow-none"
                >
                  <div className="flex items-start justify-between gap-2">
                    <h2 className="text-xl font-display font-bold text-slate-900 dark:text-slate-100">{section.title}</h2>
                    <span className="rounded-full bg-indigo-50 dark:bg-indigo-900/40 px-2.5 py-1 text-[10px] font-semibold uppercase tracking-[0.18em] text-indigo-600 dark:text-indigo-400">
                      {section.type}
                    </span>
                  </div>
                  <p className="mt-2 text-sm leading-relaxed text-slate-600 dark:text-slate-400 sm:text-base">{section.body}</p>
                  {section.bullets?.length ? (
                    <ul className="mt-3 space-y-1 text-sm text-slate-600 dark:text-slate-400">
                      {section.bullets.map((bullet) => (
                        <li key={bullet} className="flex items-start gap-2">
                          <span className="mt-1 h-1.5 w-1.5 rounded-full bg-indigo-400 dark:bg-indigo-500" />
                          <span>{bullet}</span>
                        </li>
                      ))}
                    </ul>
                  ) : null}
                </motion.article>
              ))}
            </section>
          )}

          {hubMode && (
            <AnimatePresence mode="wait">
              {hubMode === "deep-dive" && (
                <motion.div
                  key="deep-dive-selection"
                  initial={{ opacity: 0, x: 20 }}
                  animate={{ opacity: 1, x: 0 }}
                  exit={{ opacity: 0, x: -20 }}
                  className="space-y-6"
                >
                  {!activeSectionId ? (
                    <div className="space-y-6">
                      <div className="flex items-center justify-between">
                        <h2 className="text-2xl font-display font-black text-slate-900">Topic Deep Dive</h2>
                        <button
                          onClick={() => setHubMode(null)}
                          className="text-sm font-bold text-indigo-600 hover:text-indigo-700"
                        >
                          Exit Deep Dive
                        </button>
                      </div>
                      <div className="grid gap-4 sm:grid-cols-2">
                        {(chapterContent?.sections ?? []).map((section) => (
                          <button
                            key={section.id}
                            onClick={() => setActiveSectionId(section.id)}
                            className="group flex items-center justify-between rounded-[24px] border border-indigo-100 bg-white/80 p-5 text-left transition-all hover:border-indigo-300 hover:bg-white hover:shadow-lg hover:shadow-indigo-100/50"
                          >
                            <div className="flex items-center gap-4">
                              <div className="flex h-10 w-10 items-center justify-center rounded-xl bg-indigo-50 text-indigo-600 transition-colors group-hover:bg-indigo-600 group-hover:text-white">
                                <CheckCircle2 className="h-5 w-5" />
                              </div>
                              <div>
                                <p className="text-sm font-bold text-slate-900">{section.title}</p>
                                <p className="text-[11px] text-slate-500 uppercase tracking-wider font-semibold">{section.type}</p>
                              </div>
                            </div>
                            <ChevronRight className="h-5 w-5 text-slate-300 transition-transform group-hover:translate-x-1" />
                          </button>
                        ))}
                      </div>
                    </div>
                  ) : (
                    <div className="space-y-6">
                      <button
                        onClick={() => setActiveSectionId(null)}
                        className="inline-flex items-center gap-2 text-sm font-bold text-indigo-600 hover:text-indigo-700"
                      >
                        <ArrowLeft className="h-4 w-4" />
                        Back to Topics
                      </button>

                      {(() => {
                        const section = chapterContent?.sections.find(s => s.id === activeSectionId);
                        if (!section) return null;
                        return (
                          <div className="space-y-6">
                            <article className="rounded-[30px] border border-indigo-100 bg-white/90 p-6 shadow-xl shadow-indigo-100/20">
                              <div className="flex items-center gap-2 mb-4">
                                <span className="rounded-full bg-indigo-100 px-3 py-1 text-[10px] font-bold uppercase tracking-widest text-indigo-700">
                                  Detailed Analysis
                                </span>
                              </div>
                              <h2 className="text-2xl font-display font-bold text-slate-900">{section.title}</h2>
                              <p className="mt-4 text-base leading-relaxed text-slate-700">{section.body}</p>
                              {section.bullets?.length ? (
                                <ul className="mt-6 space-y-3">
                                  {section.bullets.map((bullet) => (
                                    <li key={bullet} className="flex items-start gap-3">
                                      <CheckCircle2 className="mt-1 h-4 w-4 shrink-0 text-emerald-500" />
                                      <span className="text-sm leading-relaxed text-slate-600 font-medium">{bullet}</span>
                                    </li>
                                  ))}
                                </ul>
                              ) : null}
                            </article>

                            <div className="space-y-4">
                              <h3 className="flex items-center gap-2 text-lg font-display font-black text-slate-900">
                                <HelpCircle className="h-5 w-5 text-indigo-600" />
                                Understanding Check: Solved Examples
                              </h3>
                              <div className="grid gap-4">
                                {section.solvedQuestions?.length ? (
                                  section.solvedQuestions.map((sq) => (
                                    <SolvedQuestionView key={sq.id} question={sq} />
                                  ))
                                ) : (
                                  <div className="rounded-2xl border border-dashed border-slate-200 p-8 text-center">
                                    <p className="text-sm text-slate-500 italic">No solved examples available for this topic yet.</p>
                                  </div>
                                )}
                              </div>
                            </div>
                          </div>
                        );
                      })()}
                    </div>
                  )}
                </motion.div>
              )}

              {hubMode === "notes" && (
                <motion.div
                  key="notes-view"
                  initial={{ opacity: 0, scale: 0.98 }}
                  animate={{ opacity: 1, scale: 1 }}
                  exit={{ opacity: 0, scale: 0.98 }}
                  className={`rounded-[32px] border bg-white/90 p-8 text-center shadow-2xl ${
                    subject === "english" ? "border-sky-100 shadow-sky-100/50" : "border-violet-100 shadow-violet-100/50"
                  }`}
                >
                  <div className={`mx-auto mb-6 flex h-20 w-20 items-center justify-center rounded-3xl shadow-sm ${
                    subject === "english" ? "bg-sky-50 text-sky-600" : "bg-violet-50 text-violet-600"
                  }`}>
                    {subject === "english" ? <BookOpenText className="h-10 w-10" /> : <ScrollText className="h-10 w-10" />}
                  </div>
                  <h2 className="text-3xl font-display font-black text-slate-900 dark:text-slate-100">
                    {subject === "english" ? "Chapter Summary" : "Revision Notes"}
                  </h2>
                  <p className="mx-auto mt-4 max-w-md text-sm leading-relaxed text-slate-600 dark:text-slate-400 sm:text-base">
                    {subject === "english" 
                      ? `Read through the complete summary of "${title}" to grasp the key themes and plot points.`
                      : `Access our comprehensive, student-friendly revision notes for "${title}". Perfect for quick reviews.`}
                  </p>

                  <div className="mt-10 flex flex-col items-center gap-4">
                    <button
                      type="button"
                      onClick={() => handleDriveLink(conceptMeta?.concept.pdfUrl, subject === "english" ? "Chapter Summary" : "Revision Notes")}
                      className={`group inline-flex items-center gap-3 rounded-full px-8 py-4 text-lg font-bold text-white shadow-xl transition-all active:scale-95 ${
                        subject === "english" 
                          ? "bg-sky-600 shadow-sky-200 hover:bg-sky-700 hover:shadow-sky-300"
                          : "bg-violet-600 shadow-violet-200 hover:bg-violet-700 hover:shadow-violet-300"
                      }`}
                    >
                      <BookOpenText className="h-5 w-5" />
                      {subject === "english" ? "Open Chapter Summary" : "Open Revision Notes"}
                    </button>

                    {conceptMeta?.concept.extraNotesUrl && (
                      <button
                        type="button"
                        onClick={() => handleDriveLink(conceptMeta.concept.extraNotesUrl, conceptMeta.concept.extraNotesLabel || "Extra Notes")}
                        className="group inline-flex items-center gap-3 rounded-full bg-indigo-600 px-8 py-4 text-lg font-bold text-white shadow-xl shadow-indigo-200 transition-all hover:bg-indigo-700 hover:shadow-indigo-300 active:scale-95"
                      >
                        <BookOpenText className="h-5 w-5" />
                        {conceptMeta.concept.extraNotesLabel || "Extra Notes"}
                      </button>
                    )}

                    <button
                      onClick={() => setHubMode(null)}
                      className="text-sm font-bold text-slate-400 hover:text-slate-600 dark:hover:text-slate-200"
                    >
                      Go Back
                    </button>
                  </div>
                </motion.div>
              )}
              {hubMode === "visuals" && (
                <motion.div
                  key="visuals-view"
                  initial={{ opacity: 0, scale: 0.98 }}
                  animate={{ opacity: 1, scale: 1 }}
                  exit={{ opacity: 0, scale: 0.98 }}
                  className="rounded-[32px] border border-fuchsia-100 dark:border-slate-800 bg-white/90 dark:bg-slate-900 p-8 text-center shadow-2xl shadow-fuchsia-100/50 dark:shadow-none"
                >
                  <div className="mx-auto mb-6 flex h-20 w-20 items-center justify-center rounded-3xl bg-fuchsia-50 dark:bg-fuchsia-900/30 text-fuchsia-600 dark:text-fuchsia-400 shadow-sm">
                    <Image className="h-10 w-10" />
                  </div>
                  <h2 className="text-3xl font-display font-black text-slate-900 dark:text-slate-100">Visual Infographics</h2>
                  <p className="mx-auto mt-4 max-w-md text-sm leading-relaxed text-slate-600 dark:text-slate-400 sm:text-base">
                    Visualize complex concepts with our custom-designed infographics for <strong>{title}</strong>.
                  </p>

                  
                  <div className="mt-10 flex flex-col items-center gap-4">
                    <button
                      type="button"
                      onClick={() => handleDriveLink(undefined, "Infographics")}
                      className="group inline-flex items-center gap-3 rounded-full bg-fuchsia-600 px-8 py-4 text-lg font-bold text-white shadow-xl shadow-fuchsia-200 transition-all hover:bg-fuchsia-700 hover:shadow-fuchsia-300 active:scale-95"
                    >
                      <Image className="h-5 w-5" />
                      View Infographics
                    </button>
                    <button
                      onClick={() => setHubMode(null)}
                      className="text-sm font-bold text-slate-400 hover:text-slate-600"
                    >
                      Go Back
                    </button>
                  </div>
                </motion.div>
              )}
            </AnimatePresence>
          )}
        </div>
      </div>
    </div>
  );
}
