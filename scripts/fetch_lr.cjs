
const https = require('node:https');
function get(url, max=4e6){ return new Promise((res,rej)=>{ const r=https.get(url,{headers:{'User-Agent':'Mozilla/5.0'}},x=>{ let d=''; x.on('data',c=>{ if(d.length<max) d+=c.toString('utf8'); }); x.on('end',()=>res({status:x.statusCode,body:d})); }); r.on('error',rej); r.setTimeout(40000,()=>{r.destroy();rej(new Error('timeout'))}); }); }
function strip(html){
  return html.replace(/<script[\s\S]*?<\/script>/gi,'').replace(/<style[\s\S]*?<\/style>/gi,'')
    .replace(/<br\s*\/?>/gi,'\n').replace(/<\/(p|div|li|h[1-6]|tr)>/gi,'\n')
    .replace(/<[^>]+>/g,'').replace(/&nbsp;/g,' ').replace(/&amp;/g,'&').replace(/&lt;/g,'<').replace(/&gt;/g,'>').replace(/&quot;/g,'"').replace(/&#39;/g,"'").replace(/&hellip;/g,'…').replace(/&[a-z]+;/g,' ')
    .replace(/\n{3,}/g,'\n\n');
}
(async()=>{
  const a = await get('https://leadroyal.cn/p/2613/');
  const i = a.body.indexOf('post-content');
  const j = a.body.indexOf('</article>');
  const art = a.body.slice(i>0?i:0, j>0?j:a.body.length);
  const txt = strip(art);
  require('node:fs').writeFileSync('leadroyal-u1.txt', a.status+'\n'+txt);
  console.log('WROTE leadroyal-u1.txt len', txt.length);
  console.log(txt.slice(0, 6000));
})();
