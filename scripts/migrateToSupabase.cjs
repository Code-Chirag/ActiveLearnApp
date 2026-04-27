const { createClient } = require('@supabase/supabase-js');
const fs = require('fs');
const path = require('path');

// Load environment variables manually
const envPath = path.join(__dirname, '../.env');
const envFile = fs.readFileSync(envPath, 'utf8');
const env = {};
envFile.split('\n').forEach(line => {
    const [key, value] = line.split('=');
    if (key && value) env[key.trim()] = value.trim();
});

const supabase = createClient(env.VITE_SUPABASE_URL, env.VITE_SUPABASE_SERVICE_ROLE_KEY);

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
    const questionBanks = JSON.parse(fs.readFileSync(path.join(__dirname, '../src/data/chemistry/questionBanks.json'), 'utf8'));

    for (const topicSlug of Object.keys(questionBanks)) {
        const topic = questionBanks[topicSlug];
        const chapterId = chapterMap[topicSlug];
        if (!chapterId) {
            console.warn(`Skipping ${topicSlug}: No matching chapter found.`);
            continue;
        }

        for (const difficulty of ['easy', 'medium', 'hard']) {
            if (!topic.questions[difficulty]) continue;
            
            for (const q of topic.questions[difficulty]) {
                const { data: qData, error: qError } = await supabase
                    .from('questions')
                    .insert({
                        chapter_id: chapterId,
                        question_text: q.question,
                        difficulty: difficulty,
                        correct_index: q.correctIndex,
                        explanation: q.explanation || '',
                        xp_value: 10
                    })
                    .select('id')
                    .single();

                if (qError) {
                    console.error(`Failed to insert question: ${q.question}`, qError);
                    continue;
                }

                if (q.options) {
                    const options = q.options.map((opt, idx) => ({
                        question_id: qData.id,
                        option_index: idx,
                        option_text: opt
                    }));
                    await supabase.from('question_options').insert(options);
                }
            }
        }
        console.log(`Migrated topic: ${topic.topic}`);
    }
}

migrate();
