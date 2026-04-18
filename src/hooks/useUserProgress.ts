import { useState, useCallback } from "react";
import { useAuth } from "@/context/AuthContext";
import { updateUserProgress, clearUserProgress } from "@/services/userProgress";
import { UserProgress, ConfidenceLevel, Difficulty, SessionResult } from "@/data/types";
import { evaluateConcept } from "@/services/activeRecall";

const XP_CORRECT = 10;
const XP_STREAK_BONUS = 5;

export function useUserProgress() {
  const [progressMap, setProgressMap] = useState<Record<string, UserProgress>>({});
  const [streak, setStreak] = useState(0);
  const [totalXp, setTotalXp] = useState(0);

  const getProgress = useCallback(
    (conceptId: string): UserProgress | undefined => progressMap[conceptId],
    [progressMap]
  );

  const startConcept = useCallback(
    (conceptId: string, confidence: ConfidenceLevel) => {
      const difficultyMap: Record<ConfidenceLevel, Difficulty> = {
        low: "easy",
        medium: "medium",
        high: "hard",
      };
      setProgressMap((prev) => ({
        ...prev,
        [conceptId]: {
          conceptId,
          confidence,
          questionsAttempted: 0,
          questionsCorrect: 0,
          currentDifficulty: difficultyMap[confidence],
          weakAreas: [],
          incorrectQuestionIds: [],
          xp: 0,
          mastered: false,
          accuracy: 0,
        },
      }));
    },
    []
  );

  const recordAnswer = useCallback(
    (conceptId: string, correct: boolean, questionText: string, questionId: string) => {
      if (correct) {
        setStreak((s) => s + 1);
        const bonus = streak >= 3 ? XP_STREAK_BONUS : 0;
        setTotalXp((x) => x + XP_CORRECT + bonus);
      } else {
        setStreak(0);
      }

      setProgressMap((prev) => {
        const p = prev[conceptId];
        if (!p) return prev;

        const newAttempted = p.questionsAttempted + 1;
        const newCorrect = p.questionsCorrect + (correct ? 1 : 0);
        const weakAreas = correct ? p.weakAreas : [...p.weakAreas, questionText];
        const incorrectQuestionIds = correct
          ? p.incorrectQuestionIds
          : [...new Set([...p.incorrectQuestionIds, questionId])];
        const accuracy = Math.round((newCorrect / newAttempted) * 100);

        return {
          ...prev,
          [conceptId]: {
            ...p,
            questionsAttempted: newAttempted,
            questionsCorrect: newCorrect,
            currentDifficulty: p.currentDifficulty,
            weakAreas,
            incorrectQuestionIds,
            xp: p.xp + (correct ? XP_CORRECT + (streak >= 3 ? XP_STREAK_BONUS : 0) : 0),
            accuracy,
          },
        };
      });
    },
    [streak]
  );

  const finalizeSession = useCallback(
    (conceptId: string, conceptName: string) => {
      const p = progressMap[conceptId];
      if (!p) return;
      const accuracy = p.questionsAttempted > 0
        ? Math.round((p.questionsCorrect / p.questionsAttempted) * 100)
        : 0;
      evaluateConcept(conceptId, conceptName, accuracy, p.incorrectQuestionIds);
    },
    [progressMap]
  );

  const getSessionResult = useCallback(
    (conceptId: string): SessionResult | null => {
      const p = progressMap[conceptId];
      if (!p) return null;
      return {
        conceptId,
        totalQuestions: p.questionsAttempted,
        correctAnswers: p.questionsCorrect,
        xpEarned: p.xp,
        weakAreas: p.weakAreas,
        accuracy: p.questionsAttempted > 0 ? Math.round((p.questionsCorrect / p.questionsAttempted) * 100) : 0,
      };
    },
    [progressMap]
  );

  return {
    progressMap,
    streak,
    totalXp,
    getProgress,
    startConcept,
    recordAnswer,
    finalizeSession,
    getSessionResult,
  };
}
