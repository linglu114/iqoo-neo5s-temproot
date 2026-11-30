
const ID = "77c934a44adc4", PWD = "Uj7Z";
const H = { "content-type": "application/json", "user-agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/131.0 Safari/537.36", "referer": "https://drive.uc.cn/" };
(async () => {
  const t = await (await fetch("https://pc-api.uc.cn/1/clouddrive/share/sharepage/token?pr=UCBrowser&fr=pc", {method:"POST", headers:H, body: JSON.stringify({pwd_id:ID, passcode:PWD})})).json();
  const stoken = t.data.stoken;
  console.log("stoken ok");
  const b = { pwd_id: ID, stoken, pdir_fid: "0", force: 0, _page: 1, _size: 50, _fetch_banner: 1, _fetch_share: 1, _fetch_total: 1, _sort: "file_type:asc,updated_at:desc" };
  const d = await (await fetch("https://pc-api.uc.cn/1/clouddrive/share/sharepage/detail?pr=UCBrowser&fr=pc", {method:"POST", headers:H, body: JSON.stringify(b)})).json();
  console.log(JSON.stringify(d).slice(0, 3000));
})().catch(e => console.log("ERR", e.message));
