export interface Question {
  id: string;
  question: string;
  options: string[];
  correctIndex: number;
  explanation: string;
  difficulty: "easy" | "medium" | "hard";
}

export interface SolvedQuestion {
  id: string;
  question: string;
  answer: string;
  explanation?: string;
}

export interface ChapterContentSection {
  id: string;
  type:
    | "intro"
    | "section"
    | "example"
    | "formula"
    | "note"
    | "recap"
    | "media";
  title: string;
  body: string;
  bullets?: string[];
  mediaUrl?: string;
  solvedQuestions?: SolvedQuestion[];
}

export interface ChapterContent {
  title: string;
  summary: string;
  estimatedReadSeconds: number;
  sections: ChapterContentSection[];
}

export interface Lesson {
  topic: string;
  videoUrl?: string;
  videoDuration: number;
  description: string;
  chapterContent?: ChapterContent;
  questions: {
    easy: Question[];
    medium: Question[];
    hard: Question[];
  };
}

export type DifficultyLevel = "easy" | "medium" | "hard";
export type ConfidenceLevel = "low" | "medium" | "high";
