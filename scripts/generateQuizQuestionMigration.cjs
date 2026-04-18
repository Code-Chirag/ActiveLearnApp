const fs = require("fs");
const path = require("path");

const ROOT = process.cwd();
const bankPath = path.join(ROOT, "src", "data", "chemistry", "questionBanks.json");
const outPath = path.join(
  ROOT,
  "supabase",
  "migrations",
  "20260323000200_seed_local_quiz_questions.sql"
);

function sqlString(value) {
  if (value === null || value === undefined) return "NULL";
  return `'${String(value).replace(/'/g, "''")}'`;
}

function toChapterObject(slug, lesson, order) {
  const questions = [];
  const levels = ["easy", "medium", "hard"];

  for (const difficulty of levels) {
    const items = lesson?.questions?.[difficulty] ?? [];
    for (const item of items) {
      questions.push({
        difficulty,
        question: item.question,
        options: item.options ?? [],
        correct_index: item.correctIndex,
        xp_value: difficulty === "easy" ? 10 : difficulty === "medium" ? 15 : 20,
        explanation: item.explanation ?? "",
      });
    }
  }

  return {
    name: lesson?.topic ?? slug,
    slug,
    description: lesson?.description ?? `${lesson?.topic ?? slug} practice set`,
    video_url: lesson?.videoUrl ?? null,
    video_duration_seconds: Math.max(60, Number(lesson?.videoDuration ?? 10) * 60),
    display_order: order,
    estimated_read_seconds: Math.max(240, Number(lesson?.videoDuration ?? 10) * 45),
    summary: lesson?.description ?? `${lesson?.topic ?? slug} practice set`,
    sections: [
      {
        id: `${slug}-intro`,
        type: "intro",
        title: lesson?.topic ?? slug,
        body:
          lesson?.description ??
          "This chapter includes locally authored practice questions synced to Supabase.",
        bullets: [
          "Questions are grouped by easy, medium, and hard.",
          "Options and explanations are preserved from local bank.",
          "This migration is idempotent and safe to re-run.",
        ],
      },
    ],
    questions,
  };
}

function buildPayload(bank) {
  const chapterOrder = ["periodic-table", "chemical-bonding", "hydrocarbons"];
  const chapters = [];

  for (let i = 0; i < chapterOrder.length; i += 1) {
    const slug = chapterOrder[i];
    if (bank[slug]) chapters.push(toChapterObject(slug, bank[slug], i + 1));
  }

  for (const [slug, lesson] of Object.entries(bank)) {
    if (chapterOrder.includes(slug)) continue;
    chapters.push(toChapterObject(slug, lesson, chapters.length + 1));
  }

  return {
    class: {
      grade_number: 11,
      name: "Class 11",
      slug: "class-11",
    },
    subject: {
      name: "Chemistry",
      slug: "chemistry",
      icon: "🧪",
      display_order: 1,
    },
    chapters,
  };
}

function createSql(payload) {
  const payloadSql = sqlString(JSON.stringify(payload));

  return `-- =============================================================================
-- SEED LOCAL QUIZ QUESTIONS INTO DB - 2026-03-23
-- Source: src/data/chemistry/questionBanks.json
-- Purpose: Move local quiz bank into Supabase (questions + options) for DB-first quiz runtime.
-- =============================================================================

DO $$
DECLARE
  v_class_id UUID;
  v_subject_id UUID;
  v_chapter_id UUID;
  v_question_id UUID;
  v_payload JSONB := ${payloadSql}::jsonb;

  v_chapter JSONB;
  v_question JSONB;
BEGIN
  INSERT INTO public.classes (grade_number, name, slug)
  VALUES (
    (v_payload->'class'->>'grade_number')::INTEGER,
    v_payload->'class'->>'name',
    v_payload->'class'->>'slug'
  )
  ON CONFLICT (slug) DO UPDATE
    SET name = EXCLUDED.name,
        grade_number = EXCLUDED.grade_number
  RETURNING id INTO v_class_id;

  IF v_class_id IS NULL THEN
    SELECT id INTO v_class_id FROM public.classes WHERE slug = v_payload->'class'->>'slug';
  END IF;

  INSERT INTO public.subjects (class_id, name, slug, icon, display_order)
  VALUES (
    v_class_id,
    v_payload->'subject'->>'name',
    v_payload->'subject'->>'slug',
    v_payload->'subject'->>'icon',
    (v_payload->'subject'->>'display_order')::INTEGER
  )
  ON CONFLICT (class_id, slug) DO UPDATE
    SET name = EXCLUDED.name,
        icon = EXCLUDED.icon,
        display_order = EXCLUDED.display_order
  RETURNING id INTO v_subject_id;

  IF v_subject_id IS NULL THEN
    SELECT id INTO v_subject_id
    FROM public.subjects
    WHERE class_id = v_class_id
      AND slug = v_payload->'subject'->>'slug';
  END IF;

  FOR v_chapter IN
    SELECT value FROM jsonb_array_elements(v_payload->'chapters')
  LOOP
    INSERT INTO public.chapters (
      subject_id,
      name,
      slug,
      description,
      video_url,
      video_duration_seconds,
      display_order,
      is_active
    )
    VALUES (
      v_subject_id,
      v_chapter->>'name',
      v_chapter->>'slug',
      v_chapter->>'description',
      v_chapter->>'video_url',
      (v_chapter->>'video_duration_seconds')::INTEGER,
      (v_chapter->>'display_order')::INTEGER,
      true
    )
    ON CONFLICT (subject_id, slug) DO UPDATE
      SET name = EXCLUDED.name,
          description = EXCLUDED.description,
          video_url = EXCLUDED.video_url,
          video_duration_seconds = EXCLUDED.video_duration_seconds,
          display_order = EXCLUDED.display_order,
          is_active = EXCLUDED.is_active
    RETURNING id INTO v_chapter_id;

    IF v_chapter_id IS NULL THEN
      SELECT id INTO v_chapter_id
      FROM public.chapters
      WHERE subject_id = v_subject_id
        AND slug = v_chapter->>'slug';
    END IF;

    INSERT INTO public.chapter_content (
      chapter_id,
      title,
      summary,
      content_json,
      content_version,
      estimated_read_seconds,
      is_published
    )
    VALUES (
      v_chapter_id,
      v_chapter->>'name',
      v_chapter->>'summary',
      jsonb_build_object('sections', v_chapter->'sections'),
      1,
      (v_chapter->>'estimated_read_seconds')::INTEGER,
      true
    )
    ON CONFLICT (chapter_id, content_version) DO UPDATE
      SET title = EXCLUDED.title,
          summary = EXCLUDED.summary,
          content_json = EXCLUDED.content_json,
          estimated_read_seconds = EXCLUDED.estimated_read_seconds,
          is_published = EXCLUDED.is_published,
          updated_at = now();

    FOR v_question IN
      SELECT value FROM jsonb_array_elements(v_chapter->'questions')
    LOOP
      INSERT INTO public.questions (
        chapter_id,
        difficulty,
        question_text,
        explanation,
        correct_index,
        xp_value,
        is_active
      )
      SELECT
        v_chapter_id,
        (v_question->>'difficulty')::public.difficulty_level,
        v_question->>'question',
        v_question->>'explanation',
        (v_question->>'correct_index')::INTEGER,
        (v_question->>'xp_value')::INTEGER,
        true
      WHERE NOT EXISTS (
        SELECT 1
        FROM public.questions q
        WHERE q.chapter_id = v_chapter_id
          AND q.question_text = v_question->>'question'
      );

      SELECT id INTO v_question_id
      FROM public.questions
      WHERE chapter_id = v_chapter_id
        AND question_text = v_question->>'question'
      LIMIT 1;

      INSERT INTO public.question_options (question_id, option_index, option_text)
      SELECT
        v_question_id,
        opt.ordinality - 1,
        opt.value
      FROM jsonb_array_elements_text(v_question->'options') WITH ORDINALITY AS opt(value, ordinality)
      ON CONFLICT (question_id, option_index) DO UPDATE
        SET option_text = EXCLUDED.option_text;
    END LOOP;
  END LOOP;
END $$;
`;
}

function main() {
  const raw = fs.readFileSync(bankPath, "utf8");
  const bank = JSON.parse(raw);
  const payload = buildPayload(bank);

  const sql = createSql(payload);
  fs.writeFileSync(outPath, sql, "utf8");

  const chapterStats = Object.fromEntries(
    Object.entries(bank).map(([slug, lesson]) => [
      slug,
      {
        easy: lesson.questions?.easy?.length ?? 0,
        medium: lesson.questions?.medium?.length ?? 0,
        hard: lesson.questions?.hard?.length ?? 0,
      },
    ])
  );

  console.log("Created migration:", outPath);
  console.log("Chapter question counts:", chapterStats);
}

main();
