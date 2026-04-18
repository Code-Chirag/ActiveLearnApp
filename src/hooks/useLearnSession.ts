import { useState, useMemo, useCallback } from "react";
import { useParams, useSearchParams } from "react-router-dom";
import { classLevels, questions } from "@/data/seed";
import { ConfidenceLevel, QuizSession } from "@/data/types";
import { useUserProgress } from "./useUserProgress";
import {
  createSession,
  pickNextQuestion,
  processAnswer,
  shouldEndSession,
  shouldEndRecallSession,
} from "@/services/adaptiveQuizEngine";
import { getWeakConceptData } from "@/services/activeRecall";

type Phase = "video" | "confidence" | "quiz" | "summary";

interface UseLearnSessionReturn {
  phase: Phase;
  session: QuizSession | null;
  questionIndex: number;
  currentQuestion: any;
  concept: any;
  weakData: any;
  sessionResult: any;
  totalExpected: number;
  isRecallMode: boolean;
  handleConfidence: (level: ConfidenceLevel) => void;
  handleAnswer: (correct: boolean) => void;
  handlePracticeAgain: () => void;
}

function findConcept(conceptId: string | undefined) {
  if (!conceptId) return null;
  for (const cl of classLevels) {
    for (const sub of cl.subjects) {
      for (const topic of sub.topics) {
        const found = topic.concepts.find((c) => c.id === conceptId);
        if (found) return found;
      }
    }
  }
  return null;
}

export function useLearnSession(): UseLearnSessionReturn {
  const { conceptId } = useParams<{ conceptId: string }>();
  const [searchParams] = useSearchParams();
  const isRecallMode = searchParams.get("recall") === "1";
  const {
    startConcept,
    recordAnswer,
    finalizeSession,
    getSessionResult,
  } = useUserProgress();

  const [phase, setPhase] = useState<Phase>(isRecallMode ? "confidence" : "video");
  const [session, setSession] = useState<QuizSession | null>(null);
  const [questionIndex, setQuestionIndex] = useState(0);

  const concept = useMemo(
    () => findConcept(conceptId),
    [conceptId]
  );

  const weakData = useMemo(
    () => conceptId ? getWeakConceptData(conceptId) : undefined,
    [conceptId]
  );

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
      if (!conceptId || !concept) return;
      startConcept(conceptId, level);
      const newSession = createSession(conceptId, level, isRecallMode);
      setSession(newSession);
      setPhase("quiz");
    },
    [conceptId, concept, startConcept, isRecallMode]
  );

  const handleAnswer = useCallback(
    (correct: boolean) => {
      if (!conceptId || !session || !currentQuestion || !concept) return;

      recordAnswer(conceptId, correct, currentQuestion.text, currentQuestion.id);
      const updatedSession = processAnswer(session, currentQuestion.id, correct);
      setSession(updatedSession);

      const ended = isRecallMode
        ? shouldEndRecallSession(updatedSession)
        : shouldEndSession(updatedSession);

      if (ended) {
        finalizeSession(conceptId, concept.name);
        setPhase("summary");
      } else {
        setQuestionIndex((i) => i + 1);
      }
    },
    [conceptId, session, currentQuestion, concept, recordAnswer, isRecallMode, finalizeSession]
  );

  const handlePracticeAgain = useCallback(() => {
    setSession(null);
    setQuestionIndex(0);
    setPhase(isRecallMode ? "confidence" : "video");
  }, [isRecallMode]);

  const sessionResult = getSessionResult(conceptId || "");
  const totalExpected = isRecallMode ? 3 : (session ? Math.max(5, session.answers.length + 1) : 5);

  const goToNextPhase = useCallback(() => {
    if (phase === "video") {
      setPhase("confidence");
    }
  }, [phase]);

  return {
    phase,
    session,
    questionIndex,
    currentQuestion,
    concept,
    weakData,
    sessionResult,
    totalExpected,
    isRecallMode,
    handleConfidence,
    handleAnswer,
    handlePracticeAgain,
    goToNextPhase,
  };
}

