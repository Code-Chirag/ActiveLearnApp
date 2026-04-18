-- =============================================================================
-- SAFE SCHEMA FIXES - 2026-03-22
-- All statements use IF NOT EXISTS / ADD COLUMN IF NOT EXISTS.
-- NO tables are dropped. Existing data is never modified.
-- Run in Supabase SQL Editor after 20260321_scalable_learning_architecture.sql
-- =============================================================================

-- ---------------------------------------------------------------------------
-- 1. Fix quiz_attempts.question_id
--    The original column is TEXT. We add a proper UUID FK column alongside it.
--    The TEXT column is kept so old data / edge-functions still work.
--    New code should write to question_uuid; a backfill can be done later.
-- ---------------------------------------------------------------------------
ALTER TABLE public.quiz_attempts
  ADD COLUMN IF NOT EXISTS question_uuid UUID REFERENCES public.questions(id) ON DELETE SET NULL;

-- ---------------------------------------------------------------------------
-- 2. Link legacy weak_concepts table to chapters
--    Adds chapter_id FK; NULLable so existing rows are unaffected.
-- ---------------------------------------------------------------------------
ALTER TABLE public.weak_concepts
  ADD COLUMN IF NOT EXISTS chapter_id UUID REFERENCES public.chapters(id) ON DELETE SET NULL;

-- ---------------------------------------------------------------------------
-- 3. Performance indexes
--    All guarded with IF NOT EXISTS — safe to re-run.
--    The 20260321 migration already covers composite indexes on these tables,
--    but we add targeted single-column indexes for simple eq-filter queries.
-- ---------------------------------------------------------------------------

-- questions.chapter_id (simple filter: "give me questions for chapter X")
CREATE INDEX IF NOT EXISTS idx_questions_chapter_id
  ON public.questions(chapter_id);

-- questions.difficulty (filter by difficulty alone)
CREATE INDEX IF NOT EXISTS idx_questions_difficulty
  ON public.questions(difficulty);

-- quiz_sessions.user_id (lookup all sessions for a user)
CREATE INDEX IF NOT EXISTS idx_quiz_sessions_user_id
  ON public.quiz_sessions(user_id);

-- quiz_attempts.user_id (lookup all attempts for a user)
CREATE INDEX IF NOT EXISTS idx_quiz_attempts_user_id
  ON public.quiz_attempts(user_id);

-- user_chapter_progress.user_id (lookup all chapter progress for a user)
CREATE INDEX IF NOT EXISTS idx_user_chapter_progress_user_id
  ON public.user_chapter_progress(user_id);

-- weak_chapters.user_id (dashboard weak-chapter query)
CREATE INDEX IF NOT EXISTS idx_weak_chapters_user_id
  ON public.weak_chapters(user_id);

-- user_subject_progress.user_id (dashboard stats query)
CREATE INDEX IF NOT EXISTS idx_user_subject_progress_user_id
  ON public.user_subject_progress(user_id);

-- ---------------------------------------------------------------------------
-- 4. Deprecate legacy user_progress table
--    Data is preserved. A COMMENT marks it as deprecated so future engineers
--    know not to write new data here.
--    Use user_subject_progress + user_chapter_progress instead.
-- ---------------------------------------------------------------------------
COMMENT ON TABLE public.user_progress IS
  'DEPRECATED — do not write new data here. '
  'Use user_subject_progress (per-subject XP/streak) and '
  'user_chapter_progress (per-chapter mastery) instead.';

-- ---------------------------------------------------------------------------
-- 5. RLS policies for quiz_attempts (missing delete policy — safe to add)
-- ---------------------------------------------------------------------------
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE tablename = 'quiz_attempts' AND policyname = 'quiz_attempts_delete_own'
  ) THEN
    EXECUTE $policy$
      CREATE POLICY "quiz_attempts_delete_own"
        ON public.quiz_attempts FOR DELETE
        USING (auth.uid() = user_id)
    $policy$;
  END IF;
END $$;
