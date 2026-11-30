
const fs = require("fs");
const segs = ["其他专用包","IQOO Neo5","IQOONEO5临时root.zip"].map(encodeURIComponent);
const url = "https://raw.githubusercontent.com/nmsglmg/temproot-tools-backup/main/" + segs.join("/");
console.log("URL", url);
fetch(url).then(async r => {
  console.log("status", r.status, r.headers.get("content-type"));
  if (r.status !== 200) { console.log(await r.text()); return; }
  const b = Buffer.from(await r.arrayBuffer());
  fs.writeFileSync("D:/Data/Work/Project/IQOO-Neo5S/ksu-build/IQOONEO5-temproot.zip", b);
  console.log("saved", b.length);
}).catch(e => console.log("ERR", e.message));
