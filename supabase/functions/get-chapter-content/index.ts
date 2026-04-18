import { createClient } from "jsr:@supabase/supabase-js@2";
import { corsHeaders } from "../_shared/cors.ts";
import { jsonResponse } from "../_shared/response.ts";

Deno.serve(async (request) => {
  if (request.method === "OPTIONS") {
    return new Response("ok", { headers: corsHeaders });
  }

  try {
    const { classSlug, subjectSlug, chapterSlug } = await request.json();

    const supabase = createClient(
      Deno.env.get("SUPABASE_URL") ?? "",
      Deno.env.get("SUPABASE_ANON_KEY") ?? "",
      {
        global: {
          headers: {
            Authorization: request.headers.get("Authorization") ?? "",
          },
        },
      }
    );

    const { data: chapter, error: chapterError } = await supabase
      .from("chapters")
      .select(`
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
      `)
      .eq("slug", chapterSlug)
      .eq("subjects.slug", subjectSlug)
      .eq("subjects.classes.slug", classSlug)
      .eq("is_active", true)
      .maybeSingle();

    if (chapterError) throw chapterError;
    if (!chapter) {
      return jsonResponse({ error: "Chapter not found" }, 404);
    }

    const { data: chapterContent, error: contentError } = await supabase
      .from("chapter_content")
      .select("title,summary,estimated_read_seconds,content_json")
      .eq("chapter_id", chapter.id)
      .eq("is_published", true)
      .order("content_version", { ascending: false })
      .limit(1)
      .maybeSingle();

    if (contentError) throw contentError;

    const { data: questions, error: questionsError } = await supabase
      .from("questions")
      .select("id,difficulty,question_text,correct_index,explanation")
      .eq("chapter_id", chapter.id)
      .eq("is_active", true);

    if (questionsError) throw questionsError;

    const questionIds = (questions ?? []).map((question) => question.id);

    const { data: options, error: optionsError } = await supabase
      .from("question_options")
      .select("question_id,option_index,option_text")
      .in("question_id", questionIds.length > 0 ? questionIds : ["00000000-0000-0000-0000-000000000000"]);

    if (optionsError) throw optionsError;

    const optionsMap = new Map<string, string[]>();
    for (const option of options ?? []) {
      const list = optionsMap.get(option.question_id) ?? [];
      list[option.option_index] = option.option_text;
      optionsMap.set(option.question_id, list);
    }

    const lesson = {
      topic: chapter.name,
      description: chapter.description ?? chapterContent?.summary ?? "",
      videoUrl: chapter.video_url ?? undefined,
      videoDuration: Math.max(
        1,
        Math.round((chapter.video_duration_seconds ?? 0) / 60)
      ),
      chapterContent: chapterContent
        ? {
            title: chapterContent.title,
            summary: chapterContent.summary ?? "",
            estimatedReadSeconds: chapterContent.estimated_read_seconds ?? 0,
            sections: chapterContent.content_json?.sections ?? [],
          }
        : null,
      questions: {
        easy: [],
        medium: [],
        hard: [],
      },
    } as Record<string, unknown>;

    for (const question of questions ?? []) {
      const shapedQuestion = {
        id: question.id,
        question: question.question_text,
        options: optionsMap.get(question.id) ?? [],
        correctIndex: question.correct_index,
        explanation: question.explanation ?? "",
        difficulty: question.difficulty,
      };

      (lesson.questions as Record<string, unknown[]>)[question.difficulty].push(
        shapedQuestion
      );
    }

    return jsonResponse({
      lesson,
      chapterContent: lesson.chapterContent,
    });
  } catch (error) {
    return jsonResponse(
      { error: error instanceof Error ? error.message : "Unexpected error" },
      500
    );
  }
});
