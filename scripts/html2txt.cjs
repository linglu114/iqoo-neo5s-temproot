const fs = require('fs');
let h = fs.readFileSync(process.argv[2], 'utf8');
h = h.replace(/<script[\s\S]*?<\/script>/gi, '').replace(/<style[\s\S]*?<\/style>/gi, '');
h = h.replace(/<br\s*\/?>/gi, '\n').replace(/<\/p>/gi, '\n').replace(/<[^>]+>/g, '');
h = h.replace(/&nbsp;/g, ' ').replace(/&amp;/g, '&').replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/&quot;/g, '"');
h = h.split('\n').map(s => s.trim()).filter(Boolean).join('\n');
const from = process.argv[3] ? h.indexOf(process.argv[3]) : 0;
console.log(h.slice(Math.max(0, from), Math.max(0, from) + 8000));
