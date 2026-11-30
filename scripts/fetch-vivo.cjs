const fs=require('fs');
(async()=>{
 const urls={a:'https://bbs.vivo.com.cn/newbbs/thread/37182655',b:'https://bbs.vivo.com.cn/newbbs/thread/37570880',c:'https://bbs.vivo.com.cn/newbbs/thread/38380098'};
 for(const [k,u] of Object.entries(urls)){
  try{
   const res=await fetch(u,{headers:{'user-agent':'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/124 Safari/537.36'}});
   const buf=Buffer.from(await res.arrayBuffer());
   fs.writeFileSync('vivo-'+k+'.html',buf);
   console.log(k,res.status,buf.length);
  }catch(e){console.log(k,'ERR',e.message)}
 }
})();