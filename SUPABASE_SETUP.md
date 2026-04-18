# Supabase Integration Setup Guide

## Step 1: Create a Free Supabase Project

1. Go to [supabase.com](https://supabase.com)
2. Click "Sign Up" and create an account
3. Click "New Project" and fill in:
   - Project Name: `learnflow-ai`
   - Database Password: Create a strong password
   - Region: Choose closest to you
4. Wait for the project to be created (2-3 minutes)

## Step 2: Get Your API Keys

1. Go to **Settings > API** in your Supabase dashboard
2. Copy these values:
   - `Project URL` → `VITE_SUPABASE_URL`
   - `Anon (public)` → `VITE_SUPABASE_ANON_KEY`
3. Create `.env.local` file in project root:
   ```
   VITE_SUPABASE_URL=https://your-project.supabase.co
   VITE_SUPABASE_ANON_KEY=your-anon-key-here
   ```

## Step 3: Create Database Tables

1. In Supabase dashboard, go to **SQL Editor**
2. Click "New Query"
3. Copy all SQL from `supabase-schema.sql` file
4. Paste and click "Run"
5. All tables and policies will be created automatically ✓

## Step 4: Set Up Authentication

The app already uses AuthContext. To sync with Supabase:

1. In Supabase, go to **Authentication > Providers**
2. Enable "Email" provider (already enabled by default)
3. (Optional) Enable Google/GitHub for social login

## Step 5: Update Your Code

### Option A: Gradual Migration (Recommended)
Keep mock data working while adding database:

```typescript
// In useDashboardData.ts or any hook
const progressFromDB = await getUserProgressFromDB(userId);
const progress = progressFromDB || DEFAULT_PROGRESS; // Falls back to mock
```

### Option B: Full Migration
Replace all mock data calls with database calls immediately.

## Step 6: Environment Variables Setup

Create `.env.local`:
```env
VITE_SUPABASE_URL=https://your-project-xxxxx.supabase.co
VITE_SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
```

## Step 7: Test Connection

Run your app:
```bash
npm run dev
```

Check browser console - if you see auth/connection errors, verify:
- ✓ `.env.local` file exists with correct keys
- ✓ Keys are from the same Supabase project
- ✓ Tables were created (check Supabase > Table Editor)

## Step 8: Initialize User Data

When a user signs up, create their progress record:

```typescript
// In Signup.tsx or AuthContext
const { data: user } = await supabase.auth.signUp({...});

if (user) {
  // Create initial progress record
  await createUserProgress({
    user_id: user.id,
    subject: 'Chemistry',
    xp: 0,
    streak: 0,
    mastery_percent: 0,
    last_concept: null
  });
}
```

## Database Schema Overview

```
users
├── id (UUID, primary key)
├── email
├── name
└── avatar_url

user_progress
├── id
├── user_id (FK to users)
├── subject
├── xp
├── streak
├── mastery_percent
└── last_concept

weak_concepts
├── id
├── user_id (FK to users)
├── concept_name
├── accuracy
└── last_attempted

quiz_attempts
├── id
├── user_id (FK to users)
├── question_id
├── is_correct
├── difficulty_level
└── xp_earned
```

## Features Enabled

✅ **Row Level Security (RLS)** - Users can only access their own data
✅ **Real-time Subscriptions** - Optional live updates (add when needed)
✅ **Automatic Timestamps** - created_at, updated_at auto-managed
✅ **Unique Constraints** - Prevent duplicate records

## Common Tasks

### Save a Quiz Answer
```typescript
import { saveQuizAttempt } from '@/services/supabaseUserProgress';

await saveQuizAttempt({
  user_id: userId,
  question_id: 'q1',
  is_correct: true,
  difficulty_level: 'medium',
  xp_earned: 10
});
```

### Update User XP
```typescript
import { updateUserProgress } from '@/services/supabaseUserProgress';

await updateUserProgress(userId, {
  xp: currentXP + 10,
  streak: currentStreak + 1
});
```

### Get Weak Concepts
```typescript
import { getWeakConcepts } from '@/services/supabaseUserProgress';

const weakConcepts = await getWeakConcepts(userId);
```

## Troubleshooting

**Error: "Supabase credentials not configured"**
- Check `.env.local` exists with correct keys
- Restart dev server: `npm run dev`

**Error: "row violates row-level security policy"**
- User is trying to access another user's data
- Check RLS policies in Supabase dashboard

**Error: "relation does not exist"**
- Tables not created yet
- Run the SQL from `supabase-schema.sql`

## Next Steps

1. ✅ Create Supabase account
2. ✅ Add API keys to `.env.local`
3. ✅ Run SQL schema
4. ✅ Update hooks to use database
5. Test with real data
6. Deploy to production

## Free Tier Limits

- **Database**: 500MB storage
- **API Calls**: Unlimited
- **Auth Users**: Unlimited
- **Realtime Connections**: 2 concurrent

You're well within free tier for this app! 🎉
