import { useState, useCallback } from "react";
import { UserProgress, ConfidenceLevel, Difficulty, SessionResult } from "@/data/types";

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
          xp: 0,
          mastered: false,
        },
      }));
    },
    []
  );

  const recordAnswer = useCallback(
    (conceptId: string, correct: boolean, questionText: string) => {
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
        const weakAreas = correct
          ? p.weakAreas
          : [...p.weakAreas, questionText];

        let newDifficulty = p.currentDifficulty;
        if (correct) {
          if (newDifficulty === "easy") newDifficulty = "medium";
          else if (newDifficulty === "medium") newDifficulty = "hard";
        } else {
          if (newDifficulty === "hard") newDifficulty = "medium";
          else if (newDifficulty === "medium") newDifficulty = "easy";
        }

        return {
          ...prev,
          [conceptId]: {
            ...p,
            questionsAttempted: newAttempted,
            questionsCorrect: newCorrect,
            currentDifficulty: newDifficulty,
            weakAreas,
            xp: p.xp + (correct ? XP_CORRECT + (streak >= 3 ? XP_STREAK_BONUS : 0) : 0),
          },
        };
      });
    },
    [streak]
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
    getSessionResult,
  };
}
