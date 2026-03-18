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
  videoDuration: number; // seconds
  mastered: boolean;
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
  xp: number;
  mastered: boolean;
}

export interface SessionResult {
  conceptId: string;
  totalQuestions: number;
  correctAnswers: number;
  xpEarned: number;
  weakAreas: string[];
  accuracy: number;
}
