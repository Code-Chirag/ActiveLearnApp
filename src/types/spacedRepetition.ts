export type QualityScore = 0 | 1 | 2 | 3 | 4 | 5;

export interface SRItem {
  id: string;
  userId: string;
  chapterId: string;
  questionId: string | null;
  easinessFactor: number;
  intervalDays: number;
  repetitions: number;
  nextReviewDate: string; // ISO date string YYYY-MM-DD
  lastReviewedAt: string | null;
  createdAt: string;
}
