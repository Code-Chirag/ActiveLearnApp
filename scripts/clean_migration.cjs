const fs = require('fs');
const content = fs.readFileSync('scripts/bulk_insert_safe.sql', 'utf8');

// Strip out ON CONFLICT clauses
let cleaned = content.replace(/ON CONFLICT \([^)]*\) DO NOTHING;/g, ';');

// Ensure there is exactly one semicolon at the end of each statement
// This is a simple regex fix
cleaned = cleaned.replace(/;\s*;/g, ';');

fs.writeFileSync('scripts/clean_migration.sql', cleaned);
console.log('Clean migration SQL generated in scripts/clean_migration.sql');
