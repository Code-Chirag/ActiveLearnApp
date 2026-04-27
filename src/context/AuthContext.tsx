import React, { createContext, useContext, useState, useEffect, ReactNode } from 'react';
import { supabase } from '@/lib/supabase';
import {
  ensureCurrentUserProfile,
  fetchUserProfileWithClass,
  updateUserSelectedClass,
  updateUserProfile,
} from '@/services/supabaseUserProgress';
import { upsertDailyActivity } from '@/services/api';

interface User {
  id: string;
  email: string;
  name?: string;
  selectedClassId?: string | null;
  selectedClassSlug?: string | null;
  selectedClassName?: string | null;
}

interface AuthContextType {
  user: User | null;
  login: (email: string, password: string) => Promise<{success: boolean; error?: string}>;
  signup: (email: string, password: string, name?: string, selectedClassId?: string) => Promise<{success: boolean; error?: string}>;
  setSelectedClass: (classId: string) => Promise<boolean>;
  updateProfile: (updates: { name?: string }) => Promise<boolean>;
  refreshUser: () => Promise<void>;
  logout: () => Promise<void>;
}

const AuthContext = createContext<AuthContextType | undefined>(undefined);
const DUPLICATE_EMAIL_MESSAGE = 'Email already registered. Please log in or use a different email.';

export function useAuth() {
  const context = useContext(AuthContext);
  if (context === undefined) {
    throw new Error('useAuth must be used within an AuthProvider');
  }
  return context;
}

export function AuthProvider({ children }: { children: ReactNode }) {
  const [user, setUser] = useState<User | null>(null);
  const [loading, setLoading] = useState(true);

  const recordLoginActivity = (userId: string) => {
    void upsertDailyActivity({
      userId,
      xpEarned: 0,
      quizzesCompleted: 0,
    }).then((saved) => {
      if (saved) {
        window.dispatchEvent(new Event('dashboard:refresh'));
      }
    }).catch((error) => {
      console.error('Failed to record login activity:', error);
    });
  };

  const hydrateUserProfile = (authUser: { id: string; email?: string | null; user_metadata?: Record<string, unknown> }) => {
    void (async () => {
      const userReady = await ensureCurrentUserProfile();
      if (!userReady) return;

      const profile = await fetchUserProfileWithClass(authUser.id);
      if (!profile) return;

      setUser({
        id: authUser.id,
        email: authUser.email || profile.email || '',
        name: profile.name || (authUser.user_metadata?.name as string) || 'Learner',
        selectedClassId: profile.selected_class_id || (authUser.user_metadata?.selected_class_id as string) || null,
        selectedClassSlug: profile.selected_class_slug || null,
        selectedClassName: profile.selected_class_name || null,
      });
    })().catch((error) => {
      console.error('Background profile sync failed:', error);
    });
  };

  // Check if user is already logged in via Supabase
  useEffect(() => {
    const checkUser = async () => {
      try {
        const { data: { session } } = await supabase.auth.getSession();
        
        if (session?.user) {
          setUser(prev => ({
            ...prev,
            id: session.user.id,
            email: session.user.email || '',
            name: (session.user.user_metadata?.name as string) || prev?.name || 'Learner',
            selectedClassId: (session.user.user_metadata?.selected_class_id as string) || prev?.selectedClassId || null,
          } as User));
          hydrateUserProfile(session.user);
          recordLoginActivity(session.user.id);
        }
      } catch (error) {
        console.error('Error checking user session:', error);
      } finally {
        setLoading(false);
      }
    };

    checkUser();

    // Listen for auth changes
    const { data: { subscription } } = supabase.auth.onAuthStateChange(
      async (event, session) => {
        if (session?.user) {
          setUser(prev => ({
            ...prev,
            id: session.user.id,
            email: session.user.email || '',
            name: (session.user.user_metadata?.name as string) || prev?.name || 'Learner',
            selectedClassId: (session.user.user_metadata?.selected_class_id as string) || prev?.selectedClassId || null,
          } as User));
          hydrateUserProfile(session.user);
        } else {
          setUser(null);
        }
      }
    );
    return () => subscription?.unsubscribe();
  }, []);

  const login = async (email: string, password: string): Promise<{success: boolean; error?: string}> => {
    try {
      const { data, error } = await supabase.auth.signInWithPassword({
        email,
        password,
      });

      if (error) {
        console.error('Login error:', error);
        return { success: false, error: error.message };
      }

      if (data.user) {
        const userData: User = {
          id: data.user.id,
          email: data.user.email || '',
          name: data.user.user_metadata?.name || 'Learner',
        };
        setUser(userData);
        hydrateUserProfile(data.user);
        recordLoginActivity(data.user.id);
        return { success: true };
      }

      return { success: false, error: 'Login failed' };
    } catch (error) {
      console.error('Unexpected login error:', error);
      return { success: false, error: 'An unexpected error occurred' };
    }
  };

  const signup = async (
    email: string,
    password: string,
    name = '',
    selectedClassId = ''
  ): Promise<{success: boolean; error?: string}> => {
    try {
      console.log('Attempting signup with email:', email);
      
      const { data, error } = await supabase.auth.signUp({
        email,
        password,
        options: {
          data: {
            name: name || 'Learner',
            selected_class_id: selectedClassId || null,
          },
        },
      });

      console.log('Signup response:', { data, error });

      if (error) {
        console.error('Signup error:', error);
        
        // Map Supabase error codes to user-friendly messages
        if (error.code === 'user_already_exists') {
          return { success: false, error: DUPLICATE_EMAIL_MESSAGE };
        }
        if (error.message.includes('already exists')) {
          return { success: false, error: DUPLICATE_EMAIL_MESSAGE };
        }
        if (error.message.includes('user_already_exists')) {
          return { success: false, error: DUPLICATE_EMAIL_MESSAGE };
        }
        
        return { success: false, error: error.message || 'Signup failed' };
      }

      if (data.user && Array.isArray(data.user.identities) && data.user.identities.length === 0) {
        return { success: false, error: DUPLICATE_EMAIL_MESSAGE };
      }

      if (data.user) {
        console.log('Signup successful, user ID:', data.user.id);
        const userData: User = {
          id: data.user.id,
          email: data.user.email || '',
          name: name || 'Learner',
          selectedClassId: selectedClassId || null,
        };
        setUser(userData);
        hydrateUserProfile(data.user);
        return { success: true };
      }

      return { success: false, error: 'Signup failed' };
    } catch (error) {
      console.error('Unexpected signup error:', error);
      return { success: false, error: 'An unexpected error occurred' };
    }
  };

  const setSelectedClass = async (classId: string): Promise<boolean> => {
    if (!user?.id) return false;

    const updated = await updateUserSelectedClass(user.id, classId);
    if (!updated) return false;

    const profile = await fetchUserProfileWithClass(user.id);
    if (!profile) return false;

    setUser((prev) =>
      prev
        ? {
            ...prev,
            selectedClassId: profile.selected_class_id || null,
            selectedClassSlug: profile.selected_class_slug || null,
            selectedClassName: profile.selected_class_name || null,
          }
        : prev
    );

    return true;
  };

  const refreshUser = async () => {
    if (!user?.id) return;
    const profile = await fetchUserProfileWithClass(user.id);
    if (!profile) return;

    setUser({
      id: user.id,
      email: user.email || profile.email || '',
      name: profile.name || user.name || 'Learner',
      selectedClassId: profile.selected_class_id || null,
      selectedClassSlug: profile.selected_class_slug || null,
      selectedClassName: profile.selected_class_name || null,
    });
  };

  const updateProfile = async (updates: { name?: string }): Promise<boolean> => {
    if (!user?.id) return false;

    const updated = await updateUserProfile(user.id, updates);
    if (!updated) return false;

    await refreshUser();
    return true;
  };

  const logout = async () => {
    try {
      console.log('Supabase logout starting...');
      const { error } = await supabase.auth.signOut();
      if (error) {
        console.error('Supabase signOut error:', error);
      }
      console.log('Setting user to null');
      setUser(null);
      console.log('Logout completed');
    } catch (error) {
      console.error('Logout error:', error);
    }
  };

  if (loading) {
    return (
      <div className="min-h-svh flex items-center justify-center bg-gradient-to-b from-indigo-50 via-purple-50 to-pink-50">
        <div className="text-center">
          <h2 className="text-2xl font-bold text-gray-900">Loading...</h2>
        </div>
      </div>
    );
  }

  return (
    <AuthContext.Provider value={{ user, login, signup, setSelectedClass, updateProfile, refreshUser, logout }}>
      {children}
    </AuthContext.Provider>
  );
}
