import { supabase } from '../lib/supabase';
import { SRItem, QualityScore } from '../types/spacedRepetition';

export const calculateSM2 = (item: SRItem, qualityScore: QualityScore): SRItem => {
  const { easinessFactor: EF, intervalDays: interval, repetitions } = item;
  let newInterval = interval;
  let newRepetitions = repetitions;

  const q = qualityScore;
  const newEF = Math.max(1.3, EF + (0.1 - (5 - q) * (0.08 + (5 - q) * 0.02)));

  if (q < 3) {
    newRepetitions = 0;
    newInterval = 1;
  } else {
    if (newRepetitions === 0) newInterval = 1;
    else if (newRepetitions === 1) newInterval = 6;
    else newInterval = Math.round(newInterval * EF);
    newRepetitions += 1;
  }

  const today = new Date();
  today.setDate(today.getDate() + newInterval);
  const nextReviewDate = today.toISOString().split('T')[0];

  return {
    ...item,
    easinessFactor: newEF,
    intervalDays: newInterval,
    repetitions: newRepetitions,
    nextReviewDate,
    lastReviewedAt: new Date().toISOString(),
  };
};

export const getDueItems = async (userId: string): Promise<SRItem[]> => {
  const today = new Date().toISOString().split('T')[0];
  const { data, error } = await supabase
    .from('spaced_repetition_items')
    .select('*')
    .eq('user_id', userId)
    .lte('next_review_date', today)
    .order('next_review_date', { ascending: true });

  if (error) throw error;
  return data as SRItem[];
};

export const upsertSRItem = async (
  userId: string,
  chapterId: string,
  questionId: string | null,
  qualityScore: QualityScore
): Promise<void> => {
  const { data: existing } = await supabase
    .from('spaced_repetition_items')
    .select('*')
    .eq('user_id', userId)
    .eq('chapter_id', chapterId)
    .eq('question_id', questionId ?? 'null')
    .maybeSingle();

  const itemToUpdate: SRItem = existing ? {
    id: existing.id,
    userId: existing.user_id,
    chapterId: existing.chapter_id,
    questionId: existing.question_id,
    easinessFactor: Number(existing.easiness_factor),
    intervalDays: existing.interval_days,
    repetitions: existing.repetitions,
    nextReviewDate: existing.next_review_date,
    lastReviewedAt: existing.last_reviewed_at,
    createdAt: existing.created_at,
  } : {
    id: crypto.randomUUID(),
    userId,
    chapterId,
    questionId,
    easinessFactor: 2.5,
    intervalDays: 1,
    repetitions: 0,
    nextReviewDate: new Date().toISOString().split('T')[0],
    lastReviewedAt: null,
    createdAt: new Date().toISOString(),
  };

  const updatedItem = calculateSM2(itemToUpdate, qualityScore);

  if (existing) {
    const { error } = await supabase
      .from('spaced_repetition_items')
      .update({
        easiness_factor: updatedItem.easinessFactor,
        interval_days: updatedItem.intervalDays,
        repetitions: updatedItem.repetitions,
        next_review_date: updatedItem.nextReviewDate,
        last_reviewed_at: updatedItem.lastReviewedAt,
      })
      .eq('id', existing.id);
    if (error) throw error;
  } else {
    const { error } = await supabase
      .from('spaced_repetition_items')
      .insert({
        id: updatedItem.id,
        user_id: userId,
        chapter_id: chapterId,
        question_id: questionId,
        easiness_factor: updatedItem.easinessFactor,
        interval_days: updatedItem.intervalDays,
        repetitions: updatedItem.repetitions,
        next_review_date: updatedItem.nextReviewDate,
        last_reviewed_at: updatedItem.lastReviewedAt,
      });
    if (error) throw error;
  }
};

export const initSRItemsForChapter = async (userId: string, chapterId: string, questionIds: string[]): Promise<void> => {
  const items = questionIds.map((qId) => ({
    user_id: userId,
    chapter_id: chapterId,
    question_id: qId,
  }));
  const { error } = await supabase.from('spaced_repetition_items').upsert(items, { onConflict: 'user_id, chapter_id, question_id' });
  if (error) throw error;
};

export const getSRStats = async (userId: string): Promise<{ dueToday: number, dueTomorrow: number, overdueCount: number }> => {
  const today = new Date().toISOString().split('T')[0];
  const tomorrow = new Date();
  tomorrow.setDate(tomorrow.getDate() + 1);
  const tomorrowStr = tomorrow.toISOString().split('T')[0];

  const { data, error } = await supabase.from('spaced_repetition_items').select('next_review_date').eq('user_id', userId);
  if (error) throw error;

  const dueToday = data.filter(i => i.next_review_date === today).length;
  const dueTomorrow = data.filter(i => i.next_review_date === tomorrowStr).length;
  const overdueCount = data.filter(i => i.next_review_date < today).length;

  return { dueToday, dueTomorrow, overdueCount };
};
