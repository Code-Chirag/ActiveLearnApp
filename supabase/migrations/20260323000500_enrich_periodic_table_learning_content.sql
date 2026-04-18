-- =============================================================================
-- ENRICH PERIODIC TABLE LEARNING CONTENT - 2026-03-23
-- Purpose:
--   Publish richer Learn Content for class-11 chemistry periodic-table chapter.
--
-- Notes:
--   - Uses content_version = 2 so existing version 1 remains intact.
--   - Idempotent via ON CONFLICT(chapter_id, content_version).
-- =============================================================================

DO $$
DECLARE
  v_chapter_id UUID;
BEGIN
  SELECT ch.id
  INTO v_chapter_id
  FROM public.chapters ch
  JOIN public.subjects s ON s.id = ch.subject_id
  JOIN public.classes c ON c.id = s.class_id
  WHERE c.slug = 'class-11'
    AND s.slug = 'chemistry'
    AND ch.slug = 'periodic-table'
  LIMIT 1;

  IF v_chapter_id IS NULL THEN
    RAISE NOTICE 'Skipping enrich migration: class-11/chemistry/periodic-table not found.';
    RETURN;
  END IF;

  INSERT INTO public.chapter_content (
    chapter_id,
    title,
    summary,
    content_json,
    content_version,
    estimated_read_seconds,
    is_published,
    created_at,
    updated_at
  )
  VALUES (
    v_chapter_id,
    'Periodic Table',
    'Build strong periodic intuition: structure, trends, exceptions, and exam-style reasoning.',
    jsonb_build_object(
      'sections', jsonb_build_array(
        jsonb_build_object(
          'id', 'pt-intro-why',
          'type', 'intro',
          'title', 'Why The Periodic Table Matters',
          'body', 'The periodic table is a prediction map. Position tells you likely electron behavior, which predicts reactivity, bonding tendency, and trend-based properties.',
          'bullets', jsonb_build_array(
            'Read position first, then infer behavior.',
            'Group pattern explains similarity across elements.',
            'Period pattern explains gradual property shifts.'
          )
        ),
        jsonb_build_object(
          'id', 'pt-layout-basics',
          'type', 'section',
          'title', 'Layout Basics: Groups And Periods',
          'body', 'Groups are vertical columns and periods are horizontal rows. Group membership strongly influences valence pattern and common oxidation behavior.',
          'bullets', jsonb_build_array(
            'Groups: similar valence shell patterns.',
            'Periods: shell-wise electron filling progression.',
            'Block structure (s, p, d, f) guides configuration logic.'
          )
        ),
        jsonb_build_object(
          'id', 'pt-trend-core',
          'type', 'formula',
          'title', 'Core Trend Rules',
          'body', 'Across a period, atomic radius usually decreases while ionization energy and electronegativity usually increase. Down a group, radius usually increases and ionization energy usually decreases.',
          'bullets', jsonb_build_array(
            'Across period: radius down, ionization energy up.',
            'Down group: radius up, ionization energy down.',
            'Electronegativity usually increases toward top-right.'
          )
        ),
        jsonb_build_object(
          'id', 'pt-exceptions',
          'type', 'note',
          'title', 'Trend Exceptions You Should Remember',
          'body', 'Not every neighboring element follows a perfect linear rule. Small subshell stability effects can create exceptions in ionization energy and electron affinity comparisons.',
          'bullets', jsonb_build_array(
            'Treat trend rules as default, then check known exceptions.',
            'Half-filled and fully-filled subshell stability matters.',
            'Use electron configuration to justify exceptions.'
          )
        ),
        jsonb_build_object(
          'id', 'pt-worked-compare',
          'type', 'example',
          'title', 'Worked Comparison: Na vs Cl',
          'body', 'Na and Cl are in the same period. Cl has higher effective nuclear pull on valence electrons, so it is smaller in radius and higher in electronegativity.',
          'bullets', jsonb_build_array(
            'Same period comparisons are usually direct.',
            'Right-side elements pull valence electrons more strongly.',
            'Use position + configuration to justify answers.'
          )
        ),
        jsonb_build_object(
          'id', 'pt-exam-approach',
          'type', 'section',
          'title', 'Fast Exam Approach',
          'body', 'For each periodic question, decide comparison axis first: same group, same period, or isoelectronic. Then apply the matching rule set before selecting the option.',
          'bullets', jsonb_build_array(
            'Step 1: locate both species.',
            'Step 2: identify axis of comparison.',
            'Step 3: apply trend with exception check.',
            'Step 4: pick and justify mentally.'
          )
        ),
        jsonb_build_object(
          'id', 'pt-common-mistakes',
          'type', 'note',
          'title', 'Common Mistakes To Avoid',
          'body', 'Students often memorize a trend line without checking context. Context errors usually happen in ionic radius and isoelectronic comparisons.',
          'bullets', jsonb_build_array(
            'Do not compare ions with neutral atoms using the same rule blindly.',
            'Check charge before deciding ionic radius order.',
            'In isoelectronic species, higher nuclear charge means smaller size.'
          )
        ),
        jsonb_build_object(
          'id', 'pt-recap',
          'type', 'recap',
          'title', 'Recap',
          'body', 'Periodic questions become easier when you use structure first, then trends, then exceptions. This sequence is more reliable than memorizing isolated facts.',
          'bullets', jsonb_build_array(
            'Position drives prediction.',
            'Trends give default direction.',
            'Exceptions refine final answer.'
          )
        )
      )
    ),
    2,
    960,
    true,
    now(),
    now()
  )
  ON CONFLICT (chapter_id, content_version)
  DO UPDATE SET
    title = EXCLUDED.title,
    summary = EXCLUDED.summary,
    content_json = EXCLUDED.content_json,
    estimated_read_seconds = EXCLUDED.estimated_read_seconds,
    is_published = EXCLUDED.is_published,
    updated_at = now();

  RAISE NOTICE 'Published enriched periodic-table chapter content (version 2).';
END $$;
