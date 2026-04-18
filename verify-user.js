import { createClient } from '@supabase/supabase-js';

const SUPABASE_URL = 'https://pqcsilceaxwzepfgmalx.supabase.co';
const SUPABASE_ANON_KEY = 'sb_publishable_83vA642HrLskx5ch8fBemA_hsd4sAhX';

const supabase = createClient(SUPABASE_URL, SUPABASE_ANON_KEY);

async function checkUser() {
  try {
    console.log('Checking for user: chiragsharmapec@gmail.com');
    
    // Query user_progress table to see if user exists
    const { data, error } = await supabase
      .from('user_progress')
      .select('*')
      .eq('user_id', '*'); // Get all to check
    
    if (error) {
      console.error('Error:', error);
      return;
    }
    
    console.log('User progress records found:');
    console.log(JSON.stringify(data, null, 2));
    
    // Also check auth users (this might fail due to RLS)
    const { data: authData, error: authError } = await supabase.auth.admin.listUsers();
    
    if (authError) {
      console.log('Note: Cannot list auth users without admin key (expected)');
      console.log('Please check Supabase dashboard -> Authentication -> Users tab');
    } else {
      console.log('Auth users:');
      console.log(JSON.stringify(authData, null, 2));
    }
    
  } catch (error) {
    console.error('Error:', error);
  }
}

checkUser();
