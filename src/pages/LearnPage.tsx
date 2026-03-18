import { useState, useMemo, useCallback } from "react";
import { useParams, useNavigate } from "react-router-dom";
import { AnimatePresence } from "framer-motion";
import { classLevels, questions } from "@/data/seed";
import { ConfidenceLevel, Difficulty, Question } from "@/data/types";
import { useUserProgress } from "@/hooks/useUserProgress";
import TopBar from "@/components/TopBar";
import VideoPlayer from "@/components/VideoPlayer";
import ConfidenceSelector from "@/components/ConfidenceSelector";
import QuizCard from "@/components/QuizCard";
import SummaryScreen from "@/components/SummaryScreen";

type Phase = "video" | "confidence" | "quiz" | "summary";

const QUIZ_LENGTH = 5;

export default function LearnPage() {
  const { conceptId } = useParams<{ conceptId: string }>();
  const navigate = useNavigate();
  const { streak, totalXp, startConcept, recordAnswer, getProgress, getSessionResult } = useUserProgress();

  const [phase, setPhase] = useState<Phase>("video");
  const [currentQ, setCurrentQ] = useState(0);

  // Find concept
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

  // Get filtered questions based on current difficulty
  const progress = getProgress(conceptId || "");
  const difficulty = progress?.currentDifficulty || "easy";

  const quizQuestions = useMemo(() => {
    if (!conceptId) return [];
    const conceptQs = questions.filter((q) => q.conceptId === conceptId);

    // Get questions at current difficulty, fallback to any available
    const atDifficulty = conceptQs.filter((q) => q.difficulty === difficulty);
    const pool = atDifficulty.length >= 2 ? atDifficulty : conceptQs;

    // Shuffle and take QUIZ_LENGTH
    return [...pool].sort(() => Math.random() - 0.5).slice(0, QUIZ_LENGTH);
  }, [conceptId, difficulty]);

  const handleConfidence = useCallback(
    (level: ConfidenceLevel) => {
      if (conceptId) startConcept(conceptId, level);
      setPhase("quiz");
    },
    [conceptId, startConcept]
  );

  const handleAnswer = useCallback(
    (correct: boolean) => {
      if (conceptId && quizQuestions[currentQ]) {
        recordAnswer(conceptId, correct, quizQuestions[currentQ].text);
      }
      if (currentQ + 1 >= quizQuestions.length) {
        setPhase("summary");
      } else {
        setCurrentQ((c) => c + 1);
      }
    },
    [conceptId, currentQ, quizQuestions, recordAnswer]
  );

  const handlePracticeAgain = () => {
    setCurrentQ(0);
    setPhase("video");
  };

  if (!concept) {
    return (
      <div className="min-h-svh bg-background flex items-center justify-center">
        <p className="text-muted-foreground">Concept not found</p>
      </div>
    );
  }

  const sessionResult = getSessionResult(conceptId || "");

  return (
    <div className="min-h-svh bg-background flex flex-col">
      <TopBar xp={totalXp} streak={streak} />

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
            <ConfidenceSelector key="confidence" onSelect={handleConfidence} />
          )}

          {phase === "quiz" && quizQuestions[currentQ] && (
            <QuizCard
              key={`quiz-${currentQ}`}
              question={quizQuestions[currentQ]}
              current={currentQ}
              total={quizQuestions.length}
              onAnswer={handleAnswer}
            />
          )}

          {phase === "summary" && sessionResult && (
            <SummaryScreen
              key="summary"
              result={sessionResult}
              conceptName={concept.name}
              onPracticeAgain={handlePracticeAgain}
              onNext={() => navigate("/")}
            />
          )}
        </AnimatePresence>
      </div>
    </div>
  );
}
