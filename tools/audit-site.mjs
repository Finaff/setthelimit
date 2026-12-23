/* Set the Limit — audit of what the site claims. Run: node tools/audit-site.mjs [--links]
   1. counts written in the copy (index.html, README, og.svg) against the real numbers;
   2. dates and version mentions in the Method page against the newest content;
   3. with --links: opens every source on the site (figures, Why now, app) and lists the ones that are gone. */
import fs from 'node:fs'; import path from 'node:path'; import vm from 'node:vm'; import { fileURLToPath } from 'node:url';
const root = path.join(path.dirname(fileURLToPath(import.meta.url)), '..'); const read = (f) => fs.readFileSync(path.join(root, f), 'utf8');
const w = {}; for (const f of ['site/content.js', 'site/figures.js', 'site/context.js']) vm.runInNewContext(read(f), { window: w });
const nItems = w.STL_CONTENT.items.length, nFigs = w.STL_FIGURES.length, V = w.STL_CONTENT.version.match(/^v(\d+)/)[1]; let bad = 0;
const say = (ok, t) => { if (!ok) bad++; console.log((ok ? 'ok    ' : 'STALE ') + t); };
for (const f of ['site/index.html', 'README.md', 'site/og.svg']) {
  const s = read(f);
  for (const m of s.matchAll(/\b(\d+) (?:fair )?propositions\b/g)) say(+m[1] === nItems, `${f}: "${m[0]}" (real: ${nItems})`);
  for (const m of s.matchAll(/\b(\d+) public figures\b/g)) say(+m[1] === nFigs, `${f}: "${m[0]}" (real: ${nFigs})`);
}
say(new RegExp(`Version ${V} \\(`).test(read('site/app.js')), `Method page describes version ${V}`);
const refs = new Map(); const add = (u, where) => { if (!/^https?:/.test(u || '')) return; if (!refs.has(u)) refs.set(u, []); refs.get(u).push(where); };
w.STL_CONTEXT.facts.forEach((f) => add(f.url, 'why-now ' + f.date));
w.STL_FIGURES.forEach((f) => (f.sources || []).forEach((s, i) => { const used = Object.values(f.predictions).some((p) => (p.src || []).includes(i)); add(s.url, `${f.id}[${i}]${used ? '' : ' (unused)'}`); }));
console.log(`sources: ${refs.size} different links`);
if (process.argv.includes('--links')) {
  const list = [...refs.keys()], res = {};
  const one = async (u) => { for (const method of ['HEAD', 'GET']) { try { const r = await fetch(u, { method, redirect: 'follow', signal: AbortSignal.timeout(12000), headers: { 'user-agent': 'Mozilla/5.0 (compatible; link-check)' } }); r.body?.cancel?.(); if (r.ok || method === 'GET') return r.status; } catch (e) { if (method === 'GET') return e.name === 'TimeoutError' ? 'timeout' : (e.cause?.code || 'error'); } } };
  const run = async (urls, n) => { let k = 0; await Promise.all(Array.from({ length: n }, async () => { while (k < urls.length) { const u = urls[k++]; res[u] = await one(u); } })); };
  await run(list, 20); await run(list.filter((u) => typeof res[u] === 'string' || res[u] >= 500), 5); /* slow or shaky sites get a second, gentler try */
  const gone = list.filter((u) => [404, 410, 'ENOTFOUND'].includes(res[u])), blocked = list.filter((u) => [401, 402, 403, 406, 429, 451, 999].includes(res[u])), other = list.filter((u) => !(res[u] >= 200 && res[u] < 400) && !gone.includes(u) && !blocked.includes(u));
  console.log(`open: ${list.length - gone.length - blocked.length - other.length} · refuse robots: ${blocked.length} · gone: ${gone.length} · other: ${other.length}`);
  [...gone, ...other].forEach((u) => console.log(res[u], u, '←', refs.get(u).join(', '))); if (gone.length) bad++;
}
process.exit(bad ? 1 : 0);
