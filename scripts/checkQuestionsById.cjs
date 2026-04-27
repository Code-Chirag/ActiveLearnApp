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
    const chapterId = '93b76935-63d2-4959-a921-34060f0ddaac';
    const { count, data, error } = await supabase
        .from('questions')
        .select('*', { count: 'exact' })
        .eq('chapter_id', chapterId);
        
    console.log('Questions count:', count);
    if (data && data.length > 0) {
        console.log('First question sample:', data[0]);
    }
}
check();
