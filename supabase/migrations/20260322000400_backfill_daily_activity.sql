-- =============================================================================
-- BACKFILL DAILY ACTIVITY - 2026-03-22
-- One-time historical backfill for chart data.
-- Priority:
--   1) quiz_sessions (completed) when available
--   2) quiz_attempts as fallback
-- Idempotent: safe to rerun.
-- =============================================================================

DO $$
DECLARE
  has_daily_activity_table BOOLEAN := to_regclass('public.user_daily_activity') IS NOT NULL;
  has_quiz_sessions_table BOOLEAN := to_regclass('public.quiz_sessions') IS NOT NULL;
  has_quiz_attempts_table BOOLEAN := to_regclass('public.quiz_attempts') IS NOT NULL;
  has_answered_at_column BOOLEAN := EXISTS (
    SELECT 1
    FROM information_schema.columns
    WHERE table_schema = 'public'
      AND table_name = 'quiz_attempts'
      AND column_name = 'answered_at'
  );
  has_timestamp_column BOOLEAN := EXISTS (
    SELECT 1
    FROM information_schema.columns
    WHERE table_schema = 'public'
      AND table_name = 'quiz_attempts'
      AND column_name = 'timestamp'
  );
  has_session_id_column BOOLEAN := EXISTS (
    SELECT 1
    FROM information_schema.columns
    WHERE table_schema = 'public'
      AND table_name = 'quiz_attempts'
      AND column_name = 'session_id'
  );
  has_chapter_id_column BOOLEAN := EXISTS (
    SELECT 1
    FROM information_schema.columns
    WHERE table_schema = 'public'
      AND table_name = 'quiz_attempts'
      AND column_name = 'chapter_id'
  );
  session_row_count BIGINT := 0;
  activity_date_expr TEXT;
  source_timestamp_expr TEXT;
  grouping_key_expr TEXT;
  fallback_sql TEXT;
BEGIN
  IF NOT has_daily_activity_table THEN
    RAISE NOTICE 'Skipping backfill: public.user_daily_activity does not exist.';
    RETURN;
  END IF;

  IF has_quiz_sessions_table THEN
    EXECUTE 'SELECT count(*) FROM public.quiz_sessions WHERE completed_at IS NOT NULL' INTO session_row_count;

    IF session_row_count > 0 THEN
      EXECUTE $sql$
        INSERT INTO public.user_daily_activity (
          user_id,
          activity_date,
          xp_earned,
          quizzes_completed,
          created_at,
          updated_at
        )
        SELECT
          qs.user_id,
          (qs.completed_at AT TIME ZONE 'UTC')::date AS activity_date,
          GREATEST(0, COALESCE(SUM(qs.xp_earned), 0)) AS xp_earned,
          COUNT(*)::int AS quizzes_completed,
          now() AS created_at,
          now() AS updated_at
        FROM public.quiz_sessions qs
        WHERE qs.user_id IS NOT NULL
          AND qs.completed_at IS NOT NULL
          AND qs.status = 'completed'
        GROUP BY qs.user_id, (qs.completed_at AT TIME ZONE 'UTC')::date
        ON CONFLICT (user_id, activity_date)
        DO UPDATE SET
          xp_earned = EXCLUDED.xp_earned,
          quizzes_completed = EXCLUDED.quizzes_completed,
          updated_at = now();
      $sql$;

      RAISE NOTICE 'Backfill source: quiz_sessions (% rows).', session_row_count;
      RETURN;
    END IF;
  END IF;

  IF has_quiz_attempts_table THEN
    IF has_answered_at_column AND has_timestamp_column THEN
      activity_date_expr := 'COALESCE((qa.answered_at AT TIME ZONE ''UTC'')::date, (qa."timestamp" AT TIME ZONE ''UTC'')::date)';
      source_timestamp_expr := 'COALESCE(qa.answered_at, qa."timestamp")';
    ELSIF has_answered_at_column THEN
      activity_date_expr := '(qa.answered_at AT TIME ZONE ''UTC'')::date';
      source_timestamp_expr := 'qa.answered_at';
    ELSIF has_timestamp_column THEN
      activity_date_expr := '(qa."timestamp" AT TIME ZONE ''UTC'')::date';
      source_timestamp_expr := 'qa."timestamp"';
    ELSE
      RAISE NOTICE 'Skipping backfill: quiz_attempts has neither answered_at nor timestamp column.';
      RETURN;
    END IF;

    IF has_session_id_column THEN
      grouping_key_expr := 'qa.session_id::text';
    ELSIF has_chapter_id_column THEN
      grouping_key_expr := format('qa.chapter_id::text || '':'' || (%s)::text', activity_date_expr);
    ELSE
      grouping_key_expr := format('(%s)::text', activity_date_expr);
    END IF;

    fallback_sql := format($sql$
      INSERT INTO public.user_daily_activity (
        user_id,
        activity_date,
        xp_earned,
        quizzes_completed,
        created_at,
        updated_at
      )
      SELECT
        qa.user_id,
        %1$s AS activity_date,
        GREATEST(0, COALESCE(SUM(qa.xp_earned), 0)) AS xp_earned,
        GREATEST(
          1,
          COUNT(DISTINCT COALESCE(%2$s, (%1$s)::text))
        )::int AS quizzes_completed,
        now() AS created_at,
        now() AS updated_at
      FROM public.quiz_attempts qa
      WHERE qa.user_id IS NOT NULL
        AND %3$s IS NOT NULL
      GROUP BY
        qa.user_id,
        %1$s
      ON CONFLICT (user_id, activity_date)
      DO UPDATE SET
        xp_earned = EXCLUDED.xp_earned,
        quizzes_completed = EXCLUDED.quizzes_completed,
        updated_at = now();
    $sql$, activity_date_expr, grouping_key_expr, source_timestamp_expr);

    EXECUTE fallback_sql;

    RAISE NOTICE 'Backfill source: quiz_attempts.';
  ELSE
    RAISE NOTICE 'Skipping backfill: no quiz source table available.';
  END IF;
END $$;
