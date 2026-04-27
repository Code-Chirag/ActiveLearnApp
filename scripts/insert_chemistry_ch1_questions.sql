-- Insert Questions
INSERT INTO public.quiz_questions (id, chapter_id, question_text, difficulty, explanation)
VALUES 
(gen_random_uuid(), '4745d606-3378-449f-b631-939406c7dcef', 'Which of the following is the SI unit of amount of substance?', 'easy', 'The mole is the SI unit for the amount of substance.');

-- Note: To insert options, we need the question ID generated above.
-- It is highly recommended to use the Supabase UI "Import Data" from CSV feature for bulk questions.
