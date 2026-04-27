const fs = require('fs');

const content = fs.readFileSync('scripts/bulk_insert_safe.sql', 'utf8');
const inserts = content.split('INSERT INTO questions');

inserts.forEach((part, index) => {
    if (part.trim() === '') return;
    // Basic reconstruction of the insert statement
    const sql = 'INSERT INTO questions' + part;
    const match = sql.match(/'([a-f0-9-]{36})'/);
    const chapterId = match ? match[1] : 'unknown';
    
    fs.appendFileSync(`scripts/migration_${chapterId}.sql`, sql.replace(/ON CONFLICT \([^)]*\) DO NOTHING;/g, ';'));
});
