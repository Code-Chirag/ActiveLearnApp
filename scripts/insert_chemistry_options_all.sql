-- Options for Chapter 1 Chemistry Quiz (All 20 Questions)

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

-- Q6: Which of these is a homogeneous mixture?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, 'Solution' FROM public.questions WHERE question_text = 'Which of these is a homogeneous mixture?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, 'Sand and Water' FROM public.questions WHERE question_text = 'Which of these is a homogeneous mixture?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, 'Oil and Water' FROM public.questions WHERE question_text = 'Which of these is a homogeneous mixture?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, 'Soil' FROM public.questions WHERE question_text = 'Which of these is a homogeneous mixture?';

-- Q7: How many significant figures are in 0.0025?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, '2' FROM public.questions WHERE question_text = 'How many significant figures are in 0.0025?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, '4' FROM public.questions WHERE question_text = 'How many significant figures are in 0.0025?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, '1' FROM public.questions WHERE question_text = 'How many significant figures are in 0.0025?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, '3' FROM public.questions WHERE question_text = 'How many significant figures are in 0.0025?';

-- Q8: What is the volume of 1 mole of gas at STP?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, '11.2 L' FROM public.questions WHERE question_text = 'What is the volume of 1 mole of gas at STP?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, '10 L' FROM public.questions WHERE question_text = 'What is the volume of 1 mole of gas at STP?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, '22.4 L' FROM public.questions WHERE question_text = 'What is the volume of 1 mole of gas at STP?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, '44.8 L' FROM public.questions WHERE question_text = 'What is the volume of 1 mole of gas at STP?';

-- Q9: Which law states that equal volumes of gases contain equal molecules?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, 'Boyle''s Law' FROM public.questions WHERE question_text = 'Which law states that equal volumes of gases contain equal molecules?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, 'Charles'' Law' FROM public.questions WHERE question_text = 'Which law states that equal volumes of gases contain equal molecules?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, 'Gay-Lussac''s Law' FROM public.questions WHERE question_text = 'Which law states that equal volumes of gases contain equal molecules?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, 'Avogadro''s Law' FROM public.questions WHERE question_text = 'Which law states that equal volumes of gases contain equal molecules?';

-- Q10: What is the chemical symbol for Gold?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, 'Ag' FROM public.questions WHERE question_text = 'What is the chemical symbol for Gold?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, 'Gd' FROM public.questions WHERE question_text = 'What is the chemical symbol for Gold?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, 'Au' FROM public.questions WHERE question_text = 'What is the chemical symbol for Gold?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, 'Fe' FROM public.questions WHERE question_text = 'What is the chemical symbol for Gold?';

-- Q11: Calculate molarity of 1 mole in 1L solution.
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, '1 M' FROM public.questions WHERE question_text = 'Calculate molarity of 1 mole in 1L solution.';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, '0.5 M' FROM public.questions WHERE question_text = 'Calculate molarity of 1 mole in 1L solution.';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, '2 M' FROM public.questions WHERE question_text = 'Calculate molarity of 1 mole in 1L solution.';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, '0.1 M' FROM public.questions WHERE question_text = 'Calculate molarity of 1 mole in 1L solution.';

-- Q12: What is the atomic mass unit (amu) defined relative to?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, 'Oxygen-16' FROM public.questions WHERE question_text = 'What is the atomic mass unit (amu) defined relative to?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, 'Carbon-12' FROM public.questions WHERE question_text = 'What is the atomic mass unit (amu) defined relative to?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, 'Hydrogen-1' FROM public.questions WHERE question_text = 'What is the atomic mass unit (amu) defined relative to?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, 'Nitrogen-14' FROM public.questions WHERE question_text = 'What is the atomic mass unit (amu) defined relative to?';

-- Q13: Which state of matter has definite shape and volume?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, 'Solid' FROM public.questions WHERE question_text = 'Which state of matter has definite shape and volume?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, 'Liquid' FROM public.questions WHERE question_text = 'Which state of matter has definite shape and volume?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, 'Gas' FROM public.questions WHERE question_text = 'Which state of matter has definite shape and volume?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, 'Plasma' FROM public.questions WHERE question_text = 'Which state of matter has definite shape and volume?';

-- Q14: What is the mass percent of Carbon in CO2?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, '12%' FROM public.questions WHERE question_text = 'What is the mass percent of Carbon in CO2?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, '50%' FROM public.questions WHERE question_text = 'What is the mass percent of Carbon in CO2?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, '27.3%' FROM public.questions WHERE question_text = 'What is the mass percent of Carbon in CO2?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, '72.7%' FROM public.questions WHERE question_text = 'What is the mass percent of Carbon in CO2?';

-- Q15: What is the limiting reagent in a reaction?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, 'Excess reactant' FROM public.questions WHERE question_text = 'What is the limiting reagent in a reaction?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, 'Consumed first' FROM public.questions WHERE question_text = 'What is the limiting reagent in a reaction?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, 'Catalyst' FROM public.questions WHERE question_text = 'What is the limiting reagent in a reaction?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, 'Product' FROM public.questions WHERE question_text = 'What is the limiting reagent in a reaction?';

-- Q16: Pure water has a pH of?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, '0' FROM public.questions WHERE question_text = 'Pure water has a pH of?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, '7' FROM public.questions WHERE question_text = 'Pure water has a pH of?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, '14' FROM public.questions WHERE question_text = 'Pure water has a pH of?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, '5' FROM public.questions WHERE question_text = 'Pure water has a pH of?';

-- Q17: Which property is dependent on amount of matter?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, 'Extensive' FROM public.questions WHERE question_text = 'Which property is dependent on amount of matter?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, 'Intensive' FROM public.questions WHERE question_text = 'Which property is dependent on amount of matter?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, 'Physical' FROM public.questions WHERE question_text = 'Which property is dependent on amount of matter?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, 'Chemical' FROM public.questions WHERE question_text = 'Which property is dependent on amount of matter?';

-- Q18: Which is a physical change?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, 'Burning wood' FROM public.questions WHERE question_text = 'Which is a physical change?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, 'Rusting iron' FROM public.questions WHERE question_text = 'Which is a physical change?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, 'Freezing water' FROM public.questions WHERE question_text = 'Which is a physical change?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, 'Cooking egg' FROM public.questions WHERE question_text = 'Which is a physical change?';

-- Q19: How many protons are in a neutral Sodium atom?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, '23' FROM public.questions WHERE question_text = 'How many protons are in a neutral Sodium atom?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, '12' FROM public.questions WHERE question_text = 'How many protons are in a neutral Sodium atom?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, '11' FROM public.questions WHERE question_text = 'How many protons are in a neutral Sodium atom?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, '10' FROM public.questions WHERE question_text = 'How many protons are in a neutral Sodium atom?';

-- Q20: What is the formula for Nitric Acid?
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 0, 'H2SO4' FROM public.questions WHERE question_text = 'What is the formula for Nitric Acid?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 1, 'HCl' FROM public.questions WHERE question_text = 'What is the formula for Nitric Acid?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 2, 'CH3COOH' FROM public.questions WHERE question_text = 'What is the formula for Nitric Acid?';
INSERT INTO public.question_options (question_id, option_index, option_text)
SELECT id, 3, 'HNO3' FROM public.questions WHERE question_text = 'What is the formula for Nitric Acid?';
