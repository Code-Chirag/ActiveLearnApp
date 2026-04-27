-- Create spaced_repetition_items table
CREATE TABLE IF NOT EXISTS spaced_repetition_items (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES auth.users NOT NULL,
  chapter_id TEXT NOT NULL,
  question_id TEXT, -- nullable for chapter-level tracking
  easiness_factor NUMERIC DEFAULT 2.5,
  interval_days INTEGER DEFAULT 1,
  repetitions INTEGER DEFAULT 0,
  next_review_date DATE DEFAULT CURRENT_DATE,
  last_reviewed_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  UNIQUE (user_id, chapter_id, question_id)
);

-- Enable Row Level Security
ALTER TABLE spaced_repetition_items ENABLE ROW LEVEL SECURITY;

-- Create Policy
CREATE POLICY "users manage own sr items"
ON spaced_repetition_items
FOR ALL
USING (auth.uid() = user_id);
