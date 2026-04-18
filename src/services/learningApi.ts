import type { ChapterContent, Lesson } from "@/data/lessonTypes";
import { supabase } from "@/lib/supabase";

type ConfidenceLevel = "low" | "medium" | "high";

interface StartQuizResponse {
  sessionId: string;
  lesson: Lesson;
}

interface SubmitAnswerResponse {
  sessionId: string;
  isCorrect: boolean;
  nextQuestion: Lesson["questions"]["easy"][number] | null;
  completed: boolean;
}

function requireData<T>(data: T | null, errorContext: string): T {
  if (!data) {
    throw new Error(`Missing API response data for ${errorContext}`);
  }

  return data;
}

async function fetchLessonPayload(
  classSlug: string,
  subjectSlug: string,
  chapterSlug: string
): Promise<{ lesson: Lesson; chapterContent: ChapterContent | null }> {
  const { data: chapter, error: chapterError } = await supabase
    .from("chapters")
    .select(
      `
        id,
        name,
        slug,
        description,
        video_url,
        video_duration_seconds,
        subjects!inner(
          slug,
          classes!inner(slug)
        )
      `
    )
    .eq("slug", chapterSlug)
    .eq("subjects.slug", subjectSlug)
    .eq("subjects.classes.slug", classSlug)
    .eq("is_active", true)
    .maybeSingle();

  if (chapterError) {
    throw chapterError;
  }

  if (!chapter) {
    throw new Error(`Chapter not found for ${classSlug}/${subjectSlug}/${chapterSlug}`);
  }

  const { data: chapterContentRow, error: contentError } = await supabase
    .from("chapter_content")
    .select("title, summary, estimated_read_seconds, content_json")
    .eq("chapter_id", chapter.id)
    .eq("is_published", true)
    .order("content_version", { ascending: false })
    .limit(1)
    .maybeSingle();

  if (contentError) {
    throw contentError;
  }

  const { data: questions, error: questionsError } = await supabase
    .from("questions")
    .select("id, difficulty, question_text, correct_index, explanation, xp_value")
    .eq("chapter_id", chapter.id)
    .eq("is_active", true)
    .order("created_at", { ascending: true });

  if (questionsError) {
    throw questionsError;
  }

  const questionIds = (questions ?? []).map((question) => question.id);

  const { data: options, error: optionsError } = await supabase
    .from("question_options")
    .select("question_id, option_index, option_text")
    .in(
      "question_id",
      questionIds.length > 0 ? questionIds : ["00000000-0000-0000-0000-000000000000"]
    )
    .order("option_index", { ascending: true });

  if (optionsError) {
    throw optionsError;
  }

  const optionsMap = new Map<string, string[]>();
  for (const option of options ?? []) {
    const list = optionsMap.get(option.question_id) ?? [];
    list[option.option_index] = option.option_text;
    optionsMap.set(option.question_id, list);
  }

  const chapterContent: ChapterContent | null = chapterContentRow
    ? {
        title: chapterContentRow.title,
        summary: chapterContentRow.summary ?? "",
        estimatedReadSeconds: chapterContentRow.estimated_read_seconds ?? 0,
        sections: chapterContentRow.content_json?.sections ?? [],
      }
    : null;

  const lesson: Lesson = {
    topic: chapter.name,
    description: chapter.description ?? chapterContent?.summary ?? "",
    videoUrl: chapter.video_url ?? undefined,
    videoDuration: Math.max(1, Math.round((chapter.video_duration_seconds ?? 0) / 60)),
    chapterContent: chapterContent ?? undefined,
    questions: {
      easy: [],
      medium: [],
      hard: [],
    },
  };

  for (const question of questions ?? []) {
    lesson.questions[question.difficulty].push({
      id: question.id,
      question: question.question_text,
      options: optionsMap.get(question.id) ?? [],
      correctIndex: question.correct_index,
      explanation: question.explanation ?? "",
      difficulty: question.difficulty,
    });
  }

  return { lesson, chapterContent };
}

export async function getLessonFromApi(
  subject: string,
  topic: string,
  classSlug = "class-11"
): Promise<Lesson> {
  const data = await fetchLessonPayload(classSlug, subject, topic);
  return requireData(data.lesson, "getLessonFromApi");
}

export async function getChapterContentFromApi(
  classSlug: string,
  subjectSlug: string,
  chapterSlug: string
): Promise<ChapterContent | null> {
  const data = await fetchLessonPayload(classSlug, subjectSlug, chapterSlug);
  return data.chapterContent;
}

export async function startQuizSession(
  chapterSlug: string,
  confidence: ConfidenceLevel
): Promise<StartQuizResponse> {
  const { data, error } = await supabase.functions.invoke("start-quiz", {
    body: {
      classSlug: "class-11",
      subjectSlug: "chemistry",
      chapterSlug,
      confidence,
    },
  });

  if (error) {
    throw error;
  }

  return requireData(data as StartQuizResponse | null, "startQuizSession");
}

export async function submitQuizAnswer(
  sessionId: string,
  questionId: string,
  selectedIndex: number
): Promise<SubmitAnswerResponse> {
  const { data, error } = await supabase.functions.invoke("submit-answer", {
    body: { sessionId, questionId, selectedIndex },
  });

  if (error) {
    throw error;
  }

  return requireData(data as SubmitAnswerResponse | null, "submitQuizAnswer");
}

export async function getDashboardSummaryFromApi() {
  const { data, error } = await supabase.functions.invoke("get-dashboard-summary");

  if (error) {
    throw error;
  }

  return data;
}
