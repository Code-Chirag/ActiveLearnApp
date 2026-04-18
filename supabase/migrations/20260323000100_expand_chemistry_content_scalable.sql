-- =============================================================================
-- EXPAND CHEMISTRY CONTENT (SCALABLE PAYLOAD MODEL) - 2026-03-23
-- Purpose:
--   1) Add richer learning content sections that render in TopicContent UI.
--   2) Seed multiple chemistry chapters from one JSON payload.
--   3) Keep insertion logic reusable for future subjects/classes.
--
-- How to scale:
--   - Copy payload pattern for new subject/class in additional migrations.
--   - Add chapter objects with `sections` + `questions`.
--   - Re-run safely (idempotent upserts).
-- =============================================================================

DO $$
DECLARE
  v_class_id UUID;
  v_subject_id UUID;
  v_chapter_id UUID;
  v_question_id UUID;

  v_payload JSONB := jsonb_build_object(
    'class', jsonb_build_object(
      'grade_number', 11,
      'name', 'Class 11',
      'slug', 'class-11'
    ),
    'subject', jsonb_build_object(
      'name', 'Chemistry',
      'slug', 'chemistry',
      'icon', '🧪',
      'display_order', 1
    ),
    'chapters', jsonb_build_array(
      jsonb_build_object(
        'name', 'Periodic Table',
        'slug', 'periodic-table',
        'description', 'Understand periodic classification, groups, periods, and trend-based reasoning used across chemistry chapters.',
        'video_url', 'https://www.youtube.com/embed/7tbMGKGgCRA?si=jupZf2NBiQy9g8zE',
        'video_duration_seconds', 1800,
        'display_order', 1,
        'estimated_read_seconds', 540,
        'summary', 'A structured introduction to periodic patterns and predictive trend logic.',
        'sections', jsonb_build_array(
          jsonb_build_object(
            'id', 'pt-intro',
            'type', 'intro',
            'title', 'Periodic Table As A Predictive Model',
            'body', 'The periodic table is not just a list of elements. It is a model that connects atomic structure to observed chemical behavior.',
            'bullets', jsonb_build_array(
              'Elements are ordered by atomic number.',
              'Groups align elements with similar valence shell behavior.',
              'Periods capture shell-wise electron filling.'
            )
          ),
          jsonb_build_object(
            'id', 'pt-groups',
            'type', 'section',
            'title', 'Groups, Valence Electrons, And Similarity',
            'body', 'Elements in a group often react in related ways because their valence electron patterns are similar.',
            'bullets', jsonb_build_array(
              'Alkali metals are highly reactive due to one valence electron.',
              'Halogens tend to gain one electron in reactions.',
              'Noble gases are comparatively inert with complete outer shells.'
            )
          ),
          jsonb_build_object(
            'id', 'pt-trends',
            'type', 'formula',
            'title', 'Trend Memory Rules',
            'body', 'Across a period: atomic radius generally decreases, ionization energy generally increases. Down a group: atomic radius generally increases, ionization energy generally decreases.',
            'bullets', jsonb_build_array(
              'Across period: radius ↓, ionization energy ↑',
              'Down group: radius ↑, ionization energy ↓',
              'Electronegativity tends to increase across periods.'
            )
          ),
          jsonb_build_object(
            'id', 'pt-application',
            'type', 'example',
            'title', 'Applying Trend Logic',
            'body', 'When comparing sodium and chlorine in the same period, chlorine has higher electronegativity and smaller radius due to stronger effective nuclear attraction.',
            'bullets', jsonb_build_array(
              'Same period comparisons are strong for trend questions.',
              'Always anchor comparisons by relative position.',
              'Avoid memorizing isolated values without trend context.'
            )
          ),
          jsonb_build_object(
            'id', 'pt-recap',
            'type', 'recap',
            'title', 'Quick Recap',
            'body', 'Identify position first, then infer electron structure and likely behavior. This gives faster and more accurate answers in both numericals and concept MCQs.'
          )
        ),
        'questions', jsonb_build_array(
          jsonb_build_object(
            'difficulty', 'easy',
            'question', 'What is the atomic number of Hydrogen?',
            'options', jsonb_build_array('2', '4', '3', '1'),
            'correct_index', 3,
            'xp_value', 10,
            'explanation', 'Hydrogen is the first element in the periodic table, so its atomic number is 1.'
          ),
          jsonb_build_object(
            'difficulty', 'easy',
            'question', 'Across a period from left to right, atomic radius generally does what?',
            'options', jsonb_build_array('Stays the same', 'Increases sharply', 'Decreases', 'Becomes zero'),
            'correct_index', 2,
            'xp_value', 10,
            'explanation', 'Effective nuclear attraction generally increases across a period, pulling electrons closer.'
          ),
          jsonb_build_object(
            'difficulty', 'medium',
            'question', 'Why are noble gases generally unreactive?',
            'options', jsonb_build_array('They are always radioactive', 'Their outer shell is complete', 'They have the lowest mass', 'They only exist as liquids'),
            'correct_index', 1,
            'xp_value', 15,
            'explanation', 'Noble gases are stable because their valence shells are already complete.'
          ),
          jsonb_build_object(
            'difficulty', 'hard',
            'question', 'What best explains the increase in ionization energy across a period?',
            'options', jsonb_build_array('Atomic mass decreases', 'Effective nuclear charge increases', 'Atoms gain shells', 'Valence electrons stop interacting'),
            'correct_index', 1,
            'xp_value', 20,
            'explanation', 'Increasing effective nuclear charge makes outer electrons harder to remove.'
          )
        )
      ),
      jsonb_build_object(
        'name', 'Chemical Bonding',
        'slug', 'chemical-bonding',
        'description', 'Build intuition for ionic, covalent, and coordinate bonding using valence electron behavior and electronegativity.',
        'video_url', 'https://www.youtube.com/embed/WI4A6A6xHKo',
        'video_duration_seconds', 1680,
        'display_order', 2,
        'estimated_read_seconds', 600,
        'summary', 'Understand why bonds form, what controls bond type, and how structure affects properties.',
        'sections', jsonb_build_array(
          jsonb_build_object(
            'id', 'cb-intro',
            'type', 'intro',
            'title', 'Why Atoms Form Bonds',
            'body', 'Atoms bond to reach lower-energy, more stable electron arrangements, often approximating noble-gas-like valence configurations.',
            'bullets', jsonb_build_array(
              'Stability is tied to valence shell completion.',
              'Bonding can involve electron transfer or sharing.',
              'Bond type influences melting point and conductivity.'
            )
          ),
          jsonb_build_object(
            'id', 'cb-ionic',
            'type', 'section',
            'title', 'Ionic Bonding',
            'body', 'Ionic bonds form through electron transfer, creating oppositely charged ions held together by electrostatic attraction.',
            'bullets', jsonb_build_array(
              'Typically metal + non-metal.',
              'High lattice energy often leads to high melting points.',
              'Conductive in molten/aqueous form due to mobile ions.'
            )
          ),
          jsonb_build_object(
            'id', 'cb-covalent',
            'type', 'section',
            'title', 'Covalent Bonding',
            'body', 'Covalent bonds involve shared electron pairs, common among non-metals with comparable electronegativity values.',
            'bullets', jsonb_build_array(
              'Single, double, and triple bonds differ in bond order.',
              'Molecular geometry affects polarity and interactions.',
              'Covalent network solids can be extremely hard.'
            )
          ),
          jsonb_build_object(
            'id', 'cb-note',
            'type', 'note',
            'title', 'Electronegativity Shortcut',
            'body', 'Small electronegativity difference suggests covalent character; large difference suggests ionic character. Real compounds often lie on a spectrum.'
          ),
          jsonb_build_object(
            'id', 'cb-recap',
            'type', 'recap',
            'title', 'Bonding Recap',
            'body', 'Use valence electrons + electronegativity + structure to predict bond type and corresponding physical properties.'
          )
        ),
        'questions', jsonb_build_array(
          jsonb_build_object(
            'difficulty', 'easy',
            'question', 'What is the main driving force for bond formation?',
            'options', jsonb_build_array('Increase in atomic radius', 'Lower energy and higher stability', 'Increase in atomic number', 'Loss of all electrons'),
            'correct_index', 1,
            'xp_value', 10,
            'explanation', 'Atoms form bonds to reach more stable, lower-energy electron arrangements.'
          ),
          jsonb_build_object(
            'difficulty', 'easy',
            'question', 'Which pair is most likely to form an ionic bond?',
            'options', jsonb_build_array('Sodium and Chlorine', 'Hydrogen and Hydrogen', 'Carbon and Oxygen', 'Nitrogen and Oxygen'),
            'correct_index', 0,
            'xp_value', 10,
            'explanation', 'Sodium (metal) and chlorine (non-metal) strongly favor electron transfer and ionic bonding.'
          ),
          jsonb_build_object(
            'difficulty', 'medium',
            'question', 'Covalent bonding primarily involves which process?',
            'options', jsonb_build_array('Complete electron transfer', 'Neutron exchange', 'Sharing of electron pairs', 'Proton loss'),
            'correct_index', 2,
            'xp_value', 15,
            'explanation', 'Covalent bonds are formed by sharing one or more pairs of electrons.'
          ),
          jsonb_build_object(
            'difficulty', 'hard',
            'question', 'Why do ionic compounds conduct electricity in molten state but not as solids?',
            'options', jsonb_build_array('Ions are immobile in solids and mobile when molten', 'Solid ions disappear on melting', 'Electron count changes with state', 'Molten state removes charges'),
            'correct_index', 0,
            'xp_value', 20,
            'explanation', 'In ionic solids, ions are fixed in a lattice; when molten, ions can move and carry charge.'
          )
        )
      )
    )
  );

  v_chapter JSONB;
  v_question JSONB;
BEGIN
  INSERT INTO public.classes (grade_number, name, slug)
  VALUES (
    (v_payload->'class'->>'grade_number')::INTEGER,
    v_payload->'class'->>'name',
    v_payload->'class'->>'slug'
  )
  ON CONFLICT (slug) DO UPDATE
    SET name = EXCLUDED.name,
        grade_number = EXCLUDED.grade_number
  RETURNING id INTO v_class_id;

  IF v_class_id IS NULL THEN
    SELECT id INTO v_class_id FROM public.classes WHERE slug = v_payload->'class'->>'slug';
  END IF;

  INSERT INTO public.subjects (class_id, name, slug, icon, display_order)
  VALUES (
    v_class_id,
    v_payload->'subject'->>'name',
    v_payload->'subject'->>'slug',
    v_payload->'subject'->>'icon',
    (v_payload->'subject'->>'display_order')::INTEGER
  )
  ON CONFLICT (class_id, slug) DO UPDATE
    SET name = EXCLUDED.name,
        icon = EXCLUDED.icon,
        display_order = EXCLUDED.display_order
  RETURNING id INTO v_subject_id;

  IF v_subject_id IS NULL THEN
    SELECT id INTO v_subject_id
    FROM public.subjects
    WHERE class_id = v_class_id
      AND slug = v_payload->'subject'->>'slug';
  END IF;

  FOR v_chapter IN
    SELECT value FROM jsonb_array_elements(v_payload->'chapters')
  LOOP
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
      v_chapter->>'name',
      v_chapter->>'slug',
      v_chapter->>'description',
      v_chapter->>'video_url',
      (v_chapter->>'video_duration_seconds')::INTEGER,
      (v_chapter->>'display_order')::INTEGER,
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
        AND slug = v_chapter->>'slug';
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
      v_chapter->>'name',
      v_chapter->>'summary',
      jsonb_build_object('sections', v_chapter->'sections'),
      1,
      (v_chapter->>'estimated_read_seconds')::INTEGER,
      true
    )
    ON CONFLICT (chapter_id, content_version) DO UPDATE
      SET title = EXCLUDED.title,
          summary = EXCLUDED.summary,
          content_json = EXCLUDED.content_json,
          estimated_read_seconds = EXCLUDED.estimated_read_seconds,
          is_published = EXCLUDED.is_published,
          updated_at = now();

    FOR v_question IN
      SELECT value FROM jsonb_array_elements(v_chapter->'questions')
    LOOP
      INSERT INTO public.questions (
        chapter_id,
        difficulty,
        question_text,
        explanation,
        correct_index,
        xp_value,
        is_active
      )
      SELECT
        v_chapter_id,
        (v_question->>'difficulty')::public.difficulty_level,
        v_question->>'question',
        v_question->>'explanation',
        (v_question->>'correct_index')::INTEGER,
        (v_question->>'xp_value')::INTEGER,
        true
      WHERE NOT EXISTS (
        SELECT 1
        FROM public.questions q
        WHERE q.chapter_id = v_chapter_id
          AND q.question_text = v_question->>'question'
      );

      SELECT id INTO v_question_id
      FROM public.questions
      WHERE chapter_id = v_chapter_id
        AND question_text = v_question->>'question'
      LIMIT 1;

      INSERT INTO public.question_options (question_id, option_index, option_text)
      SELECT
        v_question_id,
        opt.ordinality - 1,
        opt.value
      FROM jsonb_array_elements_text(v_question->'options') WITH ORDINALITY AS opt(value, ordinality)
      ON CONFLICT (question_id, option_index) DO UPDATE
        SET option_text = EXCLUDED.option_text;
    END LOOP;
  END LOOP;
END $$;
