#!/bin/sh
# Set the Limit — weekly health check and statistics. Read-only on production.
# Usage: ./tools/weekly-health.sh   (from anywhere; needs node, curl, and wrangler logged in for the database part)
set -u
HERE="$(cd "$(dirname "$0")/.." && pwd)"
cd "$HERE" || exit 1
echo "== Local checks"
node tools/build-content.js | tail -1
node tools/check-figures.js | tail -1
node tools/check-fr.js | tail -1
node tools/test-worker.mjs | tail -1
echo "== Production"
printf 'site  '; curl -s -o /dev/null -w '%{http_code}\n' -m 20 https://setthelimit.com/
printf 'api   '; curl -s -m 20 https://api.setthelimit.com/crowd | node -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{try{const j=JSON.parse(s);console.log("ok, crowd count",j.count)}catch(e){console.log("FAIL",s.slice(0,120))}})'
H=$(curl -s -m 20 "https://setthelimit.com/?nc=$(date +%s)")
C=$(echo "$H" | grep -o 'content.js?v=[0-9a-f]*')
printf 'live content version  '; curl -s -m 20 "https://setthelimit.com/$C" | grep -o '"version":"[^"]*"' | head -1
X=$(echo "$H" | grep -o 'context.js?v=[0-9a-f]*')
printf 'live Why-now date     '; curl -s -m 20 "https://setthelimit.com/$X" | grep -o "asOf: '[^']*'"
echo "== Database (last 7 days)"
cd worker || exit 1
q1() { npx wrangler d1 execute setthelimit --remote -y --json --command "$1" 2>/dev/null; }
q() { OUT=$(q1 "$1"); case "$OUT" in *results*) ;; *) sleep 2; OUT=$(q1 "$1");; esac; printf '%s' "$OUT" | node -e 'let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{try{console.log(JSON.stringify(JSON.parse(s)[0].results))}catch(e){console.log("(query failed — is wrangler logged in?)")}})'; }
WEEK="strftime('%Y-%m-%dT%H:%M:%fZ','now','-7 days')"
printf 'runs (all / 7 days)          '; q "SELECT (SELECT COUNT(*) FROM runs) AS total, (SELECT COUNT(*) FROM runs WHERE at > $WEEK) AS week"
printf 'public results (all / 7d)    '; q "SELECT (SELECT COUNT(*) FROM public_results) AS total, (SELECT COUNT(*) FROM public_results WHERE at > $WEEK) AS week"
printf 'comments (all / 7d)          '; q "SELECT (SELECT COUNT(*) FROM comments WHERE deleted = 0) AS total, (SELECT COUNT(*) FROM comments WHERE at > $WEEK) AS week"
printf 'comments with spam flags     '; q "SELECT c.id, c.item_id, c.handle, substr(c.body,1,80) AS body, COUNT(f.x_user_id) AS flags FROM comments c JOIN comment_flags f ON f.comment_id = c.id WHERE c.deleted = 0 GROUP BY c.id ORDER BY flags DESC LIMIT 20"
printf 'claimed dots                 '; q "SELECT figure_id, handle, at, revoked FROM claims"
printf 'new X sign-ins (7 days)      '; q "SELECT x_user_id, handle, first_at FROM accounts WHERE first_at > $WEEK ORDER BY first_at DESC LIMIT 50"
echo "== Figures' X handles that have signed in (ids for FIGURE_ACCOUNTS, owner approves)"
q "SELECT x_user_id, handle FROM accounts" | node -e '
let s="";process.stdin.on("data",d=>s+=d).on("end",()=>{let rows=[];try{rows=JSON.parse(s)}catch(e){}
const acc=require(process.cwd()+"/../research/x-accounts.json").accounts;const want={};for(const [id,a] of Object.entries(acc)) if(a.handle) want[a.handle.toLowerCase()]=id;
const hits=rows.filter(r=>want[String(r.handle).toLowerCase()]).map(r=>({figure:want[String(r.handle).toLowerCase()],handle:r.handle,x_user_id:r.x_user_id}));
console.log(hits.length?JSON.stringify(hits):"none")})'
