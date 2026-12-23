/* French justifications for the predictions (site/lang/basis.fr.js).
   node tools/basis-fr.mjs todo <a|b|c|d|e|f ...>  → JSON of the texts still to translate, for those figures files
   node tools/basis-fr.mjs add <file.json>         → merges { figureId: { itemId: "French" } } and fixes French spacing
   node tools/basis-fr.mjs check                   → counts missing, stale and leftover translations */
import fs from 'node:fs'; import path from 'node:path'; import vm from 'node:vm'; import { fileURLToPath } from 'node:url';
const root = path.join(path.dirname(fileURLToPath(import.meta.url)), '..'), out = path.join(root, 'site/lang/basis.fr.js');
const vfile = fs.readdirSync(path.join(root, 'content')).filter((f) => /^propositions\.v\d+\.json$/.test(f)).sort((a, b) => a.match(/\d+/)[0] - b.match(/\d+/)[0]).pop();
const ids = JSON.parse(fs.readFileSync(path.join(root, 'content', vfile))).items.map((i) => i.id);
const w = {}; vm.runInNewContext(fs.readFileSync(out, 'utf8'), { window: w }); const FR = JSON.parse(JSON.stringify(w.STL_BASIS_FR));
const figs = (only) => fs.readdirSync(path.join(root, 'research')).filter((f) => /^figures-[a-z]\.json$/.test(f) && (!only.length || only.includes(f[8]))).flatMap((f) => JSON.parse(fs.readFileSync(path.join(root, 'research', f))).figures);
const key = (p) => String(p.basis || '').slice(0, 60); const [cmd, ...args] = process.argv.slice(2);
const missing = (only) => { const t = {}; let n = 0; figs(only).forEach((f) => ids.forEach((id) => { const p = f.predictions[id]; if (!p || !p.basis) return; const x = (FR[f.id] || {})[id]; if (!x || x[0] !== key(p)) { (t[f.id] = t[f.id] || {})[id] = p.basis; n++; } })); return [t, n]; };
if (cmd === 'todo') console.log(JSON.stringify(missing(args)[0], null, 1));
else if (cmd === 'add') {
  const add = JSON.parse(fs.readFileSync(args[0], 'utf8')), by = Object.fromEntries(figs([]).map((f) => [f.id, f])); let n = 0;
  const nb = (t) => t.replace(/\u00a0/g, ' ').replace(/'/g, '’').replace(/« /g, '«\u00a0').replace(/ »/g, '\u00a0»').replace(/ ([?!;:%])/g, '\u00a0$1').trim();
  for (const [f, items] of Object.entries(add)) { if (!by[f]) throw new Error('unknown figure ' + f); for (const [id, t] of Object.entries(items)) { if (!ids.includes(id)) throw new Error(f + ' unknown item ' + id); (FR[f] = FR[f] || {})[id] = [key(by[f].predictions[id]), nb(t)]; n++; } }
  fs.writeFileSync(out, '/* French justifications of the predictions; built by tools/basis-fr.mjs. Each entry: [start of the English text, French]. */\nwindow.STL_BASIS_FR = ' + JSON.stringify(FR, null, 0).replace(/\},"/g, '},\n"') + ';\n'); console.log('added', n);
} else { const [, n] = missing([]); console.log(n ? `${n} French justification(s) missing or out of date` : 'all French justifications up to date'); }
