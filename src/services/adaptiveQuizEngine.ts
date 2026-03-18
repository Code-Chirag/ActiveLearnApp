import { Question, Difficulty, ConfidenceLevel, QuizSession } from "@/data/types";

const STREAK_TO_INCREASE = 2;
const STREAK_TO_DECREASE = 2;
const MIN_QUESTIONS = 5;
const MAX_QUESTIONS = 7;

const DIFFICULTY_ORDER: Difficulty[] = ["easy", "medium", "hard"];

function increaseDifficulty(d: Difficulty): Difficulty {
  const idx = DIFFICULTY_ORDER.indexOf(d);
  return DIFFICULTY_ORDER[Math.min(idx + 1, DIFFICULTY_ORDER.length - 1)];
}

function decreaseDifficulty(d: Difficulty): Difficulty {
  const idx = DIFFICULTY_ORDER.indexOf(d);
  return DIFFICULTY_ORDER[Math.max(idx - 1, 0)];
}

export function createSession(
  conceptId: string,
  confidence: ConfidenceLevel,
  isRecallMode = false
): QuizSession {
  const difficultyMap: Record<ConfidenceLevel, Difficulty> = {
    low: "easy",
    medium: "medium",
    high: "hard",
  };
  return {
    conceptId,
    difficulty: difficultyMap[confidence],
    consecutiveCorrect: 0,
    consecutiveWrong: 0,
    answeredQuestionIds: [],
    answers: [],
    isRecallMode,
  };
}

/** Pick the next question based on current difficulty, avoiding repeats */
export function pickNextQuestion(
  allQuestions: Question[],
  session: QuizSession,
  focusQuestionIds?: string[]
): Question | null {
  const conceptQs = allQuestions.filter((q) => q.conceptId === session.conceptId);
  if (conceptQs.length === 0) return null;

  // If recall mode with focus questions, prioritize those
  if (focusQuestionIds && focusQuestionIds.length > 0) {
    const focusAvailable = conceptQs.filter(
      (q) => focusQuestionIds.includes(q.id) && !session.answeredQuestionIds.includes(q.id)
    );
    if (focusAvailable.length > 0) {
      return focusAvailable[Math.floor(Math.random() * focusAvailable.length)];
    }
  }

  // Try current difficulty first, excluding already answered
  const atDifficulty = conceptQs.filter(
    (q) => q.difficulty === session.difficulty && !session.answeredQuestionIds.includes(q.id)
  );
  if (atDifficulty.length > 0) {
    return atDifficulty[Math.floor(Math.random() * atDifficulty.length)];
  }

  // Fallback: any unanswered question
  const remaining = conceptQs.filter((q) => !session.answeredQuestionIds.includes(q.id));
  if (remaining.length > 0) {
    return remaining[Math.floor(Math.random() * remaining.length)];
  }

  // All answered — allow repeats but avoid the last answered
  const lastId = session.answeredQuestionIds[session.answeredQuestionIds.length - 1];
  const nonLast = conceptQs.filter((q) => q.id !== lastId);
  return nonLast.length > 0
    ? nonLast[Math.floor(Math.random() * nonLast.length)]
    : conceptQs[0];
}

/** Process an answer and return updated session */
export function processAnswer(
  session: QuizSession,
  questionId: string,
  correct: boolean
): QuizSession {
  const newConsCorrect = correct ? session.consecutiveCorrect + 1 : 0;
  const newConsWrong = correct ? 0 : session.consecutiveWrong + 1;

  let newDifficulty = session.difficulty;
  let resetCorrect = newConsCorrect;
  let resetWrong = newConsWrong;

  if (newConsCorrect >= STREAK_TO_INCREASE) {
    newDifficulty = increaseDifficulty(session.difficulty);
    resetCorrect = 0;
  }
  if (newConsWrong >= STREAK_TO_DECREASE) {
    newDifficulty = decreaseDifficulty(session.difficulty);
    resetWrong = 0;
  }

  return {
    ...session,
    difficulty: newDifficulty,
    consecutiveCorrect: resetCorrect,
    consecutiveWrong: resetWrong,
    answeredQuestionIds: [...session.answeredQuestionIds, questionId],
    answers: [...session.answers, { questionId, correct }],
  };
}

/** Determine the quiz length (5-7 based on performance) */
export function getQuizLength(session: QuizSession): number {
  const total = session.answers.length;
  if (total < MIN_QUESTIONS) return MIN_QUESTIONS;

  const correct = session.answers.filter((a) => a.correct).length;
  const accuracy = correct / total;

  // If struggling, give more questions (up to 7) for more practice
  if (accuracy < 0.5 && total < MAX_QUESTIONS) return MAX_QUESTIONS;
  // If doing well, can end at 5
  if (accuracy >= 0.7) return MIN_QUESTIONS;
  // Middle ground: 6
  return Math.min(total + 1, MAX_QUESTIONS);
}

/** Check if session should end */
export function shouldEndSession(session: QuizSession): boolean {
  const total = session.answers.length;
  if (total >= MAX_QUESTIONS) return true;
  if (total >= MIN_QUESTIONS) {
    const correct = session.answers.filter((a) => a.correct).length;
    const accuracy = correct / total;
    if (accuracy >= 0.7) return true; // Good performance, can stop at 5
  }
  return false;
}

/** Recall mode uses shorter sessions */
export function shouldEndRecallSession(session: QuizSession): boolean {
  return session.answers.length >= 3;
}
