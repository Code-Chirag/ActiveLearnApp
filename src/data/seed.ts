import { ClassLevel, Question } from "./types";

export const classLevels: ClassLevel[] = [
  {
    id: "class-11",
    name: "Class 11",
    subjects: [
      {
        id: "physics",
        name: "Physics",
        icon: "⚡",
        topics: [
          {
            id: "physics-topics",
            name: "NCERT Chapters",
            concepts: [
              { id: "physical-world", name: "Physical World", description: "Fundamental forces", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "units-measurements", name: "Units and Measurements", description: "SI units, dimensions", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "motion-straight-line", name: "Motion in a Straight Line", description: "Kinematics", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "motion-plane", name: "Motion in a Plane", description: "Vectors, projectiles", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "laws-of-motion", name: "Laws of Motion", description: "Newton's laws", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "work-energy-power", name: "Work, Energy, and Power", description: "Energy conservation", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "system-particles", name: "System of Particles and Rotational Motion", description: "Rotation", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "gravitation", name: "Gravitation", description: "Gravity", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "solids", name: "Mechanical Properties of Solids", description: "Elasticity", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "fluids", name: "Mechanical Properties of Fluids", description: "Pressure", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "thermal-properties", name: "Thermal Properties of Matter", description: "Heat", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "thermodynamics", name: "Thermodynamics", description: "Laws", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "kinetic-theory", name: "Kinetic Theory", description: "Gas laws", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "oscillations", name: "Oscillations", description: "SHM", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "waves", name: "Waves", description: "Superposition", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
            ],
          },
        ],
      },
      {
        id: "chemistry",
        name: "Chemistry",
        icon: "🧪",
        topics: [],
      },
      {
        id: "math",
        name: "Mathematics",
        icon: "📐",
        topics: [
          {
            id: "math-topics",
            name: "NCERT Chapters",
            concepts: [
              { id: "sets", name: "Sets", description: "Operations, types", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "relations-functions", name: "Relations and Functions", description: "Mapping", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "trigonometry", name: "Trigonometric Functions", description: "Identities, graphs", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "complex-numbers", name: "Complex Numbers", description: "Quadratic equations", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "linear-inequalities", name: "Linear Inequalities", description: "System solving", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "perm-comb", name: "Permutations and Combinations", description: "Counting principles", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "sequences-series", name: "Sequences and Series", description: "AP, GP", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "straight-lines", name: "Straight Lines", description: "Slope-intercept", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "conic-sections", name: "Conic Sections", description: "Circle, parabola", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "3d-geometry", name: "Introduction to Three Dimensional Geometry", description: "3D coordinates", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "limits-derivatives", name: "Limits and Derivatives", description: "Calculus", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "statistics", name: "Statistics", description: "Mean, deviation", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "probability", name: "Probability", description: "Events", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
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
            id: "bio-topics",
            name: "NCERT Chapters",
            concepts: [
              { id: "living-world", name: "The Living World", description: "Taxonomy", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "biological-classification", name: "Biological Classification", description: "Kingdoms", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "plant-kingdom", name: "Plant Kingdom", description: "Groups", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "animal-kingdom", name: "Animal Kingdom", description: "Classification", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "morphology", name: "Morphology of Flowering Plants", description: "Anatomy", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "cell-unit", name: "Cell: The Unit of Life", description: "Organelles", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "biomolecules", name: "Biomolecules", description: "Chemistry of life", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "cell-cycle", name: "Cell Cycle and Cell Division", description: "Mitosis, Meiosis", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "photosynthesis", name: "Photosynthesis in Higher Plants", description: "C3, C4", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "respiration", name: "Respiration in Plants", description: "Krebs cycle", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "growth-development", name: "Plant Growth and Development", description: "Hormones", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "breathing", name: "Breathing and Exchange of Gases", description: "Lungs", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "fluids-circulation", name: "Body Fluids and Circulation", description: "Heart", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "excretory-products", name: "Excretory Products", description: "Kidneys", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "locomotion", name: "Locomotion and Movement", description: "Muscles", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "neural-control", name: "Neural Control and Coordination", description: "Brain", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "chemical-coordination", name: "Chemical Coordination", description: "Endocrine", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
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
            id: "english-literature",
            name: "Literature (Hornbill)",
            concepts: [
              { id: "portrait-lady", name: "The Portrait of a Lady", description: "Prose", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "photograph", name: "A Photograph", description: "Poem", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "we-are-not-afraid", name: "We're Not Afraid to Die", description: "Prose", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "discovering-tut", name: "Discovering Tut", description: "Prose", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "laburnum-top", name: "The Laburnum Top", description: "Poem", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
            ],
          },
          {
            id: "english-language",
            name: "Language (Grammar & Writing)",
            concepts: [
              { id: "note-making", name: "Note Making", description: "Summarization", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "poster-making", name: "Poster Making", description: "Creative writing", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
              { id: "advertisements", name: "Advertisements", description: "Classifieds", videoUrl: "https://www.w3schools.com/html/mov_bbb.mp4", videoDuration: 10, mastered: false },
            ],
          },
        ],
      },
    ],
  },
];

export const questions: Question[] = [];
