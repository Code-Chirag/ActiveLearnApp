CREATE TABLE IF NOT EXISTS public.user_plans (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES public.users(id) ON DELETE CASCADE,
  chapter_id UUID NOT NULL REFERENCES public.chapters(id) ON DELETE CASCADE,
  plan_date DATE NOT NULL DEFAULT CURRENT_DATE,
  is_completed BOOLEAN DEFAULT false,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT now()
);

ALTER TABLE public.user_plans ENABLE ROW LEVEL SECURITY;

CREATE POLICY "user_plans_select_own" ON public.user_plans 
  FOR SELECT USING (auth.uid() = user_id);

CREATE POLICY "user_plans_insert_own" ON public.user_plans 
  FOR INSERT WITH CHECK (auth.uid() = user_id);

CREATE POLICY "user_plans_update_own" ON public.user_plans 
  FOR UPDATE USING (auth.uid() = user_id);

CREATE POLICY "user_plans_delete_own" ON public.user_plans 
  FOR DELETE USING (auth.uid() = user_id);

CREATE INDEX IF NOT EXISTS idx_user_plans_user_date ON public.user_plans(user_id, plan_date);
