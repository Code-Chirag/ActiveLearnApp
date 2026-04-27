-- 1. Identify Physics Subject ID
DO $$
DECLARE
  physics_id UUID;
BEGIN
  SELECT id INTO physics_id FROM public.subjects WHERE slug = 'physics';

  -- 2. Clean existing chapters to ensure NCERT compliance (optional, depends on your migration strategy)
  -- Or just upsert based on slugs. Let's assume we want to ensure these 15 exist.
  
  -- Example upsert pattern (requires checking if slugs exist)
  -- This is a conceptual example for the SQL editor:
  INSERT INTO public.chapters (subject_id, name, slug, display_order)
  VALUES 
    (physics_id, 'Physical World', 'physical-world', 1),
    (physics_id, 'Units and Measurements', 'units-measurements', 2),
    (physics_id, 'Motion in a Straight Line', 'motion-straight-line', 3),
    (physics_id, 'Motion in a Plane', 'motion-plane', 4),
    (physics_id, 'Laws of Motion', 'laws-of-motion', 5),
    (physics_id, 'Work, Energy, and Power', 'work-energy-power', 6),
    (physics_id, 'System of Particles and Rotational Motion', 'system-particles', 7),
    (physics_id, 'Gravitation', 'gravitation', 8),
    (physics_id, 'Mechanical Properties of Solids', 'solids', 9),
    (physics_id, 'Mechanical Properties of Fluids', 'fluids', 10),
    (physics_id, 'Thermal Properties of Matter', 'thermal-properties', 11),
    (physics_id, 'Thermodynamics', 'thermodynamics', 12),
    (physics_id, 'Kinetic Theory', 'kinetic-theory', 13),
    (physics_id, 'Oscillations', 'oscillations', 14),
    (physics_id, 'Waves', 'waves', 15)
  ON CONFLICT (subject_id, slug) 
  DO UPDATE SET name = EXCLUDED.name, display_order = EXCLUDED.display_order;
END $$;
