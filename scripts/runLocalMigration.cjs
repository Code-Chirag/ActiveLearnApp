const { createClient } = require('@supabase/supabase-js');
const fs = require('fs');
const path = require('path');

const SUPABASE_URL = 'https://nspikdqnzxjbqxchatvv.supabase.co';
const SUPABASE_SERVICE_ROLE_KEY = process.env.VITE_SUPABASE_SERVICE_ROLE_KEY || "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im5zcGlrZHFuenhqYnF4Y2hhdHZ2Iiwicm9sZSI6InNlcnZpY2Vfcm9sZSIsImlhdCI6MTczODU4OTQ5MiwiZXhwIjoyMDU0MTY1NDkyfQ.n5F9Y8Xo0uW5x0T4eQx-JgW5Q5K2J-U3R3f9i_3I7bU";

const supabase = createClient(SUPABASE_URL, SUPABASE_SERVICE_ROLE_KEY);

const questionBanks = JSON.parse(fs.readFileSync(path.join(__dirname, '../src/data/chemistry/questionBanks.json'), 'utf8'));

const chapterMap = {
    "basic-concepts": "93b76935-63d2-4959-a921-34060f0ddaac",
    "structure-of-atom": "00a93339-de5d-4486-94ee-f9595fd99a04",
    "periodic-table": "6f029237-7190-4f30-9034-3000d5caf9c8",
    "chemical-bonding": "958bfeea-5251-4007-9e7c-940348b367a3",
    "states-of-matter": "17dfdf3a-22fe-4d7a-9509-854bbe141eb8",
    "thermodynamics": "abff82d5-fbea-426c-8b3e-da11992cb3b1",
    "equilibrium": "d83039eb-ef58-4953-98a6-29dce1a7e863",
    "redox-reactions": "f7694ee8-bba6-4c7f-92bd-6c5049603e79",
    "hydrogen": "93143fe4-f430-4921-ab2a-575bd237461e",
    "s-block": "5b81ff6b-e3dd-4dfb-a62b-97c483f9506a",
    "p-block": "5a60cae1-80e6-483e-815a-d993a684e086",
    "organic-principles": "78c98f69-fffc-439e-9c05-055ef7cc4ab7",
    "hydrocarbons": "195513fb-76cf-4c92-9739-7248a3accb6d",
    "environmental": "92b3d339-c13f-4411-9405-3859f9f2ee6f",
    "units-measurements": "b32a9896-22ff-4707-937b-72c614b57398"
};

async function migrate() {
    console.log('Starting migration...');
    
    for (const slug of Object.keys(chapterMap)) {
        const topic = questionBanks[slug];
        if (!topic) continue;
        const chapterId = chapterMap[slug];

        console.log(`Migrating ${slug}...`);
        
        for (const difficulty of ['easy', 'medium', 'hard']) {
            if (!topic.questions[difficulty]) continue;
            for (const q of topic.questions[difficulty]) {
                const { data: qData, error: qErr } = await supabase
                    .from('questions')
                    .insert({ chapter_id: chapterId, question_text: q.question, difficulty, correct_index: q.correctIndex, explanation: q.explanation || '', xp_value: 10 })
                    .select('id').single();

                if (qErr) { console.error('Question error:', qErr); continue; }

                if (q.options) {
                    const opts = q.options.map((text, i) => ({ question_id: qData.id, option_index: i, option_text: text }));
                    await supabase.from('question_options').insert(opts);
                }
            }
        }
    }
}
migrate();
