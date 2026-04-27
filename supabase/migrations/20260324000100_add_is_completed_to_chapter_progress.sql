-- =============================================================================
-- ADD IS_COMPLETED TO CHAPTER PROGRESS - 2026-03-24
-- Adds missing is_completed column to user_chapter_progress.
-- Idempotent via IF NOT EXISTS.
-- =============================================================================

ALTER TABLE public.user_chapter_progress
  ADD COLUMN IF NOT EXISTS is_completed BOOLEAN DEFAULT false;

-- Add index for filtering by completion status (e.g. for dashboard counts)
CREATE INDEX IF NOT EXISTS idx_user_chapter_progress_is_completed
  ON public.user_chapter_progress(is_completed)
  WHERE is_completed = true;

-- Align existing data: if mastery_percent is 100, mark as completed
UPDATE public.user_chapter_progress
SET is_completed = true
WHERE mastery_percent = 100 AND is_completed = false;
