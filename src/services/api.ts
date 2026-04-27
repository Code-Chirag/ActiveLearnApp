import { supabase } from "@/lib/supabase";

export async function toggleChapterCompletion(
  userId: string,
  chapterId: string,
  isCompleted: boolean
): Promise<boolean> {
  const { error } = await supabase
    .from("user_chapter_progress")
    .upsert({
      user_id: userId,
      chapter_id: chapterId,
      is_completed: isCompleted,
      updated_at: new Date().toISOString(),
    }, { onConflict: "user_id,chapter_id" });

  if (error) {
    console.error("[api] toggleChapterCompletion:", error);
    return false;
  }
  return true;
}

export async function fetchChaptersWithProgress(
  subjectIdOrSlug: string,
  userId: string,
  classId?: string
): Promise<any[]> {
  let targetSubjectId = subjectIdOrSlug;
  const isUuid = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i.test(subjectIdOrSlug);
  
  if (!isUuid) {
    const { data: subjectData, error: subjectError } = await supabase
      .from("subjects")
      .select("id")
      .eq("slug", subjectIdOrSlug)
      .maybeSingle();
      
    if (subjectError || !subjectData) {
      console.error("[api] fetchChaptersWithProgress: Subject not found for slug", subjectIdOrSlug);
      return [];
    }
    targetSubjectId = subjectData.id;
  }

  const { data, error } = await supabase
    .from("chapters")
    .select("id, name, slug, description, video_url, video_duration_seconds, display_order")
    .eq("subject_id", targetSubjectId)
    .order("display_order", { ascending: true });
    
  if (error) {
    console.error("[api] fetchChaptersWithProgress error:", error);
    return [];
  }
  return data ?? [];
}

export async function deleteStudyPlan(planId: string): Promise<boolean> {
  const { error } = await supabase
    .from("user_plans")
    .delete()
    .eq("id", planId);
  return !error;
}

export async function fetchStudyPlans(userId: string, date: string): Promise<any[]> {
  const { data, error } = await supabase
    .from("user_plans")
    .select("*, chapters(id, name, subjects(name))")
    .eq("user_id", userId)
    .eq("plan_date", date);
  return data ?? [];
}

export async function createStudyPlan(userId: string, chapterId: string, date: string): Promise<boolean> {
  const { error } = await supabase
    .from("user_plans")
    .insert({
      user_id: userId,
      chapter_id: chapterId,
      plan_date: date,
    });
  return !error;
}

export async function fetchMonthlyDailyActivity(
  userId: string,
  year: number,
  month: number
): Promise<any[]> {
  const startDate = `${year}-${String(month).padStart(2, '0')}-01`;
  const endDate = `${year}-${String(month).padStart(2, '0')}-31`;
  
  const { data, error } = await supabase
    .from("user_daily_activity")
    .select("activity_date, xp_earned, quizzes_completed")
    .eq("user_id", userId)
    .gte("activity_date", startDate)
    .lte("activity_date", endDate);

  if (error) {
    console.error("[api] fetchMonthlyDailyActivity:", error);
    return [];
  }
  return data ?? [];
}

export async function fetchRecentActivityDates(userId: string): Promise<string[]> {
  const { data, error } = await supabase
    .from("user_daily_activity")
    .select("activity_date")
    .eq("user_id", userId)
    .order("activity_date", { ascending: false })
    .limit(30);

  if (error) {
    console.error("[api] fetchRecentActivityDates:", error);
    return [];
  }
  return data.map((d) => d.activity_date);
}

export async function fetchDashboardData(userId: string): Promise<any> {
  const [progressRes, chaptersRes, completedRes] = await Promise.all([
    supabase.from("user_subject_progress").select("*, subjects(*)").eq("user_id", userId),
    supabase.from("chapters").select("id, subject_id, subjects(slug)"),
    supabase.from("user_chapter_progress")
      .select("chapter_id, chapters(subject_id, subjects(slug))")
      .eq("user_id", userId)
      .eq("is_completed", true)
  ]);

  if (progressRes.error) console.error("[api] fetchDashboardData progress:", progressRes.error);
  if (chaptersRes.error) console.error("[api] fetchDashboardData chapters:", chaptersRes.error);
  if (completedRes.error) console.error("[api] fetchDashboardData completed:", completedRes.error);

  const stats: Record<string, { total: number; completed: number; slug?: string }> = {};
  
  chaptersRes.data?.forEach(row => {
    const s = row.subjects as any;
    const slug = s?.slug;
    const sid = row.subject_id;
    if (!stats[sid]) stats[sid] = { total: 0, completed: 0, slug };
    stats[sid].total += 1;
    if (slug && !stats[slug]) stats[slug] = stats[sid];
  });

  completedRes.data?.forEach(row => {
    const c = row.chapters as any;
    const sid = c?.subject_id;
    const slug = c?.subjects?.slug;
    if (sid) {
      if (!stats[sid]) stats[sid] = { total: 0, completed: 0, slug };
      stats[sid].completed += 1;
      if (slug && !stats[slug]) stats[slug] = stats[sid];
    }
  });

  return {
    subjectProgress: progressRes.data ?? [],
    allSubjectStats: stats
  };
}

export async function upsertDailyActivity(payload: {
  userId: string;
  xpEarned: number;
  quizzesCompleted: number;
}): Promise<boolean> {
  const { error } = await supabase
    .from("user_daily_activity")
    .upsert({
      user_id: payload.userId,
      xp_earned: payload.xpEarned,
      quizzes_completed: payload.quizzesCompleted,
      activity_date: new Date().toISOString().split('T')[0],
    }, { onConflict: "user_id,activity_date" });

  if (error) {
    console.error("[api] upsertDailyActivity:", error);
    return false;
  }
  return true;
}

export async function fetchSubjectIdBySlug(
  subjectSlug: string,
  selectedClassId?: string | null
): Promise<string | null> {
  const { data, error } = await supabase
    .from("subjects")
    .select("id")
    .eq("slug", subjectSlug)
    .maybeSingle();

  if (error || !data) return null;
  return data.id;
}

export async function fetchChapterContextBySlugs(
  subjectSlug: string,
  chapterSlug: string,
  selectedClassId?: string | null,
  chapterTitle?: string | null
): Promise<{ chapterId: string; subjectId: string } | null> {
  const { data, error } = await supabase
    .from("chapters")
    .select("id, subject_id")
    .eq("slug", chapterSlug)
    .maybeSingle();

  if (error || !data) return null;
  return { chapterId: data.id, subjectId: data.subject_id };
}

export async function fetchChapterContextById(
  chapterId: string
): Promise<{ chapterId: string; subjectId: string } | null> {
  const { data, error } = await supabase
    .from("chapters")
    .select("id, subject_id")
    .eq("id", chapterId)
    .maybeSingle();

  if (error || !data) return null;
  return { chapterId: data.id, subjectId: data.subject_id };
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

export async function fetchSubjectFocusToday(
  userId: string,
  subjectSlug: string,
  options?: {
    dailyGoal?: number;
    activeSubjectsCount?: number;
  }
): Promise<any | null> {
  const { data: subject, error: subjectError } = await supabase
    .from("subjects")
    .select("id, name, slug")
    .eq("slug", subjectSlug)
    .maybeSingle();

  if (subjectError || !subject) return null;

  return {
    subjectId: subject.id,
    subjectSlug: subject.slug,
    subjectName: subject.name,
    learnNewConcepts: [],
    activeRecallConcepts: [],
    learnNewConcept: null,
    activeRecall: null,
  };
}

export async function upsertChapterProgress(payload: {
  userId: string;
  chapterId: string;
  masteryPercent: number;
  bestScore: number;
  lastDifficulty: string;
}): Promise<boolean> {
  const { error } = await supabase.from("user_chapter_progress").upsert(
    {
      user_id: payload.userId,
      chapter_id: payload.chapterId,
      mastery_percent: payload.masteryPercent,
      best_score: payload.bestScore,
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

export async function upsertSubjectProgress(payload: {
  userId: string;
  subjectId: string;
  xpDelta: number;
  masteryPercent: number;
  lastChapterId?: string | null;
}): Promise<boolean> {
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

  return !error;
}
