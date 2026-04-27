const fs = require('fs');
const path = require('path');
const envPath = path.join(__dirname, '../.env');
const envFile = fs.readFileSync(envPath, 'utf8');
envFile.split('\n').forEach(line => {
    const [key, value] = line.split('=');
    if (key && value) console.log(key.trim() + ': ' + value.trim().substring(0, 5) + '...');
});
