import { describe, it, expect } from 'vitest';
import { calculateSM2 } from '../services/spacedRepetition';
import { SRItem } from '../types/spacedRepetition';

describe('SM-2 Algorithm', () => {
  const baseItem: SRItem = {
    id: 'test',
    userId: 'user1',
    chapterId: 'chap1',
    questionId: 'q1',
    easinessFactor: 2.5,
    intervalDays: 1,
    repetitions: 0,
    nextReviewDate: '2026-04-26',
    lastReviewedAt: null,
    createdAt: '2026-04-26',
  };

  it('should handle correct answers correctly (q=5)', () => {
    const updated = calculateSM2(baseItem, 5);
    expect(updated.repetitions).toBe(1);
    expect(updated.intervalDays).toBe(1); // First repetition, interval becomes 1
    expect(updated.easinessFactor).toBeGreaterThan(2.5);
  });

  it('should reset on incorrect answer (q=1)', () => {
    const item: SRItem = { ...baseItem, repetitions: 3, intervalDays: 10, easinessFactor: 2.5 };
    const updated = calculateSM2(item, 1);
    expect(updated.repetitions).toBe(0);
    expect(updated.intervalDays).toBe(1);
  });
});
