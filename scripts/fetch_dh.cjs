
const https=require('node:https');
function get(url,max=6e6){return new Promise((res,rej)=>{const r=https.get(url,{headers:{'User-Agent':'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/120','Accept-Language':'zh-CN'}},x=>{const cs=[];x.on('data',c=>{if(cs.length<50)cs.push(c)});x.on('end',()=>{const b=Buffer.concat(cs);let d;try{d=new TextDecoder('gbk').decode(b)}catch(e){d=b.toString('utf8')}res({status:x.statusCode,body:d})})});r.on('error',rej);r.setTimeout(30000,()=>{r.destroy();rej(new Error('timeout'))})})}
function strip(h){return h.replace(/<script[\s\S]*?<\/script>/gi,'').replace(/<style[\s\S]*?<\/style>/gi,'').replace(/<br\s*\/?>/gi,'\n').replace(/<\/(p|div|li|h[1-6]|tr)>/gi,'\n').replace(/<[^>]+>/g,'').replace(/&nbsp;/g,' ').replace(/&amp;/g,'&').replace(/&lt;/g,'<').replace(/&gt;/g,'>').replace(/&quot;/g,'"').replace(/\n{3,}/g,'\n\n')}
(async()=>{
  for (const [name,url] of [['dh7227','https://www.donghairom.com/forum.php?mod=viewthread&action=printable&tid=7227']]) {
    try {
      const a = await get(url);
      const t = strip(a.body);
      require('node:fs').writeFileSync(name+'.txt', a.status+'\n'+t);
      console.log('===',name,a.status,'len',t.length);
      console.log(t.slice(0,3500));
    } catch(e){ console.log('FAIL',name,e.message); }
  }
})();
