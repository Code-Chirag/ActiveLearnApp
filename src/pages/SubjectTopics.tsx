import { motion } from "framer-motion";
import { ArrowLeft, BookOpen, ChevronRight, FileText, PlayCircle } from "lucide-react";
import { useEffect, useMemo, useState } from "react";
import { useLocation, useNavigate, useParams, useSearchParams } from "react-router-dom";

import { useAuth } from "@/context/AuthContext";
import { getSubjectById, getSubjectChapters } from "@/data/subjectCatalog";

export default function SubjectTopics() {
  const { subject: subjectId = "chemistry" } = useParams<{ subject?: string }>();
  const navigate = useNavigate();
  const location = useLocation();
  const [searchParams, setSearchParams] = useSearchParams();
  const { user } = useAuth();

  const intent = (location.state as { intent?: string } | null)?.intent;
  const initialPath =
    searchParams.get("mode") === "quiz"
      ? "quiz"
      : searchParams.get("mode") === "learn"
        ? "learn"
        : intent === "active-recall"
          ? "quiz"
          : "learn";

  const [selectedPath, setSelectedPath] = useState<"learn" | "quiz">(
    initialPath
  );

  const selectedClassId = user?.selectedClassSlug || "class-11";
  const subject = useMemo(
    () => getSubjectById(subjectId, selectedClassId),
    [selectedClassId, subjectId]
  );
  const chapters = useMemo(
    () => getSubjectChapters(subjectId, selectedClassId),
    [selectedClassId, subjectId]
  );

  const classLabel =
    user?.selectedClassName ||
    selectedClassId.replace("class-", "Class ");

  useEffect(() => {
    const mode = searchParams.get("mode");
    if (mode === "learn" || mode === "quiz") {
      setSelectedPath(mode);
    }
  }, [searchParams]);

  useEffect(() => {
    setSearchParams((prev) => {
      const next = new URLSearchParams(prev);
      next.set("mode", selectedPath);
      return next;
    }, { replace: true });
  }, [selectedPath, setSearchParams]);

  const navigateToPath = (chapterId: string, path: "learn" | "quiz") => {
    if (path === "learn") {
      navigate(`/learn/${subjectId}/${chapterId}/content`);
      return;
    }
    navigate(`/learn/${subjectId}/${chapterId}/quiz`);
  };

  if (!subject) {
    return (
      <div className="flex min-h-svh items-center justify-center px-4 py-10">
        <div className="max-w-lg rounded-[28px] border border-indigo-100/80 bg-white/90 p-8 text-center shadow-[0_24px_60px_rgba(165,180,252,0.18)]">
          <h1 className="text-3xl font-display font-black text-slate-900">
            Subject Not Found
          </h1>
          <p className="mt-3 text-slate-600">
            We couldn&apos;t find that subject for your selected class.
          </p>
          <button
            onClick={() => navigate("/", { replace: true })}
            className="mt-6 rounded-full bg-violet-600 px-6 py-3 font-semibold text-white transition-colors hover:bg-violet-700"
          >
            Back to Dashboard
          </button>
        </div>
      </div>
    );
  }

  return (
    <div className="relative min-h-svh overflow-hidden px-4 pb-[110px] pt-4 sm:px-6 md:pb-8">
      <div className="pointer-events-none absolute inset-0">
        <div className="absolute left-[8%] top-10 h-48 w-48 rounded-full bg-fuchsia-300/18 blur-3xl" />
        <div className="absolute right-[12%] top-24 h-64 w-64 rounded-full bg-sky-300/18 blur-3xl" />
      </div>

      <div className="relative mx-auto max-w-6xl rounded-[34px] border border-indigo-100/80 bg-[linear-gradient(180deg,rgba(245,247,255,0.98),rgba(231,236,255,0.98))] p-5 shadow-[0_35px_80px_rgba(165,180,252,0.18)] sm:p-6 lg:p-8">
        <div className="rounded-[28px] border border-white/70 bg-white/72 p-5 shadow-[inset_0_1px_0_rgba(255,255,255,0.75)] sm:p-6">
          <div className="flex flex-col gap-5 lg:flex-row lg:items-end lg:justify-between">
            <div>
              <button
                onClick={() => navigate("/", { replace: true })}
                className="mb-4 inline-flex items-center gap-2 rounded-full border border-indigo-100 bg-white/90 px-4 py-2 text-sm font-semibold text-indigo-600 shadow-sm transition-colors hover:bg-indigo-50"
              >
                <ArrowLeft className="h-4 w-4" />
                Back
              </button>
              <p className="text-xs font-semibold uppercase tracking-[0.28em] text-indigo-500">
                {classLabel}
              </p>
              <h1 className="mt-3 text-3xl font-display font-black text-slate-900 sm:text-4xl">
                {subject.name} Chapters
              </h1>
              <p className="mt-3 max-w-2xl text-sm leading-relaxed text-slate-600 sm:text-base">
                Choose your path first, then pick any chapter to start learning content or jump into practice.
              </p>
            </div>

            <div className="grid grid-cols-1 gap-3 sm:w-auto">
              <div className="rounded-[22px] border border-indigo-100/80 bg-white/85 px-4 py-4 shadow-sm">
                <p className="text-xs font-semibold uppercase tracking-[0.24em] text-slate-500">
                  Path
                </p>
                <div className="mt-3 inline-flex rounded-full border border-indigo-100 bg-indigo-50 p-1">
                  <button
                    type="button"
                    onClick={() => setSelectedPath("learn")}
                    className={`rounded-full px-4 py-1.5 text-xs font-semibold transition-colors ${
                      selectedPath === "learn"
                        ? "bg-indigo-600 text-white shadow-sm"
                        : "text-indigo-700 hover:bg-indigo-100"
                    }`}
                  >
                    Learn
                  </button>
                  <button
                    type="button"
                    onClick={() => setSelectedPath("quiz")}
                    className={`rounded-full px-4 py-1.5 text-xs font-semibold transition-colors ${
                      selectedPath === "quiz"
                        ? "bg-indigo-600 text-white shadow-sm"
                        : "text-indigo-700 hover:bg-indigo-100"
                    }`}
                  >
                    Quiz
                  </button>
                </div>
              </div>

              <div className="grid grid-cols-2 gap-3 sm:w-auto">
              <div className="rounded-[22px] border border-indigo-100/80 bg-white/85 px-4 py-4 shadow-sm">
                <p className="text-xs font-semibold uppercase tracking-[0.24em] text-slate-500">
                  Subject
                </p>
                <p className="mt-2 text-lg font-display font-bold text-slate-900">
                  {subject.name}
                </p>
              </div>
              <div className="rounded-[22px] border border-indigo-100/80 bg-white/85 px-4 py-4 shadow-sm">
                <p className="text-xs font-semibold uppercase tracking-[0.24em] text-slate-500">
                  Chapters
                </p>
                <p className="mt-2 text-lg font-display font-bold text-slate-900">
                  {chapters.length}
                </p>
              </div>
              </div>
            </div>
          </div>
        </div>

        <div className="mt-6 grid gap-4 md:grid-cols-2 xl:grid-cols-3">
          {chapters.map((chapter, index) => (
            <motion.article
              key={chapter.concept.id}
              initial={{ opacity: 0, y: 18 }}
              animate={{ opacity: 1, y: 0 }}
              transition={{ delay: index * 0.06 }}
              className="group rounded-[28px] border border-indigo-100/80 bg-white/88 p-5 text-left shadow-[0_20px_50px_rgba(165,180,252,0.15)] transition-all duration-300 hover:-translate-y-1 hover:border-violet-200 hover:shadow-[0_28px_60px_rgba(139,92,246,0.16)]"
            >
              <div className="flex items-start justify-between gap-4">
                <div className="flex h-12 w-12 items-center justify-center rounded-2xl bg-gradient-to-br from-violet-500 to-fuchsia-500 text-white shadow-lg">
                  <BookOpen className="h-5 w-5" />
                </div>
                <span className="rounded-full bg-violet-50 px-3 py-1 text-xs font-semibold uppercase tracking-[0.18em] text-violet-600">
                  Chapter {index + 1}
                </span>
              </div>

              <div className="mt-5">
                <p className="text-xs font-semibold uppercase tracking-[0.24em] text-slate-500">
                  {chapter.group.name}
                </p>
                <h2 className="mt-2 text-2xl font-display font-black text-slate-900">
                  {chapter.concept.name}
                </h2>
                <p className="mt-3 line-clamp-3 text-sm leading-relaxed text-slate-600">
                  {chapter.concept.description}
                </p>
              </div>

              <div className="mt-6 flex flex-wrap items-center gap-2 rounded-[22px] border border-slate-100 bg-slate-50/90 px-3 py-3">
                <button
                  type="button"
                  onClick={() => navigateToPath(chapter.concept.id, selectedPath)}
                  className="inline-flex flex-1 items-center justify-center gap-2 rounded-full bg-violet-600 px-3 py-2 text-sm font-semibold text-white transition-colors hover:bg-violet-700"
                >
                  {selectedPath === "learn" ? (
                    <FileText className="h-4.5 w-4.5" />
                  ) : (
                    <PlayCircle className="h-4.5 w-4.5" />
                  )}
                  {selectedPath === "learn" ? "Learn Content" : "Start Quiz"}
                </button>

                <button
                  type="button"
                  onClick={() => navigateToPath(chapter.concept.id, selectedPath === "learn" ? "quiz" : "learn")}
                  className="inline-flex items-center justify-center gap-1 rounded-full border border-indigo-200 bg-white px-3 py-2 text-sm font-semibold text-indigo-700 transition-colors hover:bg-indigo-50"
                >
                  {selectedPath === "learn" ? "Quiz" : "Learn"}
                  <ChevronRight className="h-4 w-4" />
                </button>
              </div>
            </motion.article>
          ))}
        </div>
      </div>
    </div>
  );
}
