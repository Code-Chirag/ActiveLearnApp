const { createClient } = require('@supabase/supabase-js');
const fs = require('fs');
const path = require('path');

const envPath = path.join(__dirname, '../.env');
const envFile = fs.readFileSync(envPath, 'utf8');
const env = {};
envFile.split('\n').forEach(line => {
    const [key, value] = line.split('=');
    if (key && value) env[key.trim()] = value.trim();
});

const supabase = createClient(env.VITE_SUPABASE_URL, env.VITE_SUPABASE_SERVICE_ROLE_KEY);

async function check() {
    const { data, error } = await supabase.from('chapters').select('id, slug, name').eq('slug', 'basic-concepts');
    console.log('Chapter Data:', data);
    
    if (data && data.length > 0) {
        const { count, error: qError } = await supabase
            .from('questions')
            .select('*', { count: 'exact', head: true })
            .eq('chapter_id', data[0].id);
        console.log('Questions count for chapter:', count);
    }
}
check();
