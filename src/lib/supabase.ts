import { createClient } from '@supabase/supabase-js';

// IMPORTANT: Get these values from your Supabase project settings
// https://app.supabase.com/project/[project-id]/settings/api

const SUPABASE_URL = import.meta.env.VITE_SUPABASE_URL || '';
const SUPABASE_ANON_KEY = import.meta.env.VITE_SUPABASE_ANON_KEY || '';

if (!SUPABASE_URL || !SUPABASE_ANON_KEY) {
  console.warn('⚠️ Supabase credentials not configured. Using mock data.');
}

export const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY);

// Type definitions for Supabase tables
export interface UserProgress {
  id?: string;
  user_id: string;
  subject: string;
  topic: string;
  xp: number;
  streak: number;
  mastery_percent: number;
  last_concept: string | null;
  created_at?: string;
  updated_at?: string;
}

export interface WeakConcept {
  id?: string;
  user_id: string;
  concept_name: string;
  topic_path: string;
  accuracy: number;
  last_attempted: string;
  created_at?: string;
}

export interface QuizAttempt {
  id?: string;
  user_id: string;
  question_id: string;
  is_correct: boolean;
  difficulty_level: 'easy' | 'medium' | 'hard';
  xp_earned: number;
  timestamp?: string;
}
