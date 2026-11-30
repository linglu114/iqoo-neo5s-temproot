
const ids = process.argv.slice(2);
async function one(id) {
  const url = "https://www.coolapk1s.com/feed/" + id;
  const r = await fetch(url, { headers: { "user-agent": "Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 Chrome/131.0 Safari/537.36" } });
  const html = await r.text();
  // strip scripts/styles
  let h = html.replace(/<script[\s\S]*?<\/script>/gi, " ").replace(/<style[\s\S]*?<\/style>/gi, " ");
  h = h.replace(/<br\s*\/?>/gi, "\n").replace(/<\/(p|div|h[1-6]|li)>/gi, "\n");
  h = h.replace(/<[^>]+>/g, " ");
  h = h.replace(/&nbsp;/g, " ").replace(/&amp;/g, "&").replace(/&lt;/g, "<").replace(/&gt;/g, ">").replace(/&quot;/g, '"').replace(/&#39;/g, "'");
  h = h.replace(/[ \t]+/g, " ").replace(/\n{3,}/g, "\n\n").trim();
  const fs = require("fs");
  fs.writeFileSync("mirror_" + id + ".txt", h, "utf8");
  console.log("=== " + id + " len=" + h.length + " ===");
  console.log(h.slice(0, 6000));
}
(async () => { for (const id of ids) { try { await one(id); } catch (e) { console.log(id, "ERR", e.message); } } })();
