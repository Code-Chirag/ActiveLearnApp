const { createClient } = require('@supabase/supabase-js');

// Use environment variables directly
const supabase = createClient(process.env.VITE_SUPABASE_URL, process.env.VITE_SUPABASE_SERVICE_ROLE_KEY);

async function list() {
  const { data } = await supabase.from('chapters').select('id, slug');
  console.log(JSON.stringify(data, null, 2));
}
list();
