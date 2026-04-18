import { ClassLevel, Question } from "./types";

export const classLevels: ClassLevel[] = [
  {
    id: "class-9",
    name: "Class 9",
    subjects: [],
  },
  {
    id: "class-10",
    name: "Class 10",
    subjects: [],
  },
  {
    id: "class-11",
    name: "Class 11",
    subjects: [
      {
        id: "chemistry",
        name: "Chemistry",
        icon: "🧪",
        topics: [
          {
            id: "inorganic",
            name: "Inorganic Chemistry",
            concepts: [
              {
                id: "periodic-table",
                name: "Periodic Table",
                description: "Classification of elements, periodic trends, and properties",
                videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4",
                videoDuration: 10,
                mastered: false,
              },
              {
                id: "chemical-bonding",
                name: "Chemical Bonding",
                description: "Ionic, covalent, and metallic bonds",
                videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4",
                videoDuration: 8,
                mastered: false,
              },
            ],
          },
          {
            id: "organic",
            name: "Organic Chemistry",
            concepts: [
              {
                id: "hydrocarbons",
                name: "Hydrocarbons",
                description: "Alkanes, alkenes, alkynes and their properties",
                videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4",
                videoDuration: 10,
                mastered: false,
              },
            ],
          },
        ],
      },
      {
        id: "physics",
        name: "Physics",
        icon: "⚡",
        topics: [
          {
            id: "mechanics",
            name: "Mechanics",
            concepts: [
              {
                id: "newtons-laws",
                name: "Newton's Laws",
                description: "Three laws of motion and their applications",
                videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4",
                videoDuration: 10,
                mastered: false,
              },
            ],
          },
        ],
      },
      {
        id: "math",
        name: "Mathematics",
        icon: "📐",
        topics: [
          {
            id: "calculus",
            name: "Calculus",
            concepts: [
              {
                id: "limits",
                name: "Limits & Continuity",
                description: "Introduction to limits and continuous functions",
                videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4",
                videoDuration: 10,
                mastered: false,
              },
            ],
          },
        ],
      },
      {
        id: "biology",
        name: "Biology",
        icon: "🧬",
        topics: [
          {
            id: "cell-biology",
            name: "Cell Biology",
            concepts: [
              {
                id: "cell-structure",
                name: "Cell Structure",
                description: "Introduction to cell organelles, membranes, and cellular organization",
                videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4",
                videoDuration: 10,
                mastered: false,
              },
              {
                id: "biomolecules",
                name: "Biomolecules",
                description: "Overview of carbohydrates, proteins, lipids, and nucleic acids",
                videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4",
                videoDuration: 8,
                mastered: false,
              },
            ],
          },
        ],
      },
      {
        id: "english",
        name: "English",
        icon: "📚",
        topics: [
          {
            id: "literature",
            name: "Literature",
            concepts: [
              {
                id: "poetry-basics",
                name: "Poetry Basics",
                description: "Understanding poetic devices, meter, and rhyme",
                videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4",
                videoDuration: 10,
                mastered: false,
              },
            ],
          },
        ],
      },
      {
        id: "pe",
        name: "Physical Education",
        icon: "🏃",
        topics: [
          {
            id: "fitness",
            name: "Fitness",
            concepts: [
              {
                id: "training-methods",
                name: "Training Methods",
                description: "Various fitness training techniques and methods",
                videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4",
                videoDuration: 10,
                mastered: false,
              },
            ],
          },
        ],
      },
      {
        id: "computer-programming",
        name: "Computer Programming",
        icon: "💻",
        topics: [
          {
            id: "python-basics",
            name: "Python Basics",
            concepts: [
              {
                id: "variables-datatypes",
                name: "Variables & Data Types",
                description: "Introduction to Python variables and data types",
                videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4",
                videoDuration: 10,
                mastered: false,
              },
            ],
          },
        ],
      },
    ],
  },
  {
    id: "class-12",
    name: "Class 12",
    subjects: [],
  },
];

export const questions: Question[] = [
  // Easy
  {
    id: "q1",
    conceptId: "periodic-table",
    text: "How many groups are there in the modern periodic table?",
    options: [
      { id: "q1a", text: "7" },
      { id: "q1b", text: "18" },
      { id: "q1c", text: "8" },
      { id: "q1d", text: "14" },
    ],
    correctOptionId: "q1b",
    difficulty: "easy",
    explanation: "The modern periodic table has 18 vertical columns called groups, numbered 1 to 18.",
  },
  {
    id: "q2",
    conceptId: "periodic-table",
    text: "Which element has the atomic number 1?",
    options: [
      { id: "q2a", text: "Helium" },
      { id: "q2b", text: "Lithium" },
      { id: "q2c", text: "Hydrogen" },
      { id: "q2d", text: "Carbon" },
    ],
    correctOptionId: "q2c",
    difficulty: "easy",
    explanation: "Hydrogen is the first element with atomic number 1. It's the lightest and most abundant element.",
  },
  {
    id: "q3",
    conceptId: "periodic-table",
    text: "Elements in the same group have similar:",
    options: [
      { id: "q3a", text: "Atomic mass" },
      { id: "q3b", text: "Chemical properties" },
      { id: "q3c", text: "Number of neutrons" },
      { id: "q3d", text: "Physical state" },
    ],
    correctOptionId: "q3b",
    difficulty: "easy",
    explanation: "Elements in the same group have the same number of valence electrons, giving them similar chemical properties.",
  },
  // Medium
  {
    id: "q4",
    conceptId: "periodic-table",
    text: "Which periodic trend increases from left to right across a period?",
    options: [
      { id: "q4a", text: "Atomic radius" },
      { id: "q4b", text: "Metallic character" },
      { id: "q4c", text: "Electronegativity" },
      { id: "q4d", text: "Electron shielding" },
    ],
    correctOptionId: "q4c",
    difficulty: "medium",
    explanation: "Electronegativity increases across a period due to increasing nuclear charge with the same number of energy levels.",
  },
  {
    id: "q5",
    conceptId: "periodic-table",
    text: "The element with electronic configuration [Ne] 3s² 3p³ is:",
    options: [
      { id: "q5a", text: "Silicon" },
      { id: "q5b", text: "Phosphorus" },
      { id: "q5c", text: "Sulfur" },
      { id: "q5d", text: "Aluminium" },
    ],
    correctOptionId: "q5b",
    difficulty: "medium",
    explanation: "Phosphorus (P, Z=15) has the configuration [Ne] 3s² 3p³ with 5 valence electrons in the 3rd shell.",
  },
  {
    id: "q6",
    conceptId: "periodic-table",
    text: "Which of the following has the highest first ionization energy?",
    options: [
      { id: "q6a", text: "Sodium" },
      { id: "q6b", text: "Magnesium" },
      { id: "q6c", text: "Aluminium" },
      { id: "q6d", text: "Neon" },
    ],
    correctOptionId: "q6d",
    difficulty: "medium",
    explanation: "Noble gases like Neon have the highest ionization energy due to their stable, fully filled electron configuration.",
  },
  {
    id: "q7",
    conceptId: "periodic-table",
    text: "Lanthanides are placed in which period of the periodic table?",
    options: [
      { id: "q7a", text: "5th" },
      { id: "q7b", text: "6th" },
      { id: "q7c", text: "7th" },
      { id: "q7d", text: "4th" },
    ],
    correctOptionId: "q7b",
    difficulty: "medium",
    explanation: "Lanthanides (La to Lu) belong to the 6th period, filling the 4f orbitals.",
  },
  // Hard
  {
    id: "q8",
    conceptId: "periodic-table",
    text: "Which pair of elements shows a diagonal relationship?",
    options: [
      { id: "q8a", text: "Na and Ca" },
      { id: "q8b", text: "Li and Mg" },
      { id: "q8c", text: "K and Ca" },
      { id: "q8d", text: "Be and B" },
    ],
    correctOptionId: "q8b",
    difficulty: "hard",
    explanation: "Li and Mg show a diagonal relationship—similar charge density leads to similar chemical behaviour despite being in different groups.",
  },
  {
    id: "q9",
    conceptId: "periodic-table",
    text: "The second electron affinity of oxygen is positive because:",
    options: [
      { id: "q9a", text: "Oxygen is highly electronegative" },
      { id: "q9b", text: "Energy is needed to overcome electron-electron repulsion in O⁻" },
      { id: "q9c", text: "Oxygen has a small atomic radius" },
      { id: "q9d", text: "Oxygen has high ionization energy" },
    ],
    correctOptionId: "q9b",
    difficulty: "hard",
    explanation: "Adding a second electron to O⁻ requires energy to overcome the repulsion between the incoming electron and the already negative ion.",
  },
  {
    id: "q10",
    conceptId: "periodic-table",
    text: "Which of these anomalous pairs has nearly identical atomic radii due to the lanthanide contraction?",
    options: [
      { id: "q10a", text: "Fe and Ru" },
      { id: "q10b", text: "Zr and Hf" },
      { id: "q10c", text: "Ti and V" },
      { id: "q10d", text: "Sc and Y" },
    ],
    correctOptionId: "q10b",
    difficulty: "hard",
    explanation: "Zr (4d) and Hf (5d) have nearly identical radii because the poor shielding of 4f electrons in Hf contracts its size to match Zr.",
  },
];
