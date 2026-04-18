// EXAMPLE: How to Use Database in LearnFlow.tsx
// This shows the pattern for integrating Supabase

import { saveQuizAttempt, updateUserProgress } from '@/services/supabaseUserProgress';

// In your LearnFlow component, when user answers a question:

export default function LearnFlow() {
  const { user } = useAuth(); // Get current user
  
  async function handleAnswer(isCorrect: boolean) {
    const xpEarned = isCorrect ? 10 : 0;
    
    // 1. Save quiz attempt to database
    if (user?.id) {
      await saveQuizAttempt({
        user_id: user.id,
        question_id: currentQuestion.id,
        is_correct: isCorrect,
        difficulty_level: currentDifficulty,
        xp_earned: xpEarned
      });
      
      // 2. Update user's total progress
      await updateUserProgress(user.id, {
        xp: currentXP + xpEarned,
        streak: isCorrect ? currentStreak + 1 : 0,
        mastery_percent: calculateMastery(),
        last_concept: currentConcept,
        updated_at: new Date().toISOString()
      });
    }
    
    // Rest of your logic stays the same...
    handleNextQuestion();
  }
  
  return (
    // Your JSX stays the same, data is persisted to database
  );
}

// PATTERN: Every time user data changes, call updateUserProgress()
// Examples:
// - Correct answer → xp += 10, streak += 1
// - Wrong answer → streak = 0
// - Complete quiz → mastery_percent recalculate
// - Switch topic → last_concept = newTopic

// The database will automatically keep user progress synced!
