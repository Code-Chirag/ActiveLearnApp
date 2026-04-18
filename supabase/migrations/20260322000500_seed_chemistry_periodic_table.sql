-- =============================================================================
-- SEED CHEMISTRY PERIODIC TABLE CONTENT - 2026-03-22
-- Adds one complete Supabase-backed chemistry chapter so learning content and
-- quiz flows can work end-to-end against the scalable schema.
-- Idempotent: safe to rerun.
-- =============================================================================

DO $$
DECLARE
  v_class_id UUID;
  v_subject_id UUID;
  v_chapter_id UUID;
  v_question_id UUID;
BEGIN
  INSERT INTO public.classes (grade_number, name, slug)
  VALUES (11, 'Class 11', 'class-11')
  ON CONFLICT (slug) DO UPDATE
    SET name = EXCLUDED.name,
        grade_number = EXCLUDED.grade_number
  RETURNING id INTO v_class_id;

  IF v_class_id IS NULL THEN
    SELECT id INTO v_class_id
    FROM public.classes
    WHERE slug = 'class-11';
  END IF;

  INSERT INTO public.subjects (class_id, name, slug, icon, display_order)
  VALUES (v_class_id, 'Chemistry', 'chemistry', '🧪', 1)
  ON CONFLICT (class_id, slug) DO UPDATE
    SET name = EXCLUDED.name,
        icon = EXCLUDED.icon,
        display_order = EXCLUDED.display_order
  RETURNING id INTO v_subject_id;

  IF v_subject_id IS NULL THEN
    SELECT id INTO v_subject_id
    FROM public.subjects
    WHERE class_id = v_class_id
      AND slug = 'chemistry';
  END IF;

  INSERT INTO public.chapters (
    subject_id,
    name,
    slug,
    description,
    video_url,
    video_duration_seconds,
    display_order,
    is_active
  )
  VALUES (
    v_subject_id,
    'Periodic Table',
    'periodic-table',
    'Understand periodic classification, groups, periods, trends, and the relationship between atomic structure and chemical behavior.',
    'https://www.youtube.com/embed/7tbMGKGgCRA?si=jupZf2NBiQy9g8zE',
    1800,
    1,
    true
  )
  ON CONFLICT (subject_id, slug) DO UPDATE
    SET name = EXCLUDED.name,
        description = EXCLUDED.description,
        video_url = EXCLUDED.video_url,
        video_duration_seconds = EXCLUDED.video_duration_seconds,
        display_order = EXCLUDED.display_order,
        is_active = EXCLUDED.is_active
  RETURNING id INTO v_chapter_id;

  IF v_chapter_id IS NULL THEN
    SELECT id INTO v_chapter_id
    FROM public.chapters
    WHERE subject_id = v_subject_id
      AND slug = 'periodic-table';
  END IF;

  INSERT INTO public.chapter_content (
    chapter_id,
    title,
    summary,
    content_json,
    content_version,
    estimated_read_seconds,
    is_published
  )
  VALUES (
    v_chapter_id,
    'Periodic Table',
    'Learn how the periodic table is organized and how position predicts trends such as atomic radius, ionization energy, and reactivity.',
    jsonb_build_object(
      'sections',
      jsonb_build_array(
        jsonb_build_object(
          'id', 'periodic-overview',
          'type', 'intro',
          'title', 'Why The Periodic Table Matters',
          'body', 'The periodic table organizes elements by atomic number so that repeating patterns in electron configuration and chemical behavior become easy to recognize.',
          'bullets', jsonb_build_array(
            'Elements are arranged by increasing atomic number.',
            'Columns are called groups and rows are called periods.',
            'Position helps predict bonding, reactivity, and trends.'
          )
        ),
        jsonb_build_object(
          'id', 'groups-and-periods',
          'type', 'section',
          'title', 'Groups And Periods',
          'body', 'Elements in the same group share similar valence electron patterns, while elements in the same period have the same number of electron shells.',
          'bullets', jsonb_build_array(
            'Group trends help compare reactivity within a family.',
            'Period trends show how effective nuclear charge changes across a row.',
            'Valence electrons drive most chemical properties.'
          )
        ),
        jsonb_build_object(
          'id', 'trend-summary',
          'type', 'example',
          'title', 'Core Trends To Remember',
          'body', 'Across a period, atomic radius generally decreases and ionization energy generally increases. Down a group, atomic radius increases while ionization energy usually decreases.',
          'bullets', jsonb_build_array(
            'Across a period: smaller radius, higher ionization energy.',
            'Down a group: larger radius, lower ionization energy.',
            'Metals dominate the left side, non-metals the right side.'
          )
        ),
        jsonb_build_object(
          'id', 'recap',
          'type', 'recap',
          'title', 'Quick Recap',
          'body', 'Use atomic number to locate an element, then use its group and period to predict its shell structure, valence electrons, and likely reactivity.',
          'bullets', jsonb_build_array(
            'Same group often means similar chemistry.',
            'Same period means same number of shells.',
            'Periodic trends connect structure with behavior.'
          )
        )
      )
    ),
    1,
    420,
    true
  )
  ON CONFLICT (chapter_id, content_version) DO UPDATE
    SET title = EXCLUDED.title,
        summary = EXCLUDED.summary,
        content_json = EXCLUDED.content_json,
        estimated_read_seconds = EXCLUDED.estimated_read_seconds,
        is_published = EXCLUDED.is_published,
        updated_at = now();

  INSERT INTO public.questions (chapter_id, difficulty, question_text, explanation, correct_index, xp_value, is_active)
  SELECT v_chapter_id, 'easy', 'What is the atomic number of Hydrogen?', 'Hydrogen is the first element in the periodic table, so its atomic number is 1.', 3, 10, true
  WHERE NOT EXISTS (
    SELECT 1 FROM public.questions
    WHERE chapter_id = v_chapter_id AND question_text = 'What is the atomic number of Hydrogen?'
  );
  SELECT id INTO v_question_id FROM public.questions WHERE chapter_id = v_chapter_id AND question_text = 'What is the atomic number of Hydrogen?';
  INSERT INTO public.question_options (question_id, option_index, option_text)
  VALUES
    (v_question_id, 0, '2'),
    (v_question_id, 1, '4'),
    (v_question_id, 2, '3'),
    (v_question_id, 3, '1')
  ON CONFLICT (question_id, option_index) DO UPDATE SET option_text = EXCLUDED.option_text;

  INSERT INTO public.questions (chapter_id, difficulty, question_text, explanation, correct_index, xp_value, is_active)
  SELECT v_chapter_id, 'easy', 'Elements in the same group usually have the same number of which particles in the outer shell?', 'Elements in the same group share the same number of valence electrons, which leads to similar chemical behavior.', 1, 10, true
  WHERE NOT EXISTS (
    SELECT 1 FROM public.questions
    WHERE chapter_id = v_chapter_id AND question_text = 'Elements in the same group usually have the same number of which particles in the outer shell?'
  );
  SELECT id INTO v_question_id FROM public.questions WHERE chapter_id = v_chapter_id AND question_text = 'Elements in the same group usually have the same number of which particles in the outer shell?';
  INSERT INTO public.question_options (question_id, option_index, option_text)
  VALUES
    (v_question_id, 0, 'Neutrons'),
    (v_question_id, 1, 'Valence electrons'),
    (v_question_id, 2, 'Electron shells'),
    (v_question_id, 3, 'Protons in the nucleus')
  ON CONFLICT (question_id, option_index) DO UPDATE SET option_text = EXCLUDED.option_text;

  INSERT INTO public.questions (chapter_id, difficulty, question_text, explanation, correct_index, xp_value, is_active)
  SELECT v_chapter_id, 'easy', 'Across a period from left to right, atomic radius generally does what?', 'Across a period, effective nuclear charge increases, pulling electrons closer to the nucleus and reducing atomic radius.', 2, 10, true
  WHERE NOT EXISTS (
    SELECT 1 FROM public.questions
    WHERE chapter_id = v_chapter_id AND question_text = 'Across a period from left to right, atomic radius generally does what?'
  );
  SELECT id INTO v_question_id FROM public.questions WHERE chapter_id = v_chapter_id AND question_text = 'Across a period from left to right, atomic radius generally does what?';
  INSERT INTO public.question_options (question_id, option_index, option_text)
  VALUES
    (v_question_id, 0, 'Stays the same'),
    (v_question_id, 1, 'Increases sharply'),
    (v_question_id, 2, 'Decreases'),
    (v_question_id, 3, 'Becomes zero')
  ON CONFLICT (question_id, option_index) DO UPDATE SET option_text = EXCLUDED.option_text;

  INSERT INTO public.questions (chapter_id, difficulty, question_text, explanation, correct_index, xp_value, is_active)
  SELECT v_chapter_id, 'medium', 'Why are noble gases generally unreactive?', 'Noble gases usually have completely filled valence shells, making them already stable and less likely to gain or lose electrons.', 1, 15, true
  WHERE NOT EXISTS (
    SELECT 1 FROM public.questions
    WHERE chapter_id = v_chapter_id AND question_text = 'Why are noble gases generally unreactive?'
  );
  SELECT id INTO v_question_id FROM public.questions WHERE chapter_id = v_chapter_id AND question_text = 'Why are noble gases generally unreactive?';
  INSERT INTO public.question_options (question_id, option_index, option_text)
  VALUES
    (v_question_id, 0, 'They are always radioactive'),
    (v_question_id, 1, 'Their outer electron shell is complete'),
    (v_question_id, 2, 'They have the lowest atomic mass'),
    (v_question_id, 3, 'They only exist as liquids')
  ON CONFLICT (question_id, option_index) DO UPDATE SET option_text = EXCLUDED.option_text;

  INSERT INTO public.questions (chapter_id, difficulty, question_text, explanation, correct_index, xp_value, is_active)
  SELECT v_chapter_id, 'medium', 'Which pair of elements belongs to the same period?', 'Sodium and magnesium both lie in Period 3, so they have the same number of electron shells.', 0, 15, true
  WHERE NOT EXISTS (
    SELECT 1 FROM public.questions
    WHERE chapter_id = v_chapter_id AND question_text = 'Which pair of elements belongs to the same period?'
  );
  SELECT id INTO v_question_id FROM public.questions WHERE chapter_id = v_chapter_id AND question_text = 'Which pair of elements belongs to the same period?';
  INSERT INTO public.question_options (question_id, option_index, option_text)
  VALUES
    (v_question_id, 0, 'Sodium and Magnesium'),
    (v_question_id, 1, 'Lithium and Sodium'),
    (v_question_id, 2, 'Fluorine and Chlorine'),
    (v_question_id, 3, 'Helium and Neon')
  ON CONFLICT (question_id, option_index) DO UPDATE SET option_text = EXCLUDED.option_text;

  INSERT INTO public.questions (chapter_id, difficulty, question_text, explanation, correct_index, xp_value, is_active)
  SELECT v_chapter_id, 'medium', 'As you move down Group 1, ionization energy generally changes in what way?', 'Down Group 1 the outer electron is farther from the nucleus and more shielded, so less energy is needed to remove it.', 3, 15, true
  WHERE NOT EXISTS (
    SELECT 1 FROM public.questions
    WHERE chapter_id = v_chapter_id AND question_text = 'As you move down Group 1, ionization energy generally changes in what way?'
  );
  SELECT id INTO v_question_id FROM public.questions WHERE chapter_id = v_chapter_id AND question_text = 'As you move down Group 1, ionization energy generally changes in what way?';
  INSERT INTO public.question_options (question_id, option_index, option_text)
  VALUES
    (v_question_id, 0, 'It doubles each step'),
    (v_question_id, 1, 'It stays constant'),
    (v_question_id, 2, 'It increases'),
    (v_question_id, 3, 'It decreases')
  ON CONFLICT (question_id, option_index) DO UPDATE SET option_text = EXCLUDED.option_text;

  INSERT INTO public.questions (chapter_id, difficulty, question_text, explanation, correct_index, xp_value, is_active)
  SELECT v_chapter_id, 'hard', 'What best explains the general increase in ionization energy across a period?', 'Across a period the number of protons increases while shielding changes less dramatically, so effective nuclear charge rises.', 1, 20, true
  WHERE NOT EXISTS (
    SELECT 1 FROM public.questions
    WHERE chapter_id = v_chapter_id AND question_text = 'What best explains the general increase in ionization energy across a period?'
  );
  SELECT id INTO v_question_id FROM public.questions WHERE chapter_id = v_chapter_id AND question_text = 'What best explains the general increase in ionization energy across a period?';
  INSERT INTO public.question_options (question_id, option_index, option_text)
  VALUES
    (v_question_id, 0, 'Atomic mass always decreases'),
    (v_question_id, 1, 'Effective nuclear charge increases'),
    (v_question_id, 2, 'Atoms gain more shells across a period'),
    (v_question_id, 3, 'Valence electrons stop interacting with the nucleus')
  ON CONFLICT (question_id, option_index) DO UPDATE SET option_text = EXCLUDED.option_text;

  INSERT INTO public.questions (chapter_id, difficulty, question_text, explanation, correct_index, xp_value, is_active)
  SELECT v_chapter_id, 'hard', 'An element has three occupied shells and seven valence electrons. Which element best matches this description?', 'A Period 3 element with seven valence electrons is chlorine.', 2, 20, true
  WHERE NOT EXISTS (
    SELECT 1 FROM public.questions
    WHERE chapter_id = v_chapter_id AND question_text = 'An element has three occupied shells and seven valence electrons. Which element best matches this description?'
  );
  SELECT id INTO v_question_id FROM public.questions WHERE chapter_id = v_chapter_id AND question_text = 'An element has three occupied shells and seven valence electrons. Which element best matches this description?';
  INSERT INTO public.question_options (question_id, option_index, option_text)
  VALUES
    (v_question_id, 0, 'Fluorine'),
    (v_question_id, 1, 'Bromine'),
    (v_question_id, 2, 'Chlorine'),
    (v_question_id, 3, 'Oxygen')
  ON CONFLICT (question_id, option_index) DO UPDATE SET option_text = EXCLUDED.option_text;

  INSERT INTO public.questions (chapter_id, difficulty, question_text, explanation, correct_index, xp_value, is_active)
  SELECT v_chapter_id, 'hard', 'Which element shows the strongest metallic character among the following?', 'Metallic character decreases from left to right across a period, so sodium is the most metallic of the options.', 0, 20, true
  WHERE NOT EXISTS (
    SELECT 1 FROM public.questions
    WHERE chapter_id = v_chapter_id AND question_text = 'Which element shows the strongest metallic character among the following?'
  );
  SELECT id INTO v_question_id FROM public.questions WHERE chapter_id = v_chapter_id AND question_text = 'Which element shows the strongest metallic character among the following?';
  INSERT INTO public.question_options (question_id, option_index, option_text)
  VALUES
    (v_question_id, 0, 'Sodium'),
    (v_question_id, 1, 'Magnesium'),
    (v_question_id, 2, 'Aluminium'),
    (v_question_id, 3, 'Silicon')
  ON CONFLICT (question_id, option_index) DO UPDATE SET option_text = EXCLUDED.option_text;
END $$;