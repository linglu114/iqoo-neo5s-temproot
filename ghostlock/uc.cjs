
async function post(url, body) {
  const r = await fetch(url, { method: "POST", headers: { "content-type": "application/json", "user-agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/131.0 Safari/537.36", "referer": "https://drive.uc.cn/" }, body: JSON.stringify(body) });
  const t = await r.text();
  console.log(url, r.status, t.slice(0, 800));
  return t;
}
(async () => {
  await post("https://drive.uc.cn/1/clouddrive/share/sharepage/token?pr=UCBrowser&fr=pc", { pwd_id: "77c934a44adc4", passcode: "Uj7Z" });
  await post("https://pc-api.uc.cn/1/clouddrive/share/sharepage/token?pr=UCBrowser&fr=pc", { pwd_id: "77c934a44adc4", passcode: "Uj7Z" });
})().catch(e => console.log("ERR", e.message));
