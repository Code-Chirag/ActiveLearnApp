import { useState, useEffect, useRef } from "react";
import { useParams, useNavigate, useLocation } from "react-router-dom";
import { AnimatePresence, motion } from "framer-motion";
import ProgressStepper from "@/components/ProgressStepper";
import WatchScreen from "@/components/WatchScreen";
import GaugeScreen from "@/components/GaugeScreen";
import PracticeScreen from "@/components/PracticeScreen";
import { Lesson, Question, DifficultyLevel } from "@/data/lessonTypes";
import { QualityScore } from "@/types/spacedRepetition";
import { CheckCircle, Trophy, ArrowLeft } from "lucide-react";
import { useAuth } from "@/context/AuthContext";
import {
  fetchChapterContextById,
  fetchChapterContextBySlugs,
  fetchSubjectIdBySlug,
  upsertDailyActivity,
  upsertChapterProgress,
  upsertSubjectProgress,
  upsertWeakChapter,
} from "@/services/api";
import { upsertUserProgress } from "@/services/supabaseUserProgress";
import { getLessonContent } from "@/services/contentRepository";
import { upsertSRItem } from "@/services/spacedRepetition";

type Screen = "watch" | "gauge" | "practice" | "done";
type ConfidenceLevel = "low" | "medium" | "high";

const SESSION_QUESTION_COUNT = 10;

function increaseDifficulty(level: DifficultyLevel): DifficultyLevel {
  if (level === "easy") return "medium";
  if (level === "medium") return "hard";
  return "hard";
}

function decreaseDifficulty(level: DifficultyLevel): DifficultyLevel {
  if (level === "hard") return "medium";
  if (level === "medium") return "easy";
  return "easy";
}

function getStartingDifficulty(confidence: ConfidenceLevel): DifficultyLevel {
  return confidence === "high" ? "medium" : "easy";
}

export default function LearnFlow() {
  const { subject = "chemistry", topic = "periodic-table" } = useParams<{
    subject?: string;
    topic?: string;
  }>();
  const navigate = useNavigate();
  const location = useLocation();
  const { user } = useAuth();
  const navState = (location.state as { chapterId?: string } | null) ?? null;

  const [data, setData] = useState<Lesson | null>(null);
  const [loading, setLoading] = useState(true);
  const [currentScreen, setCurrentScreen] = useState<Screen>("watch");
  const [selectedConfidence, setSelectedConfidence] =
    useState<ConfidenceLevel | null>(null);
  const [currentDifficulty, setCurrentDifficulty] =
    useState<DifficultyLevel>("easy");
  const [questionsPool, setQuestionsPool] = useState<Question[]>([]);
  const [quizResults, setQuizResults] = useState<{questionId: string, qualityScore: QualityScore}[]>([]);
  const [questionIndex, setQuestionIndex] = useState(0);
  const [correctAnswers, setCorrectAnswers] = useState(0);
  const [totalXP, setTotalXP] = useState(0);
  const [streakCorrect, setStreakCorrect] = useState(0);
  const [isSavingSession, setIsSavingSession] = useState(false);
  const [chapterContext, setChapterContext] = useState<{
    chapterId: string;
    subjectId: string;
  } | null>(null);
  const hasSavedSessionRef = useRef(false);

  useEffect(() => {
    const loadLessonData = async () => {
      try {
        const chapterSlug = topic || "periodic-table";
        const lessonData = await getLessonContent(
          subject,
          chapterSlug,
          user?.selectedClassSlug ?? "class-11"
        );
        const chapterMetaFromState = navState?.chapterId
          ? await fetchChapterContextById(navState.chapterId)
          : null;
        const chapterMeta =
          chapterMetaFromState ??
          (await fetchChapterContextBySlugs(
            subject,
            chapterSlug,
            user?.selectedClassId,
            lessonData.topic
          ));

        setData(lessonData);
        setChapterContext(chapterMeta);
      } catch (error) {
        console.error("Failed to load lesson:", error);
        navigate(`/learn/subject/${subject}`, { replace: true });
      } finally {
        setLoading(false);
      }
    };

    loadLessonData();
  }, [subject, topic, navigate, user?.selectedClassId, user?.selectedClassSlug, navState?.chapterId]);

  const pickRandomQuestion = (
    difficulty: DifficultyLevel,
    usedIds: string[]
  ): Question | null => {
    if (!data) {
      console.error("[LearnFlow] Data not loaded during pickRandomQuestion");
      return null;
    }

    const preferred = data.questions[difficulty].filter(
      (question) => !usedIds.includes(question.id)
    );
    console.log(`[LearnFlow] Picking question. Difficulty: ${difficulty}, Preferred count: ${preferred.length}`);

    if (preferred.length > 0) {
      return preferred[Math.floor(Math.random() * preferred.length)];
    }

    const fallback = (["easy", "medium", "hard"] as DifficultyLevel[])
      .flatMap((level) => data.questions[level])
      .filter((question) => !usedIds.includes(question.id));

    console.log(`[LearnFlow] Fallback count: ${fallback.length}`);

    if (fallback.length === 0) {
      console.warn("[LearnFlow] No questions available in pool");
      return null;
    }

    return fallback[Math.floor(Math.random() * fallback.length)];
  };

  const initializeQuestionsPool = (confidence: ConfidenceLevel) => {
    if (!data) {
      console.error("[LearnFlow] Data not loaded during initializeQuestionsPool");
      return;
    }

    const startingDifficulty = getStartingDifficulty(confidence);
    const firstQuestion = pickRandomQuestion(startingDifficulty, []);
    console.log("[LearnFlow] Initializing quiz. Confidence:", confidence, "Starting difficulty:", startingDifficulty, "First question found:", !!firstQuestion);

    hasSavedSessionRef.current = false;
    setSelectedConfidence(confidence);
    setCurrentDifficulty(startingDifficulty);
    setQuestionsPool(firstQuestion ? [firstQuestion] : []);
    setQuestionIndex(0);
    setCorrectAnswers(0);
    setTotalXP(0);
    setStreakCorrect(0);
  };

  const handleWatchContinue = () => {
    setCurrentScreen("gauge");
  };

  const handleConfidenceSelect = (level: ConfidenceLevel) => {
    initializeQuestionsPool(level);
    setCurrentScreen("practice");
  };

  const handleAnswer = async (isCorrect: boolean) => {
    if (!currentQuestion) return;

    let score: QualityScore = 3;
    if (isCorrect) {
      if (selectedConfidence === "high") score = 5;
      else if (selectedConfidence === "medium") score = 4;
      else score = 3;
    } else {
      score = 2; 
    }
    setQuizResults(prev => [...prev, { questionId: currentQuestion.id, qualityScore: score }]);

    if (isCorrect) {
      setCorrectAnswers((prev) => prev + 1);
      setTotalXP((prev) => prev + 10);
    }

    if (isCorrect) {
      const nextStreak = streakCorrect + 1;
      if (nextStreak >= 2) {
        setCurrentDifficulty((prev) => increaseDifficulty(prev));
        setStreakCorrect(0);
      } else {
        setStreakCorrect(nextStreak);
      }
    } else {
      setCurrentDifficulty((prev) => decreaseDifficulty(prev));
      setStreakCorrect(0);
    }
  };

  const handleNextQuestion = () => {
    if (questionIndex + 1 >= SESSION_QUESTION_COUNT) {
      setCurrentScreen("done");
      return;
    }

    const usedIds = questionsPool.map((question) => question.id);
    const nextQuestion = pickRandomQuestion(currentDifficulty, usedIds);

    if (!nextQuestion) {
      setCurrentScreen("done");
      return;
    }

    setQuestionsPool((prev) => [...prev, nextQuestion]);
    setQuestionIndex((prev) => prev + 1);
  };

  const handleComplete = () => {
    setCurrentScreen("done");
  };

  const currentQuestion = questionsPool[questionIndex];
  const totalQuestions = SESSION_QUESTION_COUNT;
  const masteryPercent = totalQuestions > 0
    ? Math.round((correctAnswers / totalQuestions) * 100)
    : 0;

  const persistQuizSession = async () => {
    if (!user?.id || !data || hasSavedSessionRef.current) {
      return true;
    }

    setIsSavingSession(true);

    try {
      const resolvedChapterContext =
        chapterContext ??
        (navState?.chapterId ? await fetchChapterContextById(navState.chapterId) : null) ??
        (await fetchChapterContextBySlugs(
          subject,
          topic || "periodic-table",
          user?.selectedClassId,
          data.topic
        ));

      const resolvedSubjectId =
        resolvedChapterContext?.subjectId ??
        (await fetchSubjectIdBySlug(subject, user?.selectedClassId));

      if (!resolvedSubjectId) {
        console.warn("[LearnFlow] Normalized subject context unavailable, falling back to legacy progress write", {
          subject,
          topic,
          selectedClassId: user?.selectedClassId,
        });

        const legacySaved = await upsertUserProgress({
          user_id: user.id,
          subject,
          topic: topic || null,
          xp: totalXP,
          streak: 1,
          mastery_percent: masteryPercent,
          last_concept: data.topic || topic || null,
        });

        hasSavedSessionRef.current = legacySaved;
        if (legacySaved) {
          await upsertDailyActivity({
            userId: user.id,
            xpEarned: totalXP,
            quizzesCompleted: 1,
          });
          window.dispatchEvent(new Event("dashboard:refresh"));
        }

        return legacySaved;
      }

      const writes: Promise<boolean>[] = [
        upsertSubjectProgress({
          userId: user.id,
          subjectId: resolvedSubjectId,
          xpDelta: totalXP,
          masteryPercent,
          lastChapterId: resolvedChapterContext?.chapterId ?? null,
        }),
      ];

      if (resolvedChapterContext?.chapterId) {
        writes.push(
          upsertChapterProgress({
            userId: user.id,
            chapterId: resolvedChapterContext.chapterId,
            masteryPercent,
            bestScore: correctAnswers,
            lastDifficulty: currentDifficulty,
          })
        );
        writes.push(
          upsertWeakChapter({
            userId: user.id,
            chapterId: resolvedChapterContext.chapterId,
            accuracy: masteryPercent,
          })
        );
      }

      const results = await Promise.all(writes);
      const allSaved = results.every(Boolean);
      hasSavedSessionRef.current = allSaved;

      if (allSaved && resolvedChapterContext?.chapterId) {
        for (const res of quizResults) {
           await upsertSRItem(user.id, resolvedChapterContext.chapterId, res.questionId, res.qualityScore);
        }
      }

      if (allSaved) {
        await upsertDailyActivity({
          userId: user.id,
          xpEarned: totalXP,
          quizzesCompleted: 1,
        });
        setTimeout(() => window.dispatchEvent(new Event("dashboard:refresh")), 300);
      }

      if (!resolvedChapterContext) {
        console.warn("[LearnFlow] Saved subject progress without chapter mapping", {
          subject,
          topic,
          selectedClassId: user?.selectedClassId,
          lessonTopic: data.topic,
        });
      }

      return allSaved;
    } catch (error) {
      console.error("Failed to persist quiz session:", error);
      return false;
    } finally {
      setIsSavingSession(false);
    }
  };

  useEffect(() => {
    if (currentScreen !== "done") {
      return;
    }

    void persistQuizSession();
  }, [currentScreen]);

  const navigateToDashboard = async () => {
    await persistQuizSession();
    navigate("/", { replace: true });
  };

  if (loading) {
    return (
      <div className="min-h-svh flex items-center justify-center bg-gradient-to-b from-indigo-50 via-purple-50 to-pink-50">
        <motion.div
          animate={{ scale: [1, 1.05, 1] }}
          transition={{ duration: 2, repeat: Infinity }}
          className="text-center"
        >
          <h2 className="text-2xl font-display font-bold text-gray-900 mb-4">
            Loading your learning journey...
          </h2>
        </motion.div>
      </div>
    );
  }

  if (!data) {
    return (
      <div className="min-h-svh flex items-center justify-center bg-gradient-to-b from-indigo-50 via-purple-50 to-pink-50">
        <button
          onClick={() => navigate("/")}
          className="px-6 py-3 bg-purple-600 text-white rounded-lg font-semibold"
        >
          Back to Dashboard
        </button>
      </div>
    );
  }

  return (
    <div className="min-h-svh bg-background flex flex-col pb-[100px]">
      <div className="pt-6 px-4">
        <div className="flex items-center justify-between rounded-2xl border border-border bg-card p-3 shadow-sm">
          <button
            onClick={() => navigate(-1)}
            className="flex items-center gap-2 rounded-full border border-border bg-muted px-4 py-2 text-sm font-semibold text-foreground transition-all hover:bg-muted/80 shadow-sm"
          >
            <ArrowLeft className="h-4 w-4" />
            Back
          </button>
          <div className="flex-1 px-4">
            <ProgressStepper currentStep={currentScreen} />
          </div>
        </div>
      </div>

      <div className="flex-1 flex flex-col justify-center px-4 py-8">
        <AnimatePresence mode="wait">
          {currentScreen === "watch" && data && (
            <motion.div
              key="watch"
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0, y: -20 }}
            >
              <WatchScreen
                topic={data.topic}
                description={data.description}
                videoUrl={data.videoUrl}
                videoDuration={data.videoDuration}
                onSkip={handleWatchContinue}
                onContinue={handleWatchContinue}
              />
            </motion.div>
          )}

          {currentScreen === "gauge" && (
            <motion.div
              key="gauge"
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0, y: -20 }}
            >
              <GaugeScreen onSelect={handleConfidenceSelect} />
            </motion.div>
          )}

          {currentScreen === "practice" && currentQuestion && (
            <motion.div
              key="practice"
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              exit={{ opacity: 0, y: -20 }}
            >
              <PracticeScreen
                questions={questionsPool}
                currentDifficulty={currentDifficulty}
                questionIndex={questionIndex}
                totalQuestions={totalQuestions}
                score={correctAnswers}
                totalXP={totalXP}
                onAnswer={handleAnswer}
                onNext={handleNextQuestion}
                onComplete={handleComplete}
              />
            </motion.div>
          )}

          {currentScreen === "done" && (
            <motion.div
              key="done"
              initial={{ opacity: 0, y: 20 }}
              animate={{ opacity: 1, y: 0 }}
              className="w-full max-w-2xl mx-auto"
            >
              <div className="text-center space-y-6">
                <motion.div
                  initial={{ scale: 0, rotate: -20 }}
                  animate={{ scale: 1, rotate: 0 }}
                  transition={{ type: "spring", stiffness: 100, delay: 0.2 }}
                  className="flex justify-center"
                >
                  <Trophy className="w-24 h-24 text-yellow-500" />
                </motion.div>

                <motion.h2
                  initial={{ opacity: 0 }}
                  animate={{ opacity: 1 }}
                  transition={{ delay: 0.4 }}
                  className="text-4xl font-display font-bold bg-gradient-to-r from-purple-700 to-indigo-700 bg-clip-text text-transparent"
                >
                  Journey Complete!
                </motion.h2>

                <motion.div
                  initial={{ opacity: 0, y: 20 }}
                  animate={{ opacity: 1, y: 0 }}
                  transition={{ delay: 0.5 }}
                  className="grid grid-cols-3 gap-3 max-w-md mx-auto"
                >
                  <div className="bg-gradient-to-br from-orange-50 to-orange-100 rounded-2xl p-4 border border-orange-200">
                    <p className="text-xs font-semibold text-orange-700 uppercase tracking-widest">
                      XP Earned
                    </p>
                    <p className="text-3xl font-bold text-orange-900 mt-2">
                      +{totalXP}
                    </p>
                  </div>
                  <div className="bg-gradient-to-br from-green-50 to-green-100 rounded-2xl p-4 border border-green-200">
                    <p className="text-xs font-semibold text-green-700 uppercase tracking-widest">
                      Correct
                    </p>
                    <p className="text-3xl font-bold text-green-900 mt-2">
                      {correctAnswers}/{totalQuestions}
                    </p>
                  </div>
                  <div className="bg-gradient-to-br from-purple-50 to-purple-100 rounded-2xl p-4 border border-purple-200">
                    <p className="text-xs font-semibold text-purple-700 uppercase tracking-widest">
                      Mastery
                    </p>
                    <p className="text-3xl font-bold text-purple-900 mt-2">
                      {masteryPercent}%
                    </p>
                  </div>
                </motion.div>

                <motion.div
                  initial={{ opacity: 0 }}
                  animate={{ opacity: 1 }}
                  transition={{ delay: 0.6 }}
                  className="inline-flex items-center justify-center gap-2 bg-blue-50 px-6 py-3 rounded-full border border-blue-200 mx-auto"
                >
                  <CheckCircle className="w-5 h-5 text-blue-600" />
                  <span className="font-semibold text-blue-900">
                    Final Difficulty: {currentDifficulty.toUpperCase()}
                  </span>
                </motion.div>

                <motion.button
                  initial={{ opacity: 0, y: 20 }}
                  animate={{ opacity: 1, y: 0 }}
                  transition={{ delay: 0.7 }}
                  whileHover={{ scale: 1.02 }}
                  whileTap={{ scale: 0.98 }}
                  onClick={navigateToDashboard}
                  disabled={isSavingSession}
                  className="mt-8 w-full max-w-sm mx-auto py-4 px-6 rounded-xl font-bold text-white bg-gradient-to-r from-purple-600 to-indigo-600 hover:shadow-lg hover:shadow-purple-500/25 hover:-translate-y-1 transition-all"
                >
                  {isSavingSession ? "Saving Progress..." : "Back to Dashboard"}
                </motion.button>
              </div>
            </motion.div>
          )}
        </AnimatePresence>
      </div>
    </div>
  );
}
