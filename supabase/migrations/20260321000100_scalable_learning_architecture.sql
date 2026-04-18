DO $$
BEGIN
  IF NOT EXISTS (
    SELECT 1 FROM pg_type WHERE typname = 'difficulty_level'
  ) THEN
    CREATE TYPE public.difficulty_level AS ENUM ('easy', 'medium', 'hard');
  END IF;
END $$;

CREATE TABLE IF NOT EXISTS public.classes (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  grade_number INTEGER NOT NULL UNIQUE CHECK (grade_number BETWEEN 1 AND 12),
  name TEXT NOT NULL UNIQUE,
  slug TEXT NOT NULL UNIQUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE IF NOT EXISTS public.subjects (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  class_id UUID NOT NULL REFERENCES public.classes(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  slug TEXT NOT NULL,
  icon TEXT,
  display_order INTEGER DEFAULT 0,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  UNIQUE (class_id, slug)
);

CREATE TABLE IF NOT EXISTS public.chapters (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  subject_id UUID NOT NULL REFERENCES public.subjects(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  slug TEXT NOT NULL,
  description TEXT,
  video_url TEXT,
  video_duration_seconds INTEGER DEFAULT 0 CHECK (video_duration_seconds >= 0),
  display_order INTEGER DEFAULT 0,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  UNIQUE (subject_id, slug)
);

CREATE TABLE IF NOT EXISTS public.chapter_content (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  chapter_id UUID NOT NULL REFERENCES public.chapters(id) ON DELETE CASCADE,
  title TEXT NOT NULL,
  summary TEXT,
  content_json JSONB NOT NULL DEFAULT '{}'::jsonb,
  content_version INTEGER NOT NULL DEFAULT 1,
  estimated_read_seconds INTEGER DEFAULT 0 CHECK (estimated_read_seconds >= 0),
  is_published BOOLEAN DEFAULT false,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  UNIQUE (chapter_id, content_version)
);

CREATE TABLE IF NOT EXISTS public.questions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  chapter_id UUID NOT NULL REFERENCES public.chapters(id) ON DELETE CASCADE,
  difficulty public.difficulty_level NOT NULL,
  question_text TEXT NOT NULL,
  explanation TEXT,
  correct_index INTEGER NOT NULL CHECK (correct_index BETWEEN 0 AND 3),
  xp_value INTEGER DEFAULT 10 CHECK (xp_value >= 0),
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

CREATE TABLE IF NOT EXISTS public.question_options (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  question_id UUID NOT NULL REFERENCES public.questions(id) ON DELETE CASCADE,
  option_index INTEGER NOT NULL CHECK (option_index BETWEEN 0 AND 3),
  option_text TEXT NOT NULL,
  UNIQUE (question_id, option_index)
);

CREATE TABLE IF NOT EXISTS public.quiz_sessions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  chapter_id UUID NOT NULL REFERENCES public.chapters(id) ON DELETE CASCADE,
  starting_difficulty public.difficulty_level NOT NULL,
  current_difficulty public.difficulty_level,
  final_difficulty public.difficulty_level,
  total_questions INTEGER NOT NULL DEFAULT 10,
  correct_answers INTEGER NOT NULL DEFAULT 0,
  xp_earned INTEGER NOT NULL DEFAULT 0,
  mastery_percent INTEGER NOT NULL DEFAULT 0 CHECK (mastery_percent BETWEEN 0 AND 100),
  status TEXT NOT NULL DEFAULT 'active' CHECK (status IN ('active', 'completed', 'abandoned')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  completed_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE IF NOT EXISTS public.quiz_session_questions (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  session_id UUID NOT NULL REFERENCES public.quiz_sessions(id) ON DELETE CASCADE,
  question_id UUID NOT NULL REFERENCES public.questions(id) ON DELETE CASCADE,
  question_order INTEGER NOT NULL,
  difficulty_at_pick public.difficulty_level NOT NULL,
  answered_at TIMESTAMP WITH TIME ZONE,
  is_correct BOOLEAN,
  UNIQUE (session_id, question_order),
  UNIQUE (session_id, question_id)
);

ALTER TABLE public.quiz_attempts
  ADD COLUMN IF NOT EXISTS session_id UUID REFERENCES public.quiz_sessions(id) ON DELETE SET NULL;

ALTER TABLE public.quiz_attempts
  ADD COLUMN IF NOT EXISTS chapter_id UUID REFERENCES public.chapters(id) ON DELETE CASCADE;

ALTER TABLE public.quiz_attempts
  ADD COLUMN IF NOT EXISTS answered_at TIMESTAMP WITH TIME ZONE DEFAULT now();

CREATE TABLE IF NOT EXISTS public.user_subject_progress (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  subject_id UUID NOT NULL REFERENCES public.subjects(id) ON DELETE CASCADE,
  xp INTEGER DEFAULT 0,
  streak INTEGER DEFAULT 0,
  mastery_percent INTEGER DEFAULT 0 CHECK (mastery_percent BETWEEN 0 AND 100),
  last_chapter_id UUID REFERENCES public.chapters(id) ON DELETE SET NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  UNIQUE (user_id, subject_id)
);

CREATE TABLE IF NOT EXISTS public.user_chapter_progress (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  chapter_id UUID NOT NULL REFERENCES public.chapters(id) ON DELETE CASCADE,
  mastery_percent INTEGER DEFAULT 0 CHECK (mastery_percent BETWEEN 0 AND 100),
  best_score INTEGER DEFAULT 0,
  times_attempted INTEGER DEFAULT 0,
  last_difficulty public.difficulty_level,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  UNIQUE (user_id, chapter_id)
);

CREATE TABLE IF NOT EXISTS public.weak_chapters (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  chapter_id UUID NOT NULL REFERENCES public.chapters(id) ON DELETE CASCADE,
  accuracy INTEGER DEFAULT 0 CHECK (accuracy BETWEEN 0 AND 100),
  last_attempted_at TIMESTAMP WITH TIME ZONE DEFAULT now(),
  UNIQUE (user_id, chapter_id)
);

CREATE INDEX IF NOT EXISTS idx_subjects_class_id_slug
  ON public.subjects(class_id, slug);
CREATE INDEX IF NOT EXISTS idx_chapters_subject_id_slug_active
  ON public.chapters(subject_id, slug, is_active);
CREATE INDEX IF NOT EXISTS idx_chapter_content_chapter_published
  ON public.chapter_content(chapter_id, is_published);
CREATE INDEX IF NOT EXISTS idx_questions_chapter_difficulty_active
  ON public.questions(chapter_id, difficulty, is_active);
CREATE INDEX IF NOT EXISTS idx_question_options_question_order
  ON public.question_options(question_id, option_index);
CREATE INDEX IF NOT EXISTS idx_quiz_sessions_user_created
  ON public.quiz_sessions(user_id, created_at DESC);
CREATE INDEX IF NOT EXISTS idx_quiz_attempts_session_answered
  ON public.quiz_attempts(session_id, answered_at);
CREATE INDEX IF NOT EXISTS idx_quiz_attempts_user_answered
  ON public.quiz_attempts(user_id, answered_at DESC);
CREATE INDEX IF NOT EXISTS idx_user_subject_progress_user_subject
  ON public.user_subject_progress(user_id, subject_id);
CREATE INDEX IF NOT EXISTS idx_user_chapter_progress_user_chapter
  ON public.user_chapter_progress(user_id, chapter_id);
CREATE INDEX IF NOT EXISTS idx_weak_chapters_user_chapter
  ON public.weak_chapters(user_id, chapter_id);

ALTER TABLE public.classes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.subjects ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.chapters ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.chapter_content ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.questions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.question_options ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.quiz_sessions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.quiz_session_questions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_subject_progress ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_chapter_progress ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.weak_chapters ENABLE ROW LEVEL SECURITY;

CREATE POLICY "classes_public_read"
  ON public.classes FOR SELECT
  USING (true);

CREATE POLICY "subjects_public_read"
  ON public.subjects FOR SELECT
  USING (true);

CREATE POLICY "chapters_public_read"
  ON public.chapters FOR SELECT
  USING (is_active = true);

CREATE POLICY "chapter_content_public_read"
  ON public.chapter_content FOR SELECT
  USING (is_published = true);

CREATE POLICY "questions_public_read"
  ON public.questions FOR SELECT
  USING (is_active = true);

CREATE POLICY "question_options_public_read"
  ON public.question_options FOR SELECT
  USING (true);

CREATE POLICY "quiz_sessions_select_own"
  ON public.quiz_sessions FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "quiz_sessions_insert_own"
  ON public.quiz_sessions FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "quiz_sessions_update_own"
  ON public.quiz_sessions FOR UPDATE
  USING (auth.uid() = user_id);

CREATE POLICY "quiz_session_questions_select_own"
  ON public.quiz_session_questions FOR SELECT
  USING (
    EXISTS (
      SELECT 1
      FROM public.quiz_sessions qs
      WHERE qs.id = quiz_session_questions.session_id
        AND qs.user_id = auth.uid()
    )
  );

CREATE POLICY "quiz_session_questions_insert_own"
  ON public.quiz_session_questions FOR INSERT
  WITH CHECK (
    EXISTS (
      SELECT 1
      FROM public.quiz_sessions qs
      WHERE qs.id = quiz_session_questions.session_id
        AND qs.user_id = auth.uid()
    )
  );

CREATE POLICY "user_subject_progress_select_own"
  ON public.user_subject_progress FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "user_subject_progress_insert_own"
  ON public.user_subject_progress FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "user_subject_progress_update_own"
  ON public.user_subject_progress FOR UPDATE
  USING (auth.uid() = user_id);

CREATE POLICY "user_chapter_progress_select_own"
  ON public.user_chapter_progress FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "user_chapter_progress_insert_own"
  ON public.user_chapter_progress FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "user_chapter_progress_update_own"
  ON public.user_chapter_progress FOR UPDATE
  USING (auth.uid() = user_id);

CREATE POLICY "weak_chapters_select_own"
  ON public.weak_chapters FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "weak_chapters_insert_own"
  ON public.weak_chapters FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "weak_chapters_update_own"
  ON public.weak_chapters FOR UPDATE
  USING (auth.uid() = user_id);
