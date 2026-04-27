-- Options for Chapter 1 Chemistry Quiz
-- Q1: Which of the following is the SI unit for amount of substance?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, 'Gram' FROM public.questions WHERE question_text = 'Which of the following is the SI unit for amount of substance?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, 'Mole' FROM public.questions WHERE question_text = 'Which of the following is the SI unit for amount of substance?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, 'Kilogram' FROM public.questions WHERE question_text = 'Which of the following is the SI unit for amount of substance?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, 'Liter' FROM public.questions WHERE question_text = 'Which of the following is the SI unit for amount of substance?';

-- Q2: What is the mass of one mole of Carbon-12 atoms?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, '6 g' FROM public.questions WHERE question_text = 'What is the mass of one mole of Carbon-12 atoms?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, '12 g' FROM public.questions WHERE question_text = 'What is the mass of one mole of Carbon-12 atoms?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, '24 g' FROM public.questions WHERE question_text = 'What is the mass of one mole of Carbon-12 atoms?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, '1 g' FROM public.questions WHERE question_text = 'What is the mass of one mole of Carbon-12 atoms?';

-- Q3: How many atoms are in 1 mole of an element?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, '6.022 x 10^23' FROM public.questions WHERE question_text = 'How many atoms are in 1 mole of an element?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, '10^23' FROM public.questions WHERE question_text = 'How many atoms are in 1 mole of an element?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, '3.011 x 10^23' FROM public.questions WHERE question_text = 'How many atoms are in 1 mole of an element?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, '1 mole' FROM public.questions WHERE question_text = 'How many atoms are in 1 mole of an element?';

-- Q4: What is the molar mass of H2O?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, '16 g/mol' FROM public.questions WHERE question_text = 'What is the molar mass of H2O?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, '18 g/mol' FROM public.questions WHERE question_text = 'What is the molar mass of H2O?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, '20 g/mol' FROM public.questions WHERE question_text = 'What is the molar mass of H2O?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, '2 g/mol' FROM public.questions WHERE question_text = 'What is the molar mass of H2O?';

-- Q5: What is the empirical formula of glucose (C6H12O6)?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, 'C6H12O6' FROM public.questions WHERE question_text = 'What is the empirical formula of glucose (C6H12O6)?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, 'CH2O' FROM public.questions WHERE question_text = 'What is the empirical formula of glucose (C6H12O6)?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, 'CHO' FROM public.questions WHERE question_text = 'What is the empirical formula of glucose (C6H12O6)?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, 'C2H4O2' FROM public.questions WHERE question_text = 'What is the empirical formula of glucose (C6H12O6)?';
