-- =============================================================================
-- DAILY ACTIVITY TRACKING - 2026-03-22
-- Stores per-user, per-day XP for historical charting.
-- =============================================================================

CREATE TABLE IF NOT EXISTS public.user_daily_activity (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  activity_date DATE NOT NULL DEFAULT CURRENT_DATE,
  xp_earned INTEGER NOT NULL DEFAULT 0 CHECK (xp_earned >= 0),
  quizzes_completed INTEGER NOT NULL DEFAULT 0 CHECK (quizzes_completed >= 0),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  UNIQUE (user_id, activity_date)
);

CREATE INDEX IF NOT EXISTS idx_user_daily_activity_user_date
  ON public.user_daily_activity(user_id, activity_date DESC);

ALTER TABLE public.user_daily_activity ENABLE ROW LEVEL SECURITY;

DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public'
      AND tablename = 'user_daily_activity'
      AND policyname = 'user_daily_activity_select_own'
  ) THEN
    CREATE POLICY "user_daily_activity_select_own"
      ON public.user_daily_activity FOR SELECT
      USING (auth.uid() = user_id);
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public'
      AND tablename = 'user_daily_activity'
      AND policyname = 'user_daily_activity_insert_own'
  ) THEN
    CREATE POLICY "user_daily_activity_insert_own"
      ON public.user_daily_activity FOR INSERT
      WITH CHECK (auth.uid() = user_id);
  END IF;

  IF NOT EXISTS (
    SELECT 1 FROM pg_policies
    WHERE schemaname = 'public'
      AND tablename = 'user_daily_activity'
      AND policyname = 'user_daily_activity_update_own'
  ) THEN
    CREATE POLICY "user_daily_activity_update_own"
      ON public.user_daily_activity FOR UPDATE
      USING (auth.uid() = user_id);
  END IF;
END $$;

DO $$
BEGIN
  IF EXISTS (
    SELECT 1 FROM pg_proc
    WHERE proname = 'set_updated_at'
      AND pg_function_is_visible(oid)
  )
  AND NOT EXISTS (
    SELECT 1 FROM pg_trigger
    WHERE tgname = 'trg_user_daily_activity_set_updated_at'
      AND tgrelid = 'public.user_daily_activity'::regclass
  ) THEN
    CREATE TRIGGER trg_user_daily_activity_set_updated_at
      BEFORE UPDATE ON public.user_daily_activity
      FOR EACH ROW
      EXECUTE FUNCTION public.set_updated_at();
  END IF;
END $$;
