DO $$
DECLARE
  chem_id UUID;
BEGIN
  -- Assumes subject slug for chemistry is 'chemistry'
  SELECT id INTO chem_id FROM public.subjects WHERE slug = 'chemistry';

  -- 1. Remove all existing chapters for Chemistry
  DELETE FROM public.chapters WHERE subject_id = chem_id;

  -- 2. Insert the 14 NCERT chapters for Class 11 Chemistry
  INSERT INTO public.chapters (subject_id, name, slug, display_order)
  VALUES 
    (chem_id, 'Some Basic Concepts of Chemistry', 'some-basic-concepts', 1),
    (chem_id, 'Structure of Atom', 'structure-atom', 2),
    (chem_id, 'Classification of Elements and Periodicity in Properties', 'periodic-classification', 3),
    (chem_id, 'Chemical Bonding and Molecular Structure', 'chemical-bonding', 4),
    (chem_id, 'States of Matter', 'states-of-matter', 5),
    (chem_id, 'Thermodynamics', 'thermodynamics-chem', 6),
    (chem_id, 'Equilibrium', 'equilibrium', 7),
    (chem_id, 'Redox Reactions', 'redox-reactions', 8),
    (chem_id, 'Organic Chemistry: Some Basic Principles and Techniques', 'organic-basics', 9),
    (chem_id, 'Hydrocarbons', 'hydrocarbons', 10),
    (chem_id, 'Environmental Chemistry', 'environmental-chemistry', 11),
    (chem_id, 'Atomic Structure', 'atomic-structure-extra', 12),
    (chem_id, 'Chemical Equilibrium', 'chemical-equilibrium-extra', 13),
    (chem_id, 'General Principles of Organic Chemistry', 'general-organic-extra', 14);
END $$;
