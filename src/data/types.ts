export type ConfidenceLevel = "low" | "medium" | "high";
export type Difficulty = "easy" | "medium" | "hard";
export type AnswerState = "idle" | "correct" | "incorrect";

export interface ClassLevel {
  id: string;
  name: string;
  subjects: Subject[];
}

export interface Subject {
  id: string;
  name: string;
  icon: string;
  topics: Topic[];
}

export interface Topic {
  id: string;
  name: string;
  concepts: Concept[];
}

export interface Concept {
  id: string;
  name: string;
  description: string;
  videoUrl: string;
  videoDuration: number;
  mastered: boolean;
  pdfUrl?: string;
  extraNotesUrl?: string;
  extraNotesLabel?: string;
}

export interface Question {
  id: string;
  conceptId: string;
  text: string;
  options: QuestionOption[];
  correctOptionId: string;
  difficulty: Difficulty;
  explanation: string;
}

export interface QuestionOption {
  id: string;
  text: string;
}

export interface UserProgress {
  conceptId: string;
  confidence: ConfidenceLevel;
  questionsAttempted: number;
  questionsCorrect: number;
  currentDifficulty: Difficulty;
  weakAreas: string[];
  incorrectQuestionIds: string[];
  xp: number;
  mastered: boolean;
  accuracy: number;
}

export interface SessionResult {
  conceptId: string;
  totalQuestions: number;
  correctAnswers: number;
  xpEarned: number;
  weakAreas: string[];
  accuracy: number;
}

export interface WeakConcept {
  conceptId: string;
  conceptName: string;
  accuracy: number;
  incorrectQuestionIds: string[];
  lastAttempted: number; // timestamp
}

export interface QuizSession {
  conceptId: string;
  difficulty: Difficulty;
  consecutiveCorrect: number;
  consecutiveWrong: number;
  answeredQuestionIds: string[];
  answers: { questionId: string; correct: boolean }[];
  isRecallMode: boolean;
}
