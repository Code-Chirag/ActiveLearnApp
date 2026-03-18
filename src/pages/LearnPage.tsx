import { useState, useMemo, useCallback, useRef } from "react";
import { useParams, useNavigate } from "react-router-dom";
import { AnimatePresence, motion } from "framer-motion";
import { classLevels, questions } from "@/data/seed";
import { ConfidenceLevel, QuizSession } from "@/data/types";
import { useUserProgress } from "@/hooks/useUserProgress";
import {
  createSession,
  pickNextQuestion,
  processAnswer,
  shouldEndSession,
  shouldEndRecallSession,
} from "@/services/adaptiveQuizEngine";
import { getWeakConceptData } from "@/services/activeRecall";
import TopBar from "@/components/TopBar";
import VideoPlayer from "@/components/VideoPlayer";
import ConfidenceSelector from "@/components/ConfidenceSelector";
import QuizCard from "@/components/QuizCard";
import SummaryScreen from "@/components/SummaryScreen";
import { useSearchParams } from "react-router-dom";

type Phase = "video" | "confidence" | "quiz" | "summary";

export default function LearnPage() {
  const { conceptId } = useParams<{ conceptId: string }>();
  const [searchParams] = useSearchParams();
  const isRecallMode = searchParams.get("recall") === "1";
  const navigate = useNavigate();
  const {
    streak,
    totalXp,
    startConcept,
    recordAnswer,
    finalizeSession,
    getSessionResult,
  } = useUserProgress();

  const [phase, setPhase] = useState<Phase>(isRecallMode ? "confidence" : "video");
  const [session, setSession] = useState<QuizSession | null>(null);
  const [questionIndex, setQuestionIndex] = useState(0);

  const concept = useMemo(() => {
    for (const cl of classLevels) {
      for (const sub of cl.subjects) {
        for (const topic of sub.topics) {
          const found = topic.concepts.find((c) => c.id === conceptId);
          if (found) return found;
        }
      }
    }
    return null;
  }, [conceptId]);

  // Weak concept data for recall mode
  const weakData = useMemo(
    () => (conceptId ? getWeakConceptData(conceptId) : undefined),
    [conceptId]
  );

  // Current question derived from session
  const currentQuestion = useMemo(() => {
    if (!session) return null;
    return pickNextQuestion(
      questions,
      session,
      isRecallMode ? weakData?.incorrectQuestionIds : undefined
    );
  }, [session, isRecallMode, weakData]);

  const handleConfidence = useCallback(
    (level: ConfidenceLevel) => {
      if (!conceptId) return;
      startConcept(conceptId, level);
      const newSession = createSession(conceptId, level, isRecallMode);
      setSession(newSession);
      setPhase("quiz");
    },
    [conceptId, startConcept, isRecallMode]
  );

  const handleAnswer = useCallback(
    (correct: boolean) => {
      if (!conceptId || !session || !currentQuestion) return;

      recordAnswer(conceptId, correct, currentQuestion.text, currentQuestion.id);
      const updatedSession = processAnswer(session, currentQuestion.id, correct);
      setSession(updatedSession);

      const ended = isRecallMode
        ? shouldEndRecallSession(updatedSession)
        : shouldEndSession(updatedSession);

      if (ended) {
        if (concept) finalizeSession(conceptId, concept.name);
        setPhase("summary");
      } else {
        setQuestionIndex((i) => i + 1);
      }
    },
    [conceptId, session, currentQuestion, recordAnswer, isRecallMode, concept, finalizeSession]
  );

  const handlePracticeAgain = () => {
    setSession(null);
    setQuestionIndex(0);
    setPhase(isRecallMode ? "confidence" : "video");
  };

  if (!concept) {
    return (
      <div className="min-h-svh bg-background flex items-center justify-center">
        <p className="text-muted-foreground">Concept not found</p>
      </div>
    );
  }

  const sessionResult = getSessionResult(conceptId || "");
  const totalExpected = isRecallMode ? 3 : (session ? Math.max(5, session.answers.length + 1) : 5);

  return (
    <div className="min-h-svh bg-background flex flex-col">
      <TopBar xp={totalXp} streak={streak} />

      {/* Difficulty indicator during quiz */}
      {phase === "quiz" && session && (
        <div className="flex items-center justify-center gap-2 py-2 bg-card border-b border-border">
          <span className="text-xs font-display font-bold uppercase tracking-widest text-muted-foreground">
            Difficulty:
          </span>
          <span
            className={`text-xs font-display font-bold uppercase px-2 py-0.5 rounded-full
              ${session.difficulty === "easy" ? "bg-success/15 text-success" : ""}
              ${session.difficulty === "medium" ? "bg-warning/15 text-warning" : ""}
              ${session.difficulty === "hard" ? "bg-destructive/15 text-destructive" : ""}
            `}
          >
            {session.difficulty}
          </span>
          {isRecallMode && (
            <span className="text-xs font-display font-bold uppercase px-2 py-0.5 rounded-full bg-primary/15 text-primary">
              Recall
            </span>
          )}
        </div>
      )}

      <div className="flex-1 flex flex-col justify-center max-w-lg mx-auto w-full py-6">
        <AnimatePresence mode="wait">
          {phase === "video" && (
            <VideoPlayer
              key="video"
              url={concept.videoUrl}
              onComplete={() => setPhase("confidence")}
            />
          )}

          {phase === "confidence" && (
            <motion.div key="confidence" initial={{ opacity: 0 }} animate={{ opacity: 1 }}>
              {isRecallMode && weakData && (
                <div className="mx-4 mb-4 p-3 bg-warning/10 border border-warning/30 rounded-lg">
                  <p className="text-sm font-display font-semibold text-foreground">
                    🔄 Active Recall Mode
                  </p>
                  <p className="text-xs text-muted-foreground mt-1">
                    Previous accuracy: {weakData.accuracy}%. Let's improve!
                  </p>
                </div>
              )}
              <ConfidenceSelector onSelect={handleConfidence} />
            </motion.div>
          )}

          {phase === "quiz" && currentQuestion && session && (
            <QuizCard
              key={`quiz-${questionIndex}`}
              question={currentQuestion}
              current={session.answers.length}
              total={totalExpected}
              onAnswer={handleAnswer}
              difficulty={session.difficulty}
            />
          )}

          {phase === "summary" && sessionResult && (
            <SummaryScreen
              key="summary"
              result={sessionResult}
              conceptName={concept.name}
              onPracticeAgain={handlePracticeAgain}
              onNext={() => navigate("/")}
              isRecallMode={isRecallMode}
            />
          )}
        </AnimatePresence>
      </div>
    </div>
  );
}
