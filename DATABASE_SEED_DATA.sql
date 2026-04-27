-- =============================================================================
-- SEED FULL CLASS 11 CATALOG - 2026-03-25
-- Run this in your Supabase SQL Editor to sync all Class 11 subjects & chapters.
-- =============================================================================

DO $$
DECLARE
  v_class_id UUID;
  v_subject_id UUID;
  v_payload JSONB := '{
    "class": {
      "grade_number": 11,
      "name": "Class 11",
      "slug": "class-11"
    },
    "subjects": [
      {
        "name": "Chemistry",
        "slug": "chemistry",
        "icon": "🧪",
        "display_order": 1,
        "chapters": [
          {"slug": "basic-concepts", "name": "Some Basic Concepts of Chemistry", "desc": "Properties of matter, states of matter, classification, atomic mass, molar mass, and Avogadro''s number", "order": 1},
          {"slug": "structure-of-atom", "name": "Structure of Atom", "desc": "Dalton''s atomic theory, cathode ray experiment, Bohr model, quantum mechanical model, orbitals, and quantum numbers", "order": 2},
          {"slug": "periodic-table", "name": "Classification of Elements and Periodicity", "desc": "Development of periodic table, periodic trends, atomic radius, ionization energy, electron affinity, and electronegativity", "order": 3},
          {"slug": "chemical-bonding", "name": "Chemical Bonding and Molecular Structure", "desc": "Ionic and covalent bonding, VSEPR theory, molecular geometry, and hybridization", "order": 4},
          {"slug": "states-of-matter", "name": "States of Matter", "desc": "Kinetic theory, ideal gas laws, real gases, liquids, and intermolecular forces", "order": 5},
          {"slug": "thermodynamics", "name": "Thermodynamics", "desc": "System and surroundings, first law of thermodynamics, enthalpy, and Hess''s law", "order": 6},
          {"slug": "equilibrium", "name": "Equilibrium", "desc": "Chemical equilibrium, equilibrium constant, Le Chatelier''s principle, and ionic equilibrium", "order": 7},
          {"slug": "redox-reactions", "name": "Redox Reactions", "desc": "Oxidation states, redox reactions, balancing equations, and electrochemistry basics", "order": 8},
          {"slug": "hydrogen", "name": "Hydrogen", "desc": "Properties of hydrogen, position in periodic table, hydrides, water, and hydrogen peroxide", "order": 9},
          {"slug": "s-block", "name": "The s-Block Elements", "desc": "Alkali metals, alkaline earth metals, properties, and chemical reactions", "order": 10},
          {"slug": "p-block", "name": "The p-Block Elements", "desc": "Groups 13-18, boron family, carbon family, nitrogen family, oxygen family, halogens, and noble gases", "order": 11},
          {"slug": "organic-principles", "name": "Organic Chemistry - Some Basic Principles", "desc": "Nomenclature, isomerism, and reaction mechanisms in organic chemistry", "order": 12},
          {"slug": "hydrocarbons", "name": "Hydrocarbons", "desc": "Alkanes, alkenes, alkynes, and aromatic hydrocarbons", "order": 13},
          {"slug": "environmental", "name": "Environmental Chemistry", "desc": "Air pollution, water pollution, ozone depletion, acid rain, and green chemistry", "order": 14}
        ]
      },
      {
        "name": "Physics",
        "slug": "physics",
        "icon": "🧲",
        "display_order": 2,
        "chapters": [
          {"slug": "units-measurements", "name": "Units and Measurements", "desc": "Units of measurements; systems of units; SI units, fundamental and derived units.", "order": 1},
          {"slug": "motion-straight-line", "name": "Motion in a Straight Line", "desc": "Position, path length and displacement, average velocity and average speed.", "order": 2},
          {"slug": "motion-plane", "name": "Motion in a Plane", "desc": "Scalars and vectors, multiplication of vectors by real numbers, addition and subtraction of vectors.", "order": 3},
          {"slug": "laws-of-motion", "name": "Laws of Motion", "desc": "Intuitive concept of force, Inertia, Newton’s first law of motion; momentum and Newton’s second law of motion.", "order": 4},
          {"slug": "work-energy-power", "name": "Work, Energy, and Power", "desc": "Work-energy theorem, potential energy, conservation of mechanical energy, and collisions.", "order": 5},
          {"slug": "rotational-motion", "name": "System of Particles and Rotational Motion", "desc": "Centre of mass, torque, angular momentum, and moment of inertia.", "order": 6},
          {"slug": "gravitation", "name": "Gravitation", "desc": "Universal law of gravitation, gravitational potential energy, and escape speed.", "order": 7},
          {"slug": "solids-properties", "name": "Mechanical Properties of Solids", "desc": "Elastic behavior, stress, strain, Hooke’s law, and Young’s modulus.", "order": 8},
          {"slug": "fluids-properties", "name": "Mechanical Properties of Fluids", "desc": "Pressure, Pascal’s law, Bernoulli’s principle, viscosity, and surface tension.", "order": 9},
          {"slug": "thermal-properties", "name": "Thermal Properties of Matter", "desc": "Temperature, heat, thermal expansion, specific heat capacity, and calorimetry.", "order": 10},
          {"slug": "thermodynamics-physics", "name": "Thermodynamics", "desc": "Thermal equilibrium, laws of thermodynamics, and heat engines.", "order": 11},
          {"slug": "kinetic-theory", "name": "Kinetic Theory", "desc": "Molecular nature of matter, behavior of gases, and law of equipartition of energy.", "order": 12},
          {"slug": "oscillations", "name": "Oscillations", "desc": "Periodic and oscillatory motions, simple harmonic motion, and forced oscillations.", "order": 13},
          {"slug": "waves", "name": "Waves", "desc": "Transverse and longitudinal waves, displacement relation in a progressive wave, and Doppler effect.", "order": 14}
        ]
      },
      {
        "name": "Mathematics",
        "slug": "math",
        "icon": "📐",
        "display_order": 3,
        "chapters": [
          {"slug": "sets", "name": "Sets", "desc": "Sets and their representations, empty set, finite and infinite sets, equal sets, subsets.", "order": 1},
          {"slug": "relations-functions", "name": "Relations and Functions", "desc": "Ordered pairs, Cartesian product of sets, domain, co-domain and range of a relation.", "order": 2},
          {"slug": "trigonometric-functions", "name": "Trigonometric Functions", "desc": "Positive and negative angles, measuring angles in radians and degrees, and trigonometric identities.", "order": 3},
          {"slug": "complex-numbers", "name": "Complex Numbers and Quadratic Equations", "desc": "Need for complex numbers, algebraic properties, Argand plane.", "order": 4},
          {"slug": "linear-inequalities", "name": "Linear Inequalities", "desc": "Linear inequalities, algebraic solutions in one variable.", "order": 5},
          {"slug": "permutations-combinations", "name": "Permutations and Combinations", "desc": "Fundamental principle of counting, factorial n, permutations and combinations.", "order": 6},
          {"slug": "binomial-theorem", "name": "Binomial Theorem", "desc": "Statement and proof of the binomial theorem for positive integral indices.", "order": 7},
          {"slug": "sequences-series", "name": "Sequences and Series", "desc": "Sequence and Series, Arithmetic Progression (A. P.), Geometric Progression (G. P.).", "order": 8},
          {"slug": "straight-lines", "name": "Straight Lines", "desc": "Slope of a line and angle between two lines, various forms of equations of a line.", "order": 9},
          {"slug": "conic-sections", "name": "Conic Sections", "desc": "Sections of a cone: circles, ellipses, parabolas, hyperbolas.", "order": 10},
          {"slug": "intro-3d-geometry", "name": "Introduction to Three-dimensional Geometry", "desc": "Coordinate axes and coordinate planes in three dimensions.", "order": 11},
          {"slug": "limits-derivatives", "name": "Limits and Derivatives", "desc": "Intuitive idea of limit, limits of polynomials and trigonometric functions.", "order": 12},
          {"slug": "statistics-math", "name": "Statistics", "desc": "Measures of Dispersion: Range, Mean deviation, variance and standard deviation.", "order": 13},
          {"slug": "probability-math", "name": "Probability", "desc": "Random experiments, outcomes, sample spaces, events.", "order": 14}
        ]
      },
      {
        "name": "Biology",
        "slug": "biology",
        "icon": "🧬",
        "display_order": 4,
        "chapters": [
          {"slug": "living-world", "name": "The Living World", "desc": "What is living?, biodiversity, need for classification.", "order": 1},
          {"slug": "biological-classification", "name": "Biological Classification", "desc": "Five kingdom classification, Monera, Protista, Fungi, Plantae, Animalia.", "order": 2},
          {"slug": "plant-kingdom", "name": "Plant Kingdom", "desc": "Algae, Bryophytes, Pteridophytes, Gymnosperms, and Angiosperms.", "order": 3},
          {"slug": "animal-kingdom", "name": "Animal Kingdom", "desc": "Basis of classification, non-chordates and chordates.", "order": 4},
          {"slug": "morphology-flowering-plants", "name": "Morphology of Flowering Plants", "desc": "Morphology of root, stem, leaf, inflorescence, flower, fruit and seed.", "order": 5},
          {"slug": "anatomy-flowering-plants", "name": "Anatomy of Flowering Plants", "desc": "The tissues, tissue system, anatomy of plants.", "order": 6},
          {"slug": "structural-organisation-animals", "name": "Structural Organisation in Animals", "desc": "Animal tissues and morphology, anatomy and functions.", "order": 7},
          {"slug": "cell-unit-life", "name": "Cell: The Unit of Life", "desc": "Cell theory, prokaryotic and eukaryotic cells, cell organelles.", "order": 8},
          {"slug": "biomolecules-bio", "name": "Biomolecules", "desc": "Chemical constituents of living cells, proteins, carbohydrates, lipids.", "order": 9},
          {"slug": "cell-cycle-division", "name": "Cell Cycle and Cell Division", "desc": "Cell cycle, mitosis, meiosis and their significance.", "order": 10},
          {"slug": "photosynthesis-higher-plants", "name": "Photosynthesis in Higher Plants", "desc": "Site of photosynthesis, pigments, light reaction.", "order": 11},
          {"slug": "respiration-plants", "name": "Respiration in Plants", "desc": "Glycolysis, fermentation, aerobic respiration.", "order": 12},
          {"slug": "plant-growth-development", "name": "Plant Growth and Development", "desc": "Growth, differentiation, regulators.", "order": 13},
          {"slug": "breathing-exchange-gases", "name": "Breathing and Exchange of Gases", "desc": "Respiratory organs, mechanism of breathing.", "order": 14},
          {"slug": "body-fluids-circulation", "name": "Body Fluids and Circulation", "desc": "Blood, lymph, circulatory pathways, double circulation.", "order": 15},
          {"slug": "excretory-products", "name": "Excretory Products and their Elimination", "desc": "Human excretory system, urine formation.", "order": 16},
          {"slug": "locomotion-movement", "name": "Locomotion and Movement", "desc": "Types of movement, muscle, skeletal system.", "order": 17},
          {"slug": "neural-control", "name": "Neural Control and Coordination", "desc": "Neural system, human neural system, neuron.", "order": 18},
          {"slug": "chemical-coordination", "name": "Chemical Coordination and Integration", "desc": "Endocrine glands and hormones, human endocrine system.", "order": 19}
        ]
      },
      {
        "name": "English",
        "slug": "english",
        "icon": "📚",
        "display_order": 5,
        "chapters": [
          {"slug": "portrait-of-lady", "name": "The Portrait of a Lady", "desc": "Khushwant Singh’s account of his grandmother.", "order": 1},
          {"slug": "photograph-poem", "name": "A Photograph (Poem)", "desc": "Shirley Toulson’s tribute to her mother.", "order": 2},
          {"slug": "afraid-to-die", "name": "We’re Not Afraid to Die...", "desc": "A saga of courage and survival during a perilous sea voyage.", "order": 3},
          {"slug": "discovering-tut", "name": "Discovering Tut: the Saga Continues", "desc": "Unraveling the mystery of the young Pharaoh’s death.", "order": 4},
          {"slug": "laburnum-top", "name": "The Laburnum Top (Poem)", "desc": "Ted Hughes describes the transformative effect of a goldfinch.", "order": 5},
          {"slug": "voice-of-rain", "name": "The Voice of the Rain (Poem)", "desc": "Walt Whitman captures a conversation with the rain.", "order": 6},
          {"slug": "childhood-poem", "name": "Childhood (Poem)", "desc": "Markus Natten ponders the loss of childhood innocence.", "order": 7},
          {"slug": "the-adventure", "name": "The Adventure", "desc": "Jayant Narlikar explores the concept of parallel worlds.", "order": 8},
          {"slug": "silk-road", "name": "Silk Road", "desc": "Nick Middleton’s travelogue to Mount Kailash.", "order": 9},
          {"slug": "father-to-son", "name": "Father to Son (Poem)", "desc": "Elizabeth Jennings explores the generation gap.", "order": 10},
          {"slug": "beautiful-white-horse", "name": "The Summer of the Beautiful White Horse", "desc": "Story of two Armenian boys and a stolen horse.", "order": 11},
          {"slug": "the-address", "name": "The Address", "desc": "Poignant story of a daughter’s return to her pre-war home.", "order": 12},
          {"slug": "mothers-day", "name": "Mother’s Day", "desc": "Play highlighting the status of mothers in families.", "order": 13},
          {"slug": "birth-cronin", "name": "Birth", "desc": "An excerpt from The Citadel about a young doctor.", "order": 14},
          {"slug": "tale-of-melon-city", "name": "The Tale of Melon City", "desc": "Humorous poem about a king and a melon.", "order": 15},
          {"slug": "note-making", "name": "Note Making", "desc": "Skills for extracting and organizing information.", "order": 16},
          {"slug": "letter-writing", "name": "Letter Writing", "desc": "Formal letters, business, and job applications.", "order": 17},
          {"slug": "creative-writing", "name": "Creative Writing", "desc": "Article writing, report writing, and poster making.", "order": 18},
          {"slug": "grammar-basics", "name": "Grammar (Tenses, Clauses, etc.)", "desc": "Tenses, clauses, voice change, and reordering.", "order": 19}
        ]
      },
      {
        "name": "Physical Education",
        "slug": "pe",
        "icon": "🏃",
        "display_order": 6,
        "chapters": [
          {"slug": "training-methods", "name": "Training Methods", "desc": "Various fitness training techniques and methods.", "order": 1}
        ]
      },
      {
        "name": "Computer Programming",
        "slug": "computer-programming",
        "icon": "💻",
        "display_order": 7,
        "chapters": [
          {"slug": "variables-datatypes", "name": "Variables & Data Types", "desc": "Introduction to Python variables and data types.", "order": 1}
        ]
      }
    ]
  }';

  v_subject JSONB;
  v_chapter JSONB;
BEGIN
  -- 1. Ensure Class exists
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

  -- 2. Process each subject
  FOR v_subject IN SELECT * FROM jsonb_array_elements(v_payload->'subjects')
  LOOP
    INSERT INTO public.subjects (class_id, name, slug, icon, display_order)
    VALUES (
      v_class_id,
      v_subject->>'name',
      v_subject->>'slug',
      v_subject->>'icon',
      (v_subject->>'display_order')::INTEGER
    )
    ON CONFLICT (class_id, slug) DO UPDATE
      SET name = EXCLUDED.name,
          icon = EXCLUDED.icon,
          display_order = EXCLUDED.display_order
    RETURNING id INTO v_subject_id;

    IF v_subject_id IS NULL THEN
      SELECT id INTO v_subject_id FROM public.subjects WHERE class_id = v_class_id AND slug = v_subject->>'slug';
    END IF;

    -- 3. Process each chapter in the subject
    FOR v_chapter IN SELECT * FROM jsonb_array_elements(v_subject->'chapters')
    LOOP
      INSERT INTO public.chapters (subject_id, name, slug, description, display_order, is_active)
      VALUES (
        v_subject_id,
        v_chapter->>'name',
        v_chapter->>'slug',
        v_chapter->>'desc',
        (v_chapter->>'order')::INTEGER,
        true
      )
      ON CONFLICT (subject_id, slug) DO UPDATE
        SET name = EXCLUDED.name,
            description = EXCLUDED.description,
            display_order = EXCLUDED.display_order,
            is_active = true;
    END LOOP;
  END LOOP;

  -- 4. Ensure schema is updated
  EXECUTE 'ALTER TABLE public.user_chapter_progress ADD COLUMN IF NOT EXISTS is_completed BOOLEAN DEFAULT false';
  EXECUTE 'CREATE INDEX IF NOT EXISTS idx_user_chapter_progress_is_completed ON public.user_chapter_progress(is_completed) WHERE is_completed = true';
END $$;
