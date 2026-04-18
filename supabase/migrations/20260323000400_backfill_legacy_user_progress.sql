-- =============================================================================
-- BACKFILL LEGACY USER PROGRESS - 2026-03-23
-- Migrate legacy user_progress XP into normalized user_subject_progress.
--
-- Goals:
--   1) Preserve old XP earned before the normalized schema was adopted.
--   2) Match legacy subject values written as either names ("Chemistry") or
--      slugs ("chemistry").
--   3) Prefer a subject from the user's selected class when available.
--   4) Remain idempotent by zeroing only the legacy rows that were migrated,
--      so re-running the migration does not add XP twice.
-- =============================================================================

DO $$
DECLARE
  eligible_legacy_rows INTEGER := 0;
  matched_legacy_rows INTEGER := 0;
  unmatched_legacy_rows INTEGER := 0;
  upserted_subject_rows INTEGER := 0;
  zeroed_legacy_rows INTEGER := 0;
BEGIN
  IF to_regclass('public.user_progress') IS NULL THEN
    RAISE NOTICE 'Skipping backfill: public.user_progress does not exist.';
    RETURN;
  END IF;

  IF to_regclass('public.user_subject_progress') IS NULL THEN
    RAISE NOTICE 'Skipping backfill: public.user_subject_progress does not exist.';
    RETURN;
  END IF;

  IF to_regclass('public.subjects') IS NULL OR to_regclass('public.classes') IS NULL THEN
    RAISE NOTICE 'Skipping backfill: subject metadata tables do not exist.';
    RETURN;
  END IF;

  CREATE TEMP TABLE tmp_legacy_progress_matches (
    legacy_row_ctid tid PRIMARY KEY,
    user_id UUID NOT NULL,
    legacy_subject TEXT NOT NULL,
    subject_id UUID NOT NULL,
    xp INTEGER NOT NULL,
    streak INTEGER NOT NULL,
    mastery_percent INTEGER NOT NULL
  ) ON COMMIT DROP;

  WITH eligible_rows AS (
    SELECT
      up.ctid AS legacy_row_ctid,
      up.user_id,
      btrim(COALESCE(up.subject, '')) AS legacy_subject,
      GREATEST(COALESCE(up.xp, 0), 0) AS xp,
      GREATEST(COALESCE(up.streak, 0), 0) AS streak,
      GREATEST(LEAST(COALESCE(up.mastery_percent, 0), 100), 0) AS mastery_percent,
      CASE
        WHEN COALESCE(to_jsonb(u)->>'selected_class_id', '') ~* '^[0-9a-f]{8}-[0-9a-f]{4}-[1-5][0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$'
          THEN (to_jsonb(u)->>'selected_class_id')::uuid
        ELSE NULL
      END AS selected_class_id
    FROM public.user_progress up
    LEFT JOIN public.users u
      ON u.id = up.user_id
    WHERE btrim(COALESCE(up.subject, '')) <> ''
      AND (
        COALESCE(up.xp, 0) <> 0
        OR COALESCE(up.streak, 0) <> 0
        OR COALESCE(up.mastery_percent, 0) <> 0
      )
  ),
  ranked_matches AS (
    SELECT
      er.legacy_row_ctid,
      er.user_id,
      er.legacy_subject,
      s.id AS subject_id,
      er.xp,
      er.streak,
      er.mastery_percent,
      ROW_NUMBER() OVER (
        PARTITION BY er.legacy_row_ctid
        ORDER BY
          CASE
            WHEN er.selected_class_id IS NOT NULL AND s.class_id = er.selected_class_id THEN 0
            ELSE 1
          END,
          CASE
            WHEN lower(btrim(s.slug)) = lower(er.legacy_subject) THEN 0
            ELSE 1
          END,
          CASE
            WHEN c.slug = 'class-11' THEN 0
            ELSE 1
          END,
          s.display_order ASC,
          s.created_at ASC
      ) AS match_rank
    FROM eligible_rows er
    JOIN public.subjects s
      ON lower(btrim(s.slug)) = lower(er.legacy_subject)
      OR lower(btrim(s.name)) = lower(er.legacy_subject)
    JOIN public.classes c
      ON c.id = s.class_id
  )
  INSERT INTO tmp_legacy_progress_matches (
    legacy_row_ctid,
    user_id,
    legacy_subject,
    subject_id,
    xp,
    streak,
    mastery_percent
  )
  SELECT
    legacy_row_ctid,
    user_id,
    legacy_subject,
    subject_id,
    xp,
    streak,
    mastery_percent
  FROM ranked_matches
  WHERE match_rank = 1;

  SELECT COUNT(*)
  INTO eligible_legacy_rows
  FROM public.user_progress up
  WHERE btrim(COALESCE(up.subject, '')) <> ''
    AND (
      COALESCE(up.xp, 0) <> 0
      OR COALESCE(up.streak, 0) <> 0
      OR COALESCE(up.mastery_percent, 0) <> 0
    );

  SELECT COUNT(*)
  INTO matched_legacy_rows
  FROM tmp_legacy_progress_matches;

  unmatched_legacy_rows := GREATEST(eligible_legacy_rows - matched_legacy_rows, 0);

  WITH subject_rollup AS (
    SELECT
      user_id,
      subject_id,
      SUM(xp)::INTEGER AS xp_delta,
      MAX(streak)::INTEGER AS streak_value,
      MAX(mastery_percent)::INTEGER AS mastery_value
    FROM tmp_legacy_progress_matches
    GROUP BY user_id, subject_id
  )
  INSERT INTO public.user_subject_progress (
    user_id,
    subject_id,
    xp,
    streak,
    mastery_percent,
    created_at,
    updated_at
  )
  SELECT
    sr.user_id,
    sr.subject_id,
    sr.xp_delta,
    sr.streak_value,
    sr.mastery_value,
    now(),
    now()
  FROM subject_rollup sr
  ON CONFLICT (user_id, subject_id) DO UPDATE
  SET
    xp = COALESCE(public.user_subject_progress.xp, 0) + EXCLUDED.xp,
    streak = GREATEST(COALESCE(public.user_subject_progress.streak, 0), EXCLUDED.streak),
    mastery_percent = GREATEST(
      COALESCE(public.user_subject_progress.mastery_percent, 0),
      EXCLUDED.mastery_percent
    ),
    updated_at = now();

  GET DIAGNOSTICS upserted_subject_rows = ROW_COUNT;

  UPDATE public.user_progress up
  SET
    xp = 0,
    streak = 0,
    mastery_percent = 0
  WHERE up.ctid IN (
    SELECT legacy_row_ctid
    FROM tmp_legacy_progress_matches
  )
    AND (
      COALESCE(up.xp, 0) <> 0
      OR COALESCE(up.streak, 0) <> 0
      OR COALESCE(up.mastery_percent, 0) <> 0
    );

  GET DIAGNOSTICS zeroed_legacy_rows = ROW_COUNT;

  RAISE NOTICE
    'Legacy progress backfill complete. Eligible: %, matched: %, unmatched: %, subject rows upserted: %, legacy rows zeroed: %.',
    eligible_legacy_rows,
    matched_legacy_rows,
    unmatched_legacy_rows,
    upserted_subject_rows,
    zeroed_legacy_rows;
END $$;