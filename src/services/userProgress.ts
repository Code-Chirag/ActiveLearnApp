interface UserProgress {
  xp: number;
  streak: number;
  mastery: number;
  weakConcepts: string[];
  lastConcept: string | null;
  lastPhase: string | null;
}

export const DEFAULT_PROGRESS: UserProgress = {
  xp: 0,
  streak: 0,
  mastery: 0,
  weakConcepts: [],
  lastConcept: null,
  lastPhase: null,
};

export function getUserProgress(userId: string): UserProgress {
  try {
    const progressData = localStorage.getItem('userProgress');
    if (!progressData) return DEFAULT_PROGRESS;

    const progress: Record<string, UserProgress> = JSON.parse(progressData);
    return progress[userId] || DEFAULT_PROGRESS;
  } catch {
    return DEFAULT_PROGRESS;
  }
}

export function updateUserProgress(userId: string, updates: Partial<UserProgress>): void {
  try {
    const progressData = localStorage.getItem('userProgress');
    const progress: Record<string, UserProgress> = progressData ? JSON.parse(progressData) : {};

    progress[userId] = { 
      ...getUserProgress(userId), 
      ...updates 
    };

    localStorage.setItem('userProgress', JSON.stringify(progress));
  } catch (e) {
    console.error('Failed to update user progress:', e);
  }
}

export function clearUserProgress(userId: string): void {
  try {
    const progressData = localStorage.getItem('userProgress');
    if (!progressData) return;

    const progress: Record<string, UserProgress> = JSON.parse(progressData);
    delete progress[userId];
    localStorage.setItem('userProgress', JSON.stringify(progress));
  } catch (e) {
    console.error('Failed to clear user progress:', e);
  }
}

