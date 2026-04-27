import type { ChapterContent, Lesson } from "@/data/lessonTypes";
import { findConceptBySubject } from "@/data/subjectCatalog";
import { getChapterContentFromApi, getLessonFromApi } from "@/services/learningApi";

export interface ContentRepository {
  getLesson(subject: string, topic: string, classSlug?: string): Promise<Lesson>;
  getChapterContent(
    classSlug: string,
    subjectSlug: string,
    chapterSlug: string
  ): Promise<ChapterContent | null>;
}

const topicFileMap: Record<string, string> = {
  "periodic-table": "periodicTable",
};

const hasSupabaseConfig = Boolean(
  import.meta.env.VITE_SUPABASE_URL && import.meta.env.VITE_SUPABASE_ANON_KEY
);
const useContentApi =
  import.meta.env.VITE_USE_CONTENT_API === "true" || hasSupabaseConfig;
const allowJsonFallback =
  import.meta.env.VITE_ALLOW_JSON_CONTENT_FALLBACK === "true";

function buildFallbackChapterContent(lesson: Lesson): ChapterContent {
  return {
    title: lesson.topic,
    summary: lesson.description,
    estimatedReadSeconds: Math.max(lesson.videoDuration * 60, 30),
    sections: [
      {
        id: "overview",
        type: "intro",
        title: "Overview",
        body: lesson.description,
        solvedQuestions: [
          {
            id: "sq-1",
            question: `What is the key takeaway from ${lesson.topic}?`,
            answer: lesson.description,
            explanation: "The overview provides the foundational context for this chapter.",
          },
        ],
      },
      {
        id: "key-focus",
        type: "recap",
        title: "Key Focus",
        body: `This chapter currently uses JSON-backed content and adaptive questions for ${lesson.topic}.`,
        bullets: [
          "Read the chapter overview",
          "Watch the lesson video",
          "Practice the adaptive quiz",
        ],
        solvedQuestions: [
          {
            id: "sq-2",
            question: "How should you start learning this chapter?",
            answer: "Begin with the overview and the lesson video.",
            explanation: "Following the structured flow ensures better retention of concepts.",
          },
        ],
      },
    ],
  };
}

function buildSeedQuestions(topicId: string, topicName: string, description: string) {
  return {
    easy: [
      {
        id: `${topicId}-easy-1`,
        question: `What is the main topic of this lesson?`,
        options: [
          topicName,
          "General revision",
          "Unrelated practice",
          "No topic selected",
        ],
        correctIndex: 0,
        explanation: `${topicName} is the focus of this lesson.`,
        difficulty: "easy" as const,
      },
      {
        id: `${topicId}-easy-2`,
        question: `Which option best matches ${topicName}?`,
        options: [
          description,
          "A history timeline",
          "A sports summary",
          "A geography worksheet",
        ],
        correctIndex: 0,
        explanation: description,
        difficulty: "easy" as const,
      },
      {
        id: `${topicId}-easy-3`,
        question: `Before the quiz, what should you do in this journey?`,
        options: [
          "Watch the lesson video",
          "Skip directly to results",
          "Close the chapter",
          "Change subjects",
        ],
        correctIndex: 0,
        explanation: "This learning flow begins with a video before the quiz phase.",
        difficulty: "easy" as const,
      },
    ],
    medium: [
      {
        id: `${topicId}-medium-1`,
        question: `Why is ${topicName} important in this chapter?`,
        options: [
          description,
          "It replaces all other chapters",
          "It is unrelated to the subject",
          "It has no learning objective",
        ],
        correctIndex: 0,
        explanation: description,
        difficulty: "medium" as const,
      },
      {
        id: `${topicId}-medium-2`,
        question: `Which learning sequence matches this lesson?`,
        options: [
          "Video, confidence check, adaptive quiz",
          "Quiz, logout, restart",
          "Summary, signup, quiz",
          "Result, video, dashboard",
        ],
        correctIndex: 0,
        explanation: "The existing journey starts with the lesson video and then moves into the quiz flow.",
        difficulty: "medium" as const,
      },
      {
        id: `${topicId}-medium-3`,
        question: `What should a learner focus on while studying ${topicName}?`,
        options: [
          description,
          "Only memorizing the button labels",
          "Ignoring the lesson context",
          "Skipping all explanations",
        ],
        correctIndex: 0,
        explanation: description,
        difficulty: "medium" as const,
      },
    ],
    hard: [
      {
        id: `${topicId}-hard-1`,
        question: `Which statement is the best summary of ${topicName}?`,
        options: [
          description,
          "It has no relation to the current subject",
          "It is only for dashboard styling",
          "It removes the need for practice",
        ],
        correctIndex: 0,
        explanation: description,
        difficulty: "hard" as const,
      },
      {
        id: `${topicId}-hard-2`,
        question: `Which choice best reflects the purpose of this chapter flow?`,
        options: [
          "Learn from the video and reinforce with quiz practice",
          "Watch unrelated media only",
          "Store empty progress without studying",
          "Jump between random chapters without context",
        ],
        correctIndex: 0,
        explanation: "This chapter flow is designed to teach through video first and reinforce through practice.",
        difficulty: "hard" as const,
      },
      {
        id: `${topicId}-hard-3`,
        question: `What makes ${topicName} part of an active learning journey here?`,
        options: [
          "It combines guided content with immediate practice",
          "It removes all feedback",
          "It hides progress tracking",
          "It blocks chapter selection",
        ],
        correctIndex: 0,
        explanation: "The flow pairs guided lesson content with adaptive quiz feedback.",
        difficulty: "hard" as const,
      },
    ],
  };
}

function buildSeedLesson(subject: string, topic: string): Lesson | null {
  const entry = findConceptBySubject(subject, topic);

  if (!entry) {
    return null;
  }

  const lesson: Lesson = {
    topic: entry.concept.name,
    videoUrl: entry.concept.videoUrl,
    videoDuration: entry.concept.videoDuration,
    description: entry.concept.description,
    questions: buildSeedQuestions(
      entry.concept.id,
      entry.concept.name,
      entry.concept.description
    ),
  };

  return {
    ...lesson,
    chapterContent: buildFallbackChapterContent(lesson),
  };
}

async function loadChemistryLesson(topic: string): Promise<Lesson> {
  // Fallback directly to seed data since the JSON file is now removed
  const seedLesson = buildSeedLesson("chemistry", topic);
  
  if (seedLesson) {
    return seedLesson;
  }

  throw new Error(`Unknown chemistry topic: ${topic}`);
}

async function loadGenericLesson(subject: string, topic: string): Promise<Lesson> {
  try {
    const fileName = topicFileMap[topic] || topic;
    const module = await import(`../data/${subject}/${fileName}.json`);
    const lesson = module.default || module;

    return {
      ...lesson,
      chapterContent: lesson.chapterContent || buildFallbackChapterContent(lesson),
    };
  } catch (error) {
    const seedLesson = buildSeedLesson(subject, topic);

    if (seedLesson) {
      return seedLesson;
    }

    throw error;
  }
}

export const jsonContentRepository: ContentRepository = {
  async getLesson(subject: string, topic: string): Promise<Lesson> {
    if (subject === "chemistry") {
      return loadChemistryLesson(topic);
    }

    return loadGenericLesson(subject, topic);
  },

  async getChapterContent(
    classSlug: string,
    subjectSlug: string,
    chapterSlug: string
  ): Promise<ChapterContent | null> {
    const lesson = await this.getLesson(subjectSlug, chapterSlug);
    return (
      lesson.chapterContent || {
        title: lesson.topic,
        summary: lesson.description,
        estimatedReadSeconds: Math.max(lesson.videoDuration * 60, 30),
        sections: [],
      }
    );
  },
};

export const apiContentRepository: ContentRepository = {
  async getLesson(subject: string, topic: string, classSlug?: string): Promise<Lesson> {
    return getLessonFromApi(subject, topic, classSlug);
  },

  async getChapterContent(
    classSlug: string,
    subjectSlug: string,
    chapterSlug: string
  ): Promise<ChapterContent | null> {
    return getChapterContentFromApi(classSlug, subjectSlug, chapterSlug);
  },
};

export async function getLessonContent(
  subject: string,
  topic: string,
  classSlug?: string
): Promise<Lesson> {
  if (useContentApi) {
    try {
      return await apiContentRepository.getLesson(subject, topic, classSlug);
    } catch (error) {
      console.warn("[contentRepository] API failed, falling back to JSON lesson content", error);
    }
  }

  return jsonContentRepository.getLesson(subject, topic);
}

export async function getChapterContent(
  classSlug: string,
  subjectSlug: string,
  chapterSlug: string
): Promise<ChapterContent | null> {
  if (useContentApi) {
    try {
      return await apiContentRepository.getChapterContent(
        classSlug,
        subjectSlug,
        chapterSlug
      );
    } catch (error) {
      console.warn("[contentRepository] API failed, falling back to JSON chapter content", error);
    }
  }

  return jsonContentRepository.getChapterContent(
    classSlug,
    subjectSlug,
    chapterSlug
  );
}
