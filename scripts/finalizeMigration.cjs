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

async function finalize() {
    const { data: chapters, error } = await supabase.from('chapters').select('id, slug');
    if (error || !chapters) {
        console.error("Failed to fetch chapters:", error);
        process.exit(1);
    }
    const chapterMap = chapters.reduce((acc, c) => ({ ...acc, [c.slug]: c.id }), {});
    
    let sql = fs.readFileSync('scripts/migration.sql', 'utf8');

    for (const slug of Object.keys(chapterMap)) {
        const regex = new RegExp('/\* NEED TO MAP ' + slug + ' TO CHAPTER_ID \*/', 'g');
        sql = sql.replace(regex, "'" + chapterMap[slug] + "'");
    }

    fs.writeFileSync('scripts/final_migration.sql', sql);
    console.log('Final migration SQL generated: scripts/final_migration.sql');
}
finalize();
