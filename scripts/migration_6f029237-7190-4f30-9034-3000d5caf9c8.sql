INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Hydrogen?', 'easy', 0, 'Hydrogen has atomic number 1.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '1' FROM questions 
                             WHERE question_text = 'What is the atomic number of Hydrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '4' FROM questions 
                             WHERE question_text = 'What is the atomic number of Hydrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '2' FROM questions 
                             WHERE question_text = 'What is the atomic number of Hydrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '3' FROM questions 
                             WHERE question_text = 'What is the atomic number of Hydrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Hydrogen?', 'easy', 1, 'Hydrogen is represented by H.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Hydrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'H' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Hydrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'He' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Hydrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Hydrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Helium?', 'easy', 2, 'Helium has atomic number 2.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '4' FROM questions 
                             WHERE question_text = 'What is the atomic number of Helium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '5' FROM questions 
                             WHERE question_text = 'What is the atomic number of Helium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '2' FROM questions 
                             WHERE question_text = 'What is the atomic number of Helium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '3' FROM questions 
                             WHERE question_text = 'What is the atomic number of Helium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Helium?', 'easy', 3, 'Helium is represented by He.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Helium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Helium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Helium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'He' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Helium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Lithium?', 'easy', 0, 'Lithium has atomic number 3.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '3' FROM questions 
                             WHERE question_text = 'What is the atomic number of Lithium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '5' FROM questions 
                             WHERE question_text = 'What is the atomic number of Lithium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '6' FROM questions 
                             WHERE question_text = 'What is the atomic number of Lithium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '4' FROM questions 
                             WHERE question_text = 'What is the atomic number of Lithium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Lithium?', 'easy', 1, 'Lithium is represented by Li.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'C' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Lithium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Lithium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Lithium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Lithium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Beryllium?', 'easy', 2, 'Beryllium has atomic number 4.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '5' FROM questions 
                             WHERE question_text = 'What is the atomic number of Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '6' FROM questions 
                             WHERE question_text = 'What is the atomic number of Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '4' FROM questions 
                             WHERE question_text = 'What is the atomic number of Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '7' FROM questions 
                             WHERE question_text = 'What is the atomic number of Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Beryllium?', 'easy', 3, 'Beryllium is represented by Be.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'N' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'C' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Boron?', 'easy', 0, 'Boron has atomic number 5.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '5' FROM questions 
                             WHERE question_text = 'What is the atomic number of Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '7' FROM questions 
                             WHERE question_text = 'What is the atomic number of Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '6' FROM questions 
                             WHERE question_text = 'What is the atomic number of Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '8' FROM questions 
                             WHERE question_text = 'What is the atomic number of Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Boron?', 'easy', 1, 'Boron is represented by B.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'N' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'C' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'O' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Carbon?', 'easy', 2, 'Carbon has atomic number 6.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '9' FROM questions 
                             WHERE question_text = 'What is the atomic number of Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '8' FROM questions 
                             WHERE question_text = 'What is the atomic number of Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '6' FROM questions 
                             WHERE question_text = 'What is the atomic number of Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '7' FROM questions 
                             WHERE question_text = 'What is the atomic number of Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Carbon?', 'easy', 3, 'Carbon is represented by C.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'H' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'He' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'C' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Nitrogen?', 'easy', 0, 'Nitrogen has atomic number 7.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '7' FROM questions 
                             WHERE question_text = 'What is the atomic number of Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '10' FROM questions 
                             WHERE question_text = 'What is the atomic number of Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '9' FROM questions 
                             WHERE question_text = 'What is the atomic number of Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '8' FROM questions 
                             WHERE question_text = 'What is the atomic number of Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Nitrogen?', 'easy', 1, 'Nitrogen is represented by N.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'N' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'He' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Oxygen?', 'easy', 2, 'Oxygen has atomic number 8.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '9' FROM questions 
                             WHERE question_text = 'What is the atomic number of Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '11' FROM questions 
                             WHERE question_text = 'What is the atomic number of Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '8' FROM questions 
                             WHERE question_text = 'What is the atomic number of Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '10' FROM questions 
                             WHERE question_text = 'What is the atomic number of Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Oxygen?', 'easy', 3, 'Oxygen is represented by O.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'O' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Sodium?', 'easy', 0, 'Sodium has atomic number 11.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '11' FROM questions 
                             WHERE question_text = 'What is the atomic number of Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '14' FROM questions 
                             WHERE question_text = 'What is the atomic number of Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '12' FROM questions 
                             WHERE question_text = 'What is the atomic number of Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '13' FROM questions 
                             WHERE question_text = 'What is the atomic number of Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Sodium?', 'easy', 1, 'Sodium is represented by Na.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Na' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'C' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Magnesium?', 'easy', 2, 'Magnesium has atomic number 12.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '13' FROM questions 
                             WHERE question_text = 'What is the atomic number of Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '15' FROM questions 
                             WHERE question_text = 'What is the atomic number of Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '12' FROM questions 
                             WHERE question_text = 'What is the atomic number of Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '14' FROM questions 
                             WHERE question_text = 'What is the atomic number of Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Magnesium?', 'easy', 3, 'Magnesium is represented by Mg.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'N' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'C' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Mg' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Aluminium?', 'easy', 0, 'Aluminium has atomic number 13.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '13' FROM questions 
                             WHERE question_text = 'What is the atomic number of Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '15' FROM questions 
                             WHERE question_text = 'What is the atomic number of Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '16' FROM questions 
                             WHERE question_text = 'What is the atomic number of Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '14' FROM questions 
                             WHERE question_text = 'What is the atomic number of Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Aluminium?', 'easy', 1, 'Aluminium is represented by Al.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'H' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Al' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'He' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Silicon?', 'easy', 2, 'Silicon has atomic number 14.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '15' FROM questions 
                             WHERE question_text = 'What is the atomic number of Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '17' FROM questions 
                             WHERE question_text = 'What is the atomic number of Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '14' FROM questions 
                             WHERE question_text = 'What is the atomic number of Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '16' FROM questions 
                             WHERE question_text = 'What is the atomic number of Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Silicon?', 'easy', 3, 'Silicon is represented by Si.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'He' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Si' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Phosphorus?', 'easy', 0, 'Phosphorus has atomic number 15.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '15' FROM questions 
                             WHERE question_text = 'What is the atomic number of Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '18' FROM questions 
                             WHERE question_text = 'What is the atomic number of Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '16' FROM questions 
                             WHERE question_text = 'What is the atomic number of Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '17' FROM questions 
                             WHERE question_text = 'What is the atomic number of Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Phosphorus?', 'easy', 1, 'Phosphorus is represented by P.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'P' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Sulfur?', 'easy', 2, 'Sulfur has atomic number 16.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '18' FROM questions 
                             WHERE question_text = 'What is the atomic number of Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '19' FROM questions 
                             WHERE question_text = 'What is the atomic number of Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '16' FROM questions 
                             WHERE question_text = 'What is the atomic number of Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '17' FROM questions 
                             WHERE question_text = 'What is the atomic number of Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Sulfur?', 'easy', 3, 'Sulfur is represented by S.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'C' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'S' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Chlorine?', 'easy', 0, 'Chlorine has atomic number 17.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '17' FROM questions 
                             WHERE question_text = 'What is the atomic number of Chlorine?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '18' FROM questions 
                             WHERE question_text = 'What is the atomic number of Chlorine?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '20' FROM questions 
                             WHERE question_text = 'What is the atomic number of Chlorine?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '19' FROM questions 
                             WHERE question_text = 'What is the atomic number of Chlorine?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Chlorine?', 'easy', 1, 'Chlorine is represented by Cl.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'C' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Chlorine?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Cl' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Chlorine?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'N' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Chlorine?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'B' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Chlorine?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Potassium?', 'easy', 2, 'Potassium has atomic number 19.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '21' FROM questions 
                             WHERE question_text = 'What is the atomic number of Potassium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '20' FROM questions 
                             WHERE question_text = 'What is the atomic number of Potassium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '19' FROM questions 
                             WHERE question_text = 'What is the atomic number of Potassium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '22' FROM questions 
                             WHERE question_text = 'What is the atomic number of Potassium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Potassium?', 'easy', 3, 'Potassium is represented by K.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Potassium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'H' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Potassium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'He' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Potassium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'K' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Potassium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the atomic number of Calcium?', 'easy', 0, 'Calcium has atomic number 20.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, '20' FROM questions 
                             WHERE question_text = 'What is the atomic number of Calcium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, '22' FROM questions 
                             WHERE question_text = 'What is the atomic number of Calcium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, '21' FROM questions 
                             WHERE question_text = 'What is the atomic number of Calcium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, '23' FROM questions 
                             WHERE question_text = 'What is the atomic number of Calcium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'What is the chemical symbol for Calcium?', 'easy', 1, 'Calcium is represented by Ca.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Be' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Calcium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Ca' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Calcium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Li' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Calcium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'He' FROM questions 
                             WHERE question_text = 'What is the chemical symbol for Calcium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Hydrogen belong to?', 'medium', 2, 'Hydrogen is placed in Group 1.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Hydrogen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Hydrogen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 1' FROM questions 
                             WHERE question_text = 'Which group does Hydrogen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Hydrogen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Helium belong to?', 'medium', 3, 'Helium is placed in Group 18.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Helium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Helium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Helium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 18' FROM questions 
                             WHERE question_text = 'Which group does Helium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Lithium belong to?', 'medium', 0, 'Lithium is placed in Group 1.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 1' FROM questions 
                             WHERE question_text = 'Which group does Lithium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Lithium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Lithium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Lithium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Beryllium belong to?', 'medium', 1, 'Beryllium is placed in Group 2.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Beryllium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 2' FROM questions 
                             WHERE question_text = 'Which group does Beryllium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Beryllium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Beryllium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Boron belong to?', 'medium', 2, 'Boron is placed in Group 13.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Boron belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Boron belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 13' FROM questions 
                             WHERE question_text = 'Which group does Boron belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Boron belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Carbon belong to?', 'medium', 3, 'Carbon is placed in Group 14.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Carbon belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Carbon belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Carbon belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 14' FROM questions 
                             WHERE question_text = 'Which group does Carbon belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Nitrogen belong to?', 'medium', 0, 'Nitrogen is placed in Group 15.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Nitrogen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Nitrogen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Nitrogen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 14' FROM questions 
                             WHERE question_text = 'Which group does Nitrogen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Oxygen belong to?', 'medium', 1, 'Oxygen is placed in Group 16.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Oxygen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Oxygen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Oxygen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 14' FROM questions 
                             WHERE question_text = 'Which group does Oxygen belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Sodium belong to?', 'medium', 2, 'Sodium is placed in Group 1.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Sodium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Sodium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 1' FROM questions 
                             WHERE question_text = 'Which group does Sodium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Sodium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Magnesium belong to?', 'medium', 3, 'Magnesium is placed in Group 2.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Magnesium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Magnesium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Magnesium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 2' FROM questions 
                             WHERE question_text = 'Which group does Magnesium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which group does Aluminium belong to?', 'medium', 0, 'Aluminium is placed in Group 13.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Group 13' FROM questions 
                             WHERE question_text = 'Which group does Aluminium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Group 17' FROM questions 
                             WHERE question_text = 'Which group does Aluminium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Group 16' FROM questions 
                             WHERE question_text = 'Which group does Aluminium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Group 15' FROM questions 
                             WHERE question_text = 'Which group does Aluminium belong to?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Beryllium?', 'medium', 1, 'Beryllium is found in Period 2.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Beryllium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Boron?', 'medium', 2, 'Boron is found in Period 2.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Boron?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Carbon?', 'medium', 3, 'Carbon is found in Period 2.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Carbon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Nitrogen?', 'medium', 0, 'Nitrogen is found in Period 2.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Nitrogen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Oxygen?', 'medium', 1, 'Oxygen is found in Period 2.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Oxygen?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Sodium?', 'medium', 2, 'Sodium is found in Period 3.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Sodium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Magnesium?', 'medium', 3, 'Magnesium is found in Period 3.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Magnesium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Aluminium?', 'medium', 0, 'Aluminium is found in Period 3.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Aluminium?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Silicon?', 'medium', 1, 'Silicon is found in Period 3.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Silicon?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Phosphorus?', 'medium', 2, 'Phosphorus is found in Period 3.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Phosphorus?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which period contains Sulfur?', 'medium', 3, 'Sulfur is found in Period 3.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Period 2' FROM questions 
                             WHERE question_text = 'Which period contains Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Period 1' FROM questions 
                             WHERE question_text = 'Which period contains Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Period 4' FROM questions 
                             WHERE question_text = 'Which period contains Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Period 3' FROM questions 
                             WHERE question_text = 'Which period contains Sulfur?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Nitrogen best classified?', 'medium', 0, 'Nitrogen is a non-metal.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'non-metal' FROM questions 
                             WHERE question_text = 'How is Nitrogen best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'halogen' FROM questions 
                             WHERE question_text = 'How is Nitrogen best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Nitrogen best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'metal' FROM questions 
                             WHERE question_text = 'How is Nitrogen best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Oxygen best classified?', 'medium', 1, 'Oxygen is a non-metal.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Oxygen best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'non-metal' FROM questions 
                             WHERE question_text = 'How is Oxygen best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'halogen' FROM questions 
                             WHERE question_text = 'How is Oxygen best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'metal' FROM questions 
                             WHERE question_text = 'How is Oxygen best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Sodium best classified?', 'medium', 2, 'Sodium is a alkali metal.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Sodium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'metal' FROM questions 
                             WHERE question_text = 'How is Sodium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'alkali metal' FROM questions 
                             WHERE question_text = 'How is Sodium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'halogen' FROM questions 
                             WHERE question_text = 'How is Sodium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Magnesium best classified?', 'medium', 3, 'Magnesium is a alkaline earth metal.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'metal' FROM questions 
                             WHERE question_text = 'How is Magnesium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'halogen' FROM questions 
                             WHERE question_text = 'How is Magnesium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Magnesium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'alkaline earth metal' FROM questions 
                             WHERE question_text = 'How is Magnesium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Aluminium best classified?', 'medium', 0, 'Aluminium is a metal.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'metal' FROM questions 
                             WHERE question_text = 'How is Aluminium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Aluminium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'halogen' FROM questions 
                             WHERE question_text = 'How is Aluminium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'alkaline earth metal' FROM questions 
                             WHERE question_text = 'How is Aluminium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Silicon best classified?', 'medium', 1, 'Silicon is a metalloid.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'alkaline earth metal' FROM questions 
                             WHERE question_text = 'How is Silicon best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Silicon best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'halogen' FROM questions 
                             WHERE question_text = 'How is Silicon best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'metal' FROM questions 
                             WHERE question_text = 'How is Silicon best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Phosphorus best classified?', 'medium', 2, 'Phosphorus is a non-metal.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Phosphorus best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'metal' FROM questions 
                             WHERE question_text = 'How is Phosphorus best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'non-metal' FROM questions 
                             WHERE question_text = 'How is Phosphorus best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'halogen' FROM questions 
                             WHERE question_text = 'How is Phosphorus best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Sulfur best classified?', 'medium', 3, 'Sulfur is a non-metal.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Sulfur best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'metal' FROM questions 
                             WHERE question_text = 'How is Sulfur best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'halogen' FROM questions 
                             WHERE question_text = 'How is Sulfur best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'non-metal' FROM questions 
                             WHERE question_text = 'How is Sulfur best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Chlorine best classified?', 'medium', 0, 'Chlorine is a halogen.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'halogen' FROM questions 
                             WHERE question_text = 'How is Chlorine best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Chlorine best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'metal' FROM questions 
                             WHERE question_text = 'How is Chlorine best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'alkaline earth metal' FROM questions 
                             WHERE question_text = 'How is Chlorine best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Potassium best classified?', 'medium', 1, 'Potassium is a alkali metal.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'metal' FROM questions 
                             WHERE question_text = 'How is Potassium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'alkali metal' FROM questions 
                             WHERE question_text = 'How is Potassium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'halogen' FROM questions 
                             WHERE question_text = 'How is Potassium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Potassium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'How is Calcium best classified?', 'medium', 2, 'Calcium is a alkaline earth metal.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'metal' FROM questions 
                             WHERE question_text = 'How is Calcium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'halogen' FROM questions 
                             WHERE question_text = 'How is Calcium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'alkaline earth metal' FROM questions 
                             WHERE question_text = 'How is Calcium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'metalloid' FROM questions 
                             WHERE question_text = 'How is Calcium best classified?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why is Aluminium lower than Magnesium in first ionization energy?', 'hard', 3, 'Aluminium loses a higher-energy 3p electron.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'It is in Group 18' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'It has no valence electrons.' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'It is a noble gas.' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Its 3p electron is easier to remove.' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why is Aluminium lower than Magnesium in first ionization energy?', 'hard', 0, 'Aluminium loses a higher-energy 3p electron.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Its 3p electron is easier to remove.' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'It has no valence electrons.' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'It is a noble gas.' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'It is in Group 18' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why is Aluminium lower than Magnesium in first ionization energy?', 'hard', 1, 'Aluminium loses a higher-energy 3p electron.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'It has no valence electrons.' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Its 3p electron is easier to remove.' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'It is a noble gas.' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'It is in Group 18' FROM questions 
                             WHERE question_text = 'Why is Aluminium lower than Magnesium in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why is oxygen lower than nitrogen in first ionization energy?', 'hard', 2, 'Oxygen has one paired p electron, making removal easier.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Nitrogen is metallic.' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Nitrogen is larger' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Paired-electron repulsion exists in oxygen.' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Oxygen has no p electrons.' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why is oxygen lower than nitrogen in first ionization energy?', 'hard', 3, 'Oxygen has one paired p electron, making removal easier.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Oxygen has no p electrons.' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Nitrogen is metallic.' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Nitrogen is larger' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Paired-electron repulsion exists in oxygen.' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why is oxygen lower than nitrogen in first ionization energy?', 'hard', 0, 'Oxygen has one paired p electron, making removal easier.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Paired-electron repulsion exists in oxygen.' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Nitrogen is metallic.' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Nitrogen is larger' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Oxygen has no p electrons.' FROM questions 
                             WHERE question_text = 'Why is oxygen lower than nitrogen in first ionization energy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which pair shows diagonal relationship?', 'hard', 1, 'Lithium and Magnesium share a classic diagonal relationship.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Sodium and Potassium' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Lithium and Magnesium' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Chlorine and Bromine' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Beryllium and Boron' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which pair shows diagonal relationship?', 'hard', 2, 'Lithium and Magnesium share a classic diagonal relationship.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Sodium and Potassium' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Chlorine and Bromine' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Lithium and Magnesium' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Beryllium and Boron' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which pair shows diagonal relationship?', 'hard', 3, 'Lithium and Magnesium share a classic diagonal relationship.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Beryllium and Boron' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Sodium and Potassium' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Chlorine and Bromine' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Lithium and Magnesium' FROM questions 
                             WHERE question_text = 'Which pair shows diagonal relationship?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which pair has similar radii due to lanthanide contraction?', 'hard', 0, 'Lanthanide contraction makes Hf close in size to Zr.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Zirconium and Hafnium' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Scandium and Yttrium' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Titanium and Vanadium' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Iron and Cobalt' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which pair has similar radii due to lanthanide contraction?', 'hard', 1, 'Lanthanide contraction makes Hf close in size to Zr.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Scandium and Yttrium' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Zirconium and Hafnium' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Iron and Cobalt' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Titanium and Vanadium' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which pair has similar radii due to lanthanide contraction?', 'hard', 2, 'Lanthanide contraction makes Hf close in size to Zr.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Titanium and Vanadium' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Scandium and Yttrium' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Zirconium and Hafnium' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Iron and Cobalt' FROM questions 
                             WHERE question_text = 'Which pair has similar radii due to lanthanide contraction?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why are noble gases unreactive?', 'hard', 3, 'A filled valence shell makes noble gases stable.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'They have weak nuclei' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'They lack electrons.' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'They are all metals.' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'They have filled valence shells.' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why are noble gases unreactive?', 'hard', 0, 'A filled valence shell makes noble gases stable.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'They have filled valence shells.' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'They are all metals.' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'They lack electrons.' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'They have weak nuclei' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why are noble gases unreactive?', 'hard', 1, 'A filled valence shell makes noble gases stable.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'They are all metals.' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'They have filled valence shells.' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'They have weak nuclei' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'They lack electrons.' FROM questions 
                             WHERE question_text = 'Why are noble gases unreactive?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which has the greatest effective nuclear charge on valence electrons?', 'hard', 2, 'Across Period 3, effective nuclear charge increases.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Magnesium' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Sodium' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Chlorine' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Aluminium' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which has the greatest effective nuclear charge on valence electrons?', 'hard', 3, 'Across Period 3, effective nuclear charge increases.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Aluminium' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Sodium' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Magnesium' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Chlorine' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which has the greatest effective nuclear charge on valence electrons?', 'hard', 0, 'Across Period 3, effective nuclear charge increases.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Chlorine' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Sodium' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Aluminium' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Magnesium' FROM questions 
                             WHERE question_text = 'Which has the greatest effective nuclear charge on valence electrons?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which element has the strongest shielding here?', 'hard', 1, 'Potassium has the most inner shells causing shielding.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Beryllium' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Potassium' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Lithium' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Boron' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which element has the strongest shielding here?', 'hard', 2, 'Potassium has the most inner shells causing shielding.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Beryllium' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Lithium' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Potassium' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Boron' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which element has the strongest shielding here?', 'hard', 3, 'Potassium has the most inner shells causing shielding.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Boron' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Lithium' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Beryllium' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Potassium' FROM questions 
                             WHERE question_text = 'Which element has the strongest shielding here?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why do halogens have high electron affinity?', 'hard', 0, 'Halogens strongly attract one more electron.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'They need one electron to complete the shell.' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'They already have complete octets.' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'They are highly metallic.' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'They are noble gases' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why do halogens have high electron affinity?', 'hard', 1, 'Halogens strongly attract one more electron.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'They already have complete octets.' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'They need one electron to complete the shell.' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'They are noble gases' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'They are highly metallic.' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Why do halogens have high electron affinity?', 'hard', 2, 'Halogens strongly attract one more electron.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'They are highly metallic.' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'They already have complete octets.' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'They need one electron to complete the shell.' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'They are noble gases' FROM questions 
                             WHERE question_text = 'Why do halogens have high electron affinity?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which Group 2 element has highest first ionization enthalpy?', 'hard', 3, 'Beryllium is the smallest Group 2 element.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Strontium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Magnesium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Calcium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Beryllium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which Group 2 element has highest first ionization enthalpy?', 'hard', 0, 'Beryllium is the smallest Group 2 element.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Beryllium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Magnesium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Strontium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Calcium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which Group 2 element has highest first ionization enthalpy?', 'hard', 1, 'Beryllium is the smallest Group 2 element.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Calcium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Beryllium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Magnesium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Strontium' FROM questions 
                             WHERE question_text = 'Which Group 2 element has highest first ionization enthalpy?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which property decreases across a period?', 'hard', 2, 'Atomic radius decreases left to right.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Electronegativity' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Ionization energy' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Atomic radius' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Effective nuclear charge' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which property decreases across a period?', 'hard', 3, 'Atomic radius decreases left to right.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Ionization energy' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Effective nuclear charge' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Electronegativity' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Atomic radius' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which property decreases across a period?', 'hard', 0, 'Atomic radius decreases left to right.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Atomic radius' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Effective nuclear charge' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Electronegativity' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Ionization energy' FROM questions 
                             WHERE question_text = 'Which property decreases across a period?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which species is smallest among isoelectronic ions?', 'hard', 1, 'Higher nuclear charge gives smaller radius in isoelectronic species.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Na+' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Mg2+' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Ne' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'F-' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which species is smallest among isoelectronic ions?', 'hard', 2, 'Higher nuclear charge gives smaller radius in isoelectronic species.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'Na+' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'F-' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Mg2+' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Ne' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO questions (chapter_id, question_text, difficulty, correct_index, explanation, xp_value) 
                     VALUES ('6f029237-7190-4f30-9034-3000d5caf9c8', 'Which species is smallest among isoelectronic ions?', 'hard', 3, 'Higher nuclear charge gives smaller radius in isoelectronic species.', 10)
                     ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 0, 'F-' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 1, 'Ne' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 2, 'Na+' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
INSERT INTO question_options (question_id, option_index, option_text) 
                             SELECT id, 3, 'Mg2+' FROM questions 
                             WHERE question_text = 'Which species is smallest among isoelectronic ions?' AND chapter_id = '6f029237-7190-4f30-9034-3000d5caf9c8'
                             ;
