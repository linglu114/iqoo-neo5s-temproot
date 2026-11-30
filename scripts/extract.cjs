const fs=require('fs');
function txt(f){
 const h=fs.readFileSync(f,'utf8');
 return h.replace(/<script[\s\S]*?<\/script>/g,' ').replace(/<style[\s\S]*?<\/style>/g,' ').replace(/<[^>]+>/g,'\n').replace(/&nbsp;/g,' ').replace(/&amp;/g,'&').split('\n').map(s=>s.trim()).filter(s=>s.length>1);
}
for(const f of ['vivo-a.html','vivo-b.html']){
 const L=txt(f);
 let i=L.findIndex(l=>l.includes('降级适用场景'));
 if(i<0) i=L.findIndex(l=>l.includes('系统降级') && l.length>10);
 console.log('==== '+f+' start='+i);
 console.log(L.slice(i, i+140).join('\n'));
}