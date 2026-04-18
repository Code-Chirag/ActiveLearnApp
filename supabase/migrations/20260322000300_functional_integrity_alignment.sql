-- =============================================================================
-- FUNCTIONAL INTEGRITY ALIGNMENT - 2026-03-22
-- Safe, additive migration for runtime correctness.
-- No destructive drops. Existing data remains valid.
-- =============================================================================

-- -----------------------------------------------------------------------------
-- 1) Ensure updated_at is automatically maintained where this column exists.
-- -----------------------------------------------------------------------------
CREATE OR REPLACE FUNCTION public.set_updated_at()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
  NEW.updated_at = now();
  RETURN NEW;
END;
$$;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_trigger
    WHERE tgname = 'trg_users_set_updated_at'
      AND tgrelid = 'public.users'::regclass
  ) THEN
    CREATE TRIGGER trg_users_set_updated_at
      BEFORE UPDATE ON public.users
      FOR EACH ROW
      EXECUTE FUNCTION public.set_updated_at();
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_trigger
    WHERE tgname = 'trg_chapter_content_set_updated_at'
      AND tgrelid = 'public.chapter_content'::regclass
  ) THEN
    CREATE TRIGGER trg_chapter_content_set_updated_at
      BEFORE UPDATE ON public.chapter_content
      FOR EACH ROW
      EXECUTE FUNCTION public.set_updated_at();
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_trigger
    WHERE tgname = 'trg_user_subject_progress_set_updated_at'
      AND tgrelid = 'public.user_subject_progress'::regclass
  ) THEN
    CREATE TRIGGER trg_user_subject_progress_set_updated_at
      BEFORE UPDATE ON public.user_subject_progress
      FOR EACH ROW
      EXECUTE FUNCTION public.set_updated_at();
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_trigger
    WHERE tgname = 'trg_user_chapter_progress_set_updated_at'
      AND tgrelid = 'public.user_chapter_progress'::regclass
  ) THEN
    CREATE TRIGGER trg_user_chapter_progress_set_updated_at
      BEFORE UPDATE ON public.user_chapter_progress
      FOR EACH ROW
      EXECUTE FUNCTION public.set_updated_at();
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_trigger
    WHERE tgname = 'trg_user_progress_set_updated_at'
      AND tgrelid = 'public.user_progress'::regclass
  ) THEN
    CREATE TRIGGER trg_user_progress_set_updated_at
      BEFORE UPDATE ON public.user_progress
      FOR EACH ROW
      EXECUTE FUNCTION public.set_updated_at();
  END IF;
END $$;

-- -----------------------------------------------------------------------------
-- 2) Quiz attempt integrity alignment.
--    Keep legacy question_id (text) but ensure question_uuid is populated.
-- -----------------------------------------------------------------------------
ALTER TABLE public.quiz_attempts
  ADD COLUMN IF NOT EXISTS question_uuid UUID REFERENCES public.questions(id) ON DELETE SET NULL;

CREATE OR REPLACE FUNCTION public.sync_quiz_attempt_question_refs()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
BEGIN
  -- Populate UUID from legacy text question_id when possible.
  IF NEW.question_uuid IS NULL
     AND NEW.question_id IS NOT NULL
     AND NEW.question_id ~* '^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$'
  THEN
    NEW.question_uuid = NEW.question_id::uuid;
  END IF;

  -- Keep legacy question_id in sync for backward compatibility.
  IF NEW.question_id IS NULL AND NEW.question_uuid IS NOT NULL THEN
    NEW.question_id = NEW.question_uuid::text;
  END IF;

  RETURN NEW;
END;
$$;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_trigger
    WHERE tgname = 'trg_quiz_attempts_sync_question_refs'
      AND tgrelid = 'public.quiz_attempts'::regclass
  ) THEN
    CREATE TRIGGER trg_quiz_attempts_sync_question_refs
      BEFORE INSERT OR UPDATE ON public.quiz_attempts
      FOR EACH ROW
      EXECUTE FUNCTION public.sync_quiz_attempt_question_refs();
  END IF;
END $$;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1
    FROM pg_constraint
    WHERE conname = 'quiz_attempts_question_ref_presence_chk'
      AND conrelid = 'public.quiz_attempts'::regclass
  ) THEN
    ALTER TABLE public.quiz_attempts
      ADD CONSTRAINT quiz_attempts_question_ref_presence_chk
      CHECK (question_id IS NOT NULL OR question_uuid IS NOT NULL);
  END IF;
END $$;

CREATE INDEX IF NOT EXISTS idx_quiz_attempts_question_uuid
  ON public.quiz_attempts(question_uuid);

CREATE INDEX IF NOT EXISTS idx_quiz_attempts_user_chapter_answered
  ON public.quiz_attempts(user_id, chapter_id, answered_at DESC);

-- -----------------------------------------------------------------------------
-- 3) RLS hardening for quiz_attempts and users.
-- -----------------------------------------------------------------------------
ALTER TABLE public.quiz_attempts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'quiz_attempts' AND policyname = 'quiz_attempts_select_own'
  ) THEN
    CREATE POLICY "quiz_attempts_select_own"
      ON public.quiz_attempts FOR SELECT
      USING (auth.uid() = user_id);
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'quiz_attempts' AND policyname = 'quiz_attempts_insert_own'
  ) THEN
    CREATE POLICY "quiz_attempts_insert_own"
      ON public.quiz_attempts FOR INSERT
      WITH CHECK (auth.uid() = user_id);
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'quiz_attempts' AND policyname = 'quiz_attempts_update_own'
  ) THEN
    CREATE POLICY "quiz_attempts_update_own"
      ON public.quiz_attempts FOR UPDATE
      USING (auth.uid() = user_id);
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'quiz_attempts' AND policyname = 'quiz_attempts_delete_own'
  ) THEN
    CREATE POLICY "quiz_attempts_delete_own"
      ON public.quiz_attempts FOR DELETE
      USING (auth.uid() = user_id);
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'users' AND policyname = 'users_select_own'
  ) THEN
    CREATE POLICY "users_select_own"
      ON public.users FOR SELECT
      USING (auth.uid() = id);
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'users' AND policyname = 'users_insert_own'
  ) THEN
    CREATE POLICY "users_insert_own"
      ON public.users FOR INSERT
      WITH CHECK (auth.uid() = id);
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public' AND tablename = 'users' AND policyname = 'users_update_own'
  ) THEN
    CREATE POLICY "users_update_own"
      ON public.users FOR UPDATE
      USING (auth.uid() = id);
  END IF;
END $$;

-- -----------------------------------------------------------------------------
-- 4) Defensive uniqueness checks that app logic depends on.
-- -----------------------------------------------------------------------------
DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint
    WHERE conname = 'subjects_class_id_slug_key'
      AND conrelid = 'public.subjects'::regclass
  ) THEN
    ALTER TABLE public.subjects
      ADD CONSTRAINT subjects_class_id_slug_key UNIQUE (class_id, slug);
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint
    WHERE conname = 'chapters_subject_id_slug_key'
      AND conrelid = 'public.chapters'::regclass
  ) THEN
    ALTER TABLE public.chapters
      ADD CONSTRAINT chapters_subject_id_slug_key UNIQUE (subject_id, slug);
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint
    WHERE conname = 'question_options_question_id_option_index_key'
      AND conrelid = 'public.question_options'::regclass
  ) THEN
    ALTER TABLE public.question_options
      ADD CONSTRAINT question_options_question_id_option_index_key UNIQUE (question_id, option_index);
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_constraint
    WHERE conname = 'chapter_content_chapter_id_content_version_key'
      AND conrelid = 'public.chapter_content'::regclass
  ) THEN
    ALTER TABLE public.chapter_content
      ADD CONSTRAINT chapter_content_chapter_id_content_version_key UNIQUE (chapter_id, content_version);
  END IF;
END $$;
