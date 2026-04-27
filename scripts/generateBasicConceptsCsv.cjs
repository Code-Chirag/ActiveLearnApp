const fs = require('fs');
const path = require('path');
const questionBanks = JSON.parse(fs.readFileSync(path.join(__dirname, '../src/data/chemistry/questionBanks.json'), 'utf8'));

// Target ID provided by user
const TARGET_CHAPTER_ID = '93b76935-63d2-4959-a921-34060f0ddaac';
const SLUG = "basic-concepts";

const topic = questionBanks[SLUG];
if (!topic) {
    console.error("Topic not found in questionBanks.json");
    process.exit(1);
}

let qCsv = 'id,chapter_id,question_text,difficulty,correct_index,explanation,xp_value\n';
let oCsv = 'question_id,option_index,option_text\n';

for (const difficulty of ['easy', 'medium', 'hard']) {
    if (!topic.questions[difficulty]) continue;
    for (const q of topic.questions[difficulty]) {
        const qId = require('crypto').randomUUID();
        
        qCsv += `"${qId}","${TARGET_CHAPTER_ID}","${q.question.replace(/"/g, '""')}","${difficulty}",${q.correctIndex},"${(q.explanation || '').replace(/"/g, '""')}",10\n`;
        
        if (q.options) {
            q.options.forEach((opt, idx) => {
                oCsv += `"${qId}",${idx},"${opt.replace(/"/g, '""')}"\n`;
            });
        }
    }
}

fs.writeFileSync('scripts/basic_concepts_questions.csv', qCsv);
fs.writeFileSync('scripts/basic_concepts_options.csv', oCsv);
console.log('CSV files generated for chapter basic-concepts in scripts/basic_concepts_questions.csv and scripts/basic_concepts_options.csv');
