const fs=require('fs');
const b=fs.readFileSync('ota/tail.bin');
const total=7451098676;
const findLast=(sig)=>{ for(let i=b.length-4;i>=0;i--){ if(b.readUInt32LE(i)===sig) return i; } return -1; };
const eocd=findLast(0x06054b50);
const loc=findLast(0x07064b50);
const z64=findLast(0x06064b50);
console.log('tailLen',b.length,'eocdAt',eocd,'zip64locAt',loc,'zip64eocdAt',z64);
if(eocd>=0){
  console.log('EOCD entriesTotal',b.readUInt16LE(eocd+10),'cdSize',b.readUInt32LE(eocd+12),'cdOffset',b.readUInt32LE(eocd+16),'commentLen',b.readUInt16LE(eocd+20));
  console.log('absPosOfEOCD', total-b.length+eocd);
}
if(z64>=0){
  console.log('ZIP64EOCD size',Number(b.readBigUInt64LE(z64+4)),'entriesTotal',Number(b.readBigUInt64LE(z64+32)),'cdSize',Number(b.readBigUInt64LE(z64+40)),'cdOffset',Number(b.readBigUInt64LE(z64+48)));
}
if(loc>=0){
  console.log('ZIP64locator z64off',Number(b.readBigUInt64LE(loc+8)),'totalDisks',b.readUInt32LE(loc+16));
}
