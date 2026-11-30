const fs=require('fs'), zlib=require('zlib');
const buf=fs.readFileSync('ota/boot.deflate');
const out=zlib.inflateRawSync(buf);
fs.writeFileSync('ota/boot.img', out);
console.log('inflated', out.length, 'expect 100663296');
// parse Android boot image header
const magic=out.toString('ascii',0,8);
console.log('magic', JSON.stringify(magic));
if(magic==='ANDROID!'){
  const ver=out.readUInt32LE(40);
  console.log('headerVersion', ver);
  if(ver>=3){
    console.log('kernelSize',out.readUInt32LE(8),'ramdiskSize',out.readUInt32LE(12),'osVersion',out.readUInt32LE(16).toString(16),'hdrSize',out.readUInt32LE(20));
    console.log('cmdline', out.toString('utf8',44,44+1536).replace(/\0.*$/s,''));
  } else {
    console.log('kernelSize',out.readUInt32LE(8),'kernelAddr',out.readUInt32LE(12).toString(16),'ramdiskSize',out.readUInt32LE(16),'secondSize',out.readUInt32LE(24),'pageSize',out.readUInt32LE(36));
    console.log('cmdline', out.toString('utf8',64,64+512).replace(/\0.*$/s,''));
  }
} else { console.log('first64', out.subarray(0,64).toString('hex')); }
