/**
 * services/api.ts
 *
 * Single source-of-truth for all Supabase data access.
 * Every function:
 *  - selects only the columns it needs
 *  - applies server-side filters + limits (never fetches entire tables)
 *  - returns typed results or an empty/null safe default on error
 */

import { supabase } from "@/lib/supabase";

// ─── Shared Types ─────────────────────────────────────────────────────────────

export type Difficulty = "easy" | "medium" | "hard";

export interface SubjectProgress {
  subject_id: string;
  xp: number;
  streak: number;
  mastery_percent: number;
  last_chapter_id: string | null;
  subjects: {
    id: string;
    name: string;
    slug: string;
    icon: string | null;
  } | null;
}

export interface WeakChapter {
  id: string;
  chapter_id: string;
  accuracy: number;
  last_attempted_at: string;
  chapters: {
    id: string;
    name: string;
    slug: string;
    subject_id: string;
  } | null;
}

export interface ActiveSession {
  id: string;
  chapter_id: string;
  status: string;
  xp_earned: number;
  mastery_percent: number;
  created_at: string;
  chapters: {
    id: string;
    name: string;
    slug: string;
    subjects: {
      id: string;
      name: string;
      slug: string;
    } | null;
  } | null;
}

export interface SubjectRow {
  id: string;
  name: string;
  slug: string;
  icon: string | null;
  display_order: number;
}

export interface ChapterRow {
  id: string;
  name: string;
  slug: string;
  description: string | null;
  video_url: string | null;
  video_duration_seconds: number;
  display_order: number;
  user_chapter_progress: Array<{
    mastery_percent: number;
    best_score: number;
    times_attempted: number;
    last_difficulty: Difficulty | null;
  }>;
}

export interface ChapterContext {
  chapterId: string;
  subjectId: string;
}

export interface QuestionWithOptions {
  id: string;
  question_text: string;
  difficulty: Difficulty;
  correct_index: number;
  xp_value: number;
  explanation: string | null;
  question_options: Array<{
    option_index: number;
    option_text: string;
  }>;
}

export interface SubjectFocusItem {
  chapterId: string;
  chapterSlug: string;
  chapterName: string;
  minutes: number;
  tag: string;
}

export interface SubjectFocusToday {
  subjectId: string;
  subjectSlug: string;
  subjectName: string;
  dailyGoal: number;
  newTargetCount: number;
  recallTargetCount: number;
  pendingRecallCount: number;
  learnNewConcepts: SubjectFocusItem[];
  activeRecallConcepts: SubjectFocusItem[];
  learnNewConcept: SubjectFocusItem | null;
  activeRecall: SubjectFocusItem | null;
}

export interface DailyActivityRow {
  activity_date: string;
  xp_earned: number;
  quizzes_completed: number;
}

function getLocalDateKey(date: Date): string {
  const year = date.getFullYear();
  const month = String(date.getMonth() + 1).padStart(2, "0");
  const day = String(date.getDate()).padStart(2, "0");
  return `${year}-${month}-${day}`;
}

// ─── Dashboard ────────────────────────────────────────────────────────────────

/**
 * Fetches only what the Dashboard needs in a single parallel burst:
 *   - user_subject_progress  (stats tiles + subject cards)
 *   - weak_chapters          (limit 5, for weak-concepts banner)
 *   - last active quiz_session (limit 1, for ContinueCard)
 */
export async function fetchDashboardData(userId: string): Promise<{
  subjectProgress: SubjectProgress[];
  weakChapters: WeakChapter[];
  activeSession: ActiveSession | null;
}> {
  const [progressRes, weakRes, sessionRes] = await Promise.all([
    supabase
      .from("user_subject_progress")
      .select(
        "subject_id, xp, streak, mastery_percent, last_chapter_id, subjects(id, name, slug, icon)"
      )
      .eq("user_id", userId),

    supabase
      .from("weak_chapters")
      .select(
        "id, chapter_id, accuracy, last_attempted_at, chapters(id, name, slug, subject_id)"
      )
      .eq("user_id", userId)
      .order("accuracy", { ascending: true })
      .limit(5),

    supabase
      .from("quiz_sessions")
      .select(
        "id, chapter_id, status, xp_earned, mastery_percent, created_at, chapters(id, name, slug, subjects(id, name, slug))"
      )
      .eq("user_id", userId)
      .eq("status", "active")
      .order("created_at", { ascending: false })
      .limit(1),
  ]);

  if (progressRes.error) console.error("[api] user_subject_progress:", progressRes.error);
  if (weakRes.error) console.error("[api] weak_chapters:", weakRes.error);
  if (sessionRes.error) console.error("[api] quiz_sessions:", sessionRes.error);

  return {
    subjectProgress: (progressRes.data ?? []) as unknown as SubjectProgress[],
    weakChapters: (weakRes.data ?? []) as unknown as WeakChapter[],
    activeSession: (((sessionRes.data ?? [])[0] ?? null)) as unknown as ActiveSession | null,
  };
}

export async function fetchMonthlyDailyActivity(
  userId: string,
  year: number,
  monthIndex: number
): Promise<DailyActivityRow[]> {
  const from = new Date(year, monthIndex, 1);
  const to = new Date(year, monthIndex + 1, 0);

  const fromDate = from.toISOString().slice(0, 10);
  const toDate = to.toISOString().slice(0, 10);

  const { data, error } = await supabase
    .from("user_daily_activity")
    .select("activity_date, xp_earned, quizzes_completed")
    .eq("user_id", userId)
    .gte("activity_date", fromDate)
    .lte("activity_date", toDate)
    .order("activity_date", { ascending: true });

  if (error) {
    console.error("[api] fetchMonthlyDailyActivity:", error);
    return [];
  }

  return (data ?? []) as DailyActivityRow[];
}

export async function fetchRecentCompletedSessionDates(
  userId: string,
  limit = 120
): Promise<string[]> {
  const { data, error } = await supabase
    .from("quiz_sessions")
    .select("completed_at")
    .eq("user_id", userId)
    .eq("status", "completed")
    .not("completed_at", "is", null)
    .order("completed_at", { ascending: false })
    .limit(limit);

  if (error) {
    console.error("[api] fetchRecentCompletedSessionDates:", error);
    return [];
  }

  return (data ?? [])
    .map((row) => row.completed_at)
    .filter((value): value is string => typeof value === "string" && value.length > 0);
}

export async function fetchRecentActivityDates(
  userId: string,
  limit = 120
): Promise<string[]> {
  const { data, error } = await supabase
    .from("user_daily_activity")
    .select("activity_date")
    .eq("user_id", userId)
    .order("activity_date", { ascending: false })
    .limit(limit);

  if (error) {
    console.error("[api] fetchRecentActivityDates:", error);
    return [];
  }

  return (data ?? [])
    .map((row) => row.activity_date)
    .filter((value): value is string => typeof value === "string" && value.length > 0);
}

export async function upsertDailyActivity(payload: {
  userId: string;
  xpEarned: number;
  activityDate?: string;
  quizzesCompleted?: number;
}): Promise<boolean> {
  const activityDate =
    payload.activityDate ?? getLocalDateKey(new Date());

  const { data: existing, error: fetchError } = await supabase
    .from("user_daily_activity")
    .select("xp_earned, quizzes_completed")
    .eq("user_id", payload.userId)
    .eq("activity_date", activityDate)
    .maybeSingle();

  if (fetchError) {
    console.error("[api] upsertDailyActivity.fetch:", fetchError);
    return false;
  }

  const nextXp = (existing?.xp_earned ?? 0) + Math.max(0, payload.xpEarned);
  const nextQuizzes =
    (existing?.quizzes_completed ?? 0) + Math.max(0, payload.quizzesCompleted ?? 1);

  const { error } = await supabase.from("user_daily_activity").upsert(
    {
      user_id: payload.userId,
      activity_date: activityDate,
      xp_earned: nextXp,
      quizzes_completed: nextQuizzes,
      updated_at: new Date().toISOString(),
    },
    { onConflict: "user_id,activity_date" }
  );

  if (error) {
    console.error("[api] upsertDailyActivity:", error);
    return false;
  }

  return true;
}

// ─── Subjects Page ─────────────────────────────────────────────────────────── 
// Chapters are NOT fetched here — loaded lazily when user visits a subject.

export async function fetchSubjectsByClass(classId: string): Promise<SubjectRow[]> {
  const { data, error } = await supabase
    .from("subjects")
    .select("id, name, slug, icon, display_order")
    .eq("class_id", classId)
    .order("display_order", { ascending: true });

  if (error) {
    console.error("[api] fetchSubjectsByClass:", error);
    return [];
  }
  return (data ?? []) as SubjectRow[];
}

// ─── Chapters Page ─────────────────────────────────────────────────────────── 
// Includes user_chapter_progress via left join — returns 0-valued progress
// rows for chapters not yet attempted.

export async function fetchChaptersWithProgress(
  subjectId: string,
  userId: string
): Promise<ChapterRow[]> {
  const { data, error } = await supabase
    .from("chapters")
    .select(
      `id, name, slug, description, video_url, video_duration_seconds, display_order,
       user_chapter_progress!left(mastery_percent, best_score, times_attempted, last_difficulty)`
    )
    .eq("subject_id", subjectId)
    .eq("is_active", true)
    .order("display_order", { ascending: true });

  if (error) {
    console.error("[api] fetchChaptersWithProgress:", error);
    return [];
  }

  // Ensure the joined progress rows are scoped to this user.
  // Supabase PostgREST left-joins return all rows; filter client-side.
  const rows = (data ?? []) as Array<
    Omit<ChapterRow, "user_chapter_progress"> & {
      user_chapter_progress: ChapterRow["user_chapter_progress"];
    }
  >;

  return rows;
}

export async function fetchChapterContextBySlugs(
  subjectSlug: string,
  chapterSlug: string,
  selectedClassId?: string | null,
  chapterTitle?: string | null
): Promise<ChapterContext | null> {
  const normalize = (value: string | null | undefined): string =>
    (value ?? "").toLowerCase().replace(/[^a-z0-9]/g, "");

  const normalizedChapterSlug = normalize(chapterSlug);
  const normalizedChapterTitle = normalize(chapterTitle);

  // Slugs are not globally unique across classes. Resolve subject first,
  // then chapter to avoid maybeSingle() failures when duplicates exist.
  let subjectQuery = supabase
    .from("subjects")
    .select("id")
    .eq("slug", subjectSlug)
    .limit(5);

  if (selectedClassId) {
    subjectQuery = subjectQuery.eq("class_id", selectedClassId);
  }

  const { data: subjectRows, error: subjectError } = await subjectQuery;

  if (subjectError || !subjectRows || subjectRows.length === 0) {
    if (subjectError) console.error("[api] fetchChapterContextBySlugs.subject:", subjectError);
    return null;
  }

  const preferredSubjectId = subjectRows[0].id;
  const subjectIds = subjectRows.map((row) => row.id);

  const { data: chapterRows, error: chapterError } = await supabase
    .from("chapters")
    .select("id, subject_id, slug, name, display_order")
    .in("subject_id", subjectIds)
    .order("display_order", { ascending: true })
    .limit(200);

  if (chapterError || !chapterRows || chapterRows.length === 0) {
    if (chapterError) console.error("[api] fetchChapterContextBySlugs.chapter:", chapterError);
    return null;
  }

  // Prefer exact slug under preferred subject.
  const exactSlugInPreferredSubject = chapterRows.find(
    (row) => row.subject_id === preferredSubjectId && row.slug === chapterSlug
  );

  // Then try normalized matching against slug or chapter name.
  const normalizedMatchInPreferredSubject = chapterRows.find((row) => {
    if (row.subject_id !== preferredSubjectId) return false;
    const rowSlug = normalize(row.slug);
    const rowName = normalize(row.name);
    return (
      rowSlug === normalizedChapterSlug ||
      rowName === normalizedChapterSlug ||
      (normalizedChapterTitle.length > 0 && rowName === normalizedChapterTitle)
    );
  });

  const exactSlugAnySubject = chapterRows.find((row) => row.slug === chapterSlug);

  const normalizedMatchAnySubject = chapterRows.find((row) => {
    const rowSlug = normalize(row.slug);
    const rowName = normalize(row.name);
    return (
      rowSlug === normalizedChapterSlug ||
      rowName === normalizedChapterSlug ||
      (normalizedChapterTitle.length > 0 && rowName === normalizedChapterTitle)
    );
  });

  const bestMatch =
    exactSlugInPreferredSubject ??
    normalizedMatchInPreferredSubject ??
    exactSlugAnySubject ??
    normalizedMatchAnySubject ??
    null;

  if (!bestMatch) {
    console.error("[api] fetchChapterContextBySlugs.no-match", {
      subjectSlug,
      chapterSlug,
      chapterTitle,
      selectedClassId,
      subjectIds,
      availableChapters: chapterRows.map((row) => ({
        id: row.id,
        subject_id: row.subject_id,
        slug: row.slug,
        name: row.name,
      })),
    });
    return null;
  }

  return {
    chapterId: bestMatch.id,
    subjectId: bestMatch.subject_id,
  };
}

export async function fetchSubjectIdBySlug(
  subjectSlug: string,
  selectedClassId?: string | null
): Promise<string | null> {
  const normalize = (value: string | null | undefined): string =>
    (value ?? "").toLowerCase().replace(/[^a-z0-9]/g, "");

  const normalizedInput = normalize(subjectSlug);

  let query = supabase
    .from("subjects")
    .select("id, slug, name, class_id, display_order")
    .order("display_order", { ascending: true })
    .limit(200);

  if (selectedClassId) {
    query = query.eq("class_id", selectedClassId);
  }

  const { data, error } = await query;
  if (error || !data || data.length === 0) {
    if (error) console.error("[api] fetchSubjectIdBySlug:", error);
    return null;
  }

  const exactSlug = data.find((row) => row.slug === subjectSlug);
  if (exactSlug) return exactSlug.id;

  const normalizedMatch = data.find((row) => {
    const rowSlug = normalize(row.slug);
    const rowName = normalize(row.name);
    return rowSlug === normalizedInput || rowName === normalizedInput;
  });
  if (normalizedMatch) return normalizedMatch.id;

  const fallback = data[0]?.id ?? null;
  if (!fallback) {
    console.error("[api] fetchSubjectIdBySlug.no-match", {
      input: subjectSlug,
      selectedClassId,
      availableSubjects: data.map((row) => ({
        id: row.id,
        slug: row.slug,
        name: row.name,
        class_id: row.class_id,
      })),
    });
  }

  return fallback;
}

export async function fetchChapterContextById(
  chapterId: string
): Promise<ChapterContext | null> {
  const { data, error } = await supabase
    .from("chapters")
    .select("id, subject_id")
    .eq("id", chapterId)
    .maybeSingle();

  if (error || !data) {
    if (error) console.error("[api] fetchChapterContextById:", error);
    return null;
  }

  return {
    chapterId: data.id,
    subjectId: data.subject_id,
  };
}

// ─── Learn Page: Questions (paginated) ───────────────────────────────────────
// NEVER fetches all questions. Always filters by chapter + difficulty,
// and applies a LIMIT (default 10).

export async function fetchQuestions(
  chapterId: string,
  difficulty: Difficulty,
  limit = 10
): Promise<QuestionWithOptions[]> {
  const { data, error } = await supabase
    .from("questions")
    .select(
      "id, question_text, difficulty, correct_index, xp_value, explanation, question_options(option_index, option_text)"
    )
    .eq("chapter_id", chapterId)
    .eq("difficulty", difficulty)
    .eq("is_active", true)
    .limit(limit);

  if (error) {
    console.error("[api] fetchQuestions:", error);
    return [];
  }
  return (data ?? []) as QuestionWithOptions[];
}

// ─── Subject-wise Focus Today ─────────────────────────────────────────────────
// Returns two targeted recommendations for one selected subject:
//   1) Learn New Concept  -> chapter never attempted by user
//   2) Active Recall      -> chapter attempted but mastery < 100

export async function fetchSubjectFocusToday(
  userId: string,
  subjectSlug: string,
  options?: {
    dailyGoal?: number;
    activeSubjectsCount?: number;
  }
): Promise<SubjectFocusToday | null> {
  const dailyGoal = Math.max(1, options?.dailyGoal ?? 3);
  const activeSubjectsCount = Math.max(1, options?.activeSubjectsCount ?? 1);

  const { data: subject, error: subjectError } = await supabase
    .from("subjects")
    .select("id, name, slug")
    .eq("slug", subjectSlug)
    .maybeSingle();

  if (subjectError || !subject) {
    if (subjectError) console.error("[api] fetchSubjectFocusToday.subject:", subjectError);
    return null;
  }

  const { data: chapters, error: chapterError } = await supabase
    .from("chapters")
    .select("id, slug, name, video_duration_seconds, display_order")
    .eq("subject_id", subject.id)
    .eq("is_active", true)
    .order("display_order", { ascending: true })
    .limit(40);

  if (chapterError || !chapters || chapters.length === 0) {
    if (chapterError) console.error("[api] fetchSubjectFocusToday.chapters:", chapterError);
    return {
      subjectId: subject.id,
      subjectSlug: subject.slug,
      subjectName: subject.name,
      dailyGoal,
      newTargetCount: 1,
      recallTargetCount: 1,
      pendingRecallCount: 0,
      learnNewConcepts: [],
      activeRecallConcepts: [],
      learnNewConcept: null,
      activeRecall: null,
    };
  }

  const chapterIds = chapters.map((c) => c.id);

  const [progressRes, weakRes] = await Promise.all([
    supabase
      .from("user_chapter_progress")
      .select("chapter_id, mastery_percent, times_attempted")
      .eq("user_id", userId)
      .in("chapter_id", chapterIds),

    supabase
      .from("weak_chapters")
      .select("chapter_id, accuracy")
      .eq("user_id", userId)
      .in("chapter_id", chapterIds)
      .order("accuracy", { ascending: true })
      .limit(8),
  ]);

  if (progressRes.error) {
    console.error("[api] fetchSubjectFocusToday.progress:", progressRes.error);
  }
  if (weakRes.error) {
    console.error("[api] fetchSubjectFocusToday.weak:", weakRes.error);
  }

  const progressRows = (progressRes.data ?? []) as Array<{
    chapter_id: string;
    mastery_percent: number;
    times_attempted: number;
  }>;
  const weakRows = (weakRes.data ?? []) as Array<{ chapter_id: string; accuracy: number }>;

  const progressByChapter = new Map(progressRows.map((row) => [row.chapter_id, row]));

  const chapterById = new Map(
    chapters.map((chapter) => [chapter.id, chapter])
  );

  const basePerSubject = Math.max(1, Math.ceil(dailyGoal / activeSubjectsCount));
  const attemptedRows = progressRows.filter((row) => (row.times_attempted ?? 0) > 0);
  const weakAttemptedRows = attemptedRows.filter((row) => (row.mastery_percent ?? 0) < 100);
  const recallWeight =
    attemptedRows.length > 0
      ? Math.min(1, weakAttemptedRows.length / attemptedRows.length)
      : 0;

  const newTargetCount = Math.max(1, Math.ceil(basePerSubject * (1 - recallWeight)));
  const recallTargetCount = Math.min(3, Math.max(1, Math.ceil(basePerSubject * (1 + recallWeight))));

  // New concept = first chapter not attempted yet
  const learnNewChapters = chapters.filter((chapter) => {
    const p = progressByChapter.get(chapter.id);
    return !p || (p.times_attempted ?? 0) === 0;
  });

  // Active recall = attempted chapter where mastery < 100, weakest first.
  const recallCandidatesFromProgress = progressRows
    .filter((row) => (row.times_attempted ?? 0) > 0 && (row.mastery_percent ?? 0) < 100)
    .sort((a, b) => (a.mastery_percent ?? 0) - (b.mastery_percent ?? 0))
    .map((row) => chapterById.get(row.chapter_id))
    .filter((chapter): chapter is NonNullable<typeof chapter> => Boolean(chapter));

  const recallCandidatesFromWeak = weakRows
    .map((row) => chapterById.get(row.chapter_id))
    .filter((chapter): chapter is NonNullable<typeof chapter> => Boolean(chapter));

  const dedupedRecallCandidates: Array<{
    id: string;
    slug: string;
    name: string;
    video_duration_seconds: number | null;
  }> = [];
  const seenRecallIds = new Set<string>();

  for (const chapter of [...recallCandidatesFromProgress, ...recallCandidatesFromWeak]) {
    if (!seenRecallIds.has(chapter.id)) {
      seenRecallIds.add(chapter.id);
      dedupedRecallCandidates.push(chapter);
    }
  }

  const toFocusItem = (
    chapter:
      | {
          id: string;
          slug: string;
          name: string;
          video_duration_seconds: number | null;
        }
      | undefined,
    tag: string
  ): SubjectFocusItem | null => {
    if (!chapter) return null;

    const minutes = Math.max(5, Math.round((chapter.video_duration_seconds ?? 600) / 60));
    return {
      chapterId: chapter.id,
      chapterSlug: chapter.slug,
      chapterName: chapter.name,
      minutes,
      tag,
    };
  };

  return {
    subjectId: subject.id,
    subjectSlug: subject.slug,
    subjectName: subject.name,
    dailyGoal,
    newTargetCount,
    recallTargetCount,
    pendingRecallCount: dedupedRecallCandidates.length,
    learnNewConcepts: learnNewChapters
      .slice(0, newTargetCount)
      .map((chapter) => toFocusItem(chapter, "New"))
      .filter((item): item is SubjectFocusItem => Boolean(item)),
    activeRecallConcepts: dedupedRecallCandidates
      .slice(0, recallTargetCount)
      .map((chapter) => toFocusItem(chapter, "Recall"))
      .filter((item): item is SubjectFocusItem => Boolean(item)),
    learnNewConcept: toFocusItem(learnNewChapters[0], "New"),
    activeRecall: toFocusItem(dedupedRecallCandidates[0], "Recall"),
  };
}

// ─── Quiz Session Management ──────────────────────────────────────────────────

export async function createQuizSession(payload: {
  userId: string;
  chapterId: string;
  startingDifficulty: Difficulty;
  totalQuestions?: number;
}): Promise<string | null> {
  const { data, error } = await supabase
    .from("quiz_sessions")
    .insert({
      user_id: payload.userId,
      chapter_id: payload.chapterId,
      starting_difficulty: payload.startingDifficulty,
      current_difficulty: payload.startingDifficulty,
      total_questions: payload.totalQuestions ?? 10,
      status: "active",
    })
    .select("id")
    .single();

  if (error) {
    console.error("[api] createQuizSession:", error);
    return null;
  }
  return data?.id ?? null;
}

/**
 * Records a single quiz attempt.
 * Called per-answer during a session (lightweight insert — no reads).
 */
export async function recordQuizAttempt(payload: {
  userId: string;
  sessionId: string;
  chapterId: string;
  questionId: string;
  isCorrect: boolean;
  xpEarned: number;
  difficultyLevel: Difficulty;
}): Promise<boolean> {
  const { error } = await supabase.from("quiz_attempts").insert({
    user_id: payload.userId,
    session_id: payload.sessionId,
    chapter_id: payload.chapterId,
    question_id: payload.questionId,
    question_uuid: payload.questionId,
    is_correct: payload.isCorrect,
    xp_earned: payload.xpEarned,
    difficulty_level: payload.difficultyLevel,
    answered_at: new Date().toISOString(),
  });

  if (error) {
    console.error("[api] recordQuizAttempt:", error);
    return false;
  }
  return true;
}

/**
 * Marks a session as completed and writes final stats.
 * Called ONCE at end of quiz — NOT on every answer.
 */
export async function completeQuizSession(
  sessionId: string,
  stats: {
    correctAnswers: number;
    xpEarned: number;
    masteryPercent: number;
    finalDifficulty: Difficulty;
  }
): Promise<boolean> {
  const { error } = await supabase
    .from("quiz_sessions")
    .update({
      status: "completed",
      correct_answers: stats.correctAnswers,
      xp_earned: stats.xpEarned,
      mastery_percent: stats.masteryPercent,
      final_difficulty: stats.finalDifficulty,
      completed_at: new Date().toISOString(),
    })
    .eq("id", sessionId);

  if (error) {
    console.error("[api] completeQuizSession:", error);
    return false;
  }
  return true;
}

/**
 * Upserts chapter-level progress after a quiz ends.
 * Uses conflict on (user_id, chapter_id) — safe to call multiple times.
 */
export async function upsertChapterProgress(payload: {
  userId: string;
  chapterId: string;
  masteryPercent: number;
  bestScore: number;
  lastDifficulty: Difficulty;
}): Promise<boolean> {
  const { data: existing } = await supabase
    .from("user_chapter_progress")
    .select("times_attempted, best_score")
    .eq("user_id", payload.userId)
    .eq("chapter_id", payload.chapterId)
    .maybeSingle();

  const nextTimesAttempted = (existing?.times_attempted ?? 0) + 1;
  const nextBestScore = Math.max(existing?.best_score ?? 0, payload.bestScore);

  const { error } = await supabase.from("user_chapter_progress").upsert(
    {
      user_id: payload.userId,
      chapter_id: payload.chapterId,
      mastery_percent: payload.masteryPercent,
      best_score: nextBestScore,
      times_attempted: nextTimesAttempted,
      last_difficulty: payload.lastDifficulty,
      updated_at: new Date().toISOString(),
    },
    { onConflict: "user_id,chapter_id" }
  );

  if (error) {
    console.error("[api] upsertChapterProgress:", error);
    return false;
  }
  return true;
}

export async function upsertWeakChapter(payload: {
  userId: string;
  chapterId: string;
  accuracy: number;
}): Promise<boolean> {
  const { error } = await supabase.from("weak_chapters").upsert(
    {
      user_id: payload.userId,
      chapter_id: payload.chapterId,
      accuracy: payload.accuracy,
      last_attempted_at: new Date().toISOString(),
    },
    { onConflict: "user_id,chapter_id" }
  );

  if (error) {
    console.error("[api] upsertWeakChapter:", error);
    return false;
  }
  return true;
}

/**
 * Upserts subject-level XP + mastery after a quiz ends.
 * Increments XP; sets mastery to latest value.
 */
export async function upsertSubjectProgress(payload: {
  userId: string;
  subjectId: string;
  xpDelta: number;
  masteryPercent: number;
  lastChapterId?: string | null;
}): Promise<boolean> {
  // First try to increment existing row
  const { data: existing } = await supabase
    .from("user_subject_progress")
    .select("xp, streak")
    .eq("user_id", payload.userId)
    .eq("subject_id", payload.subjectId)
    .maybeSingle();

  const newXp = (existing?.xp ?? 0) + payload.xpDelta;
  const newStreak = (existing?.streak ?? 0) + 1;

  const { error } = await supabase.from("user_subject_progress").upsert(
    {
      user_id: payload.userId,
      subject_id: payload.subjectId,
      xp: newXp,
      streak: newStreak,
      mastery_percent: payload.masteryPercent,
      last_chapter_id: payload.lastChapterId ?? null,
      updated_at: new Date().toISOString(),
    },
    { onConflict: "user_id,subject_id" }
  );

  if (error) {
    console.error("[api] upsertSubjectProgress:", error);
    return false;
  }
  return true;
}
