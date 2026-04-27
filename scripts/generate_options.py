# This script helps generate the quiz_options CSV.
# Since we need a mapping of question_text to the question_id (which is a new UUID),
# the easiest way is to import the questions first, then use SQL to join them.

# Alternatively, I can provide an SQL script that inserts options based on the question_text
# which is much safer than trying to map UUIDs manually in CSV.

cat <<'SQL' > scripts/insert_options.sql
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, 'Gram' FROM public.questions WHERE question_text = 'Which of the following is the SI unit for amount of substance?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, 'Mole' FROM public.questions WHERE question_text = 'Which of the following is the SI unit for amount of substance?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, 'Kilogram' FROM public.questions WHERE question_text = 'Which of the following is the SI unit for amount of substance?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, 'Liter' FROM public.questions WHERE question_text = 'Which of the following is the SI unit for amount of substance?';
SQL
