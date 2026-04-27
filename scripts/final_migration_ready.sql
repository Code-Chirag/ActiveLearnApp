-- Explicitly clear options first, then questions
DELETE FROM question_options;
DELETE FROM questions;

INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Hydrogen?', 'easy', 0, 'Hydrogen has atomic number 1.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '1' FROM questions 
                             WHERE question_text = 'What is the atomic number of Hydrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '4' FROM questions 
                             WHERE question_text = 'What is the atomic number of Hydrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '2' FROM questions 
                             WHERE question_text = 'What is the atomic number of Hydrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '3' FROM questions 
                             WHERE question_text = 'What is the atomic number of Hydrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Hydrogen?', 'easy', 1, 'Hydrogen is represented by H.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Hydrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'H' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Hydrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'He' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Hydrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Hydrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Helium?', 'easy', 2, 'Helium has atomic number 2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '4' FROM questions 
                             WHERE question_text = 'What is the atomic number of Helium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '5' FROM questions 
                             WHERE question_text = 'What is the atomic number of Helium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '2' FROM questions 
                             WHERE question_text = 'What is the atomic number of Helium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '3' FROM questions 
                             WHERE question_text = 'What is the atomic number of Helium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Helium?', 'easy', 3, 'Helium is represented by He.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Helium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Helium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Helium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'He' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Helium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Lithium?', 'easy', 0, 'Lithium has atomic number 3.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '3' FROM questions 
                             WHERE question_text = 'What is the atomic number of Lithium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '5' FROM questions 
                             WHERE question_text = 'What is the atomic number of Lithium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '6' FROM questions 
                             WHERE question_text = 'What is the atomic number of Lithium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '4' FROM questions 
                             WHERE question_text = 'What is the atomic number of Lithium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Lithium?', 'easy', 1, 'Lithium is represented by Li.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'C' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Lithium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Lithium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Lithium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Lithium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Beryllium?', 'easy', 2, 'Beryllium has atomic number 4.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '5' FROM questions 
                             WHERE question_text = 'What is the atomic number of Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '6' FROM questions 
                             WHERE question_text = 'What is the atomic number of Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '4' FROM questions 
                             WHERE question_text = 'What is the atomic number of Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '7' FROM questions 
                             WHERE question_text = 'What is the atomic number of Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Beryllium?', 'easy', 3, 'Beryllium is represented by Be.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'N' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'C' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Boron?', 'easy', 0, 'Boron has atomic number 5.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '5' FROM questions 
                             WHERE question_text = 'What is the atomic number of Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '7' FROM questions 
                             WHERE question_text = 'What is the atomic number of Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '6' FROM questions 
                             WHERE question_text = 'What is the atomic number of Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '8' FROM questions 
                             WHERE question_text = 'What is the atomic number of Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Boron?', 'easy', 1, 'Boron is represented by B.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'N' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'C' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'O' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Carbon?', 'easy', 2, 'Carbon has atomic number 6.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '9' FROM questions 
                             WHERE question_text = 'What is the atomic number of Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '8' FROM questions 
                             WHERE question_text = 'What is the atomic number of Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '6' FROM questions 
                             WHERE question_text = 'What is the atomic number of Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '7' FROM questions 
                             WHERE question_text = 'What is the atomic number of Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Carbon?', 'easy', 3, 'Carbon is represented by C.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'H' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'He' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'C' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Nitrogen?', 'easy', 0, 'Nitrogen has atomic number 7.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '7' FROM questions 
                             WHERE question_text = 'What is the atomic number of Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '10' FROM questions 
                             WHERE question_text = 'What is the atomic number of Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '9' FROM questions 
                             WHERE question_text = 'What is the atomic number of Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '8' FROM questions 
                             WHERE question_text = 'What is the atomic number of Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Nitrogen?', 'easy', 1, 'Nitrogen is represented by N.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'N' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'He' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Oxygen?', 'easy', 2, 'Oxygen has atomic number 8.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '9' FROM questions 
                             WHERE question_text = 'What is the atomic number of Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '11' FROM questions 
                             WHERE question_text = 'What is the atomic number of Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '8' FROM questions 
                             WHERE question_text = 'What is the atomic number of Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '10' FROM questions 
                             WHERE question_text = 'What is the atomic number of Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Oxygen?', 'easy', 3, 'Oxygen is represented by O.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'O' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Sodium?', 'easy', 0, 'Sodium has atomic number 11.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '11' FROM questions 
                             WHERE question_text = 'What is the atomic number of Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '14' FROM questions 
                             WHERE question_text = 'What is the atomic number of Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '12' FROM questions 
                             WHERE question_text = 'What is the atomic number of Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '13' FROM questions 
                             WHERE question_text = 'What is the atomic number of Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Sodium?', 'easy', 1, 'Sodium is represented by Na.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Na' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'C' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Magnesium?', 'easy', 2, 'Magnesium has atomic number 12.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '13' FROM questions 
                             WHERE question_text = 'What is the atomic number of Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '15' FROM questions 
                             WHERE question_text = 'What is the atomic number of Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '12' FROM questions 
                             WHERE question_text = 'What is the atomic number of Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '14' FROM questions 
                             WHERE question_text = 'What is the atomic number of Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Magnesium?', 'easy', 3, 'Magnesium is represented by Mg.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'N' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'C' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Mg' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Aluminium?', 'easy', 0, 'Aluminium has atomic number 13.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '13' FROM questions 
                             WHERE question_text = 'What is the atomic number of Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '15' FROM questions 
                             WHERE question_text = 'What is the atomic number of Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '16' FROM questions 
                             WHERE question_text = 'What is the atomic number of Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '14' FROM questions 
                             WHERE question_text = 'What is the atomic number of Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Aluminium?', 'easy', 1, 'Aluminium is represented by Al.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'H' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Al' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'He' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Silicon?', 'easy', 2, 'Silicon has atomic number 14.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '15' FROM questions 
                             WHERE question_text = 'What is the atomic number of Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '17' FROM questions 
                             WHERE question_text = 'What is the atomic number of Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '14' FROM questions 
                             WHERE question_text = 'What is the atomic number of Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '16' FROM questions 
                             WHERE question_text = 'What is the atomic number of Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Silicon?', 'easy', 3, 'Silicon is represented by Si.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'He' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Si' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Phosphorus?', 'easy', 0, 'Phosphorus has atomic number 15.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '15' FROM questions 
                             WHERE question_text = 'What is the atomic number of Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '18' FROM questions 
                             WHERE question_text = 'What is the atomic number of Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '16' FROM questions 
                             WHERE question_text = 'What is the atomic number of Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '17' FROM questions 
                             WHERE question_text = 'What is the atomic number of Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Phosphorus?', 'easy', 1, 'Phosphorus is represented by P.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'P' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Sulfur?', 'easy', 2, 'Sulfur has atomic number 16.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '18' FROM questions 
                             WHERE question_text = 'What is the atomic number of Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '19' FROM questions 
                             WHERE question_text = 'What is the atomic number of Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '16' FROM questions 
                             WHERE question_text = 'What is the atomic number of Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '17' FROM questions 
                             WHERE question_text = 'What is the atomic number of Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Sulfur?', 'easy', 3, 'Sulfur is represented by S.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'C' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'S' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Chlorine?', 'easy', 0, 'Chlorine has atomic number 17.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '17' FROM questions 
                             WHERE question_text = 'What is the atomic number of Chlorine?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '18' FROM questions 
                             WHERE question_text = 'What is the atomic number of Chlorine?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '20' FROM questions 
                             WHERE question_text = 'What is the atomic number of Chlorine?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '19' FROM questions 
                             WHERE question_text = 'What is the atomic number of Chlorine?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Chlorine?', 'easy', 1, 'Chlorine is represented by Cl.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'C' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Chlorine?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Cl' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Chlorine?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'N' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Chlorine?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Chlorine?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Potassium?', 'easy', 2, 'Potassium has atomic number 19.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '21' FROM questions 
                             WHERE question_text = 'What is the atomic number of Potassium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '20' FROM questions 
                             WHERE question_text = 'What is the atomic number of Potassium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '19' FROM questions 
                             WHERE question_text = 'What is the atomic number of Potassium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '22' FROM questions 
                             WHERE question_text = 'What is the atomic number of Potassium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Potassium?', 'easy', 3, 'Potassium is represented by K.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Potassium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'H' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Potassium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'He' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Potassium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'K' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Potassium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Calcium?', 'easy', 0, 'Calcium has atomic number 20.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '20' FROM questions 
                             WHERE question_text = 'What is the atomic number of Calcium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '22' FROM questions 
                             WHERE question_text = 'What is the atomic number of Calcium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '21' FROM questions 
                             WHERE question_text = 'What is the atomic number of Calcium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '23' FROM questions 
                             WHERE question_text = 'What is the atomic number of Calcium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Calcium?', 'easy', 1, 'Calcium is represented by Ca.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Calcium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Ca' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Calcium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Calcium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'He' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Calcium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Hydrogen belong to?', 'medium', 2, 'Hydrogen is placed in Group 1.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Hydrogen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Hydrogen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 1' FROM questions 
                             WHERE question_text = 'Which group does Hydrogen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Hydrogen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Helium belong to?', 'medium', 3, 'Helium is placed in Group 18.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Helium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Helium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Helium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 18' FROM questions 
                             WHERE question_text = 'Which group does Helium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Lithium belong to?', 'medium', 0, 'Lithium is placed in Group 1.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 1' FROM questions 
                             WHERE question_text = 'Which group does Lithium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Lithium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Lithium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Lithium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Beryllium belong to?', 'medium', 1, 'Beryllium is placed in Group 2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Beryllium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 2' FROM questions 
                             WHERE question_text = 'Which group does Beryllium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Beryllium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Beryllium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Boron belong to?', 'medium', 2, 'Boron is placed in Group 13.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Boron belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Boron belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 13' FROM questions 
                             WHERE question_text = 'Which group does Boron belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Boron belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Carbon belong to?', 'medium', 3, 'Carbon is placed in Group 14.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Carbon belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Carbon belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Carbon belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 14' FROM questions 
                             WHERE question_text = 'Which group does Carbon belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Nitrogen belong to?', 'medium', 0, 'Nitrogen is placed in Group 15.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Nitrogen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Nitrogen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Nitrogen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 14' FROM questions 
                             WHERE question_text = 'Which group does Nitrogen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Oxygen belong to?', 'medium', 1, 'Oxygen is placed in Group 16.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Oxygen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Oxygen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Oxygen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 14' FROM questions 
                             WHERE question_text = 'Which group does Oxygen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Sodium belong to?', 'medium', 2, 'Sodium is placed in Group 1.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Sodium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Sodium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 1' FROM questions 
                             WHERE question_text = 'Which group does Sodium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Sodium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Magnesium belong to?', 'medium', 3, 'Magnesium is placed in Group 2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Magnesium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Magnesium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Magnesium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 2' FROM questions 
                             WHERE question_text = 'Which group does Magnesium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Aluminium belong to?', 'medium', 0, 'Aluminium is placed in Group 13.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 13' FROM questions 
                             WHERE question_text = 'Which group does Aluminium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Aluminium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Aluminium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Aluminium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Beryllium?', 'medium', 1, 'Beryllium is found in Period 2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Boron?', 'medium', 2, 'Boron is found in Period 2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Carbon?', 'medium', 3, 'Carbon is found in Period 2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Nitrogen?', 'medium', 0, 'Nitrogen is found in Period 2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Oxygen?', 'medium', 1, 'Oxygen is found in Period 2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Sodium?', 'medium', 2, 'Sodium is found in Period 3.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Magnesium?', 'medium', 3, 'Magnesium is found in Period 3.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Aluminium?', 'medium', 0, 'Aluminium is found in Period 3.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Silicon?', 'medium', 1, 'Silicon is found in Period 3.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Phosphorus?', 'medium', 2, 'Phosphorus is found in Period 3.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Sulfur?', 'medium', 3, 'Sulfur is found in Period 3.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Nitrogen best classified?', 'medium', 0, 'Nitrogen is a non-metal.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'non-metal' FROM questions 
                             WHERE question_text = 'How is Nitrogen best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'halogen' FROM questions 
                             WHERE question_text = 'How is Nitrogen best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Nitrogen best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'metal' FROM questions 
                             WHERE question_text = 'How is Nitrogen best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Oxygen best classified?', 'medium', 1, 'Oxygen is a non-metal.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Oxygen best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'non-metal' FROM questions 
                             WHERE question_text = 'How is Oxygen best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'halogen' FROM questions 
                             WHERE question_text = 'How is Oxygen best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'metal' FROM questions 
                             WHERE question_text = 'How is Oxygen best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Sodium best classified?', 'medium', 2, 'Sodium is a alkali metal.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Sodium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'metal' FROM questions 
                             WHERE question_text = 'How is Sodium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'alkali metal' FROM questions 
                             WHERE question_text = 'How is Sodium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'halogen' FROM questions 
                             WHERE question_text = 'How is Sodium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Magnesium best classified?', 'medium', 3, 'Magnesium is a alkaline earth metal.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'metal' FROM questions 
                             WHERE question_text = 'How is Magnesium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'halogen' FROM questions 
                             WHERE question_text = 'How is Magnesium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Magnesium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'alkaline earth metal' FROM questions 
                             WHERE question_text = 'How is Magnesium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Aluminium best classified?', 'medium', 0, 'Aluminium is a metal.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'metal' FROM questions 
                             WHERE question_text = 'How is Aluminium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Aluminium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'halogen' FROM questions 
                             WHERE question_text = 'How is Aluminium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'alkaline earth metal' FROM questions 
                             WHERE question_text = 'How is Aluminium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Silicon best classified?', 'medium', 1, 'Silicon is a metalloid.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'alkaline earth metal' FROM questions 
                             WHERE question_text = 'How is Silicon best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Silicon best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'halogen' FROM questions 
                             WHERE question_text = 'How is Silicon best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'metal' FROM questions 
                             WHERE question_text = 'How is Silicon best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Phosphorus best classified?', 'medium', 2, 'Phosphorus is a non-metal.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Phosphorus best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'metal' FROM questions 
                             WHERE question_text = 'How is Phosphorus best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'non-metal' FROM questions 
                             WHERE question_text = 'How is Phosphorus best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'halogen' FROM questions 
                             WHERE question_text = 'How is Phosphorus best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Sulfur best classified?', 'medium', 3, 'Sulfur is a non-metal.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Sulfur best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'metal' FROM questions 
                             WHERE question_text = 'How is Sulfur best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'halogen' FROM questions 
                             WHERE question_text = 'How is Sulfur best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'non-metal' FROM questions 
                             WHERE question_text = 'How is Sulfur best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Chlorine best classified?', 'medium', 0, 'Chlorine is a halogen.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'halogen' FROM questions 
                             WHERE question_text = 'How is Chlorine best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Chlorine best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'metal' FROM questions 
                             WHERE question_text = 'How is Chlorine best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'alkaline earth metal' FROM questions 
                             WHERE question_text = 'How is Chlorine best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Potassium best classified?', 'medium', 1, 'Potassium is a alkali metal.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'metal' FROM questions 
                             WHERE question_text = 'How is Potassium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'alkali metal' FROM questions 
                             WHERE question_text = 'How is Potassium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'halogen' FROM questions 
                             WHERE question_text = 'How is Potassium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Potassium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Calcium best classified?', 'medium', 2, 'Calcium is a alkaline earth metal.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'metal' FROM questions 
                             WHERE question_text = 'How is Calcium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'halogen' FROM questions 
                             WHERE question_text = 'How is Calcium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'alkaline earth metal' FROM questions 
                             WHERE question_text = 'How is Calcium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Calcium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why is Aluminium lower than Magnesium in first ionization energy?', 'hard', 3, 'Aluminium loses a higher-energy 3p electron.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'It is in Group 18' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'It has no valence electrons.' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'It is a noble gas.' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Its 3p electron is easier to remove.' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why is Aluminium lower than Magnesium in first ionization energy?', 'hard', 0, 'Aluminium loses a higher-energy 3p electron.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Its 3p electron is easier to remove.' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'It has no valence electrons.' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'It is a noble gas.' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'It is in Group 18' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why is Aluminium lower than Magnesium in first ionization energy?', 'hard', 1, 'Aluminium loses a higher-energy 3p electron.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'It has no valence electrons.' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Its 3p electron is easier to remove.' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'It is a noble gas.' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'It is in Group 18' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why is oxygen lower than nitrogen in first ionization energy?', 'hard', 2, 'Oxygen has one paired p electron, making removal easier.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Nitrogen is metallic.' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Nitrogen is larger' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Paired-electron repulsion exists in oxygen.' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Oxygen has no p electrons.' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why is oxygen lower than nitrogen in first ionization energy?', 'hard', 3, 'Oxygen has one paired p electron, making removal easier.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Oxygen has no p electrons.' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Nitrogen is metallic.' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Nitrogen is larger' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Paired-electron repulsion exists in oxygen.' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why is oxygen lower than nitrogen in first ionization energy?', 'hard', 0, 'Oxygen has one paired p electron, making removal easier.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Paired-electron repulsion exists in oxygen.' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Nitrogen is metallic.' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Nitrogen is larger' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Oxygen has no p electrons.' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which pair shows diagonal relationship?', 'hard', 1, 'Lithium and Magnesium share a classic diagonal relationship.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Sodium and Potassium' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Lithium and Magnesium' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Chlorine and Bromine' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Beryllium and Boron' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which pair shows diagonal relationship?', 'hard', 2, 'Lithium and Magnesium share a classic diagonal relationship.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Sodium and Potassium' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Chlorine and Bromine' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Lithium and Magnesium' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Beryllium and Boron' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which pair shows diagonal relationship?', 'hard', 3, 'Lithium and Magnesium share a classic diagonal relationship.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Beryllium and Boron' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Sodium and Potassium' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Chlorine and Bromine' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Lithium and Magnesium' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which pair has similar radii due to lanthanide contraction?', 'hard', 0, 'Lanthanide contraction makes Hf close in size to Zr.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Zirconium and Hafnium' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Scandium and Yttrium' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Titanium and Vanadium' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Iron and Cobalt' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which pair has similar radii due to lanthanide contraction?', 'hard', 1, 'Lanthanide contraction makes Hf close in size to Zr.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Scandium and Yttrium' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Zirconium and Hafnium' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Iron and Cobalt' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Titanium and Vanadium' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which pair has similar radii due to lanthanide contraction?', 'hard', 2, 'Lanthanide contraction makes Hf close in size to Zr.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Titanium and Vanadium' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Scandium and Yttrium' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Zirconium and Hafnium' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Iron and Cobalt' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why are noble gases unreactive?', 'hard', 3, 'A filled valence shell makes noble gases stable.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'They have weak nuclei' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'They lack electrons.' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'They are all metals.' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'They have filled valence shells.' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why are noble gases unreactive?', 'hard', 0, 'A filled valence shell makes noble gases stable.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'They have filled valence shells.' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'They are all metals.' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'They lack electrons.' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'They have weak nuclei' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why are noble gases unreactive?', 'hard', 1, 'A filled valence shell makes noble gases stable.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'They are all metals.' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'They have filled valence shells.' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'They have weak nuclei' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'They lack electrons.' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which has the greatest effective nuclear charge on valence electrons?', 'hard', 2, 'Across Period 3, effective nuclear charge increases.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Magnesium' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Sodium' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Chlorine' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Aluminium' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which has the greatest effective nuclear charge on valence electrons?', 'hard', 3, 'Across Period 3, effective nuclear charge increases.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Aluminium' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Sodium' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Magnesium' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Chlorine' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which has the greatest effective nuclear charge on valence electrons?', 'hard', 0, 'Across Period 3, effective nuclear charge increases.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Chlorine' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Sodium' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Aluminium' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Magnesium' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which element has the strongest shielding here?', 'hard', 1, 'Potassium has the most inner shells causing shielding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Beryllium' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Potassium' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Lithium' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Boron' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which element has the strongest shielding here?', 'hard', 2, 'Potassium has the most inner shells causing shielding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Beryllium' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Lithium' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Potassium' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Boron' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which element has the strongest shielding here?', 'hard', 3, 'Potassium has the most inner shells causing shielding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Boron' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Lithium' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Beryllium' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Potassium' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why do halogens have high electron affinity?', 'hard', 0, 'Halogens strongly attract one more electron.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'They need one electron to complete the shell.' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'They already have complete octets.' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'They are highly metallic.' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'They are noble gases' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why do halogens have high electron affinity?', 'hard', 1, 'Halogens strongly attract one more electron.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'They already have complete octets.' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'They need one electron to complete the shell.' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'They are noble gases' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'They are highly metallic.' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why do halogens have high electron affinity?', 'hard', 2, 'Halogens strongly attract one more electron.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'They are highly metallic.' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'They already have complete octets.' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'They need one electron to complete the shell.' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'They are noble gases' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which Group 2 element has highest first ionization enthalpy?', 'hard', 3, 'Beryllium is the smallest Group 2 element.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Strontium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Magnesium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Calcium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Beryllium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which Group 2 element has highest first ionization enthalpy?', 'hard', 0, 'Beryllium is the smallest Group 2 element.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Beryllium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Magnesium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Strontium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Calcium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which Group 2 element has highest first ionization enthalpy?', 'hard', 1, 'Beryllium is the smallest Group 2 element.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Calcium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Beryllium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Magnesium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Strontium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which property decreases across a period?', 'hard', 2, 'Atomic radius decreases left to right.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Electronegativity' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Ionization energy' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Atomic radius' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Effective nuclear charge' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which property decreases across a period?', 'hard', 3, 'Atomic radius decreases left to right.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Ionization energy' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Effective nuclear charge' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Electronegativity' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Atomic radius' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which property decreases across a period?', 'hard', 0, 'Atomic radius decreases left to right.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Atomic radius' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Effective nuclear charge' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Electronegativity' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Ionization energy' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which species is smallest among isoelectronic ions?', 'hard', 1, 'Higher nuclear charge gives smaller radius in isoelectronic species.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Na+' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Mg2+' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Ne' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'F-' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which species is smallest among isoelectronic ions?', 'hard', 2, 'Higher nuclear charge gives smaller radius in isoelectronic species.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Na+' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'F-' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Mg2+' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Ne' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which species is smallest among isoelectronic ions?', 'hard', 3, 'Higher nuclear charge gives smaller radius in isoelectronic species.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'F-' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Ne' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Na+' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Mg2+' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What type of bonding is predominant in NaCl?', 'easy', 0, 'NaCl is mainly ionic.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'ionic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in NaCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'coordinate' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in NaCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'metallic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in NaCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'covalent' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in NaCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which of these is mainly ionic?', 'easy', 1, 'NaCl best matches ionic bonding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CO2' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'NaCl' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'H2O' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'CH4' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What type of bonding is predominant in KBr?', 'easy', 2, 'KBr is mainly ionic.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'covalent' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in KBr?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'coordinate' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in KBr?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'ionic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in KBr?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'metallic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in KBr?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which of these is mainly ionic?', 'easy', 3, 'KBr best matches ionic bonding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'NH3' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'CH4' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'CO2' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'KBr' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What type of bonding is predominant in MgO?', 'easy', 0, 'MgO is mainly ionic.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'ionic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in MgO?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'covalent' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in MgO?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'coordinate' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in MgO?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'metallic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in MgO?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which of these is mainly ionic?', 'easy', 1, 'MgO best matches ionic bonding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'NH3' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'MgO' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'HCl' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'CH4' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What type of bonding is predominant in CaF2?', 'easy', 2, 'CaF2 is mainly ionic.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'metallic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in CaF2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'covalent' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in CaF2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'ionic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in CaF2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'coordinate' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in CaF2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which of these is mainly ionic?', 'easy', 3, 'CaF2 best matches ionic bonding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'O2' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'NH3' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'HCl' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'CaF2' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What type of bonding is predominant in Al2O3?', 'easy', 0, 'Al2O3 is mainly ionic.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'ionic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in Al2O3?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'coordinate' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in Al2O3?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'metallic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in Al2O3?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'covalent' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in Al2O3?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which of these is mainly ionic?', 'easy', 1, 'Al2O3 best matches ionic bonding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CH4' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Al2O3' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'H2O' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'CO2' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What type of bonding is predominant in H2O?', 'easy', 2, 'H2O is mainly covalent.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'ionic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in H2O?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'hydrogen' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in H2O?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'covalent' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in H2O?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'metallic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in H2O?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which of these is mainly covalent?', 'easy', 3, 'H2O best matches covalent bonding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CaF2' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'MgO' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'KBr' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'H2O' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What type of bonding is predominant in CO2?', 'easy', 0, 'CO2 is mainly covalent.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'covalent' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in CO2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'metallic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in CO2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'hydrogen' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in CO2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'ionic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in CO2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which of these is mainly covalent?', 'easy', 1, 'CO2 best matches covalent bonding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Al2O3' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'CO2' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'CaF2' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'MgO' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What type of bonding is predominant in CH4?', 'easy', 2, 'CH4 is mainly covalent.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'ionic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in CH4?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'metallic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in CH4?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'covalent' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in CH4?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'hydrogen' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in CH4?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which of these is mainly covalent?', 'easy', 3, 'CH4 best matches covalent bonding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Al2O3' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'CaF2' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'LiF' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'CH4' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What type of bonding is predominant in NH3?', 'easy', 0, 'NH3 is mainly covalent.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'covalent' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in NH3?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'metallic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in NH3?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'ionic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in NH3?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'hydrogen' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in NH3?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which of these is mainly covalent?', 'easy', 1, 'NH3 best matches covalent bonding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'KBr' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'NH3' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'NaCl' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'MgO' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What type of bonding is predominant in HCl?', 'easy', 2, 'HCl is mainly covalent.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'ionic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in HCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'hydrogen' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in HCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'covalent' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in HCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'metallic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in HCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which of these is mainly covalent?', 'easy', 3, 'HCl best matches covalent bonding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CaF2' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'MgO' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'KBr' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'HCl' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What type of bonding is predominant in O2?', 'easy', 0, 'O2 is mainly covalent.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'covalent' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in O2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'ionic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in O2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'hydrogen' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in O2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'metallic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in O2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which of these is mainly covalent?', 'easy', 1, 'O2 best matches covalent bonding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Al2O3' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'O2' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'CaF2' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'MgO' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What type of bonding is predominant in N2?', 'easy', 2, 'N2 is mainly covalent.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'ionic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in N2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'hydrogen' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in N2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'covalent' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in N2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'metallic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in N2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which of these is mainly covalent?', 'easy', 3, 'N2 best matches covalent bonding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Al2O3' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'CaF2' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'LiF' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'N2' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What type of bonding is predominant in LiF?', 'easy', 0, 'LiF is mainly ionic.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'ionic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in LiF?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'metallic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in LiF?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'covalent' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in LiF?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'coordinate' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in LiF?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which of these is mainly ionic?', 'easy', 1, 'LiF best matches ionic bonding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CH4' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'LiF' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'CO2' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'H2O' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What type of bonding is predominant in Na2O?', 'easy', 2, 'Na2O is mainly ionic.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'metallic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in Na2O?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'coordinate' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in Na2O?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'ionic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in Na2O?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'covalent' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in Na2O?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which of these is mainly ionic?', 'easy', 3, 'Na2O best matches ionic bonding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CO2' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'NH3' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'CH4' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Na2O' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What type of bonding is predominant in SO2?', 'easy', 0, 'SO2 is mainly covalent.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'covalent' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in SO2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'hydrogen' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in SO2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'metallic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in SO2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'ionic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in SO2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which of these is mainly covalent?', 'easy', 1, 'SO2 best matches covalent bonding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CaF2' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'SO2' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Al2O3' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'MgO' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What type of bonding is predominant in PCl3?', 'easy', 2, 'PCl3 is mainly covalent.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'ionic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in PCl3?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'hydrogen' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in PCl3?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'covalent' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in PCl3?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'metallic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in PCl3?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which of these is mainly covalent?', 'easy', 3, 'PCl3 best matches covalent bonding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'LiF' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'CaF2' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Al2O3' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'PCl3' FROM questions 
                             WHERE question_text = 'Which of these is mainly covalent?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What type of bonding is predominant in CaCl2?', 'easy', 0, 'CaCl2 is mainly ionic.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'ionic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in CaCl2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'metallic' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in CaCl2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'covalent' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in CaCl2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'coordinate' FROM questions 
                             WHERE question_text = 'What type of bonding is predominant in CaCl2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which of these is mainly ionic?', 'easy', 1, 'CaCl2 best matches ionic bonding.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CH4' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'CaCl2' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'CO2' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'H2O' FROM questions 
                             WHERE question_text = 'Which of these is mainly ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the molecular shape of methane (CH4)?', 'medium', 2, 'Methane is tetrahedral.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Trigonal planar' FROM questions 
                             WHERE question_text = 'What is the molecular shape of methane (CH4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Linear' FROM questions 
                             WHERE question_text = 'What is the molecular shape of methane (CH4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Tetrahedral' FROM questions 
                             WHERE question_text = 'What is the molecular shape of methane (CH4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Bent' FROM questions 
                             WHERE question_text = 'What is the molecular shape of methane (CH4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the molecular shape of methane (CH4)?', 'medium', 3, 'Methane is tetrahedral.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Linear' FROM questions 
                             WHERE question_text = 'What is the molecular shape of methane (CH4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Trigonal planar' FROM questions 
                             WHERE question_text = 'What is the molecular shape of methane (CH4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Bent' FROM questions 
                             WHERE question_text = 'What is the molecular shape of methane (CH4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Tetrahedral' FROM questions 
                             WHERE question_text = 'What is the molecular shape of methane (CH4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the molecular shape of methane (CH4)?', 'medium', 0, 'Methane is tetrahedral.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Tetrahedral' FROM questions 
                             WHERE question_text = 'What is the molecular shape of methane (CH4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Bent' FROM questions 
                             WHERE question_text = 'What is the molecular shape of methane (CH4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Trigonal planar' FROM questions 
                             WHERE question_text = 'What is the molecular shape of methane (CH4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Linear' FROM questions 
                             WHERE question_text = 'What is the molecular shape of methane (CH4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the molecular shape of water (H2O)?', 'medium', 1, 'Water is bent because oxygen has lone pairs.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Tetrahedral' FROM questions 
                             WHERE question_text = 'What is the molecular shape of water (H2O)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Bent' FROM questions 
                             WHERE question_text = 'What is the molecular shape of water (H2O)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Trigonal planar' FROM questions 
                             WHERE question_text = 'What is the molecular shape of water (H2O)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Linear' FROM questions 
                             WHERE question_text = 'What is the molecular shape of water (H2O)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the molecular shape of water (H2O)?', 'medium', 2, 'Water is bent because oxygen has lone pairs.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Trigonal planar' FROM questions 
                             WHERE question_text = 'What is the molecular shape of water (H2O)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Linear' FROM questions 
                             WHERE question_text = 'What is the molecular shape of water (H2O)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Bent' FROM questions 
                             WHERE question_text = 'What is the molecular shape of water (H2O)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Tetrahedral' FROM questions 
                             WHERE question_text = 'What is the molecular shape of water (H2O)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the molecular shape of water (H2O)?', 'medium', 3, 'Water is bent because oxygen has lone pairs.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Linear' FROM questions 
                             WHERE question_text = 'What is the molecular shape of water (H2O)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Trigonal planar' FROM questions 
                             WHERE question_text = 'What is the molecular shape of water (H2O)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Tetrahedral' FROM questions 
                             WHERE question_text = 'What is the molecular shape of water (H2O)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Bent' FROM questions 
                             WHERE question_text = 'What is the molecular shape of water (H2O)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the molecular shape of ammonia (NH3)?', 'medium', 0, 'Ammonia is trigonal pyramidal.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Trigonal pyramidal' FROM questions 
                             WHERE question_text = 'What is the molecular shape of ammonia (NH3)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Trigonal planar' FROM questions 
                             WHERE question_text = 'What is the molecular shape of ammonia (NH3)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Tetrahedral' FROM questions 
                             WHERE question_text = 'What is the molecular shape of ammonia (NH3)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Linear' FROM questions 
                             WHERE question_text = 'What is the molecular shape of ammonia (NH3)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the molecular shape of ammonia (NH3)?', 'medium', 1, 'Ammonia is trigonal pyramidal.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Linear' FROM questions 
                             WHERE question_text = 'What is the molecular shape of ammonia (NH3)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Trigonal pyramidal' FROM questions 
                             WHERE question_text = 'What is the molecular shape of ammonia (NH3)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Tetrahedral' FROM questions 
                             WHERE question_text = 'What is the molecular shape of ammonia (NH3)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Trigonal planar' FROM questions 
                             WHERE question_text = 'What is the molecular shape of ammonia (NH3)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the molecular shape of ammonia (NH3)?', 'medium', 2, 'Ammonia is trigonal pyramidal.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Trigonal planar' FROM questions 
                             WHERE question_text = 'What is the molecular shape of ammonia (NH3)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Tetrahedral' FROM questions 
                             WHERE question_text = 'What is the molecular shape of ammonia (NH3)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Trigonal pyramidal' FROM questions 
                             WHERE question_text = 'What is the molecular shape of ammonia (NH3)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Linear' FROM questions 
                             WHERE question_text = 'What is the molecular shape of ammonia (NH3)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the molecular shape of carbon dioxide (CO2)?', 'medium', 3, 'CO2 is linear.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Bent' FROM questions 
                             WHERE question_text = 'What is the molecular shape of carbon dioxide (CO2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Tetrahedral' FROM questions 
                             WHERE question_text = 'What is the molecular shape of carbon dioxide (CO2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Trigonal planar' FROM questions 
                             WHERE question_text = 'What is the molecular shape of carbon dioxide (CO2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Linear' FROM questions 
                             WHERE question_text = 'What is the molecular shape of carbon dioxide (CO2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the molecular shape of carbon dioxide (CO2)?', 'medium', 0, 'CO2 is linear.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Linear' FROM questions 
                             WHERE question_text = 'What is the molecular shape of carbon dioxide (CO2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Trigonal planar' FROM questions 
                             WHERE question_text = 'What is the molecular shape of carbon dioxide (CO2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Tetrahedral' FROM questions 
                             WHERE question_text = 'What is the molecular shape of carbon dioxide (CO2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Bent' FROM questions 
                             WHERE question_text = 'What is the molecular shape of carbon dioxide (CO2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the molecular shape of carbon dioxide (CO2)?', 'medium', 1, 'CO2 is linear.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Bent' FROM questions 
                             WHERE question_text = 'What is the molecular shape of carbon dioxide (CO2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Linear' FROM questions 
                             WHERE question_text = 'What is the molecular shape of carbon dioxide (CO2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Tetrahedral' FROM questions 
                             WHERE question_text = 'What is the molecular shape of carbon dioxide (CO2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Trigonal planar' FROM questions 
                             WHERE question_text = 'What is the molecular shape of carbon dioxide (CO2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which molecule is polar?', 'medium', 2, 'Water is polar because its bent shape prevents dipole cancellation.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CO2' FROM questions 
                             WHERE question_text = 'Which molecule is polar?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'CCl4' FROM questions 
                             WHERE question_text = 'Which molecule is polar?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'H2O' FROM questions 
                             WHERE question_text = 'Which molecule is polar?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'BF3' FROM questions 
                             WHERE question_text = 'Which molecule is polar?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which molecule is polar?', 'medium', 3, 'Water is polar because its bent shape prevents dipole cancellation.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CO2' FROM questions 
                             WHERE question_text = 'Which molecule is polar?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'BF3' FROM questions 
                             WHERE question_text = 'Which molecule is polar?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'CCl4' FROM questions 
                             WHERE question_text = 'Which molecule is polar?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'H2O' FROM questions 
                             WHERE question_text = 'Which molecule is polar?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which molecule is polar?', 'medium', 0, 'Water is polar because its bent shape prevents dipole cancellation.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'H2O' FROM questions 
                             WHERE question_text = 'Which molecule is polar?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'CO2' FROM questions 
                             WHERE question_text = 'Which molecule is polar?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'CCl4' FROM questions 
                             WHERE question_text = 'Which molecule is polar?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'BF3' FROM questions 
                             WHERE question_text = 'Which molecule is polar?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which molecule is non-polar because of symmetry?', 'medium', 1, 'CO2 is symmetrical and non-polar.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'SO2' FROM questions 
                             WHERE question_text = 'Which molecule is non-polar because of symmetry?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'CO2' FROM questions 
                             WHERE question_text = 'Which molecule is non-polar because of symmetry?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'NH3' FROM questions 
                             WHERE question_text = 'Which molecule is non-polar because of symmetry?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'H2O' FROM questions 
                             WHERE question_text = 'Which molecule is non-polar because of symmetry?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which molecule is non-polar because of symmetry?', 'medium', 2, 'CO2 is symmetrical and non-polar.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'H2O' FROM questions 
                             WHERE question_text = 'Which molecule is non-polar because of symmetry?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'NH3' FROM questions 
                             WHERE question_text = 'Which molecule is non-polar because of symmetry?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'CO2' FROM questions 
                             WHERE question_text = 'Which molecule is non-polar because of symmetry?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'SO2' FROM questions 
                             WHERE question_text = 'Which molecule is non-polar because of symmetry?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which molecule is non-polar because of symmetry?', 'medium', 3, 'CO2 is symmetrical and non-polar.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'NH3' FROM questions 
                             WHERE question_text = 'Which molecule is non-polar because of symmetry?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'H2O' FROM questions 
                             WHERE question_text = 'Which molecule is non-polar because of symmetry?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'SO2' FROM questions 
                             WHERE question_text = 'Which molecule is non-polar because of symmetry?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'CO2' FROM questions 
                             WHERE question_text = 'Which molecule is non-polar because of symmetry?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which molecule has sp3 hybridization on the central atom?', 'medium', 0, 'Methane carbon is sp3 hybridized.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CH4' FROM questions 
                             WHERE question_text = 'Which molecule has sp3 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'BF3' FROM questions 
                             WHERE question_text = 'Which molecule has sp3 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'BeCl2' FROM questions 
                             WHERE question_text = 'Which molecule has sp3 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'CO2' FROM questions 
                             WHERE question_text = 'Which molecule has sp3 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which molecule has sp3 hybridization on the central atom?', 'medium', 1, 'Methane carbon is sp3 hybridized.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'BeCl2' FROM questions 
                             WHERE question_text = 'Which molecule has sp3 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'CH4' FROM questions 
                             WHERE question_text = 'Which molecule has sp3 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'BF3' FROM questions 
                             WHERE question_text = 'Which molecule has sp3 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'CO2' FROM questions 
                             WHERE question_text = 'Which molecule has sp3 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which molecule has sp3 hybridization on the central atom?', 'medium', 2, 'Methane carbon is sp3 hybridized.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CO2' FROM questions 
                             WHERE question_text = 'Which molecule has sp3 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'BF3' FROM questions 
                             WHERE question_text = 'Which molecule has sp3 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'CH4' FROM questions 
                             WHERE question_text = 'Which molecule has sp3 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'BeCl2' FROM questions 
                             WHERE question_text = 'Which molecule has sp3 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which molecule has sp2 hybridization on the central atom?', 'medium', 3, 'BF3 has three electron domains around boron.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CH4' FROM questions 
                             WHERE question_text = 'Which molecule has sp2 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'C2H6' FROM questions 
                             WHERE question_text = 'Which molecule has sp2 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'NH3' FROM questions 
                             WHERE question_text = 'Which molecule has sp2 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'BF3' FROM questions 
                             WHERE question_text = 'Which molecule has sp2 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which molecule has sp2 hybridization on the central atom?', 'medium', 0, 'BF3 has three electron domains around boron.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'BF3' FROM questions 
                             WHERE question_text = 'Which molecule has sp2 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'NH3' FROM questions 
                             WHERE question_text = 'Which molecule has sp2 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'C2H6' FROM questions 
                             WHERE question_text = 'Which molecule has sp2 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'CH4' FROM questions 
                             WHERE question_text = 'Which molecule has sp2 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which molecule has sp2 hybridization on the central atom?', 'medium', 1, 'BF3 has three electron domains around boron.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CH4' FROM questions 
                             WHERE question_text = 'Which molecule has sp2 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'BF3' FROM questions 
                             WHERE question_text = 'Which molecule has sp2 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'C2H6' FROM questions 
                             WHERE question_text = 'Which molecule has sp2 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'NH3' FROM questions 
                             WHERE question_text = 'Which molecule has sp2 hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which molecule has sp hybridization on the central atom?', 'medium', 2, 'CO2 carbon is sp hybridized.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'NH3' FROM questions 
                             WHERE question_text = 'Which molecule has sp hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'CH4' FROM questions 
                             WHERE question_text = 'Which molecule has sp hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'CO2' FROM questions 
                             WHERE question_text = 'Which molecule has sp hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'PCl3' FROM questions 
                             WHERE question_text = 'Which molecule has sp hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which molecule has sp hybridization on the central atom?', 'medium', 3, 'CO2 carbon is sp hybridized.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CH4' FROM questions 
                             WHERE question_text = 'Which molecule has sp hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'PCl3' FROM questions 
                             WHERE question_text = 'Which molecule has sp hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'NH3' FROM questions 
                             WHERE question_text = 'Which molecule has sp hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'CO2' FROM questions 
                             WHERE question_text = 'Which molecule has sp hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which molecule has sp hybridization on the central atom?', 'medium', 0, 'CO2 carbon is sp hybridized.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CO2' FROM questions 
                             WHERE question_text = 'Which molecule has sp hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'NH3' FROM questions 
                             WHERE question_text = 'Which molecule has sp hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'PCl3' FROM questions 
                             WHERE question_text = 'Which molecule has sp hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'CH4' FROM questions 
                             WHERE question_text = 'Which molecule has sp hybridization on the central atom?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'How many sigma bonds are present in ethene (C2H4)?', 'medium', 1, 'Ethene has five sigma bonds.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '7' FROM questions 
                             WHERE question_text = 'How many sigma bonds are present in ethene (C2H4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '5' FROM questions 
                             WHERE question_text = 'How many sigma bonds are present in ethene (C2H4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '6' FROM questions 
                             WHERE question_text = 'How many sigma bonds are present in ethene (C2H4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '4' FROM questions 
                             WHERE question_text = 'How many sigma bonds are present in ethene (C2H4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'How many sigma bonds are present in ethene (C2H4)?', 'medium', 2, 'Ethene has five sigma bonds.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '4' FROM questions 
                             WHERE question_text = 'How many sigma bonds are present in ethene (C2H4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '6' FROM questions 
                             WHERE question_text = 'How many sigma bonds are present in ethene (C2H4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '5' FROM questions 
                             WHERE question_text = 'How many sigma bonds are present in ethene (C2H4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '7' FROM questions 
                             WHERE question_text = 'How many sigma bonds are present in ethene (C2H4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'How many sigma bonds are present in ethene (C2H4)?', 'medium', 3, 'Ethene has five sigma bonds.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '4' FROM questions 
                             WHERE question_text = 'How many sigma bonds are present in ethene (C2H4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '7' FROM questions 
                             WHERE question_text = 'How many sigma bonds are present in ethene (C2H4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '6' FROM questions 
                             WHERE question_text = 'How many sigma bonds are present in ethene (C2H4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '5' FROM questions 
                             WHERE question_text = 'How many sigma bonds are present in ethene (C2H4)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'How many pi bonds are present in ethyne (C2H2)?', 'medium', 0, 'A triple bond contains two pi bonds.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '2' FROM questions 
                             WHERE question_text = 'How many pi bonds are present in ethyne (C2H2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '0' FROM questions 
                             WHERE question_text = 'How many pi bonds are present in ethyne (C2H2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '3' FROM questions 
                             WHERE question_text = 'How many pi bonds are present in ethyne (C2H2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '1' FROM questions 
                             WHERE question_text = 'How many pi bonds are present in ethyne (C2H2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'How many pi bonds are present in ethyne (C2H2)?', 'medium', 1, 'A triple bond contains two pi bonds.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '3' FROM questions 
                             WHERE question_text = 'How many pi bonds are present in ethyne (C2H2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '2' FROM questions 
                             WHERE question_text = 'How many pi bonds are present in ethyne (C2H2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '1' FROM questions 
                             WHERE question_text = 'How many pi bonds are present in ethyne (C2H2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '0' FROM questions 
                             WHERE question_text = 'How many pi bonds are present in ethyne (C2H2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'How many pi bonds are present in ethyne (C2H2)?', 'medium', 2, 'A triple bond contains two pi bonds.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '0' FROM questions 
                             WHERE question_text = 'How many pi bonds are present in ethyne (C2H2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '1' FROM questions 
                             WHERE question_text = 'How many pi bonds are present in ethyne (C2H2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '2' FROM questions 
                             WHERE question_text = 'How many pi bonds are present in ethyne (C2H2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '3' FROM questions 
                             WHERE question_text = 'How many pi bonds are present in ethyne (C2H2)?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the formal charge on nitrogen in NH4+?', 'hard', 3, 'Nitrogen carries +1 formal charge in ammonium.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '-1' FROM questions 
                             WHERE question_text = 'What is the formal charge on nitrogen in NH4+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '0' FROM questions 
                             WHERE question_text = 'What is the formal charge on nitrogen in NH4+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '+2' FROM questions 
                             WHERE question_text = 'What is the formal charge on nitrogen in NH4+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '+1' FROM questions 
                             WHERE question_text = 'What is the formal charge on nitrogen in NH4+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the formal charge on nitrogen in NH4+?', 'hard', 0, 'Nitrogen carries +1 formal charge in ammonium.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '+1' FROM questions 
                             WHERE question_text = 'What is the formal charge on nitrogen in NH4+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '0' FROM questions 
                             WHERE question_text = 'What is the formal charge on nitrogen in NH4+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '-1' FROM questions 
                             WHERE question_text = 'What is the formal charge on nitrogen in NH4+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '+2' FROM questions 
                             WHERE question_text = 'What is the formal charge on nitrogen in NH4+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the formal charge on nitrogen in NH4+?', 'hard', 1, 'Nitrogen carries +1 formal charge in ammonium.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '-1' FROM questions 
                             WHERE question_text = 'What is the formal charge on nitrogen in NH4+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '+1' FROM questions 
                             WHERE question_text = 'What is the formal charge on nitrogen in NH4+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '0' FROM questions 
                             WHERE question_text = 'What is the formal charge on nitrogen in NH4+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '+2' FROM questions 
                             WHERE question_text = 'What is the formal charge on nitrogen in NH4+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the formal charge on oxygen in OH-?', 'hard', 2, 'Oxygen carries -1 in hydroxide.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '0' FROM questions 
                             WHERE question_text = 'What is the formal charge on oxygen in OH-?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '+1' FROM questions 
                             WHERE question_text = 'What is the formal charge on oxygen in OH-?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '-1' FROM questions 
                             WHERE question_text = 'What is the formal charge on oxygen in OH-?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '-2' FROM questions 
                             WHERE question_text = 'What is the formal charge on oxygen in OH-?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the formal charge on oxygen in OH-?', 'hard', 3, 'Oxygen carries -1 in hydroxide.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '-2' FROM questions 
                             WHERE question_text = 'What is the formal charge on oxygen in OH-?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '+1' FROM questions 
                             WHERE question_text = 'What is the formal charge on oxygen in OH-?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '0' FROM questions 
                             WHERE question_text = 'What is the formal charge on oxygen in OH-?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '-1' FROM questions 
                             WHERE question_text = 'What is the formal charge on oxygen in OH-?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the formal charge on oxygen in OH-?', 'hard', 0, 'Oxygen carries -1 in hydroxide.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '-1' FROM questions 
                             WHERE question_text = 'What is the formal charge on oxygen in OH-?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '0' FROM questions 
                             WHERE question_text = 'What is the formal charge on oxygen in OH-?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '-2' FROM questions 
                             WHERE question_text = 'What is the formal charge on oxygen in OH-?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '+1' FROM questions 
                             WHERE question_text = 'What is the formal charge on oxygen in OH-?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Why does BF3 act as a Lewis acid?', 'hard', 1, 'BF3 can accept an electron pair because boron is electron deficient.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Fluorine donates the pair.' FROM questions 
                             WHERE question_text = 'Why does BF3 act as a Lewis acid?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Boron has an incomplete octet.' FROM questions 
                             WHERE question_text = 'Why does BF3 act as a Lewis acid?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Boron has a lone pair.' FROM questions 
                             WHERE question_text = 'Why does BF3 act as a Lewis acid?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'It is ionic only.' FROM questions 
                             WHERE question_text = 'Why does BF3 act as a Lewis acid?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Why does BF3 act as a Lewis acid?', 'hard', 2, 'BF3 can accept an electron pair because boron is electron deficient.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Fluorine donates the pair.' FROM questions 
                             WHERE question_text = 'Why does BF3 act as a Lewis acid?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'It is ionic only.' FROM questions 
                             WHERE question_text = 'Why does BF3 act as a Lewis acid?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Boron has an incomplete octet.' FROM questions 
                             WHERE question_text = 'Why does BF3 act as a Lewis acid?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Boron has a lone pair.' FROM questions 
                             WHERE question_text = 'Why does BF3 act as a Lewis acid?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Why does BF3 act as a Lewis acid?', 'hard', 3, 'BF3 can accept an electron pair because boron is electron deficient.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Boron has a lone pair.' FROM questions 
                             WHERE question_text = 'Why does BF3 act as a Lewis acid?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'It is ionic only.' FROM questions 
                             WHERE question_text = 'Why does BF3 act as a Lewis acid?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Fluorine donates the pair.' FROM questions 
                             WHERE question_text = 'Why does BF3 act as a Lewis acid?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Boron has an incomplete octet.' FROM questions 
                             WHERE question_text = 'Why does BF3 act as a Lewis acid?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Why is AlCl3 more covalent than NaCl?', 'hard', 0, 'A small highly charged cation increases covalent character.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Al3+ polarizes chloride strongly.' FROM questions 
                             WHERE question_text = 'Why is AlCl3 more covalent than NaCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Na+ is more polarizing.' FROM questions 
                             WHERE question_text = 'Why is AlCl3 more covalent than NaCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'NaCl has pi bonds.' FROM questions 
                             WHERE question_text = 'Why is AlCl3 more covalent than NaCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'AlCl3 has no chloride ions.' FROM questions 
                             WHERE question_text = 'Why is AlCl3 more covalent than NaCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Why is AlCl3 more covalent than NaCl?', 'hard', 1, 'A small highly charged cation increases covalent character.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Na+ is more polarizing.' FROM questions 
                             WHERE question_text = 'Why is AlCl3 more covalent than NaCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Al3+ polarizes chloride strongly.' FROM questions 
                             WHERE question_text = 'Why is AlCl3 more covalent than NaCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'NaCl has pi bonds.' FROM questions 
                             WHERE question_text = 'Why is AlCl3 more covalent than NaCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'AlCl3 has no chloride ions.' FROM questions 
                             WHERE question_text = 'Why is AlCl3 more covalent than NaCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Why is AlCl3 more covalent than NaCl?', 'hard', 2, 'A small highly charged cation increases covalent character.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Na+ is more polarizing.' FROM questions 
                             WHERE question_text = 'Why is AlCl3 more covalent than NaCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'NaCl has pi bonds.' FROM questions 
                             WHERE question_text = 'Why is AlCl3 more covalent than NaCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Al3+ polarizes chloride strongly.' FROM questions 
                             WHERE question_text = 'Why is AlCl3 more covalent than NaCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'AlCl3 has no chloride ions.' FROM questions 
                             WHERE question_text = 'Why is AlCl3 more covalent than NaCl?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which ion is most polarizing?', 'hard', 3, 'Al3+ has very high charge density.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Mg2+' FROM questions 
                             WHERE question_text = 'Which ion is most polarizing?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'K+' FROM questions 
                             WHERE question_text = 'Which ion is most polarizing?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Na+' FROM questions 
                             WHERE question_text = 'Which ion is most polarizing?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Al3+' FROM questions 
                             WHERE question_text = 'Which ion is most polarizing?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which ion is most polarizing?', 'hard', 0, 'Al3+ has very high charge density.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Al3+' FROM questions 
                             WHERE question_text = 'Which ion is most polarizing?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'K+' FROM questions 
                             WHERE question_text = 'Which ion is most polarizing?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Na+' FROM questions 
                             WHERE question_text = 'Which ion is most polarizing?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Mg2+' FROM questions 
                             WHERE question_text = 'Which ion is most polarizing?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which ion is most polarizing?', 'hard', 1, 'Al3+ has very high charge density.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'K+' FROM questions 
                             WHERE question_text = 'Which ion is most polarizing?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Al3+' FROM questions 
                             WHERE question_text = 'Which ion is most polarizing?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Na+' FROM questions 
                             WHERE question_text = 'Which ion is most polarizing?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Mg2+' FROM questions 
                             WHERE question_text = 'Which ion is most polarizing?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which fluoride is most ionic?', 'hard', 2, 'A large low-charge-density cation gives the most ionic fluoride.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'BeF2' FROM questions 
                             WHERE question_text = 'Which fluoride is most ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'LiF' FROM questions 
                             WHERE question_text = 'Which fluoride is most ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'CsF' FROM questions 
                             WHERE question_text = 'Which fluoride is most ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'AlF3' FROM questions 
                             WHERE question_text = 'Which fluoride is most ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which fluoride is most ionic?', 'hard', 3, 'A large low-charge-density cation gives the most ionic fluoride.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'AlF3' FROM questions 
                             WHERE question_text = 'Which fluoride is most ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'BeF2' FROM questions 
                             WHERE question_text = 'Which fluoride is most ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'LiF' FROM questions 
                             WHERE question_text = 'Which fluoride is most ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'CsF' FROM questions 
                             WHERE question_text = 'Which fluoride is most ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which fluoride is most ionic?', 'hard', 0, 'A large low-charge-density cation gives the most ionic fluoride.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CsF' FROM questions 
                             WHERE question_text = 'Which fluoride is most ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'BeF2' FROM questions 
                             WHERE question_text = 'Which fluoride is most ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'LiF' FROM questions 
                             WHERE question_text = 'Which fluoride is most ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'AlF3' FROM questions 
                             WHERE question_text = 'Which fluoride is most ionic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which molecule is paramagnetic?', 'hard', 1, 'O2 has unpaired electrons in molecular orbitals.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CO2' FROM questions 
                             WHERE question_text = 'Which molecule is paramagnetic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'O2' FROM questions 
                             WHERE question_text = 'Which molecule is paramagnetic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'N2' FROM questions 
                             WHERE question_text = 'Which molecule is paramagnetic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'CH4' FROM questions 
                             WHERE question_text = 'Which molecule is paramagnetic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which molecule is paramagnetic?', 'hard', 2, 'O2 has unpaired electrons in molecular orbitals.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'N2' FROM questions 
                             WHERE question_text = 'Which molecule is paramagnetic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'CH4' FROM questions 
                             WHERE question_text = 'Which molecule is paramagnetic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'O2' FROM questions 
                             WHERE question_text = 'Which molecule is paramagnetic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'CO2' FROM questions 
                             WHERE question_text = 'Which molecule is paramagnetic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which molecule is paramagnetic?', 'hard', 3, 'O2 has unpaired electrons in molecular orbitals.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CO2' FROM questions 
                             WHERE question_text = 'Which molecule is paramagnetic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'N2' FROM questions 
                             WHERE question_text = 'Which molecule is paramagnetic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'CH4' FROM questions 
                             WHERE question_text = 'Which molecule is paramagnetic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'O2' FROM questions 
                             WHERE question_text = 'Which molecule is paramagnetic?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the bond order in O2?', 'hard', 0, 'O2 has bond order 2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '2' FROM questions 
                             WHERE question_text = 'What is the bond order in O2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '1' FROM questions 
                             WHERE question_text = 'What is the bond order in O2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '2.5' FROM questions 
                             WHERE question_text = 'What is the bond order in O2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '3' FROM questions 
                             WHERE question_text = 'What is the bond order in O2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the bond order in O2?', 'hard', 1, 'O2 has bond order 2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '1' FROM questions 
                             WHERE question_text = 'What is the bond order in O2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '2' FROM questions 
                             WHERE question_text = 'What is the bond order in O2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '2.5' FROM questions 
                             WHERE question_text = 'What is the bond order in O2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '3' FROM questions 
                             WHERE question_text = 'What is the bond order in O2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the bond order in O2?', 'hard', 2, 'O2 has bond order 2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '1' FROM questions 
                             WHERE question_text = 'What is the bond order in O2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '2.5' FROM questions 
                             WHERE question_text = 'What is the bond order in O2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '2' FROM questions 
                             WHERE question_text = 'What is the bond order in O2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '3' FROM questions 
                             WHERE question_text = 'What is the bond order in O2?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the bond order in O2+?', 'hard', 3, 'Removing one antibonding electron raises bond order.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '3' FROM questions 
                             WHERE question_text = 'What is the bond order in O2+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '1.5' FROM questions 
                             WHERE question_text = 'What is the bond order in O2+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '2' FROM questions 
                             WHERE question_text = 'What is the bond order in O2+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '2.5' FROM questions 
                             WHERE question_text = 'What is the bond order in O2+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the bond order in O2+?', 'hard', 0, 'Removing one antibonding electron raises bond order.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '2.5' FROM questions 
                             WHERE question_text = 'What is the bond order in O2+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '1.5' FROM questions 
                             WHERE question_text = 'What is the bond order in O2+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '2' FROM questions 
                             WHERE question_text = 'What is the bond order in O2+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '3' FROM questions 
                             WHERE question_text = 'What is the bond order in O2+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'What is the bond order in O2+?', 'hard', 1, 'Removing one antibonding electron raises bond order.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '1.5' FROM questions 
                             WHERE question_text = 'What is the bond order in O2+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '2.5' FROM questions 
                             WHERE question_text = 'What is the bond order in O2+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '2' FROM questions 
                             WHERE question_text = 'What is the bond order in O2+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '3' FROM questions 
                             WHERE question_text = 'What is the bond order in O2+?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which statement about resonance is correct?', 'hard', 2, 'Resonance forms are contributors to a hybrid.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Atoms move between structures.' FROM questions 
                             WHERE question_text = 'Which statement about resonance is correct?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Only one form exists physically.' FROM questions 
                             WHERE question_text = 'Which statement about resonance is correct?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'The real structure is a hybrid.' FROM questions 
                             WHERE question_text = 'Which statement about resonance is correct?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Resonance changes formula.' FROM questions 
                             WHERE question_text = 'Which statement about resonance is correct?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which statement about resonance is correct?', 'hard', 3, 'Resonance forms are contributors to a hybrid.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Resonance changes formula.' FROM questions 
                             WHERE question_text = 'Which statement about resonance is correct?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Atoms move between structures.' FROM questions 
                             WHERE question_text = 'Which statement about resonance is correct?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Only one form exists physically.' FROM questions 
                             WHERE question_text = 'Which statement about resonance is correct?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'The real structure is a hybrid.' FROM questions 
                             WHERE question_text = 'Which statement about resonance is correct?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Which statement about resonance is correct?', 'hard', 0, 'Resonance forms are contributors to a hybrid.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'The real structure is a hybrid.' FROM questions 
                             WHERE question_text = 'Which statement about resonance is correct?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Only one form exists physically.' FROM questions 
                             WHERE question_text = 'Which statement about resonance is correct?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Atoms move between structures.' FROM questions 
                             WHERE question_text = 'Which statement about resonance is correct?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Resonance changes formula.' FROM questions 
                             WHERE question_text = 'Which statement about resonance is correct?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Why are the S-O bonds in SO2 equal?', 'hard', 1, 'Resonance gives both S-O bonds equal average character.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'SO2 is ionic.' FROM questions 
                             WHERE question_text = 'Why are the S-O bonds in SO2 equal?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Resonance delocalizes the bonding.' FROM questions 
                             WHERE question_text = 'Why are the S-O bonds in SO2 equal?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Sulfur has no valence electrons.' FROM questions 
                             WHERE question_text = 'Why are the S-O bonds in SO2 equal?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Both are pure single bonds.' FROM questions 
                             WHERE question_text = 'Why are the S-O bonds in SO2 equal?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Why are the S-O bonds in SO2 equal?', 'hard', 2, 'Resonance gives both S-O bonds equal average character.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'SO2 is ionic.' FROM questions 
                             WHERE question_text = 'Why are the S-O bonds in SO2 equal?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Sulfur has no valence electrons.' FROM questions 
                             WHERE question_text = 'Why are the S-O bonds in SO2 equal?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Resonance delocalizes the bonding.' FROM questions 
                             WHERE question_text = 'Why are the S-O bonds in SO2 equal?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Both are pure single bonds.' FROM questions 
                             WHERE question_text = 'Why are the S-O bonds in SO2 equal?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('958bfeea-5251-4007-9e7c-940348b367a3', 'Why are the S-O bonds in SO2 equal?', 'hard', 3, 'Resonance gives both S-O bonds equal average character.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Both are pure single bonds.' FROM questions 
                             WHERE question_text = 'Why are the S-O bonds in SO2 equal?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'SO2 is ionic.' FROM questions 
                             WHERE question_text = 'Why are the S-O bonds in SO2 equal?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Sulfur has no valence electrons.' FROM questions 
                             WHERE question_text = 'Why are the S-O bonds in SO2 equal?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Resonance delocalizes the bonding.' FROM questions 
                             WHERE question_text = 'Why are the S-O bonds in SO2 equal?' AND chapter_id = '958bfeea-5251-4007-9e7c-940348b367a3'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which homologous series has formula CnH2n+2?', 'easy', 0, 'Alkanes follow CnH2n+2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Alkanes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n+2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Arenes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n+2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Alkenes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n+2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Alkynes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n+2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which homologous series has formula CnH2n+2?', 'easy', 1, 'Alkanes follow CnH2n+2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Alkynes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n+2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Alkanes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n+2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Alkenes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n+2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Arenes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n+2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which homologous series has formula CnH2n+2?', 'easy', 2, 'Alkanes follow CnH2n+2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Arenes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n+2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Alkynes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n+2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Alkanes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n+2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Alkenes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n+2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which homologous series has formula CnH2n?', 'easy', 3, 'Acyclic alkenes follow CnH2n.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Alkynes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Alkanes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Alcohols' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Alkenes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which homologous series has formula CnH2n?', 'easy', 0, 'Acyclic alkenes follow CnH2n.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Alkenes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Alcohols' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Alkynes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Alkanes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which homologous series has formula CnH2n?', 'easy', 1, 'Acyclic alkenes follow CnH2n.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Alcohols' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Alkenes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Alkanes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Alkynes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which homologous series has formula CnH2n-2?', 'easy', 2, 'Alkynes follow CnH2n-2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Arenes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n-2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Alkanes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n-2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Alkynes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n-2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Alkenes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n-2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which homologous series has formula CnH2n-2?', 'easy', 3, 'Alkynes follow CnH2n-2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Alkenes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n-2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Alkanes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n-2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Arenes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n-2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Alkynes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n-2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which homologous series has formula CnH2n-2?', 'easy', 0, 'Alkynes follow CnH2n-2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Alkynes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n-2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Arenes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n-2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Alkenes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n-2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Alkanes' FROM questions 
                             WHERE question_text = 'Which homologous series has formula CnH2n-2?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the molecular formula of methane?', 'easy', 1, 'Methane is CH4.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'C2H4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of methane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'CH4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of methane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'C2H6' FROM questions 
                             WHERE question_text = 'What is the molecular formula of methane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'C2H2' FROM questions 
                             WHERE question_text = 'What is the molecular formula of methane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the molecular formula of methane?', 'easy', 2, 'Methane is CH4.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'C2H2' FROM questions 
                             WHERE question_text = 'What is the molecular formula of methane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'C2H6' FROM questions 
                             WHERE question_text = 'What is the molecular formula of methane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'CH4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of methane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'C2H4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of methane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the molecular formula of methane?', 'easy', 3, 'Methane is CH4.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'C2H2' FROM questions 
                             WHERE question_text = 'What is the molecular formula of methane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'C2H4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of methane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'C2H6' FROM questions 
                             WHERE question_text = 'What is the molecular formula of methane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'CH4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of methane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the molecular formula of ethane?', 'easy', 0, 'Ethane is C2H6.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'C2H6' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'CH4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'C2H4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'C3H8' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the molecular formula of ethane?', 'easy', 1, 'Ethane is C2H6.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'C3H8' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'C2H6' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'C2H4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'CH4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the molecular formula of ethane?', 'easy', 2, 'Ethane is C2H6.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'C3H8' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'CH4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'C2H6' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'C2H4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethane?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the molecular formula of ethene?', 'easy', 3, 'Ethene is C2H4.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'C3H6' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'C2H2' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'C2H6' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'C2H4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the molecular formula of ethene?', 'easy', 0, 'Ethene is C2H4.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'C2H4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'C2H2' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'C2H6' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'C3H6' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the molecular formula of ethene?', 'easy', 1, 'Ethene is C2H4.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'C3H6' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'C2H4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'C2H6' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'C2H2' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the molecular formula of ethyne?', 'easy', 2, 'Ethyne is C2H2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'C2H6' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'C2H4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'C2H2' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'C3H4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the molecular formula of ethyne?', 'easy', 3, 'Ethyne is C2H2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'C3H4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'C2H6' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'C2H4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'C2H2' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the molecular formula of ethyne?', 'easy', 0, 'Ethyne is C2H2.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'C2H2' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'C2H6' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'C2H4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'C3H4' FROM questions 
                             WHERE question_text = 'What is the molecular formula of ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon is saturated?', 'easy', 1, 'Propane has only single bonds.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Benzene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is saturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Propane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is saturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Propene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is saturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Propyne' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is saturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon is saturated?', 'easy', 2, 'Propane has only single bonds.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Benzene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is saturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Propyne' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is saturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Propane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is saturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Propene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is saturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon is saturated?', 'easy', 3, 'Propane has only single bonds.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Propyne' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is saturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Propene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is saturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Benzene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is saturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Propane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is saturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon is unsaturated?', 'easy', 0, 'Butene contains a multiple bond.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Butene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is unsaturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Cyclobutane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is unsaturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Butane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is unsaturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Methane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is unsaturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon is unsaturated?', 'easy', 1, 'Butene contains a multiple bond.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Cyclobutane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is unsaturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Butene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is unsaturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Methane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is unsaturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Butane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is unsaturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon is unsaturated?', 'easy', 2, 'Butene contains a multiple bond.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Methane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is unsaturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Butane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is unsaturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Butene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is unsaturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Cyclobutane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is unsaturated?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which compound contains a carbon-carbon triple bond?', 'easy', 3, 'Propyne is an alkyne.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Propene' FROM questions 
                             WHERE question_text = 'Which compound contains a carbon-carbon triple bond?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Propane' FROM questions 
                             WHERE question_text = 'Which compound contains a carbon-carbon triple bond?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Cyclopropane' FROM questions 
                             WHERE question_text = 'Which compound contains a carbon-carbon triple bond?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Propyne' FROM questions 
                             WHERE question_text = 'Which compound contains a carbon-carbon triple bond?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which compound contains a carbon-carbon triple bond?', 'easy', 0, 'Propyne is an alkyne.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Propyne' FROM questions 
                             WHERE question_text = 'Which compound contains a carbon-carbon triple bond?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Cyclopropane' FROM questions 
                             WHERE question_text = 'Which compound contains a carbon-carbon triple bond?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Propane' FROM questions 
                             WHERE question_text = 'Which compound contains a carbon-carbon triple bond?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Propene' FROM questions 
                             WHERE question_text = 'Which compound contains a carbon-carbon triple bond?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which compound contains a carbon-carbon triple bond?', 'easy', 1, 'Propyne is an alkyne.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Propene' FROM questions 
                             WHERE question_text = 'Which compound contains a carbon-carbon triple bond?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Propyne' FROM questions 
                             WHERE question_text = 'Which compound contains a carbon-carbon triple bond?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Propane' FROM questions 
                             WHERE question_text = 'Which compound contains a carbon-carbon triple bond?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Cyclopropane' FROM questions 
                             WHERE question_text = 'Which compound contains a carbon-carbon triple bond?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon is aromatic?', 'easy', 2, 'Benzene is aromatic.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Propyne' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is aromatic?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Ethene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is aromatic?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Benzene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is aromatic?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Cyclohexane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is aromatic?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon is aromatic?', 'easy', 3, 'Benzene is aromatic.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Propyne' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is aromatic?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Cyclohexane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is aromatic?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Ethene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is aromatic?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Benzene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is aromatic?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon is aromatic?', 'easy', 0, 'Benzene is aromatic.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Benzene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is aromatic?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Cyclohexane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is aromatic?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Ethene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is aromatic?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Propyne' FROM questions 
                             WHERE question_text = 'Which hydrocarbon is aromatic?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which term describes hydrocarbons with only single bonds?', 'easy', 1, 'Saturated hydrocarbons contain only single bonds.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Branched only' FROM questions 
                             WHERE question_text = 'Which term describes hydrocarbons with only single bonds?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Saturated' FROM questions 
                             WHERE question_text = 'Which term describes hydrocarbons with only single bonds?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Aromatic' FROM questions 
                             WHERE question_text = 'Which term describes hydrocarbons with only single bonds?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Unsaturated' FROM questions 
                             WHERE question_text = 'Which term describes hydrocarbons with only single bonds?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the IUPAC name of C3H8?', 'medium', 2, 'C3H8 is propane.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Propyne' FROM questions 
                             WHERE question_text = 'What is the IUPAC name of C3H8?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Propene' FROM questions 
                             WHERE question_text = 'What is the IUPAC name of C3H8?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Propane' FROM questions 
                             WHERE question_text = 'What is the IUPAC name of C3H8?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Cyclopropane' FROM questions 
                             WHERE question_text = 'What is the IUPAC name of C3H8?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the IUPAC name of C3H8?', 'medium', 3, 'C3H8 is propane.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Propyne' FROM questions 
                             WHERE question_text = 'What is the IUPAC name of C3H8?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Propene' FROM questions 
                             WHERE question_text = 'What is the IUPAC name of C3H8?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Cyclopropane' FROM questions 
                             WHERE question_text = 'What is the IUPAC name of C3H8?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Propane' FROM questions 
                             WHERE question_text = 'What is the IUPAC name of C3H8?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the IUPAC name of C3H8?', 'medium', 0, 'C3H8 is propane.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Propane' FROM questions 
                             WHERE question_text = 'What is the IUPAC name of C3H8?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Propene' FROM questions 
                             WHERE question_text = 'What is the IUPAC name of C3H8?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Cyclopropane' FROM questions 
                             WHERE question_text = 'What is the IUPAC name of C3H8?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Propyne' FROM questions 
                             WHERE question_text = 'What is the IUPAC name of C3H8?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which reaction is characteristic of alkanes?', 'medium', 1, 'Alkanes commonly undergo substitution.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Hydration' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Substitution' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Polymerization' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Addition' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which reaction is characteristic of alkanes?', 'medium', 2, 'Alkanes commonly undergo substitution.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Addition' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Hydration' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Substitution' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Polymerization' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which reaction is characteristic of alkanes?', 'medium', 3, 'Alkanes commonly undergo substitution.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Addition' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Hydration' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Polymerization' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Substitution' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which reaction is characteristic of alkenes?', 'medium', 0, 'Alkenes typically undergo addition.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Addition' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkenes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Neutralization' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkenes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Condensation' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkenes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Substitution' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkenes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which reaction is characteristic of alkenes?', 'medium', 1, 'Alkenes typically undergo addition.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Neutralization' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkenes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Addition' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkenes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Condensation' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkenes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Substitution' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkenes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which reaction is characteristic of alkenes?', 'medium', 2, 'Alkenes typically undergo addition.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Substitution' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkenes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Neutralization' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkenes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Addition' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkenes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Condensation' FROM questions 
                             WHERE question_text = 'Which reaction is characteristic of alkenes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is formed when ethene reacts with hydrogen?', 'medium', 3, 'Hydrogenation of ethene gives ethane.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Ethyne' FROM questions 
                             WHERE question_text = 'What is formed when ethene reacts with hydrogen?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Ethanol' FROM questions 
                             WHERE question_text = 'What is formed when ethene reacts with hydrogen?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Ethanal' FROM questions 
                             WHERE question_text = 'What is formed when ethene reacts with hydrogen?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Ethane' FROM questions 
                             WHERE question_text = 'What is formed when ethene reacts with hydrogen?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is formed when ethene reacts with hydrogen?', 'medium', 0, 'Hydrogenation of ethene gives ethane.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Ethane' FROM questions 
                             WHERE question_text = 'What is formed when ethene reacts with hydrogen?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Ethanal' FROM questions 
                             WHERE question_text = 'What is formed when ethene reacts with hydrogen?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Ethanol' FROM questions 
                             WHERE question_text = 'What is formed when ethene reacts with hydrogen?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Ethyne' FROM questions 
                             WHERE question_text = 'What is formed when ethene reacts with hydrogen?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is formed when ethene reacts with hydrogen?', 'medium', 1, 'Hydrogenation of ethene gives ethane.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Ethyne' FROM questions 
                             WHERE question_text = 'What is formed when ethene reacts with hydrogen?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Ethane' FROM questions 
                             WHERE question_text = 'What is formed when ethene reacts with hydrogen?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Ethanal' FROM questions 
                             WHERE question_text = 'What is formed when ethene reacts with hydrogen?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Ethanol' FROM questions 
                             WHERE question_text = 'What is formed when ethene reacts with hydrogen?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which test distinguishes alkenes from alkanes?', 'medium', 2, 'Alkenes decolorize bromine water.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Litmus test' FROM questions 
                             WHERE question_text = 'Which test distinguishes alkenes from alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Flame test' FROM questions 
                             WHERE question_text = 'Which test distinguishes alkenes from alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Bromine water decolorization' FROM questions 
                             WHERE question_text = 'Which test distinguishes alkenes from alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Silver mirror test' FROM questions 
                             WHERE question_text = 'Which test distinguishes alkenes from alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which test distinguishes alkenes from alkanes?', 'medium', 3, 'Alkenes decolorize bromine water.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Litmus test' FROM questions 
                             WHERE question_text = 'Which test distinguishes alkenes from alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Silver mirror test' FROM questions 
                             WHERE question_text = 'Which test distinguishes alkenes from alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Flame test' FROM questions 
                             WHERE question_text = 'Which test distinguishes alkenes from alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Bromine water decolorization' FROM questions 
                             WHERE question_text = 'Which test distinguishes alkenes from alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which test distinguishes alkenes from alkanes?', 'medium', 0, 'Alkenes decolorize bromine water.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Bromine water decolorization' FROM questions 
                             WHERE question_text = 'Which test distinguishes alkenes from alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Litmus test' FROM questions 
                             WHERE question_text = 'Which test distinguishes alkenes from alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Silver mirror test' FROM questions 
                             WHERE question_text = 'Which test distinguishes alkenes from alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Flame test' FROM questions 
                             WHERE question_text = 'Which test distinguishes alkenes from alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon can show chain isomerism?', 'medium', 1, 'Butane is the first alkane with chain isomers.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Propane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show chain isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Butane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show chain isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Ethane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show chain isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Methane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show chain isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon can show chain isomerism?', 'medium', 2, 'Butane is the first alkane with chain isomers.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Ethane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show chain isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Methane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show chain isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Butane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show chain isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Propane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show chain isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon can show chain isomerism?', 'medium', 3, 'Butane is the first alkane with chain isomers.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Methane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show chain isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Ethane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show chain isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Propane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show chain isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Butane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show chain isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which process converts long-chain hydrocarbons into shorter ones?', 'medium', 0, 'Cracking breaks larger hydrocarbons into smaller ones.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Cracking' FROM questions 
                             WHERE question_text = 'Which process converts long-chain hydrocarbons into shorter ones?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Polymerization' FROM questions 
                             WHERE question_text = 'Which process converts long-chain hydrocarbons into shorter ones?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Neutralization' FROM questions 
                             WHERE question_text = 'Which process converts long-chain hydrocarbons into shorter ones?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Hydrogenation' FROM questions 
                             WHERE question_text = 'Which process converts long-chain hydrocarbons into shorter ones?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which process converts long-chain hydrocarbons into shorter ones?', 'medium', 1, 'Cracking breaks larger hydrocarbons into smaller ones.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Polymerization' FROM questions 
                             WHERE question_text = 'Which process converts long-chain hydrocarbons into shorter ones?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Cracking' FROM questions 
                             WHERE question_text = 'Which process converts long-chain hydrocarbons into shorter ones?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Neutralization' FROM questions 
                             WHERE question_text = 'Which process converts long-chain hydrocarbons into shorter ones?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Hydrogenation' FROM questions 
                             WHERE question_text = 'Which process converts long-chain hydrocarbons into shorter ones?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which process converts long-chain hydrocarbons into shorter ones?', 'medium', 2, 'Cracking breaks larger hydrocarbons into smaller ones.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Hydrogenation' FROM questions 
                             WHERE question_text = 'Which process converts long-chain hydrocarbons into shorter ones?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Neutralization' FROM questions 
                             WHERE question_text = 'Which process converts long-chain hydrocarbons into shorter ones?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Cracking' FROM questions 
                             WHERE question_text = 'Which process converts long-chain hydrocarbons into shorter ones?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Polymerization' FROM questions 
                             WHERE question_text = 'Which process converts long-chain hydrocarbons into shorter ones?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Why are alkenes more reactive than alkanes?', 'medium', 3, 'The pi bond reacts more readily than a sigma bond.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'They have no sigma bonds.' FROM questions 
                             WHERE question_text = 'Why are alkenes more reactive than alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'They are aromatic.' FROM questions 
                             WHERE question_text = 'Why are alkenes more reactive than alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'They contain fewer carbons.' FROM questions 
                             WHERE question_text = 'Why are alkenes more reactive than alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Their pi bond is weaker and exposed.' FROM questions 
                             WHERE question_text = 'Why are alkenes more reactive than alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Why are alkenes more reactive than alkanes?', 'medium', 0, 'The pi bond reacts more readily than a sigma bond.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Their pi bond is weaker and exposed.' FROM questions 
                             WHERE question_text = 'Why are alkenes more reactive than alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'They have no sigma bonds.' FROM questions 
                             WHERE question_text = 'Why are alkenes more reactive than alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'They contain fewer carbons.' FROM questions 
                             WHERE question_text = 'Why are alkenes more reactive than alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'They are aromatic.' FROM questions 
                             WHERE question_text = 'Why are alkenes more reactive than alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Why are alkenes more reactive than alkanes?', 'medium', 1, 'The pi bond reacts more readily than a sigma bond.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'They contain fewer carbons.' FROM questions 
                             WHERE question_text = 'Why are alkenes more reactive than alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Their pi bond is weaker and exposed.' FROM questions 
                             WHERE question_text = 'Why are alkenes more reactive than alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'They have no sigma bonds.' FROM questions 
                             WHERE question_text = 'Why are alkenes more reactive than alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'They are aromatic.' FROM questions 
                             WHERE question_text = 'Why are alkenes more reactive than alkanes?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is produced during complete combustion of hydrocarbons?', 'medium', 2, 'Complete combustion yields carbon dioxide and water.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CO and H2' FROM questions 
                             WHERE question_text = 'What is produced during complete combustion of hydrocarbons?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'C and H2' FROM questions 
                             WHERE question_text = 'What is produced during complete combustion of hydrocarbons?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'CO2 and H2O' FROM questions 
                             WHERE question_text = 'What is produced during complete combustion of hydrocarbons?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'CO2 and H2' FROM questions 
                             WHERE question_text = 'What is produced during complete combustion of hydrocarbons?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is produced during complete combustion of hydrocarbons?', 'medium', 3, 'Complete combustion yields carbon dioxide and water.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CO and H2' FROM questions 
                             WHERE question_text = 'What is produced during complete combustion of hydrocarbons?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'CO2 and H2' FROM questions 
                             WHERE question_text = 'What is produced during complete combustion of hydrocarbons?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'C and H2' FROM questions 
                             WHERE question_text = 'What is produced during complete combustion of hydrocarbons?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'CO2 and H2O' FROM questions 
                             WHERE question_text = 'What is produced during complete combustion of hydrocarbons?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is produced during complete combustion of hydrocarbons?', 'medium', 0, 'Complete combustion yields carbon dioxide and water.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'CO2 and H2O' FROM questions 
                             WHERE question_text = 'What is produced during complete combustion of hydrocarbons?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'CO and H2' FROM questions 
                             WHERE question_text = 'What is produced during complete combustion of hydrocarbons?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'CO2 and H2' FROM questions 
                             WHERE question_text = 'What is produced during complete combustion of hydrocarbons?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'C and H2' FROM questions 
                             WHERE question_text = 'What is produced during complete combustion of hydrocarbons?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon undergoes polymerization to form polyethene?', 'medium', 1, 'Ethene forms polyethene by addition polymerization.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Methane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon undergoes polymerization to form polyethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Ethene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon undergoes polymerization to form polyethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Ethyne' FROM questions 
                             WHERE question_text = 'Which hydrocarbon undergoes polymerization to form polyethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Ethane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon undergoes polymerization to form polyethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon undergoes polymerization to form polyethene?', 'medium', 2, 'Ethene forms polyethene by addition polymerization.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Ethyne' FROM questions 
                             WHERE question_text = 'Which hydrocarbon undergoes polymerization to form polyethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Ethane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon undergoes polymerization to form polyethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Ethene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon undergoes polymerization to form polyethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Methane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon undergoes polymerization to form polyethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon undergoes polymerization to form polyethene?', 'medium', 3, 'Ethene forms polyethene by addition polymerization.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Ethyne' FROM questions 
                             WHERE question_text = 'Which hydrocarbon undergoes polymerization to form polyethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Ethane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon undergoes polymerization to form polyethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Methane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon undergoes polymerization to form polyethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Ethene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon undergoes polymerization to form polyethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon can show geometrical isomerism?', 'medium', 0, 'But-2-ene can exist as cis and trans isomers.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'But-2-ene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show geometrical isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Ethene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show geometrical isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'But-1-yne' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show geometrical isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Propane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show geometrical isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon can show geometrical isomerism?', 'medium', 1, 'But-2-ene can exist as cis and trans isomers.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Propane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show geometrical isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'But-2-ene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show geometrical isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'But-1-yne' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show geometrical isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Ethene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show geometrical isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon can show geometrical isomerism?', 'medium', 2, 'But-2-ene can exist as cis and trans isomers.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Ethene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show geometrical isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'But-1-yne' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show geometrical isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'But-2-ene' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show geometrical isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Propane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon can show geometrical isomerism?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which alkene is more stable?', 'hard', 3, 'Trans-but-2-ene has less steric repulsion.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'But-1-ene' FROM questions 
                             WHERE question_text = 'Which alkene is more stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Cis-but-2-ene' FROM questions 
                             WHERE question_text = 'Which alkene is more stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Propene' FROM questions 
                             WHERE question_text = 'Which alkene is more stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Trans-but-2-ene' FROM questions 
                             WHERE question_text = 'Which alkene is more stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which alkene is more stable?', 'hard', 0, 'Trans-but-2-ene has less steric repulsion.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Trans-but-2-ene' FROM questions 
                             WHERE question_text = 'Which alkene is more stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'But-1-ene' FROM questions 
                             WHERE question_text = 'Which alkene is more stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Cis-but-2-ene' FROM questions 
                             WHERE question_text = 'Which alkene is more stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Propene' FROM questions 
                             WHERE question_text = 'Which alkene is more stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which alkene is more stable?', 'hard', 1, 'Trans-but-2-ene has less steric repulsion.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Cis-but-2-ene' FROM questions 
                             WHERE question_text = 'Which alkene is more stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Trans-but-2-ene' FROM questions 
                             WHERE question_text = 'Which alkene is more stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'But-1-ene' FROM questions 
                             WHERE question_text = 'Which alkene is more stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Propene' FROM questions 
                             WHERE question_text = 'Which alkene is more stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which carbocation is most stable?', 'hard', 2, 'Tertiary carbocations are most stabilized.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Primary carbocation' FROM questions 
                             WHERE question_text = 'Which carbocation is most stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Vinyl carbocation' FROM questions 
                             WHERE question_text = 'Which carbocation is most stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Tertiary carbocation' FROM questions 
                             WHERE question_text = 'Which carbocation is most stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Methyl carbocation' FROM questions 
                             WHERE question_text = 'Which carbocation is most stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which carbocation is most stable?', 'hard', 3, 'Tertiary carbocations are most stabilized.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Vinyl carbocation' FROM questions 
                             WHERE question_text = 'Which carbocation is most stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Methyl carbocation' FROM questions 
                             WHERE question_text = 'Which carbocation is most stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Primary carbocation' FROM questions 
                             WHERE question_text = 'Which carbocation is most stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Tertiary carbocation' FROM questions 
                             WHERE question_text = 'Which carbocation is most stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which carbocation is most stable?', 'hard', 0, 'Tertiary carbocations are most stabilized.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Tertiary carbocation' FROM questions 
                             WHERE question_text = 'Which carbocation is most stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Primary carbocation' FROM questions 
                             WHERE question_text = 'Which carbocation is most stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Methyl carbocation' FROM questions 
                             WHERE question_text = 'Which carbocation is most stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Vinyl carbocation' FROM questions 
                             WHERE question_text = 'Which carbocation is most stable?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the major product when propene reacts with HBr without peroxide?', 'hard', 1, 'Normal HBr addition to propene follows Markovnikov rule.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Propane' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr without peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '2-bromopropane' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr without peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '1-bromopropane' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr without peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Propanol' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr without peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the major product when propene reacts with HBr without peroxide?', 'hard', 2, 'Normal HBr addition to propene follows Markovnikov rule.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '1-bromopropane' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr without peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Propane' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr without peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '2-bromopropane' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr without peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Propanol' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr without peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the major product when propene reacts with HBr without peroxide?', 'hard', 3, 'Normal HBr addition to propene follows Markovnikov rule.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Propane' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr without peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '1-bromopropane' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr without peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Propanol' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr without peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '2-bromopropane' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr without peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the major product when propene reacts with HBr in peroxide?', 'hard', 0, 'Peroxide effect gives anti-Markovnikov addition.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '1-bromopropane' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr in peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Propane' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr in peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '2-bromopropane' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr in peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Propan-2-ol' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr in peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the major product when propene reacts with HBr in peroxide?', 'hard', 1, 'Peroxide effect gives anti-Markovnikov addition.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '2-bromopropane' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr in peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '1-bromopropane' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr in peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Propan-2-ol' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr in peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Propane' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr in peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the major product when propene reacts with HBr in peroxide?', 'hard', 2, 'Peroxide effect gives anti-Markovnikov addition.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '2-bromopropane' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr in peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Propane' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr in peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '1-bromopropane' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr in peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Propan-2-ol' FROM questions 
                             WHERE question_text = 'What is the major product when propene reacts with HBr in peroxide?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Why does benzene resist addition reactions?', 'hard', 3, 'Benzene prefers substitution to keep aromaticity.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Benzene is ionic.' FROM questions 
                             WHERE question_text = 'Why does benzene resist addition reactions?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Benzene has no pi electrons.' FROM questions 
                             WHERE question_text = 'Why does benzene resist addition reactions?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Benzene has only sigma bonds.' FROM questions 
                             WHERE question_text = 'Why does benzene resist addition reactions?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Addition would destroy aromatic stabilization.' FROM questions 
                             WHERE question_text = 'Why does benzene resist addition reactions?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Why does benzene resist addition reactions?', 'hard', 0, 'Benzene prefers substitution to keep aromaticity.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Addition would destroy aromatic stabilization.' FROM questions 
                             WHERE question_text = 'Why does benzene resist addition reactions?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Benzene has no pi electrons.' FROM questions 
                             WHERE question_text = 'Why does benzene resist addition reactions?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Benzene is ionic.' FROM questions 
                             WHERE question_text = 'Why does benzene resist addition reactions?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Benzene has only sigma bonds.' FROM questions 
                             WHERE question_text = 'Why does benzene resist addition reactions?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Why does benzene resist addition reactions?', 'hard', 1, 'Benzene prefers substitution to keep aromaticity.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Benzene is ionic.' FROM questions 
                             WHERE question_text = 'Why does benzene resist addition reactions?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Addition would destroy aromatic stabilization.' FROM questions 
                             WHERE question_text = 'Why does benzene resist addition reactions?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Benzene has no pi electrons.' FROM questions 
                             WHERE question_text = 'Why does benzene resist addition reactions?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Benzene has only sigma bonds.' FROM questions 
                             WHERE question_text = 'Why does benzene resist addition reactions?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which reaction is typical for benzene?', 'hard', 2, 'Benzene usually undergoes electrophilic substitution.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Nucleophilic addition' FROM questions 
                             WHERE question_text = 'Which reaction is typical for benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Free-radical polymerization' FROM questions 
                             WHERE question_text = 'Which reaction is typical for benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Electrophilic substitution' FROM questions 
                             WHERE question_text = 'Which reaction is typical for benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Hydration' FROM questions 
                             WHERE question_text = 'Which reaction is typical for benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which reaction is typical for benzene?', 'hard', 3, 'Benzene usually undergoes electrophilic substitution.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Free-radical polymerization' FROM questions 
                             WHERE question_text = 'Which reaction is typical for benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Nucleophilic addition' FROM questions 
                             WHERE question_text = 'Which reaction is typical for benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Hydration' FROM questions 
                             WHERE question_text = 'Which reaction is typical for benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Electrophilic substitution' FROM questions 
                             WHERE question_text = 'Which reaction is typical for benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which reaction is typical for benzene?', 'hard', 0, 'Benzene usually undergoes electrophilic substitution.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Electrophilic substitution' FROM questions 
                             WHERE question_text = 'Which reaction is typical for benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Hydration' FROM questions 
                             WHERE question_text = 'Which reaction is typical for benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Nucleophilic addition' FROM questions 
                             WHERE question_text = 'Which reaction is typical for benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Free-radical polymerization' FROM questions 
                             WHERE question_text = 'Which reaction is typical for benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which intermediate forms during nitration of benzene?', 'hard', 1, 'The nitrating mixture generates nitronium ion.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Bromide radical' FROM questions 
                             WHERE question_text = 'Which intermediate forms during nitration of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Nitronium ion' FROM questions 
                             WHERE question_text = 'Which intermediate forms during nitration of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Hydroxide ion' FROM questions 
                             WHERE question_text = 'Which intermediate forms during nitration of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Methyl cation' FROM questions 
                             WHERE question_text = 'Which intermediate forms during nitration of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which intermediate forms during nitration of benzene?', 'hard', 2, 'The nitrating mixture generates nitronium ion.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Hydroxide ion' FROM questions 
                             WHERE question_text = 'Which intermediate forms during nitration of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Bromide radical' FROM questions 
                             WHERE question_text = 'Which intermediate forms during nitration of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Nitronium ion' FROM questions 
                             WHERE question_text = 'Which intermediate forms during nitration of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Methyl cation' FROM questions 
                             WHERE question_text = 'Which intermediate forms during nitration of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which intermediate forms during nitration of benzene?', 'hard', 3, 'The nitrating mixture generates nitronium ion.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Methyl cation' FROM questions 
                             WHERE question_text = 'Which intermediate forms during nitration of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Bromide radical' FROM questions 
                             WHERE question_text = 'Which intermediate forms during nitration of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Hydroxide ion' FROM questions 
                             WHERE question_text = 'Which intermediate forms during nitration of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Nitronium ion' FROM questions 
                             WHERE question_text = 'Which intermediate forms during nitration of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Why is ethyne more acidic than ethene?', 'hard', 0, 'sp carbon holds negative charge more effectively.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Its conjugate base is stabilized by sp carbon.' FROM questions 
                             WHERE question_text = 'Why is ethyne more acidic than ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Ethyne has no pi bonds.' FROM questions 
                             WHERE question_text = 'Why is ethyne more acidic than ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Ethene is aromatic.' FROM questions 
                             WHERE question_text = 'Why is ethyne more acidic than ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Ethene forms only ionic bonds.' FROM questions 
                             WHERE question_text = 'Why is ethyne more acidic than ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Why is ethyne more acidic than ethene?', 'hard', 1, 'sp carbon holds negative charge more effectively.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Ethene is aromatic.' FROM questions 
                             WHERE question_text = 'Why is ethyne more acidic than ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Its conjugate base is stabilized by sp carbon.' FROM questions 
                             WHERE question_text = 'Why is ethyne more acidic than ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Ethyne has no pi bonds.' FROM questions 
                             WHERE question_text = 'Why is ethyne more acidic than ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Ethene forms only ionic bonds.' FROM questions 
                             WHERE question_text = 'Why is ethyne more acidic than ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Why is ethyne more acidic than ethene?', 'hard', 2, 'sp carbon holds negative charge more effectively.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Ethyne has no pi bonds.' FROM questions 
                             WHERE question_text = 'Why is ethyne more acidic than ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Ethene forms only ionic bonds.' FROM questions 
                             WHERE question_text = 'Why is ethyne more acidic than ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Its conjugate base is stabilized by sp carbon.' FROM questions 
                             WHERE question_text = 'Why is ethyne more acidic than ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Ethene is aromatic.' FROM questions 
                             WHERE question_text = 'Why is ethyne more acidic than ethene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the bond angle around each carbon in ethyne?', 'hard', 3, 'sp-hybridized carbon gives a linear angle.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '109.5�' FROM questions 
                             WHERE question_text = 'What is the bond angle around each carbon in ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '120�' FROM questions 
                             WHERE question_text = 'What is the bond angle around each carbon in ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '104.5�' FROM questions 
                             WHERE question_text = 'What is the bond angle around each carbon in ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '180�' FROM questions 
                             WHERE question_text = 'What is the bond angle around each carbon in ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the bond angle around each carbon in ethyne?', 'hard', 0, 'sp-hybridized carbon gives a linear angle.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '180�' FROM questions 
                             WHERE question_text = 'What is the bond angle around each carbon in ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '120�' FROM questions 
                             WHERE question_text = 'What is the bond angle around each carbon in ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '109.5�' FROM questions 
                             WHERE question_text = 'What is the bond angle around each carbon in ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '104.5�' FROM questions 
                             WHERE question_text = 'What is the bond angle around each carbon in ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the bond angle around each carbon in ethyne?', 'hard', 1, 'sp-hybridized carbon gives a linear angle.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '109.5�' FROM questions 
                             WHERE question_text = 'What is the bond angle around each carbon in ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '180�' FROM questions 
                             WHERE question_text = 'What is the bond angle around each carbon in ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '120�' FROM questions 
                             WHERE question_text = 'What is the bond angle around each carbon in ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '104.5�' FROM questions 
                             WHERE question_text = 'What is the bond angle around each carbon in ethyne?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the major product of complete hydrogenation of benzene?', 'hard', 2, 'Hydrogenation saturates the aromatic ring to cyclohexane.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Cyclohexene' FROM questions 
                             WHERE question_text = 'What is the major product of complete hydrogenation of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Hexane' FROM questions 
                             WHERE question_text = 'What is the major product of complete hydrogenation of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Cyclohexane' FROM questions 
                             WHERE question_text = 'What is the major product of complete hydrogenation of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Phenol' FROM questions 
                             WHERE question_text = 'What is the major product of complete hydrogenation of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the major product of complete hydrogenation of benzene?', 'hard', 3, 'Hydrogenation saturates the aromatic ring to cyclohexane.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Phenol' FROM questions 
                             WHERE question_text = 'What is the major product of complete hydrogenation of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Hexane' FROM questions 
                             WHERE question_text = 'What is the major product of complete hydrogenation of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Cyclohexene' FROM questions 
                             WHERE question_text = 'What is the major product of complete hydrogenation of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Cyclohexane' FROM questions 
                             WHERE question_text = 'What is the major product of complete hydrogenation of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'What is the major product of complete hydrogenation of benzene?', 'hard', 0, 'Hydrogenation saturates the aromatic ring to cyclohexane.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Cyclohexane' FROM questions 
                             WHERE question_text = 'What is the major product of complete hydrogenation of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Cyclohexene' FROM questions 
                             WHERE question_text = 'What is the major product of complete hydrogenation of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Hexane' FROM questions 
                             WHERE question_text = 'What is the major product of complete hydrogenation of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Phenol' FROM questions 
                             WHERE question_text = 'What is the major product of complete hydrogenation of benzene?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon has the highest octane rating generally?', 'hard', 1, 'Branched alkanes typically have higher octane number.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'A straight-chain alkane of same formula' FROM questions 
                             WHERE question_text = 'Which hydrocarbon has the highest octane rating generally?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'A branched alkane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon has the highest octane rating generally?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Methane only' FROM questions 
                             WHERE question_text = 'Which hydrocarbon has the highest octane rating generally?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'A terminal alkyne' FROM questions 
                             WHERE question_text = 'Which hydrocarbon has the highest octane rating generally?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon has the highest octane rating generally?', 'hard', 2, 'Branched alkanes typically have higher octane number.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'A straight-chain alkane of same formula' FROM questions 
                             WHERE question_text = 'Which hydrocarbon has the highest octane rating generally?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'A terminal alkyne' FROM questions 
                             WHERE question_text = 'Which hydrocarbon has the highest octane rating generally?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'A branched alkane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon has the highest octane rating generally?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Methane only' FROM questions 
                             WHERE question_text = 'Which hydrocarbon has the highest octane rating generally?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('195513fb-76cf-4c92-9739-7248a3accb6d', 'Which hydrocarbon has the highest octane rating generally?', 'hard', 3, 'Branched alkanes typically have higher octane number.', 10)
                     ON CONFLICT (question_text, chapter_id) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Methane only' FROM questions 
                             WHERE question_text = 'Which hydrocarbon has the highest octane rating generally?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'A terminal alkyne' FROM questions 
                             WHERE question_text = 'Which hydrocarbon has the highest octane rating generally?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'A straight-chain alkane of same formula' FROM questions 
                             WHERE question_text = 'Which hydrocarbon has the highest octane rating generally?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'A branched alkane' FROM questions 
                             WHERE question_text = 'Which hydrocarbon has the highest octane rating generally?' AND chapter_id = '195513fb-76cf-4c92-9739-7248a3accb6d'
                             ON CONFLICT (question_id, option_index) DO NOTHING;
