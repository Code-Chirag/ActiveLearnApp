const { createClient } = require('@supabase/supabase-js');
const { readFileSync } = require('fs');

// Use env vars from local shell (assuming they are set or reachable)
// or just hardcode/fetch them if needed. 
// For this environment, we'll try to read from the project root.
const env = require('dotenv').config({path: '.env'}).parsed;

const supabase = createClient(env.VITE_SUPABASE_URL, env.VITE_SUPABASE_SERVICE_ROLE_KEY);

async function run() {
  const sql = readFileSync('scripts/migration.sql', 'utf8');
  // Splitting by line because running a massive SQL block might be tricky
  // with the simple JS client.
  const { error } = await supabase.rpc('execute_sql', { sql_query: sql });
  if (error) console.error('Migration failed:', error);
  else console.log('Migration successful!');
}
run();
