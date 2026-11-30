const fs=require('fs');
(async()=>{
 const u='https://bbs.vivo.com.cn/newbbs/thread/32215628';
 const res=await fetch(u,{headers:{'user-agent':'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/124 Safari/537.36'}});
 const buf=Buffer.from(await res.arrayBuffer()); fs.writeFileSync('vivo-latest.html',buf); console.log(res.status,buf.length);
})();