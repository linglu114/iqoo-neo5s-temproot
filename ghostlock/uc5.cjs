
const ID = "77c934a44adc4", PWD = "Uj7Z";
const H = { "user-agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/131.0 Safari/537.36", "referer": "https://drive.uc.cn/" };
let stoken;
async function token() {
  const t = await (await fetch("https://pc-api.uc.cn/1/clouddrive/share/sharepage/token?pr=UCBrowser&fr=pc", {method:"POST", headers:{...H,"content-type":"application/json"}, body: JSON.stringify({pwd_id:ID, passcode:PWD})})).json();
  stoken = t.data.stoken;
}
async function list(fid) {
  const qs = new URLSearchParams({ pr:"UCBrowser", fr:"pc", pwd_id:ID, stoken, pdir_fid:fid, force:"0", _page:"1", _size:"100", _fetch_banner:"1", _fetch_share:"1", _fetch_total:"1", _sort:"file_type:asc,updated_at:desc" });
  const d = await (await fetch("https://pc-api.uc.cn/1/clouddrive/share/sharepage/detail?" + qs, { headers: H })).json();
  return d.data && d.data.list || [];
}
(async () => {
  await token();
  const want = process.argv[2] || "白鹿提权助手10.0.5.apk";
  const root = await list("0");
  const queue = [{fid:"0", path:""}];
  let found = null;
  while (queue.length && !found) {
    const it = queue.shift();
    const kids = await list(it.fid);
    for (const k of kids) {
      const p = it.path + "/" + k.file_name;
      if (k.file_name === want) { found = {p, fid: k.fid, size: k.size}; break; }
      if (k.dir) queue.push({fid:k.fid, path:p});
    }
  }
  if (!found) { console.log("NOT FOUND"); return; }
  console.log("FOUND", JSON.stringify(found));
  const qs = new URLSearchParams({ pr:"UCBrowser", fr:"pc", pwd_id:ID, stoken, fids:found.fid, _page:"1", _size:"50" });
  const d = await (await fetch("https://pc-api.uc.cn/1/clouddrive/share/sharepage/download?" + qs, { headers: H })).json();
  console.log(JSON.stringify(d).slice(0, 2000));
})().catch(e => console.log("ERR", e.message));
