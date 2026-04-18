-- =============================================================================
-- NORMALIZE CHEMISTRY QUIZ OPTION POSITIONS - 2026-03-23
-- Rebalances correct-answer positions across option indices for existing
-- chemistry questions so answers do not cluster in one slot.
-- =============================================================================

DO $$
BEGIN
  CREATE TEMP TABLE tmp_chemistry_question_targets ON COMMIT DROP AS
  SELECT
    q.id AS question_id,
    q.correct_index AS old_correct_index,
    ((
      ROW_NUMBER() OVER (
        PARTITION BY ch.id
        ORDER BY
          CASE q.difficulty
            WHEN 'easy' THEN 1
            WHEN 'medium' THEN 2
            ELSE 3
          END,
          q.question_text,
          q.id
      ) - 1
    ) % 4)::INTEGER AS target_correct_index
  FROM public.questions q
  JOIN public.chapters ch ON ch.id = q.chapter_id
  JOIN public.subjects s ON s.id = ch.subject_id
  JOIN public.classes c ON c.id = s.class_id
  WHERE c.slug = 'class-11'
    AND s.slug = 'chemistry'
    AND q.is_active = true;

  CREATE TEMP TABLE tmp_chemistry_option_layout ON COMMIT DROP AS
  SELECT
    qo.question_id,
    ((
      qo.option_index
      + t.target_correct_index
      - t.old_correct_index
      + 4
    ) % 4)::INTEGER AS new_option_index,
    qo.option_text
  FROM public.question_options qo
  JOIN tmp_chemistry_question_targets t ON t.question_id = qo.question_id;

  DELETE FROM public.question_options qo
  USING tmp_chemistry_question_targets t
  WHERE qo.question_id = t.question_id;

  INSERT INTO public.question_options (question_id, option_index, option_text)
  SELECT question_id, new_option_index, option_text
  FROM tmp_chemistry_option_layout
  ORDER BY question_id, new_option_index;

  UPDATE public.questions q
  SET correct_index = t.target_correct_index
  FROM tmp_chemistry_question_targets t
  WHERE q.id = t.question_id
    AND q.correct_index IS DISTINCT FROM t.target_correct_index;
END $$;