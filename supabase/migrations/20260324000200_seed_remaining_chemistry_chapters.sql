-- =============================================================================
-- SEED REMAINING CHEMISTRY CHAPTERS - 2026-03-24
-- Purpose:
--   Seed all missing Class 11 Chemistry chapters from local seed.ts
--   to ensure they exist in the database and are clickable.
-- =============================================================================

DO $$
DECLARE
  v_class_id UUID;
  v_subject_id UUID;
BEGIN
  -- 1. Ensure Class 11 exists
  INSERT INTO public.classes (grade_number, name, slug)
  VALUES (11, 'Class 11', 'class-11')
  ON CONFLICT (slug) DO UPDATE SET name = EXCLUDED.name
  RETURNING id INTO v_class_id;

  IF v_class_id IS NULL THEN
    SELECT id INTO v_class_id FROM public.classes WHERE slug = 'class-11';
  END IF;

  -- 2. Ensure Chemistry exists
  INSERT INTO public.subjects (class_id, name, slug, icon, display_order)
  VALUES (v_class_id, 'Chemistry', 'chemistry', '🧪', 1)
  ON CONFLICT (class_id, slug) DO UPDATE SET icon = EXCLUDED.icon
  RETURNING id INTO v_subject_id;

  IF v_subject_id IS NULL THEN
    SELECT id INTO v_subject_id FROM public.subjects WHERE class_id = v_class_id AND slug = 'chemistry';
  END IF;

  -- 3. Seed all chapters
  -- Chapter 1
  INSERT INTO public.chapters (subject_id, name, slug, description, display_order, is_active)
  VALUES (v_subject_id, 'Some Basic Concepts of Chemistry', 'basic-concepts', 'Properties of matter, states of matter, classification, atomic mass, molar mass, and Avogadro''s number', 1, true)
  ON CONFLICT (subject_id, slug) DO UPDATE SET is_active = true;

  -- Chapter 2
  INSERT INTO public.chapters (subject_id, name, slug, description, display_order, is_active)
  VALUES (v_subject_id, 'Structure of Atom', 'structure-of-atom', 'Dalton''s atomic theory, cathode ray experiment, Bohr model, quantum mechanical model, orbitals, and quantum numbers', 2, true)
  ON CONFLICT (subject_id, slug) DO UPDATE SET is_active = true;

  -- Chapter 3 (already exists, but for completeness)
  INSERT INTO public.chapters (subject_id, name, slug, description, display_order, is_active)
  VALUES (v_subject_id, 'Classification of Elements and Periodicity', 'periodic-table', 'Development of periodic table, periodic trends, atomic radius, ionization energy, electron affinity, and electronegativity', 3, true)
  ON CONFLICT (subject_id, slug) DO UPDATE SET display_order = 3, is_active = true;

  -- Chapter 4 (already exists, but for completeness)
  INSERT INTO public.chapters (subject_id, name, slug, description, display_order, is_active)
  VALUES (v_subject_id, 'Chemical Bonding and Molecular Structure', 'chemical-bonding', 'Ionic and covalent bonding, VSEPR theory, molecular geometry, and hybridization', 4, true)
  ON CONFLICT (subject_id, slug) DO UPDATE SET display_order = 4, is_active = true;

  -- Chapter 5
  INSERT INTO public.chapters (subject_id, name, slug, description, display_order, is_active)
  VALUES (v_subject_id, 'States of Matter', 'states-of-matter', 'Kinetic theory, ideal gas laws, real gases, liquids, and intermolecular forces', 5, true)
  ON CONFLICT (subject_id, slug) DO UPDATE SET is_active = true;

  -- Chapter 6
  INSERT INTO public.chapters (subject_id, name, slug, description, display_order, is_active)
  VALUES (v_subject_id, 'Thermodynamics', 'thermodynamics', 'System and surroundings, first law of thermodynamics, enthalpy, and Hess''s law', 6, true)
  ON CONFLICT (subject_id, slug) DO UPDATE SET is_active = true;

  -- Chapter 7
  INSERT INTO public.chapters (subject_id, name, slug, description, display_order, is_active)
  VALUES (v_subject_id, 'Equilibrium', 'equilibrium', 'Chemical equilibrium, equilibrium constant, Le Chatelier''s principle, and ionic equilibrium', 7, true)
  ON CONFLICT (subject_id, slug) DO UPDATE SET is_active = true;

  -- Chapter 8
  INSERT INTO public.chapters (subject_id, name, slug, description, display_order, is_active)
  VALUES (v_subject_id, 'Redox Reactions', 'redox-reactions', 'Oxidation states, redox reactions, balancing equations, and electrochemistry basics', 8, true)
  ON CONFLICT (subject_id, slug) DO UPDATE SET is_active = true;

  -- Chapter 9
  INSERT INTO public.chapters (subject_id, name, slug, description, display_order, is_active)
  VALUES (v_subject_id, 'Hydrogen', 'hydrogen', 'Properties of hydrogen, position in periodic table, hydrides, water, and hydrogen peroxide', 9, true)
  ON CONFLICT (subject_id, slug) DO UPDATE SET is_active = true;

  -- Chapter 10
  INSERT INTO public.chapters (subject_id, name, slug, description, display_order, is_active)
  VALUES (v_subject_id, 'The s-Block Elements', 's-block', 'Alkali metals, alkaline earth metals, properties, and chemical reactions', 10, true)
  ON CONFLICT (subject_id, slug) DO UPDATE SET is_active = true;

  -- Chapter 11
  INSERT INTO public.chapters (subject_id, name, slug, description, display_order, is_active)
  VALUES (v_subject_id, 'The p-Block Elements', 'p-block', 'Groups 13-18, boron family, carbon family, nitrogen family, oxygen family, halogens, and noble gases', 11, true)
  ON CONFLICT (subject_id, slug) DO UPDATE SET is_active = true;

  -- Chapter 12
  INSERT INTO public.chapters (subject_id, name, slug, description, display_order, is_active)
  VALUES (v_subject_id, 'Organic Chemistry - Some Basic Principles', 'organic-principles', 'Nomenclature, isomerism, and reaction mechanisms in organic chemistry', 12, true)
  ON CONFLICT (subject_id, slug) DO UPDATE SET is_active = true;

  -- Chapter 13
  INSERT INTO public.chapters (subject_id, name, slug, description, display_order, is_active)
  VALUES (v_subject_id, 'Hydrocarbons', 'hydrocarbons', 'Alkanes, alkenes, alkynes, and aromatic hydrocarbons', 13, true)
  ON CONFLICT (subject_id, slug) DO UPDATE SET is_active = true;

  -- Chapter 14
  INSERT INTO public.chapters (subject_id, name, slug, description, display_order, is_active)
  VALUES (v_subject_id, 'Environmental Chemistry', 'environmental', 'Air pollution, water pollution, ozone depletion, acid rain, and green chemistry', 14, true)
  ON CONFLICT (subject_id, slug) DO UPDATE SET is_active = true;

END $$;
