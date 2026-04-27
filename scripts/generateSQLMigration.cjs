const fs = require('fs');
const path = require('path');

const questionBanks = JSON.parse(fs.readFileSync(path.join(__dirname, '../src/data/chemistry/questionBanks.json'), 'utf8'));

// Need chapter mapping to insert into database correctly
// Assuming we have a way to match topic/slug to chapter_id
// For now, let's output a generic SQL that needs mapping
console.log('-- SQL MIGRATION FOR QUESTIONS');

Object.keys(questionBanks).forEach(topicSlug => {
    const topic = questionBanks[topicSlug];
    console.log(`-- Topic: ${topic.topic}`);
    
    // Mapping slug to ID would need to be done manually or via a separate lookup script
    const chapterId = `/* NEED TO MAP ${topicSlug} TO CHAPTER_ID */`;

    ['easy', 'medium', 'hard'].forEach(difficulty => {
        if (!topic.questions[difficulty]) return;
        
        topic.questions[difficulty].forEach(q => {
            const qId = `gen_random_uuid()`;
            console.log(`INSERT INTO questions (id, chapter_id, question_text, difficulty, correct_index, explanation, xp_value) VALUES (${qId}, ${chapterId}, '${q.question.replace(/'/g, "''")}', '${difficulty}', ${q.correctIndex}, '${q.explanation ? q.explanation.replace(/'/g, "''") : ''}', 10);`);
            q.options.forEach((opt, idx) => {
                console.log(`INSERT INTO question_options (question_id, option_index, option_text) VALUES (${qId}, ${idx}, '${opt.replace(/'/g, "''")}');`);
            });
        });
    });
});
