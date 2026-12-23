# Set the Limit — weekly update routine

Run once a week (or on demand). Goal: keep https://setthelimit.com current and credible. That means
1. the site works;
2. the "Why now" strip reflects the week's events;
3. every figure's predictions reflect what they have said since the last run;
4. the owner gets a short report of what changed and what needs their decision.

The routine changes facts, predictions and sources. It never changes the propositions themselves. Wording
changes, new or removed questions and new figures are only proposed in the report; the owner decides.

## 0. Start

- Work in the project folder (public GitHub repository `Finaff/setthelimit`, branch `main`).
- `git pull --ff-only`, then read:
  - the end of `PROGRESS.md`;
  - the last report in `research/weekly/`;
  - this file.
- **Last run date** = the date of the last report in `research/weekly/`. If there is none, use the `asOf` date in
  `site/context.js`. Every search covers *last run date → today*.
- **Usage limits:** they are tight. Run at most two research subagents at a time and write files after
  every figure, so that a run that is cut off can resume (see "Resuming" below).

## 1. Health check (5 min)

- Run `./tools/weekly-health.sh`. It runs the local checks and the worker tests, checks production (site, API,
  live content version, live "Why now" date) and prints this week's database statistics:
  - runs;
  - public results;
  - comments and comments flagged as spam;
  - claimed dots;
  - new X sign-ins;
  - figures' X handles that have signed in.
- Run `node tools/audit-site.mjs --links`. It compares every count and version written on the site with the real
  ones, and opens every source link. Fix stale copy. For a dead link, find a live copy of the same source and
  append it, or say in the source note that the page is gone. Sites that refuse robots are not dead.
- **If a check fails, fix it first.** Do not deploy content on a broken build.
- **Flagged comments:** do not delete anything. List them in the report for the owner (a moderator) to decide.
- **A figure's handle shows up among the sign-ins:** do not add it to the worker's `FIGURE_ACCOUNTS`. Put the
  numeric id in the report; the owner confirms before it goes into the variable.

## 2. "Why now" strip (one subagent)

Files:
- `site/context.js` (English): `{ asOf, facts: [{ date, kind, text, url, src }] }`; `kind` is one of
  incident, letter, lab, law, report, poll, experts, book.
- `site/lang/context.fr.js`: same facts in the same order, with identical date, kind, url and src; only `text`
  and `asOf` are translated.
- `research/context-2026.md`: the briefing. Use the next year's file when the year changes.

Steps:
1. **Search the period** for events that bear on "how fast should we build AI?":
   - lab pauses and incidents, withheld models, major releases;
   - laws, bills, hearings, executive orders, international talks and agreements;
   - new polls and notable open letters;
   - notable public statements from the figures;
   - and anything that changes a fact already on the strip.
2. **Apply the rules for a fact:**
   - one plain sentence that a non-specialist understands;
   - facts only, and no adjective that takes a side;
   - checked against a primary source, or failing that two reputable outlets; link the primary source when
     there is one.
3. **Keep the balance.** For every alarming fact, look just as hard for what the build-fast side would cite,
   and include it when it is real and significant.
4. **Keep the strip at 12–14 facts.** The three most important go first, because the home page shows only
   those. Retired facts go into the briefing.
5. **Set `asOf`** to today's date (FR: e.g. `7 novembre 2026`). The "As of <month>" stamp in the site header
   follows it automatically.
6. **Append** `## Update <date>` to the briefing: what was added, updated or retired, and why, with sources.

## 3. Figures (one or two subagents, in batches)

There are 22 figures:
- `research/figures-a.json` (7), `figures-b.json` (9), `figures-c.json` … `figures-f.json` (6);
- notes in the matching `.md` files;
- French role, camp, bio and one-liner in `site/lang/figures.fr.js`.

For each figure:
1. **Search the period** for new statements: interviews, posts, essays, testimony, signatures, role changes.
   - X blocks fetchers: use transcripts, press coverage or mirrors, and say so in the source note.
   - Use WebSearch and WebFetch only, or the web-fetch agent if WebFetch is not available. No browser
     automation.
2. **Change a prediction only when something new bears on that proposition.** When you do, keep the old value:
   - set `"update": { "from": <old>, "date": "<today>", "url": "<source>" }`;
   - rewrite `basis` (≤ 220 characters), `conf` and `src`;
   - for graded-scale items (`d20`, `d21`, type `plog`), also set `pct` and convert it with
     `node tools/plog.js pos <percent>`.
3. **Use the confidence levels honestly:**
   - **high** = said almost verbatim, with the wording checked;
   - **med** = clearly implied, or a quote known only second-hand;
   - **low** = inferred.
4. **Sources:** append new ones at the END of the `sources` list. Never reorder or delete, because
   predictions point to sources by position.
5. **Role or title change:** update `role` in the JSON and in `site/lang/figures.fr.js`.
6. **Notes:** append `## Weekly update (<date>)` to the figure's `.md` file, with what changed or "no new
   statement found".
7. **Write the JSON after each figure**, and set `"weekly": "<today>"` on it. A resumed run skips figures that
   already carry today's date.

8. **French justifications:** once the figures are done, run `node tools/basis-fr.mjs todo`, translate what it lists into
   plain French, and add it with `node tools/basis-fr.mjs add <file.json>`. Until then the French page shows the
   English text for the changed predictions only.

The current item ids are in the newest `content/propositions.vN.json`. Read it before predicting.

## 4. Propose, do not apply

Put these in the report, not on the site:
- **New figures** worth adding: a new head of a frontier lab, or someone who became central to the debate this
  week.
- **Proposition wording** that the week's events make outdated or ambiguous.
- **Moderation items**, and figure X ids awaiting approval.

## 5. Build, check, deploy

1. `node tools/build-content.js && node tools/check-figures.js && node tools/check-fr.js && node tools/test-worker.mjs`
   must end with "no problems", "ALL CHECKS PASSED" and "ALL WORKER TESTS PASSED".
2. `node tools/stamp-assets.js` (cache busting).
3. Deploy the site with `npx wrangler deploy` at the repository root. If `worker/` changed, also run
   `npx wrangler deploy` in `worker/`.
4. **Smoke-test production:** run `./tools/weekly-health.sh` again. The live content version and the live
   "Why now" date must be the new ones.
5. **Optional, if the Artifact tool is available:**
   - run `STL_SCRATCH=<scratch dir> ./tools/release.sh`;
   - republish the two claude.ai artifacts (db build `JH9TKPk8tdqZBgHbrQvk49`, public build
     `Ht3wU2oi9HGC2vTBCXa1oz`), reading each one first.

## 6. Record and report

1. **Write `research/weekly/<YYYY-MM-DD>.md`:**
   - statistics (from the health check);
   - "Why now": what was added, updated or retired;
   - every prediction that changed (figure, item, old → new, why, source);
   - figures checked with no change;
   - items awaiting the owner's decision (section 4);
   - anything that could not be verified.
2. **Append a dated line to `PROGRESS.md`.**
3. **Commit and push.** The repository is public: no absolute filesystem paths and no private names in
   committed files.
   - Message: `Weekly update <date>: …`
   - Commit identity: the repository's configured no-reply identity.
4. **Give the owner a short summary in French:**
   - what changed on the site;
   - the predictions that moved and why;
   - the statistics;
   - the decisions waiting for them.

## Resuming

- If a run stops part-way, start it again.
- **Figures:** step 3 skips any figure whose `"weekly"` field already carries today's date.
- **Why now:** step 2 is idempotent as long as `asOf` is today.
- **Report:** step 6 rewrites the report from the files.
