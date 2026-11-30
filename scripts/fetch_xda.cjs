
const https = require('node:https');
function get(url, max=8e6){ return new Promise((res,rej)=>{ const r=https.get(url,{headers:{'User-Agent':'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/120 Safari/537.36'}},x=>{ let d=''; x.on('data',c=>{ if(d.length<max) d+=c.toString('utf8'); }); x.on('end',()=>res({status:x.statusCode,body:d})); }); r.on('error',rej); r.setTimeout(40000,()=>{r.destroy();rej(new Error('timeout'))}); }); }
function strip(html){
  return html.replace(/<script[\s\S]*?<\/script>/gi,'').replace(/<style[\s\S]*?<\/style>/gi,'')
    .replace(/<br\s*\/?>/gi,'\n').replace(/<\/(p|div|li|h[1-6]|tr|blockquote)>/gi,'\n')
    .replace(/<[^>]+>/g,'').replace(/&nbsp;/g,' ').replace(/&amp;/g,'&').replace(/&lt;/g,'<').replace(/&gt;/g,'>').replace(/&quot;/g,'"').replace(/&#39;/g,"'").replace(/&hellip;/g,'…').replace(/&#x3D;/g,'=').replace(/&[a-z]+;/g,' ')
    .replace(/\n{3,}/g,'\n\n');
}
(async()=>{
  const a = await get('https://xdaforums.com/t/vivo-y12g-pd2060fexm-stuck-in-qdloader-900e-cant-reach-9008-full-case-file-handoff.4801734/');
  const i = a.body.indexOf('bbWrapper');
  const txt = strip(a.body.slice(i>0?i:0));
  require('node:fs').writeFileSync('xda-y12g.txt', a.status+'\n'+txt);
  console.log('len', txt.length);
  const kw = ['devinfo','is_unlocked','offset','sector','firehose','patch','8600','0x0D'];
  for (const k of kw) {
    const idx = txt.indexOf(k);
    if (idx>0) { console.log('\n### first hit', k, '@', idx); console.log(txt.slice(Math.max(0,idx-500), idx+900)); }
  }
})();
