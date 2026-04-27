import { supabase } from '@/lib/supabase';
import { UserProgress, WeakConcept, QuizAttempt } from '@/lib/supabase';

interface AppUserProfile {
  id: string;
  email: string;
  name?: string;
  avatar_url?: string | null;
  selected_class_id?: string | null;
}

export interface UserProfileWithClass extends AppUserProfile {
  selected_class_slug?: string | null;
  selected_class_name?: string | null;
}

export interface ClassOption {
  id: string;
  name: string;
  slug: string;
  grade_number: number;
}

/**
 * Ensure the authenticated user also exists in the public users table.
 * Uses a singleton promise to prevent concurrent calls from causing race conditions.
 */
let ensureProfilePromise: Promise<boolean> | null = null;

export async function ensureCurrentUserProfile(): Promise<boolean> {
  if (ensureProfilePromise) {
    return ensureProfilePromise;
  }

  ensureProfilePromise = (async () => {
    try {
      const {
        data: { user },
        error: authError,
      } = await supabase.auth.getUser();

      if (authError || !user) {
        console.error('Error fetching authenticated user:', authError);
        return false;
      }

      // Check if profile already exists
      const { data: existingProfile, error: fetchError } = await supabase
        .from('users')
        .select('id')
        .eq('id', user.id)
        .maybeSingle();

      if (fetchError) {
        console.error('Error checking existing profile:', fetchError);
      }

      // Only upsert if it doesn't exist
      if (!existingProfile) {
        const profile: AppUserProfile = {
          id: user.id,
          email: user.email || '',
          name: user.user_metadata?.name || 'Learner',
          avatar_url: user.user_metadata?.avatar_url || null,
          selected_class_id: user.user_metadata?.selected_class_id || null,
        };

        const { error } = await supabase
          .from('users')
          .upsert(profile, { onConflict: 'id' });

        if (error) {
          const message = error.message || '';
          if (message.includes("selected_class_id")) {
            const { selected_class_id: _omit, ...legacyProfile } = profile;
            const { error: legacyError } = await supabase
              .from('users')
              .upsert(legacyProfile, { onConflict: 'id' });

            if (legacyError) {
              console.error('Error ensuring user profile (legacy fallback):', legacyError);
              return false;
            }
            return true;
          }

          console.error('Error ensuring user profile:', error);
          return false;
        }
      }

      return true;
    } catch (error) {
      console.error('Database error:', error);
      return false;
    } finally {
      // Small delay before clearing the promise to handle rapid successive calls
      // but still allow fresh checks later in the session if needed.
      setTimeout(() => {
        ensureProfilePromise = null;
      }, 2000);
    }
  })();

  return ensureProfilePromise;
}

export async function fetchAvailableClasses(): Promise<ClassOption[]> {
  try {
    const { data, error } = await supabase
      .from('classes')
      .select('id,name,slug,grade_number')
      .order('grade_number', { ascending: true });

    if (error) {
      console.error('Error fetching classes:', error);
      return [];
    }

    return (data as ClassOption[]) || [];
  } catch (error) {
    console.error('Database error:', error);
    return [];
  }
}

/**
 * Fetch user profile with class info.
 * Uses a singleton promise to prevent concurrent calls for the same user.
 */
let fetchProfilePromises: Record<string, Promise<UserProfileWithClass | null>> = {};

export async function fetchUserProfileWithClass(
  userId: string
): Promise<UserProfileWithClass | null> {
  if (fetchProfilePromises[userId]) {
    return fetchProfilePromises[userId];
  }

  fetchProfilePromises[userId] = (async () => {
    try {
      const { data: profile, error: profileError } = await supabase
        .from('users')
        .select('id,email,name,avatar_url,selected_class_id')
        .eq('id', userId)
        .maybeSingle();

      let resolvedProfile = profile;
      if (profileError) {
        const message = profileError.message || '';
        if (message.includes('selected_class_id')) {
          const { data: legacyProfile, error: legacyProfileError } = await supabase
            .from('users')
            .select('id,email,name,avatar_url')
            .eq('id', userId)
            .maybeSingle();

          if (legacyProfileError) {
            console.error('Error fetching user profile (legacy fallback):', legacyProfileError);
            return null;
          }

          resolvedProfile = {
            ...legacyProfile,
            selected_class_id: null,
          } as AppUserProfile;
        } else {
          console.error('Error fetching user profile:', profileError);
          return null;
        }
      }

      if (!resolvedProfile) {
        return null;
      }

      let selectedClassSlug: string | null = null;
      let selectedClassName: string | null = null;

      if (resolvedProfile.selected_class_id) {
        const { data: classRow, error: classError } = await supabase
          .from('classes')
          .select('slug,name')
          .eq('id', resolvedProfile.selected_class_id)
          .maybeSingle();

        if (classError) {
          console.error('Error fetching selected class:', classError);
        } else {
          selectedClassSlug = classRow?.slug || null;
          selectedClassName = classRow?.name || null;
        }
      }

      return {
        ...resolvedProfile,
        selected_class_slug: selectedClassSlug,
        selected_class_name: selectedClassName,
      };
    } catch (error) {
      console.error('Database error:', error);
      return null;
    } finally {
      setTimeout(() => {
        delete fetchProfilePromises[userId];
      }, 2000);
    }
  })();

  return fetchProfilePromises[userId];
}

export async function updateUserSelectedClass(
  userId: string,
  classId: string
): Promise<boolean> {
  try {
    // 1. Update public.users table
    const { error: dbError } = await supabase
      .from('users')
      .update({ selected_class_id: classId })
      .eq('id', userId);

    if (dbError) {
      const message = dbError.message || '';
      if (!message.includes('selected_class_id')) {
        console.error('Error updating selected class in DB:', dbError);
        return false;
      }
      // If column is missing, we still try to update auth metadata
    }

    // 2. Sync with Supabase Auth metadata for persistence across sessions/refreshes
    const { error: authError } = await supabase.auth.updateUser({
      data: { selected_class_id: classId }
    });

    if (authError) {
      console.error('Error syncing class to auth metadata:', authError);
    }

    return true;
  } catch (error) {
    console.error('Database error updating selected class:', error);
    return false;
  }
}

/**
 * Fetch user progress from Supabase
 */
export async function getUserProgressFromDB(userId: string): Promise<UserProgress | null> {
  try {
    const { data, error } = await supabase
      .from('user_progress')
      .select('*')
      .eq('user_id', userId)
      .order('updated_at', { ascending: false })
      .limit(1)
      .maybeSingle();

    if (error) {
      console.error('Error fetching user progress:', error);
      return null;
    }

    return data || null;
  } catch (error) {
    console.error('Database error:', error);
    return null;
  }
}

/**
 * Update user progress in Supabase
 */
export async function updateUserProgress(
  userId: string,
  updates: Partial<UserProgress>
): Promise<boolean> {
  try {
    const { error } = await supabase
      .from('user_progress')
      .update(updates)
      .eq('user_id', userId);

    if (error) {
      console.error('Error updating progress:', error);
      return false;
    }
    return true;
  } catch (error) {
    console.error('Database error:', error);
    return false;
  }
}

/**
 * Create new user progress record
 */
export async function createUserProgress(progress: UserProgress): Promise<boolean> {
  try {
    const userReady = await ensureCurrentUserProfile();
    if (!userReady) {
      return false;
    }

    const { error } = await supabase
      .from('user_progress')
      .insert([progress]);

    if (error) {
      console.error('Error creating progress:', error);
      return false;
    }
    return true;
  } catch (error) {
    console.error('Database error:', error);
    return false;
  }
}

/**
 * Fetch user progress for a specific subject
 */
export async function getUserProgressBySubject(
  userId: string,
  subject: string
): Promise<UserProgress | null> {
  try {
    const { data, error } = await supabase
      .from('user_progress')
      .select('*')
      .eq('user_id', userId)
      .eq('subject', subject)
      .maybeSingle();

    if (error) {
      console.error('Error fetching subject progress:', error);
      return null;
    }

    return data || null;
  } catch (error) {
    console.error('Database error:', error);
    return null;
  }
}

/**
 * Save quiz attempt
 */
export async function saveQuizAttempt(attempt: QuizAttempt): Promise<boolean> {
  try {
    const userReady = await ensureCurrentUserProfile();
    if (!userReady) {
      return false;
    }

    const { error } = await supabase
      .from('quiz_attempts')
      .insert([attempt]);

    if (error) {
      console.error('Error saving quiz attempt:', error);
      return false;
    }
    return true;
  } catch (error) {
    console.error('Database error:', error);
    return false;
  }
}

/**
 * Upsert aggregate user progress for a subject after a quiz session
 */
export async function upsertUserProgress(
  progress: UserProgress
): Promise<boolean> {
  try {
    const userReady = await ensureCurrentUserProfile();
    if (!userReady) {
      return false;
    }

    const existingProgress = await getUserProgressBySubject(
      progress.user_id,
      progress.subject
    );

    const payload: UserProgress = existingProgress
      ? {
          ...existingProgress,
          ...progress,
          xp: (existingProgress.xp || 0) + (progress.xp || 0),
        }
      : progress;

    const { error } = await supabase
      .from('user_progress')
      .upsert(payload, { onConflict: 'user_id,subject' });

    if (error) {
      console.error('Error upserting progress:', error);
      return false;
    }

    return true;
  } catch (error) {
    console.error('Database error:', error);
    return false;
  }
}

/**
 * Get weak concepts for user
 */
export async function getWeakConcepts(userId: string): Promise<WeakConcept[]> {
  try {
    const { data, error } = await supabase
      .from('weak_concepts')
      .select('*')
      .eq('user_id', userId)
      .order('accuracy', { ascending: true })
      .limit(5);

    if (error) {
      console.error('Error fetching weak concepts:', error);
      return [];
    }

    return data || [];
  } catch (error) {
    console.error('Database error:', error);
    return [];
  }
}

/**
 * Update weak concept
 */
export async function updateWeakConcept(
  conceptId: string,
  updates: Partial<WeakConcept>
): Promise<boolean> {
  try {
    const { error } = await supabase
      .from('weak_concepts')
      .update(updates)
      .eq('id', conceptId);

    if (error) {
      console.error('Error updating weak concept:', error);
      return false;
    }
    return true;
  } catch (error) {
    console.error('Database error:', error);
    return false;
  }
}

/**
 * Create or update a weak concept summary for the current concept/category
 */
export async function upsertWeakConcept(
  weakConcept: WeakConcept
): Promise<boolean> {
  try {
    const userReady = await ensureCurrentUserProfile();
    if (!userReady) {
      return false;
    }

    const { data: existingConcept, error: fetchError } = await supabase
      .from('weak_concepts')
      .select('*')
      .eq('user_id', weakConcept.user_id)
      .eq('concept_name', weakConcept.concept_name)
      .maybeSingle();

    if (fetchError) {
      console.error('Error fetching weak concept:', fetchError);
      return false;
    }

    const payload: WeakConcept = existingConcept
      ? {
          ...existingConcept,
          ...weakConcept,
          accuracy: weakConcept.accuracy,
        }
      : weakConcept;

    const { error } = await supabase
      .from('weak_concepts')
      .upsert(payload, { onConflict: 'user_id,concept_name' });

    if (error) {
      console.error('Error upserting weak concept:', error);
      return false;
    }

    return true;
  } catch (error) {
    console.error('Database error:', error);
    return false;
  }
}

/**
 * Update user profile (name, avatar etc) in the users table and sync with Auth metadata
 */
export async function updateUserProfile(
  userId: string,
  updates: Partial<AppUserProfile>
): Promise<boolean> {
  try {
    // 1. Update public.users table
    const { error: dbError } = await supabase
      .from('users')
      .update(updates)
      .eq('id', userId);

    if (dbError) {
      console.error('Error updating user profile in DB:', dbError);
      return false;
    }

    // 2. Sync with Supabase Auth metadata for persistence across sessions/refreshes
    if (updates.name || updates.avatar_url) {
      const { error: authError } = await supabase.auth.updateUser({
        data: { 
          name: updates.name,
          avatar_url: updates.avatar_url 
        }
      });
      if (authError) {
        console.error('Error syncing profile to auth metadata:', authError);
      }
    }

    return true;
  } catch (error) {
    console.error('Database error updating profile:', error);
    return false;
  }
}
