SELECT name, slug 
FROM public.chapters 
WHERE subject_id = (SELECT id FROM public.subjects WHERE slug = 'chemistry')
ORDER BY display_order;
