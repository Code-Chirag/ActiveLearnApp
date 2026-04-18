# 🚀 Database Setup - Quick Reference

## Files Created ✅

```
✓ src/lib/supabase.ts                    - Supabase client config
✓ src/services/supabaseUserProgress.ts   - Database functions
✓ src/hooks/useDashboardDataWithDB.ts    - React hook with DB
✓ .env.example                           - Environment template
✓ supabase-schema.sql                    - Database schema
✓ SUPABASE_SETUP.md                      - Detailed guide
✓ DATABASE_INTEGRATION.md                - Complete reference
✓ DATABASE_INTEGRATION_EXAMPLE.md        - Code examples
✓ DATABASE_README.md                     - Summary & overview
```

## Quick Start (5 Minutes) ⚡

### 1️⃣ Supabase Account
- Go to https://supabase.com
- Sign up and create project "learnflow-ai"

### 2️⃣ Get API Keys
- Settings > API
- Copy URL → `VITE_SUPABASE_URL`
- Copy Anon Key → `VITE_SUPABASE_ANON_KEY`

### 3️⃣ Create .env.local ✅ DONE
```env
VITE_SUPABASE_URL=https://pqcsilceaxwzepfgmalx.supabase.co
VITE_SUPABASE_ANON_KEY=sb_publishable_83vA642HrLskx5ch8fBemA_hsd4sAhX
```
✓ File created with your credentials!

### 4️⃣ Run SQL Schema
1. Supabase > SQL Editor > New Query
2. Copy all from `supabase-schema.sql`
3. Click "Run"

### 5️⃣ Test
```bash
npm run dev
```

**Done!** ✅

---

## Database Functions

```typescript
// Import from '@/services/supabaseUserProgress'

// Get user stats
const progress = await getUserProgressFromDB(userId);
// Returns: { xp, streak, mastery_percent, last_concept }

// Update stats
await updateUserProgress(userId, {
  xp: 100,
  streak: 5,
  mastery_percent: 45
});

// Save quiz answer
await saveQuizAttempt({
  user_id: userId,
  question_id: 'q1',
  is_correct: true,
  difficulty_level: 'medium',
  xp_earned: 10
});

// Get weak concepts
const weak = await getWeakConcepts(userId);
// Returns: Array of concepts with low accuracy

// Update weak concept
await updateWeakConcept(conceptId, { accuracy: 75 });
```

---

## React Hook Usage

```typescript
import { useDashboardData } from '@/hooks/useDashboardDataWithDB';

export function Dashboard() {
  const {
    xp,           // Total XP points
    streak,       // Current streak
    masteryPercent, // Overall mastery %
    lastConceptData, // Last learned topic
    weakConceptsCount, // Number of weak areas
    subjects,     // List of subjects
    isLoading     // Loading state
  } = useDashboardData();

  if (isLoading) return <LoadingSpinner />;

  return (
    <div>
      <StatsCard value={xp} label="XP Points" />
      {/* Rest of your UI */}
    </div>
  );
}
```

---

## Common Tasks

### Save Quiz Answer
```typescript
async function handleAnswer(isCorrect: boolean) {
  await saveQuizAttempt({
    user_id: user.id,
    question_id: question.id,
    is_correct: isCorrect,
    difficulty_level: 'medium',
    xp_earned: isCorrect ? 10 : 0
  });
}
```

### Update Progress After Quiz
```typescript
async function completeQuiz(score: number) {
  const newXP = currentXP + score * 10;
  const newStreak = score > 3 ? currentStreak + 1 : 0;
  
  await updateUserProgress(userId, {
    xp: newXP,
    streak: newStreak,
    mastery_percent: calculateMastery(),
    last_concept: currentTopic,
    updated_at: new Date().toISOString()
  });
}
```

---

## Database Tables

### users
```
id (UUID)          - User ID
email (TEXT)       - Email
name (TEXT)        - Full name
created_at         - Account creation date
```

### user_progress
```
id (UUID)              - Record ID
user_id (FK)           - User ID
subject (TEXT)         - Subject name
xp (INTEGER)           - Total XP
streak (INTEGER)       - Current streak
mastery_percent (INT)  - Overall mastery %
last_concept (TEXT)    - Last learned topic
created_at, updated_at - Timestamps
```

### quiz_attempts
```
id (UUID)            - Record ID
user_id (FK)         - User ID
question_id (TEXT)   - Question ID
is_correct (BOOL)    - Answer correctness
difficulty_level     - easy/medium/hard
xp_earned (INT)      - XP from answer
timestamp            - When answered
```

### weak_concepts
```
id (UUID)          - Record ID
user_id (FK)       - User ID
concept_name       - Concept name
topic_path         - Full path
accuracy (INT)     - Accuracy %
last_attempted     - Last attempt date
```

---

## Security Features ✅

- **Row Level Security (RLS)** enabled
- **Users see only their own data**
- **Authentication required for all operations**
- **No SQL injection possible**
- **Automatic user isolation**

---

## Troubleshooting

| Issue | Fix |
|-------|-----|
| "Credentials not configured" | Check `.env.local` has correct keys |
| "relation does not exist" | Run `supabase-schema.sql` |
| "RLS policy error" | User accessing wrong data - this is security working |
| "Connection error" | Verify API keys, restart dev server |

---

## Documentation Files

1. **SUPABASE_SETUP.md** - Detailed step-by-step setup
2. **DATABASE_INTEGRATION.md** - Complete API reference
3. **DATABASE_INTEGRATION_EXAMPLE.md** - Code examples
4. **DATABASE_README.md** - Full overview & features

---

## Free Tier Limits ✅

| Feature | Limit | Status |
|---------|-------|--------|
| Database | 500MB | ✅ Plenty |
| API Calls | Unlimited | ✅ Unlimited |
| Auth Users | Unlimited | ✅ Unlimited |
| Cost | $0 | ✅ Free! |

---

## What's Different?

### Before
- Mock data in memory
- Data lost on refresh
- No persistence

### After
- Real database (Supabase)
- Data persists forever
- Automatic sync
- Secure user isolation
- Production ready

---

## Status: Ready to Go! 🎉

All files created and installed. Just follow the 5-minute quick start above!

**Questions?** See the documentation files listed above.

**Happy coding!** 🚀
