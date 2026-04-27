SELECT 
    s.name AS subject_name, 
    COUNT(c.id) AS chapter_count
FROM public.subjects s
LEFT JOIN public.chapters c ON s.id = c.subject_id
WHERE s.slug = 'chemistry'
GROUP BY s.name;
