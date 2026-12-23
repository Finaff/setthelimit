#!/bin/sh
# Set the Limit — weekly health check and statistics. Read-only on production.
# Usage: ./tools/weekly-health.sh   (needs node, curl, and wrangler logged in for the database part)
set -u
HERE="$(cd "$(dirname "$0")/.." && pwd)"; cd "$HERE" || exit 1
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT
node tools/build-content.js > "$T/1" 2>&1   # first: the other checks read what it builds
node tools/check-figures.js > "$T/2" 2>&1 & node tools/check-fr.js > "$T/3" 2>&1 & node tools/test-worker.mjs > "$T/4" 2>&1 &
node tools/audit-site.mjs > "$T/5" 2>&1 & node tools/basis-fr.mjs check > "$T/6" 2>&1 &
curl -s -m 20 https://api.setthelimit.com/crowd > "$T/crowd" & curl -s -m 20 -w '%{http_code}' "https://setthelimit.com/?nc=$(date +%s)" > "$T/html" &
(cd worker && WEEK="strftime('%Y-%m-%dT%H:%M:%fZ','now','-7 days')" && Q="SELECT 'runs' AS k, (SELECT COUNT(*) FROM runs) AS a, (SELECT COUNT(*) FROM runs WHERE at > $WEEK) AS b UNION ALL SELECT 'public results', (SELECT COUNT(*) FROM public_results), (SELECT COUNT(*) FROM public_results WHERE at > $WEEK) UNION ALL SELECT 'comments', (SELECT COUNT(*) FROM comments WHERE deleted = 0), (SELECT COUNT(*) FROM comments WHERE at > $WEEK) UNION ALL SELECT 'X sign-ins', (SELECT COUNT(*) FROM accounts), (SELECT COUNT(*) FROM accounts WHERE first_at > $WEEK);
SELECT c.id, c.item_id, c.handle, substr(c.body,1,80) AS body, COUNT(f.x_user_id) AS flags FROM comments c JOIN comment_flags f ON f.comment_id = c.id WHERE c.deleted = 0 GROUP BY c.id ORDER BY flags DESC LIMIT 20;
SELECT figure_id, handle, at, revoked FROM claims;
SELECT x_user_id, handle FROM accounts;" && for try in 1 2; do npx wrangler d1 execute setthelimit --remote -y --json --command "$Q" > "$T/db" 2>/dev/null && break; sleep 2; done) &
wait
echo "== Local checks"; for i in 1 2 3 4; do tail -1 "$T/$i"; done; grep STALE "$T/5" || echo "counts and version in the copy: ok"; cat "$T/6"
echo "== Production"
printf 'site  '; tail -c 3 "$T/html"; echo
node -e 'const s=require("fs").readFileSync(process.argv[1],"utf8");try{console.log("api   ok, crowd count",JSON.parse(s).count)}catch(e){console.log("api   FAIL",s.slice(0,120))}' "$T/crowd"
printf 'live content version  '; curl -s -m 20 "https://setthelimit.com/$(grep -o '"content.js?v=[0-9a-f]*' "$T/html" | tr -d '"')" | grep -o '"version":"[^"]*"' | head -1
printf 'live Why-now date     '; curl -s -m 20 "https://setthelimit.com/$(grep -o '"context.js?v=[0-9a-f]*' "$T/html" | tr -d '"')" | grep -o '"asOf": "[^"]*"'
echo "== Database (all / last 7 days)"
node -e '
let r;try{r=JSON.parse(require("fs").readFileSync(process.argv[1],"utf8"))}catch(e){console.log("(query failed: is wrangler logged in?)");process.exit(0)}
r[0].results.forEach(x=>console.log(x.k.padEnd(18),x.a,"/",x.b));console.log("flagged comments  ",JSON.stringify(r[1].results));console.log("claimed dots      ",JSON.stringify(r[2].results));
const acc=require(process.argv[2]).accounts,want={};for(const [id,a] of Object.entries(acc))if(a.handle)want[a.handle.toLowerCase()]=id;
const hits=r[3].results.filter(x=>want[String(x.handle).toLowerCase()]).map(x=>({figure:want[String(x.handle).toLowerCase()],...x}));console.log("figures signed in (owner approves ids):",hits.length?JSON.stringify(hits):"none")' "$T/db" "$HERE/research/x-accounts.json"
