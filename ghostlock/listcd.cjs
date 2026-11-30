const fs=require('fs');
const b=fs.readFileSync('ota/cd.bin');
let o=0; const out=[];
while(o+46<=b.length && b.readUInt32LE(o)===0x02014b50){
  const flags=b.readUInt16LE(o+8), method=b.readUInt16LE(o+10);
  const csize=b.readUInt32LE(o+20), usize=b.readUInt32LE(o+24);
  const nlen=b.readUInt16LE(o+28), elen=b.readUInt16LE(o+30), clen=b.readUInt16LE(o+32);
  const lho=b.readUInt32LE(o+42);
  const name=b.toString('utf8',o+46,o+46+nlen);
  let csz=csize, usz=usize, off=lho;
  // zip64 extra
  let e=o+46+nlen; const ee=e+elen;
  while(e+4<=ee){ const id=b.readUInt16LE(e), sz=b.readUInt16LE(e+2);
    if(id===1){ let p=e+4; if(usize===0xffffffff){usz=Number(b.readBigUInt64LE(p)); p+=8;} if(csize===0xffffffff){csz=Number(b.readBigUInt64LE(p)); p+=8;} if(lho===0xffffffff){off=Number(b.readBigUInt64LE(p)); p+=8;} }
    e+=4+sz; }
  out.push({name,method,flags,csz,usz,off});
  o+=46+nlen+elen+clen;
}
fs.writeFileSync('ota/entries.json',JSON.stringify(out,null,1));
console.log('entries',out.length);
for(const e of out){ if(/boot|vbmeta|xbl|abl|system|vendor|super|dtbo|recovery|md5|checksum/i.test(e.name)) console.log(e.off, e.csz, e.usz, 'm'+e.method, e.name); }
