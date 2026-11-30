const fs = require('fs');
const buf = fs.readFileSync(process.argv[2]);
let head = buf.slice(0, 4000).toString('latin1').toLowerCase();
let enc = 'utf-8';
const m = head.match(/charset=["']?([a-z0-9\-]+)/);
if (m) enc = m[1];
if (/gb2312|gbk|gb18030/.test(enc)) enc = 'gbk';
let h;
try { h = new TextDecoder(enc).decode(buf); } catch (e) { h = buf.toString('utf8'); }
h = h.replace(/<script[\s\S]*?<\/script>/gi, '').replace(/<style[\s\S]*?<\/style>/gi, '');
h = h.replace(/<br\s*\/?>/gi, '\n').replace(/<\/p>/gi, '\n').replace(/<[^>]+>/g, '');
h = h.replace(/&nbsp;/g, ' ').replace(/&amp;/g, '&').replace(/&lt;/g, '<').replace(/&gt;/g, '>').replace(/&quot;/g, '"').replace(/&#\d+;/g, '');
h = h.split('\n').map(s => s.trim()).filter(Boolean).join('\n');
const from = process.argv[3] ? h.indexOf(process.argv[3]) : 0;
console.log('ENC=' + enc);
console.log(h.slice(Math.max(0, from), Math.max(0, from) + Number(process.argv[4] || 6000)));
