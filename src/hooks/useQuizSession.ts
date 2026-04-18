/**
 * hooks/useQuizSession.ts
 *
 * Manages the full quiz-session lifecycle:
 *
 *   startSession(chapterId, difficulty)
 *     → creates a quiz_session row + fetches questions (in parallel)
 *     → stores questions in state — NO further DB reads during the quiz
 *
 *   submitAnswer(selectedIndex)
 *     → evaluates correctness client-side
 *     → queues the attempt in a ref (NOT written to DB yet)
 *     → advances to the next question
 *
 *   endSession()
 *     → batch-writes all queued attempts in parallel
 *     → updates quiz_sessions (completed + stats)
 *     → upserts user_chapter_progress
 *     → DB is only touched ONCE at the very end
 *
 * This avoids a DB round-trip on every answer click (Duolingo-style).
 */

import { useCallback, useRef, useState } from "react";
import { useAuth } from "@/context/AuthContext";
import {
  createQuizSession,
  fetchQuestions,
  recordQuizAttempt,
  completeQuizSession,
  upsertChapterProgress,
  QuestionWithOptions,
  Difficulty,
} from "@/services/api";

// ─── State shape ─────────────────────────────────────────────────────────────

interface Answer {
  questionId: string;
  isCorrect: boolean;
  xpEarned: number;
  difficultyLevel: Difficulty;
}

interface QuizState {
  sessionId: string | null;
  chapterId: string | null;
  questions: QuestionWithOptions[];
  currentIndex: number;
  answers: Answer[];
  difficulty: Difficulty;
  isLoading: boolean;
  isComplete: boolean;
  error: string | null;
}

const INITIAL_STATE: QuizState = {
  sessionId: null,
  chapterId: null,
  questions: [],
  currentIndex: 0,
  answers: [],
  difficulty: "medium",
  isLoading: false,
  isComplete: false,
  error: null,
};

// ─── Hook ─────────────────────────────────────────────────────────────────────

export function useQuizSession() {
  const { user } = useAuth();
  const [state, setState] = useState<QuizState>(INITIAL_STATE);

  // Pending answer payloads — accumulated during the quiz, flushed at endSession
  const pendingAnswers = useRef<
    Array<{
      userId: string;
      sessionId: string;
      chapterId: string;
      questionId: string;
      isCorrect: boolean;
      xpEarned: number;
      difficultyLevel: Difficulty;
    }>
  >([]);

  // ── startSession ─────────────────────────────────────────────────────────────
  const startSession = useCallback(
    async (chapterId: string, difficulty: Difficulty = "medium") => {
      if (!user?.id) return;

      setState({ ...INITIAL_STATE, isLoading: true, chapterId, difficulty });
      pendingAnswers.current = [];

      const [sessionId, questions] = await Promise.all([
        createQuizSession({
          userId: user.id,
          chapterId,
          startingDifficulty: difficulty,
          totalQuestions: 10,
        }),
        fetchQuestions(chapterId, difficulty, 10),
      ]);

      if (!sessionId) {
        setState((s) => ({
          ...s,
          isLoading: false,
          error: "Failed to start session. Please try again.",
        }));
        return;
      }

      setState((s) => ({
        ...s,
        sessionId,
        questions,
        isLoading: false,
        error: null,
      }));
    },
    [user?.id]
  );

  // ── submitAnswer ─────────────────────────────────────────────────────────────
  // Pure client-side — no DB writes here.
  const submitAnswer = useCallback(
    (selectedIndex: number) => {
      setState((prev) => {
        const q = prev.questions[prev.currentIndex];
        if (!q || !prev.sessionId || !prev.chapterId || !user?.id) return prev;

        const isCorrect = selectedIndex === q.correct_index;
        const xpEarned = isCorrect ? q.xp_value : 0;

        pendingAnswers.current.push({
          userId: user.id,
          sessionId: prev.sessionId,
          chapterId: prev.chapterId,
          questionId: q.id,
          isCorrect,
          xpEarned,
          difficultyLevel: prev.difficulty,
        });

        const newAnswers: Answer[] = [
          ...prev.answers,
          { questionId: q.id, isCorrect, xpEarned, difficultyLevel: prev.difficulty },
        ];
        const nextIndex = prev.currentIndex + 1;
        const isComplete = nextIndex >= prev.questions.length;

        return { ...prev, answers: newAnswers, currentIndex: nextIndex, isComplete };
      });
    },
    [user?.id]
  );

  // ── endSession ───────────────────────────────────────────────────────────────
  // Batch-flushes all pending answers + finalises the session in one burst.
  const endSession = useCallback(async () => {
    const { sessionId, chapterId, answers, difficulty } = state;
    if (!sessionId || !chapterId || !user?.id) return;

    const correctCount = answers.filter((a) => a.isCorrect).length;
    const xpEarned = answers.reduce((sum, a) => sum + a.xpEarned, 0);
    const masteryPercent =
      state.questions.length > 0 ? Math.round((correctCount / state.questions.length) * 100) : 0;

    // Fire all writes in parallel — one round-trip to Supabase
    await Promise.all([
      // All individual attempt rows
      ...pendingAnswers.current.map((a) => recordQuizAttempt(a)),
      // Session completion
      completeQuizSession(sessionId, {
        correctAnswers: correctCount,
        xpEarned,
        masteryPercent,
        finalDifficulty: difficulty,
      }),
      // Chapter-level progress
      upsertChapterProgress({
        userId: user.id,
        chapterId,
        masteryPercent,
        bestScore: correctCount,
        lastDifficulty: difficulty,
      }),
    ]);

    pendingAnswers.current = [];
  }, [state, user?.id]);

  // ── resetSession ─────────────────────────────────────────────────────────────
  const resetSession = useCallback(() => {
    pendingAnswers.current = [];
    setState(INITIAL_STATE);
  }, []);

  // ── Derived values ────────────────────────────────────────────────────────────
  const currentQuestion: QuestionWithOptions | null =
    state.questions[state.currentIndex] ?? null;

  const progress =
    state.questions.length > 0
      ? Math.round((state.currentIndex / state.questions.length) * 100)
      : 0;

  const score = {
    correct: state.answers.filter((a) => a.isCorrect).length,
    total: state.answers.length,
    xp: state.answers.reduce((sum, a) => sum + a.xpEarned, 0),
  };

  return {
    // State
    sessionId: state.sessionId,
    questions: state.questions,
    currentIndex: state.currentIndex,
    answers: state.answers,
    difficulty: state.difficulty,
    isLoading: state.isLoading,
    isComplete: state.isComplete,
    error: state.error,
    // Derived
    currentQuestion,
    progress,
    score,
    // Actions
    startSession,
    submitAnswer,
    endSession,
    resetSession,
  };
}
