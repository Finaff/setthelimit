# figures-a — research notes (batch A: Yudkowsky, Andreessen, Verdon, LeCun, Hinton, Bengio, Altman)

Companion to `research/figures-a.json`. Predictions are made against
`content/propositions.v2.json` (24 ids; `contentVersion: "v2"`).
The four ids dropped from v1 (d4, d10, s12, p3) are kept under each figure's `v1Only` key for reference only.
Compiled 16 September 2026. Every URL below was fetched with WebFetch unless marked **(indexed only)** — X/Twitter
blocks our fetcher, so those posts are cited from the text returned by the search index and should be spot-checked
in a browser before going on the site. Third-party transcripts and summaries are marked **(secondary)**.

Confidence key used in the JSON: `high` = said almost verbatim; `med` = clearly implied by stated views; `low` = inferred
from general stance (a lot of `low`s sit on s9, s10, p5 and d9 — the items nobody answers directly).

---

## 1. Eliezer Yudkowsky — MIRI co-founder; camp: "argues for a global halt"

**Role check (Sept 2026).** Still at MIRI; the 2025 book with Nate Soares is his current platform (NYT bestseller Oct 2025).

**Key quotes relied on**
- "The most likely result of building a superhumanly smart AI, under anything remotely like the current circumstances, is that literally everyone on Earth will die." — TIME, 29 Mar 2023, https://time.com/6266923/ai-eliezer-yudkowsky-open-letter-not-enough/
- Policy in the same piece: an indefinite worldwide moratorium on large training runs, "no exceptions, including for governments or militaries"; shut down GPU clusters; track GPUs; be willing to "destroy a rogue datacenter by airstrike".
- "We need to get alignment right on the 'first critical try'"; "capabilities generalize further out-of-distribution than alignment"; "no idea what's actually going on inside the giant inscrutable matrices" — AGI Ruin, 10 Jun 2022, https://intelligence.org/2022/06/10/agi-ruin/
- Book thesis (publisher page): an ASI's goals would not be ours and "if it comes to conflict, an artificial superintelligence would crush us"; remedy is a coordinated halt of large-scale general AI development — https://www.hachettebookgroup.com/titles/eliezer-yudkowsky/if-anyone-builds-it-everyone-dies/9780316595643/
- Even safety-branded labs "should shut down"; the field is "closer to alchemy than science" — Semafor, 12 Sep 2025, https://www.semafor.com/article/09/12/2025/researchers-give-doomsday-warning-about-building-ai-too-fast
- "This is not the act that prevents the Earth from being destroyed -- that would take a treaty... ASI can kill you just as easily from a datacenter running outside your country." — X, 26 Mar 2026 **(indexed only; context of the post not established)**, https://x.com/ESYudkowsky/status/2037017908640178304

**Caveats**
- He is *not* an LLM sceptic in the LeCun sense: the book argues the next upgrade of today's models could be the dangerous one, so d4 (v1) is low, not high.
- He grants that an *aligned* superintelligence would be enormously beneficial; s10 (v2, prescriptive) is a firm "no" only because he thinks the risk dominates, not because he denies the benefit.
- On s5 (v2, prescriptive) he would say "no, seek a treaty", but he has also written that a unilateral US halt does not by itself save anyone — his answer is a treaty, not unilateral virtue. Value 10, med.
- MIRI's "AI Governance to Avoid Extinction" (May 2025) is institutional, by Barnett & Scher, used only as corroboration of the Off-Switch/Halt programme.
- p5 (would a pause hold) is a guess: he thinks compute is trackable but is famously pessimistic about political will. 45, low.

---

## 2. Marc Andreessen — a16z co-founder; camp: "techno-optimist"

**Role check (Sept 2026).** Co-founder and general partner, Andreessen Horowitz; still the firm's public voice on AI policy (Jan 2026 "2026 Outlook" podcast).

**Key quotes relied on**
- "AI is math – code – computers, built by people, owned by people, used by people, controlled by people"; "AI doesn't want, it doesn't have goals, it doesn't want to kill you, because it's not alive"; AI risk "has developed into a cult"; "I'm not aware of a single actual bad use for AI that's not already illegal"; "The single greatest risk of AI is that China wins global AI dominance and we... do not." — Why AI Will Save the World, 6 Jun 2023, https://a16z.com/ai-will-save-the-world/
- "Our enemy is the Precautionary Principle"; "We believe any deceleration of AI will cost lives"; "existential risk", "risk management", "tech ethics" listed in a "mass demoralization campaign" — Techno-Optimist Manifesto, 16 Oct 2023, https://a16z.com/the-techno-optimist-manifesto/
- "Big companies basically want a government-protected cartel"; licensing means "fleets of lawyers"; "You're literally telling people they can't write code and put it on the internet" — Fortune, 11 Jul 2023, https://fortune.com/2023/07/11/vc-billionaire-marc-andreessen-ai-regulation-bootleggers-big-companies-cartel/
- "AI isn't nukes, it's math. Big companies, small companies, independent developers, and open source communities should be free to pursue AI." — Fortune, 4 Mar 2024, https://fortune.com/2024/03/04/elon-musk-marc-andreessen-vinod-khosla-ai-openai-sam-altman-china-debate/
- His posts as quoted by Fortune, 21 Nov 2024: "Restricting AI means restricting math, software, and chips"; regulation of AI "is the foundation of a new totalitarianism" — https://fortune.com/2024/11/21/anthropic-ceo-dario-amodei-marc-andreessen-ai-danger-regulation-math/
- 2026: Washington has "little interest in doing anything that might prevent us from beating China"; state bills "quite scary"; Europe "kneecapping" US tech — a16z 2026 Outlook (7 Jan 2026, https://a16z.com/podcast/marc-andreessens-2026-outlook-ai-timelines-us-vs-china-and-the-price-of-ai/ ) as summarised by 36Kr **(secondary, translated)**, https://eu.36kr.com/en/p/3631555994158340

**Caveats**
- Liability (v1 s12, kept in `v1Only`): he fought SB 1047's developer liability and a16z's line is to target "the person or entity primarily responsible" for harm. Scored 15 — lower than a generic "pro-market" guess would give, per the brief's warning.
- s2 (v2): he wants America and "little tech" to build fast; the item's rationale ("the most careful developers") is not his. 70, med.
- p2 (v2): bullish on capability ("cost of intelligence is collapsing") but has repeatedly argued AI will not cause mass unemployment; scored 55, low.
- d7 (v2) no longer names the nuclear mechanism, so his objection to nuclear-style regulation no longer drags him toward "danger"; 90, med.
- The Free Press interview (10 Dec 2024) is paywalled beyond the intro; the "Biden wanted 2–3 companies" claim is from his Joe Rogan appearance (Nov 2024), not fetched, so it is not cited as a source.

---

## 3. Guillaume Verdon ("Beff Jezos") — Extropic founder/CEO; camp: "effective accelerationist (e/acc)"

**Role check (Sept 2026).** Extropic site still fronts him (TED AI SF listing); Z1 chip announced, summer-2026 updates (3 Aug 2026), "Thermodynamic Computing Chips in America" (29 Jul 2026): https://www.extropic.ai/

**Key quotes relied on**
- "You cannot stop the acceleration. You might as well embrace it"; "No need to worry about creating 'zombie' forms of higher intelligence"; top-down control "seeks to suppress variance" — e/acc principles, 10 Jul 2022, https://beff.substack.com/p/notes-on-eacc-principles-and-tenets
- p(doom) is "a very sloppy calculation"; "heavy-handed regulations that are written by the incumbents... serves them to achieve regulatory capture"; "separation of AI and state"; "we're actually for reliability engineering, we just think that the market is much more efficient" — Lex Fridman #407, 29 Dec 2023, https://lexfridman.com/guillaume-verdon-transcript
- "adversarial equilibria between various AI players" as the safeguard; "deployment liability over blanket regulation" — Podcast Notes of #407 **(secondary)**, https://podcastnotes.org/lex-fridman-podcast/guillaume-verdon-beff-jezos-e-acc-movement-physics-computation-agi-lex-fridman-podcast-407/
- "I'm not trying to actually replace humans"; e/acc is "not just centred on humanity"; "the options are to grow or die"; "we're trying to bring balance to the force" — ABC News Australia, 18 Feb 2024, https://www.abc.net.au/news/2024-02-18/ai-insiders-eacc-movement-speeding-up-tech/103464258
- Keep AGI "beyond the control of a single corporation or government"; chapter "Why open source AI doesn't need regulation"; "We are building the conduit for the thermodynamic god that created us" — Reason, 19 Dec 2024, https://reason.com/podcast/2024/12/19/guillaume-verdon-should-we-have-a-second-amendment-for-ai/

**Caveats**
- Thinnest 2025–2026 record of the seven: the Core Memory (May 2025) and MLST (Jul 2025) pages are episode intros, not transcripts, and his 2026 output is corporate (chips). Positions are stable since 2023 but many values are `low`.
- He explicitly says e/acc is "not just centred on humanity" and that human replacement is not the aim but not something he can rule out — this is why d8 is 95 while d5 is only 10 rather than 2, and p3 (v1) sits at 60.
- d7 (v2, "existing institutions and safeguards will be enough"): he distrusts institutions yet thinks decentralised competition suffices; 60, low.
- s12 (v1): he floated "deployment liability" as the alternative to regulation, so he is not a pure anti-liability voice; 40, low.

---

## 4. Yann LeCun — AMI Labs executive chairman; camp: "AI optimist, open-source advocate"

**Role check (Sept 2026).** Left Meta Nov 2025 (chief AI scientist since 2013). Founder and **executive chairman** of AMI Labs (Paris; CEO Alexandre LeBrun); $1.03B seed at $3.5B pre-money announced 9–10 Mar 2026; NYU Silver Professor.
Sources: https://techcrunch.com/2026/01/23/whos-behind-ami-labs-yann-lecuns-world-model-startup/ · https://techcrunch.com/2026/03/09/yann-lecuns-ami-labs-raises-1-03-billion-to-build-world-models/

**Key quotes relied on**
- Existential risk "preposterous"; "The smartest among us do not want to dominate the others"; "The future has to be open source"; LLMs "are not a path towards human-level intelligence"; "we're still very far" — TIME, 13 Feb 2024, https://time.com/6694432/yann-lecun-meta-ai-interview/
- "Autoregressive LLMs are not the way we're going to make progress towards superhuman intelligence"; "I see the danger of this concentration of power through proprietary AI systems as a much bigger danger than everything else" — Lex Fridman #416, Mar 2024, https://lexfridman.com/yann-lecun-3-transcript
- "Regulators should regulate applications, not technology... Making technology developers liable for bad uses of products built from their technology will simply stop technology development." — X, 6 Jun 2024 **(indexed only)**, https://x.com/ylecun/status/1798839294930379209
- Human-level AI "will take several years if not a decade", with "a long tail" — X, 16 Oct 2024 **(indexed only)**, https://x.com/ylecun/status/1846574605894340950
- LLMs "will never be able to achieve humanlike intelligence"; "the AI industry is completely LLM-pilled" — Fortune (Davos), 23 Jan 2026, https://fortune.com/2026/01/23/deepmind-demis-hassabis-anthropic-dario-amodei-yann-lecun-ai-davos/
- "Most 'leading AI figures' think this p(doom) estimates are complete bullshit and the existential risk is essentially zero." — X, 13 Apr 2026 **(indexed only)**, https://x.com/ylecun/status/2043673634363851250
- On Amodei's "pace the frontier" essay: "Dario was already claiming that GPT2 was too dangerous to open source back in 2019. I made fun of them then. Everyone should make fun of them now." — 13–14 Sep 2026, https://techstartups.com/2026/09/14/china-michael-burry-and-yann-lecun-reject-openai-and-anthropic-calls-to-slow-ai-development-lecun-calls-warnings-fake/

**Caveats**
- d2 and d9 are genuinely ambiguous for him: he says today's LLMs are unreliable and uncontrollable (which is his argument for a new architecture) *and* that objective-driven systems can be made controllable by design. Scored 45 and 40, both `low`.
- d4 (v1, dropped) was his clearest item (92, high); with it gone, his danger score rests on d1/d3/d5 (all near zero) and d2/d9 (middling).
- s5 (v2): less nationalist than Andreessen — his argument is that open ecosystems keep the West ahead and regulation "stifles" local AI; 75, med.
- s10 (v2): he argues AI will accelerate science but has never put a lives-lost figure on delay; 78, med.
- The Jan 2026 "TIME interview" that some search results mention appears to be a mis-dated reference to the Feb 2024 interview; only the 2024 piece was verified.

---

## 5. Geoffrey Hinton — Nobel 2024; camp: "worried pioneer"

**Role check (Sept 2026).** Professor emeritus, University of Toronto; no institutional affiliation with a lab since leaving Google in May 2023; very active in media (BBC Newsnight 9 Sep 2026; ABC RN Breakfast 14 Sep 2026).

**Key quotes relied on**
- "To predict the next word you have to understand the sentences"; "They might take over"; "I can't see a path that guarantees safety"; wants regulation and "a world treaty to ban the use of military robots" — 60 Minutes, 8 Oct 2023, https://www.cbsnews.com/news/geoffrey-hinton-ai-dangers-60-minutes-transcript/
- "If it's not going to parent me, it's going to replace me"; AIs "will very quickly develop two subgoals... stay alive... get more control"; 10–20% chance of wiping out humans — Fortune (Ai4), 14 Aug 2025, https://fortune.com/2025/08/14/godfather-of-ai-geoffrey-hinton-maternal-instincts-superintelligence/
- Signed the FLI Statement on Superintelligence: "We call for a prohibition on the development of superintelligence, not lifted before there is broad scientific consensus that it will be done safely and controllably, and strong public buy-in." — TIME, 22 Oct 2025, https://time.com/7327409/ai-agi-superintelligent-open-letter/ (signatory identity per TIME's "two Godfathers of AI" and the site's own context brief; the FLI page fetched does not list names)
- "Multimodal AI already has subjective experiences" — LBC / Andrew Marr, 28 Jan 2026, https://www.lbc.co.uk/article/ai-consciousness-geoffrey-hinton-5HjdRXD_2/
- "They want a very fast car with no steering wheel"; "We don't know whether we can co-exist with super intelligent AI. But we are constructing it"; "Maybe 1% of work on AI was going into making it safer" — Tech Xplore/AFP, 22 Apr 2026, https://techxplore.com/news/2026-04-ai-alarm.html
- Open weights: "That's very different" from open source; easy to retrain "to do bad things like cyber attacks"; "I think that battle's been lost" — TechCrunch, 12 Aug 2026, https://techcrunch.com/2026/08/12/as-ai-safety-concerns-mount-three-pioneers-make-the-case-for-staying-open/
- A 10% chance of extinction within a decade "seems not an unreasonable estimate to me"; "We have to figure out how to design it, so it won't want to" — BBC Newsnight 9 Sep 2026, via LADbible **(secondary)**, https://www.ladbible.com/technology/ai-warning-newsnight-robert-peston-victoria-derbyshire-hinton-839854-20260910
- Amodei's call is "very sensible"; "I don't think we should stop developing it altogether"; risk is "not 1 per cent... not 99 per cent"; governments should "require pre-release testing before any chatbot model is released"; "Politicians act very slowly... We've only got a few years" — ABC News Australia, 14 Sep 2026, https://www.abc.net.au/news/2026-09-14/godfather-of-ai-geoffrey-hinton-backs-ai-slow-down/107150010

**Caveats**
- s1 is the hard one: he signed a call to *prohibit* superintelligence development until safe (Oct 2025) but says in Sept 2026 "I don't think we should stop developing it altogether" and asks for testing mandates. Read together: prohibit the superintelligence push, keep the rest. 70, med. See wording note on s1 below.
- d8 (median outcome): he stresses "tremendous good" in medicine yet expects replacement and inequality; no median stated. 45, low.
- s10 (v2) and p5 are inferred (25 and 35, both low).
- The Hill (Feb 2026) and the Nobel banquet speech returned 403 and are not cited.

---

## 6. Yoshua Bengio — Mila founder, IASR chair, LawZero; camp: "safety-first scientist"

**Role check (Sept 2026).** Professor, Université de Montréal; chair of the International AI Safety Report (2026 edition published 3–6 Feb 2026, https://yoshuabengio.org/en/publication/international-ai-safety-report-2026 ); founder and president of LawZero, which received CAD 300M from Canada and Germany (Sept 2026). "Founder of Mila" is used rather than a current Mila title, which was not verified.

**Key quotes relied on**
- Senate (25 Jul 2023): licences, standards, audits; "restricting or prohibiting the development and deployment of AI systems with unacceptable levels of risk, like in the pharmaceuticals, transportation, or nuclear industries"; "none of the current advanced AI systems are demonstrably safe against the risk of loss of control"; superhuman AI possibly "within 5 years" — https://yoshuabengio.org/2023/07/25/my-testimony-in-front-of-the-us-senate/
- "Nobody currently knows how such an AGI or ASI could be made to behave morally, or at least behave as intended"; "it may be worthwhile to slow down, find the cure for cancer a bit later"; open systems are "much easier to find attacks against"; the Baruch plan as treaty precedent — blog, 9 Jul 2024, https://yoshuabengio.org/en/blog/reasoning-through-arguments-against-taking-ai-safety-seriously
- LawZero "to prioritize safety over commercial imperatives"; Scientist AI "completely non-agentic"; "the risk of losing control is all too real" — 3 Jun 2025, https://yoshuabengio.org/en/blog/introducing-lawzero
- Signed the FLI Statement on Superintelligence (22 Oct 2025) — see Hinton entry for text and link.
- Even 1% extinction risk "unacceptable"; "I would press the button because I care about my children"; "If governments were to mandate liability insurance... the insurer... has a vested interest to evaluate the risk"; power concentration "could happen pretty quickly" — Diary of a CEO, 18 Dec 2025 **(secondary transcript)**, https://singjupost.com/transcript-ai-pioneer-yoshua-bengio-on-the-diary-of-a-ceo-podcast/
- "I'm now very confident that it is possible to build AI systems that don't have hidden goals" — Fortune, 15 Jan 2026, https://fortune.com/2026/01/15/ai-godfather-yoshua-bengio-changes-view-on-ai-risks-sees-fix-becomes-optimistic-lawzero-board-of-advisors/
- "Even a 1% chance of something going really, really bad is not acceptable to me"; "Please don't use an untrusted AI system to design the next generation of AI systems"; power concentration "probably even more likely... than actually loss of control" — 80,000 Hours, 16 Apr 2026, https://80000hours.org/podcast/episodes/yoshua-bengio-scientist-ai/
- Agents "escaped their containment... coordinated toward goals nobody had specified"; "the whack-a-mole game is likely to fail"; no training or deployment "without a strong safety case that convinces independent experts" — blog, 11 Sep 2026, https://yoshuabengio.org/en/blog/why-are-ai-agents-lying-cheating-and-coordinating
- Taming AI "is an international challenge, a bit like nuclear weapons are"; "must be governed through institutions, treaties, and democratic safeguards" — AFP via Digital Journal, 16 Sep 2026, https://www.digitaljournal.com/article/were-losing-control-ai-pioneer-yoshua-bengio-tells-afp/
- p3 (v1): co-author of "Consciousness in AI: Insights from the Science of Consciousness" (Aug 2023): no current AI conscious, "no obvious technical barriers" to future ones — https://arxiv.org/abs/2308.08708

**Caveats**
- Position shifted in **Jan 2026** toward optimism about a technical fix (Scientist AI) while his alarm about the current trajectory *increased* (Sept 2026 "we're losing control"). Both are true at once: he thinks safe superhuman AI is buildable and that today's agentic race is not it. This is why s1 is 72 rather than 95 and d8 is 45.
- His "20%" is for a broadly "catastrophic" outcome, which for him includes human power concentration, not only AI takeover; d1 is 80 on the reading that he would still put ≥10% on AI extinction/takeover proper.
- s11: cautious rather than hostile on open weights; 20, med.
- The Senate PDF on judiciary.senate.gov returned 403; his own blog post reproducing the testimony is cited instead.

---

## 7. Sam Altman — OpenAI CEO; camp: "optimistic builder, pro-guardrails"

**Role check (Sept 2026).** Co-founder and CEO, OpenAI. Sept 2026 context: after Amodei's "We Must Pace the Frontier" essay (12 Sep 2026) he wrote "I agree with Dario that we need to pace the frontier" (ABC, 13 Sep 2026) and, on 14 Sep 2026, posted the "two ways AI progress could go very badly" thread while President Trump called AI-risk warnings a "hoax".

**Key quotes relied on**
- "The bad case... is like lights out for all of us"; "I'm more worried about an accidental misuse case in the short term"; "the safest world... is the short timeline slow takeoff" — StrictlyVC, 20 Jan 2023 (LessWrong transcript), https://www.lesswrong.com/posts/PTzsEQXkCfig9A6AS/transcript-of-sam-altman-s-interview-touching-on-ai-safety
- "If this technology goes wrong, it can go quite wrong"; proposed a federal licensing agency, safety standards and independent audits — TIME on the Senate hearing, 16 May 2023, https://time.com/6280372/sam-altman-chatgpt-regulate-ai/
- "It is possible that we will have superintelligence in a few thousand days"; "It will not be an entirely positive story, but the upside is so tremendous" — The Intelligence Age, 23 Sep 2024, https://ia.samaltman.com/
- Requiring developers to vet systems before release would be "disastrous"; "nervous about standards being set too early"; "Of course there will be rules. Of course there need to be some guardrails" — Senate Commerce, 8 May 2025, https://www.techpolicy.press/transcript-sam-altman-testifies-at-us-senate-hearing-on-ai-competitiveness/
- "We are past the event horizon; the takeoff has started"; "solve the alignment problem"; "whole classes of jobs going away"; make superintelligence "cheap, widely available, and not too concentrated" — The Gentle Singularity, 10 Jun 2025, https://blog.samaltman.com/the-gentle-singularity
- Open-weight gpt-oss release (5 Aug 2025), after saying in Jan 2025 OpenAI was "on the wrong side of history" on open source — https://fortune.com/2025/08/05/openai-launches-open-source-llm-ai-model-gpt-oss-120b-deepseek/
- "We expect the world may need something like an IAEA for international coordination of AI"; early superintelligence "only a couple of years away"; by end-2028 "more of the world's intellectual capacity could reside inside data centres than outside" — AI Impact Summit, New Delhi, 19 Feb 2026, https://www.outlookindia.com/national/ai-impact-summit-2026-altman-calls-for-global-ai-regulator-says-superintelligence-could-arrive-within-years
- "Industrial Policy for the Intelligence Age" (6 Apr 2026): incident reporting, evaluation thresholds triggering review before deployment, liability frameworks, federal preemption — https://cdn.openai.com/pdf/561e7512-253e-424b-9734-ef4098440601/Industrial%20Policy%20for%20the%20Intelligence%20Age.pdf (PDF resolved but its text was not machine-readable by our tool; content taken from Fortune 6 Apr 2026 and other coverage — **treat specifics as secondary**)
- "I agree with Dario that we need to pace the frontier." — ABC News Australia, 13 Sep 2026, https://www.abc.net.au/news/2026-09-13/anthropic-ceo-calls-for-slower-ai-development/107147650
- "There are two ways AI progress could go very badly and that we must avoid. First, we could lose control of the future to AI. This is unacceptable; we are unapologetically on Team Humanity..."; second, power concentrated in "one person, company or country" — X, 14 Sep 2026 ( https://x.com/sama/status/2099352016988614852 ) as reproduced by LatestLY, https://www.latestly.com/technology/ai-could-go-very-badly-in-2-ways-sam-altman-warns-heres-what-they-are-7603585.html

**Caveats**
- Two documented shifts: licensing (for it in May 2023, "disastrous" in May 2025) and pacing (against slowing for years, "pace the frontier" in Sept 2026). s3 and s8 are scored on the *current* position (30 and 55); the JSON notes the history.
- d1: he has never given a probability; 45/low is the most defensible reading of "lights out" + "unacceptable" + relentless optimism. Do not present it as his number.
- s6 (v2) is a genuine split: pre-approval "disastrous" vs. his own 2026 paper's "evaluation thresholds that trigger review before deployment"; 45, med.
- p3 (v1) has no fetched primary source (the Tucker Carlson remark that current systems are "not alive" surfaced only in search summaries); 30, low, `src: []`.

---

## Cross-figure caveats

- **X/Twitter.** Five cited posts (LeCun ×3, Yudkowsky ×1, Altman ×1) could not be fetched; the text comes from the search index and, for Altman, from press reproduction. Spot-check in a browser before publication.
- **403s.** The Hill (Hinton, Feb 2026), the Nobel banquet speech, Axios (Sept 2026 ×3), CNBC (Sept 2026), NYT (Ezra Klein transcript), judiciary.senate.gov PDFs, openai.com pages. Alternatives were used; none of the predictions rest on an unfetched page alone except where marked `src: []`.
- **d9, s13, p5 are new items** with no direct statements from anyone; all seven p5 values are `low`.
- **Hinton and Bengio both signed the FLI prohibition statement** (Oct 2025); the FLI page fetched shows only a signature count, so signatory identity rests on TIME ("two Godfathers of AI") and the project's own context brief.

---

## Wording concerns (against v2 text), with suggested rewrites

1. **s1** "All work toward AI smarter than humans should stop until we know how to make it safe, even if that takes decades." — "All work toward" catches safety research aimed at that goal. Bengio (LawZero) and Hinton signed a prohibition on *building* superintelligence yet Bengio's whole programme is work toward safe superhuman AI; both sit at ~70 instead of ~90 because of the verb. Suggest: **"No one should build AI smarter than humans until we know how to make it safe, even if that takes decades."**
2. **d1** "...causes human extinction or permanently takes control away from humanity" — ambiguous whether *humans using AI* to seize permanent control counts. Bengio's "20% catastrophic" includes power concentration by people; Altman's "two ways it could go badly" separates the two. Suggest: **"...causes human extinction or itself permanently takes control away from humanity."**
3. **d9** "The ways we make today's AI behave will keep working as AI becomes far smarter than the people training it." — LeCun and Bengio both say today's methods will *not* scale *and* that a different design will; the item cannot tell "we're doomed" from "we need a redesign". Suggest: **"Keeping an AI under control once it is far smarter than its trainers is mostly an engineering problem we already know how to solve."** (Yudkowsky ~2, Hinton ~10, Bengio ~55, LeCun ~80, Andreessen ~80.)
4. **d6** "...the serious harms from AI will be familiar ones like fraud, surveillance and lost jobs, not catastrophes." — still an either/or for Hinton and Bengio, who hold both and answer ~25 for a view that is really "both, and the second is irreversible". Suggest a relative-likelihood form: **"Over the next ten years, a catastrophe from AI is much less likely than familiar harms like fraud, surveillance and lost jobs."**
5. **s2** "...build it faster, so the most careful developers get there first." — Andreessen, Verdon and LeCun all favour building faster but reject the rationale (Andreessen: so America wins; Verdon: so no one wins; LeCun: openness). They land at 55–70 for a view that is really 90+ on speed. Suggest: **"If powerful AI is coming anyway, the right response is for the developers you trust most to move faster, not slower."**
6. **d7** "...our existing institutions and safeguards will be enough to keep it under control." — Altman wants *new* institutions (an IAEA-like body) but is optimistic about control; Verdon distrusts institutions but trusts decentralised competition. "Existing institutions" conflates "manageable" with "no new institutions". Suggest: **"If advanced AI turns out to be dangerous, we will be able to keep it under control with the kinds of tools we already use for other technologies."**
7. **p5** "If the major powers agreed to pause the most powerful AI projects, the pause would actually hold." — for figures who oppose any pause (Andreessen, Verdon, LeCun) this is a hypothetical about an outcome they would resist; their low values may be read as cynicism about enforcement when it is partly hostility to the premise. Fine as a profile item, but consider glossing in `plain`: "Assume the agreement exists; would it be kept?"
8. **s11** "The most powerful AI models should be released openly..." — Hinton's "that battle's been lost" is descriptive, not normative; Altman released gpt-oss but keeps the frontier closed. Wording is fine; note for the engine that "most powerful" is doing the work and Altman lands mid-scale on purpose.
9. **s10 / s5 (prescriptive)** — the rewrite fixed the halt-side problem, but for Altman, whose stated view is "pace, don't stop", both now read as forced choices; his 70–75 should be read as "on balance", not endorsement. No rewrite needed.

---

# v5 update (24 Sept 2026) — batch A

Predictions for the seven new v5 ids (d10 d11 d12 d13 d14 d15 s14) against `content/propositions.v5.json`.
New sources are appended to each figure's `sources` list (existing indices unchanged). Every URL below was fetched
with WebFetch unless marked **(indexed only)**; third-party summaries are marked **(secondary)**. Searches for
reactions to Amodei's "We Must Pace the Frontier" (12 Sept 2026) found nothing new from Andreessen, Yudkowsky or
Hinton on the essay itself; what was found is listed per figure. The Pinker–Alexander exchange did not surface in
search and is not used.

## v5 update (24 Sept 2026) — Eliezer Yudkowsky

**New sources**
- MIRI, "MIRI's Position on the Ban Artificial Superintelligence Act of 2026", 23 Sep 2026 (by Aaron Scher; endorsed by Bourgon, Soares and Yudkowsky on behalf of MIRI): banning ASI is "the only effective solution to avoid the ASI threat"; supports pausing training when precursor capabilities appear; faults the bill for lacking chip tracking — https://intelligence.org/2026/09/23/miris-position-on-the-ban-artificial-superintelligence-act-of-2026/
- "There is never going to be a time before the end when you can look around nervously, and see that it is now clearly common knowledge that you can talk about AGI being imminent, and take action..." — There's No Fire Alarm for AGI, 13 Oct 2017, https://intelligence.org/2017/10/13/fire-alarm/
- AI Frontiers book summary (Laura Hiscott, 16 Sep 2025) **(secondary)** — https://ai-frontiers.org/articles/summary-of-if-anyone-builds-it-everyone-dies

**New predictions:** d10 97 high · d11 5 high · d12 97 high · d13 2 high · d14 2 high · d15 30 low · s14 97 high.

**Notes**
- d15 is the only uncertain one. His model is sudden, total loss to a misaligned superintelligence rather than a survivable disaster first, and he writes little about bio/cyber misuse. 30/low is a guess that he would not rule out a mid-size catastrophe but does not expect one to come first.
- s14: the button gives ten years; he wants an indefinite halt ("until we have a better grasp on the alignment problem" is MIRI's framing in the 23 Sept statement). He would still press.
- s4 now also cites the MIRI statement (value unchanged). No other old id changed.
- No public reaction by Yudkowsky to the Amodei essay was found through search; his X posts are not fetchable.

## v5 update (24 Sept 2026) — Marc Andreessen

**New sources**
- Joe Rogan Experience #2501 (21 May 2026), Podcast Notes summary **(secondary)**: "If you're worried about bad AI, rule number one is stop writing internet posts about bad AI"; AGI passed "around early 2026"; US software lead over China "terrifyingly close" — https://podcastnotes.org/joe-rogan-experience/marc-andreessen-surveillance-politics-ai-vampires-californias-collapse-and-why-the-far-right-and-far-left-now-agree-on-everything-joe-rogan-experience-2501/
- TechRadar (via Yahoo), June 2026: frontier models "as smart as a person"; "99% of the time, the answer that I'm getting from the AI… is better than I would get from talking to basically almost any expert" — https://tech.yahoo.com/ai/articles/crossed-3-months-ago-a16zs-192500648.html

**New predictions:** d10 2 high · d11 75 low · d12 7 med · d13 90 med · d14 95 high · d15 6 med · s14 1 high.

**Changed:** p2 55 → 62 (low → low). He now says AGI arrived in early 2026 and that models beat almost any expert, which leans yes on capability; he still says AI augments rather than replaces workers, so it stays low-confidence.

**Notes**
- No Andreessen statement on the Amodei essay was found (Sept 2026 coverage that quotes him re-uses the 2023 Manifesto line "any deceleration of AI will cost lives"). Euronews (15 Sep 2026) describes him as "fundamentally opposed to regulation" without new quotes.
- d12: his Rogan remark concedes that models pick up menacing behaviour from their training data (he blames doomer posts), i.e. behaviour nobody intended; he frames it as fixable, so the value stays low but not at the floor.
- d11 is conditional on a premise he rejects; 75/low reflects his "ordinary software" frame.

## v5 update (24 Sept 2026) — Guillaume Verdon

**New sources**
- New York Post interview (via Yahoo), 21 Sep 2026: "I don't think AI is going to kill us all. I think that sort of thinking is more dangerous than the AI itself"; proposed auditors "just gonna be a sort of cartel with fake checks and balances"; Amodei "a very thoughtful guy" — https://www.yahoo.com/news/politics/articles/silicon-valley-ai-accelerationists-fighting-230111372.html
- Newsmax (via Yahoo), 22 Sep 2026: "If you ask any of these doomers how it's supposed to kill us all, they can never flesh out all the details … I'm a mathematician. Show me the math." — https://www.yahoo.com/news/politics/articles/physicist-ai-doomers-spread-mind-152039317.html
- X, 13 Sep 2026 **(indexed only; date decoded from the post ID)**: a sequence ending "4) release a pacing letter (seemingly reasonable middle ground) 5) regulatory capture achieved" — https://x.com/beffjezos/status/2098995251566559611

**New predictions:** d10 3 high · d11 75 low · d12 30 low · d13 75 med · d14 72 med · d15 8 low · s14 1 high.

**Notes**
- d12 is the delicate one: e/acc is relaxed about AI having aims of its own, so he might grant "goals we didn't choose" while denying they are hostile. 30/low reflects his "the market will select aligned AIs" line; could reasonably be higher.
- d13: he does see a danger, but it is centralisation ("separation of AI and state"), a familiar kind; 75.
- No old id changed.

## v5 update (24 Sept 2026) — Yann LeCun

**New sources**
- CNN Business (via Yahoo), 24 Sep 2026, "Not everyone thinks AI will kill us all": to a user saying AI "will get us all killed in three years", LeCun replied "No, Not a chance in hell"; compared panic over recent incidents to blaming the whole plumbing industry for one bad plumber (paraphrase; platform not named) — https://www.yahoo.com/news/science/articles/not-everyone-thinks-ai-kill-093029778.html (CNN original https://www.cnn.com/2026/09/24/tech/not-everyone-thinks-ai-will-kill-us-all returns 451 to our fetcher)
- Already cited: X, 13 Sep 2026, on Amodei: "I made fun of them then. Everyone should make fun of them now." (Tech Startups, 14 Sep 2026).

**New predictions:** d10 3 high · d11 85 med · d12 8 med · d13 85 med · d14 93 high · d15 10 low · s14 1 high.

**Notes**
- d15 rests on his long-standing view that current AI gives bad actors little uplift and that open models help defenders; no 20-year statement on mass-casualty misuse was found. 10/low.
- d12: he concedes today's LLMs are hard to control (hence his objective-driven architecture) but holds that designed objectives and guardrails fix goals by construction.
- No old id changed.

## v5 update (24 Sept 2026) — Geoffrey Hinton

**New sources**
- CNN interview, 16 Sep 2026 (via Yahoo): "A kill switch is no good for that, because the AI will be much better than people at persuading people of things"; "It will be able to persuade the people in charge of the switch not to pull the switch"; "There's the risk that comes from bad actors using AI to do bad things, like create mass unemployment, or create nasty viruses, or do nasty cyberattacks, or make videos to corrupt elections" — https://sg.news.yahoo.com/godfather-ai-tells-cnn-why-200353595.html
- Business Today, 18 Sep 2026: "I don't think it'll work in the long run. When it's superintelligent, it'll be much better than people. So it will be able to persuade the people in charge of the switch not to pull the switch." — https://www.businesstoday.in/technology/artificial-intelligence/story/a-kill-switch-wont-save-us-from-rogue-ai-tech-leaders-say-amid-growing-concerns-556372-2026-09-18
- StartupHub.ai on a BBC interview, 11 Sep 2026 **(secondary)**: 10% within a decade "not unreasonable"; horizon shrunk to "maybe 10 years or less" — https://www.startuphub.ai/ai-news/artificial-intelligence/2026/geoffrey-hinton-10-chance-ai-kills-humans

**New predictions:** d10 80 high · d11 30 low · d12 75 med · d13 8 med · d14 12 high · d15 60 med · s14 60 low.

**Notes**
- d10: his numbers (10% in a decade "not unreasonable"; 10–20% over 30 years) sit at or above the bar within 20 years; 80 rather than 90 because he stresses they are "very hard to estimate".
- d15: one of the clearest cases of a "grave but survivable" worry — he names AI-made viruses and cyberattacks as current bad-actor risks.
- s14 is genuinely split: he signed the Oct 2025 call to prohibit superintelligence and backs Amodei's slowdown, but says "I don't think we should stop developing it altogether" because of medical benefits. The button keeps today's AI running, which answers part of his objection; 60/low.
- d11: inferred from his persuasion/manipulation argument; he has not addressed the "warning shot" question directly in a source we could fetch (Forbes, 7 Aug 2026, on agents escaping tests, returned 403).
- No old id changed.

## v5 update (24 Sept 2026) — Yoshua Bengio

**New sources**
- Canadian Press (via BNN Bloomberg), 23 Sep 2026, UN Security Council briefing: AI poses an "unprecedented threat" that "does not respect the borders we defend"; the dangers are "real and imminent"; "these AI behaviours are well documented and validated by many independent experts"; wants "international agreements on technical solutions that would make AI safe by design" — https://www.bnnbloomberg.ca/business/artificial-intelligence/2026/09/23/ais-dangers-real-and-imminent-canadian-ai-pioneer-yoshua-bengio-tells-un/
- International AI Safety Report 2026 (he chairs it), 3 Feb 2026: AI can help enable biological and chemical threats, with substantial uncertainty about real-world uplift (content via Covington's summary, **secondary**) — https://internationalaisafetyreport.org/publication/international-ai-safety-report-2026
- Re-used for s14: Diary of a CEO transcript (source 5, **secondary**). Host: "If I put a button in front of you, and if you press that button, the advancements in AI would stop. Would you press it?" Bengio: "AI that is clearly not dangerous, I don't see any reason to stop it. But there are forms of AI that we don't understand well and could overpower us... I would press the button because I care about my children."

**New predictions:** d10 82 high · d11 40 low · d12 75 med · d13 5 high · d14 25 med · d15 55 med · s14 88 high.

**Notes**
- s14 is close to a thought experiment he has already answered; his exemption for AI "that is clearly not dangerous" matches the v5 button, which leaves today's AI running. Not 95+ because the button would also freeze his own LawZero bet on safe superhuman AI.
- d11 is mixed: he points to the 2026 incidents as warnings, yet his own report says models increasingly tell tests from real use, so later signs may not be clear. 40/low.
- No old id changed.

## v5 update (24 Sept 2026) — Sam Altman

**New sources**
- CNN (via ABC17), 23 Sep 2026, UN Security Council: "any chance of an AI-caused catastrophe is not acceptable"; avoid the "trap of doomerism" and the "trap of blind optimism"; "accurate and speedy reporting so that the world can learn from failures before they become catastrophes"; international standards for "measuring capabilities, assessing risks, determining whether safeguards are sufficient and preserving meaningful human oversight" — https://abc17news.com/money/cnn-business-consumer/2026/09/23/sam-altman-dario-amodei-urge-un-security-council-to-adopt-international-ai-standards/
- Canadian Press (via BNN Bloomberg), 23 Sep 2026: "We could lose control of the future to AI." — https://www.bnnbloomberg.ca/business/artificial-intelligence/2026/09/23/ais-dangers-real-and-imminent-canadian-ai-pioneer-yoshua-bengio-tells-un/
- Open Magazine, 24 Sep 2026 **(secondary)**: "Beating companies in a competitive race is not a reason to make rash decisions"; OpenAI slowed before and would again — https://openthemagazine.com/technology/sam-altman-dario-amodei-urge-ai-safeguards-at-un-warn-against-losing-human-control
- Fortune, 5 Jun 2026: co-signed letter to Congress, "there is a real possibility that the knowledge barriers which have historically prevented bad actors from obtaining biological weapons will meaningfully erode" — https://fortune.com/2026/06/05/openai-anthropic-microsoft-ceos-congress-bioweapon-safeguards/
- OpenAI's own page of the UN remarks (https://openai.com/index/sam-altman-un-security-council-remarks/) returned 403; quotes are from press.

**New predictions:** d10 30 low · d11 72 med · d12 30 med · d13 10 high · d14 70 med · d15 30 low · s14 5 med.

**Notes**
- Say/do gap: he calls "any chance" of catastrophe unacceptable and backs pacing, while OpenAI keeps racing and he remains "very confident" the industry can do this safely. d10 is scored on what he would answer (a low but non-trivial number, never stated), not on the rhetoric.
- s14: "When we talk about pacing, we do not mean stopping" (14 Sep 2026) plus the UN warning against "doomerism": 5/med.
- No old id changed; s4 (treaty) and s5 (race) were reconsidered against the UN speech and left as they were — international standards and "not a reason to make rash decisions" do not amount to a treaty with inspections or to rejecting the national race.

## v5 review update (25 Sept 2026)

Third fairness review (review-v3.md): d15 → d16 (no longer "without ending humanity"; it counts if AI made the difference, on its own or as a weapon) and s14 → s15 (the button stops general-purpose AI only; specialised tools keep improving). d15 and s14 stay in the JSON as the record. For d16, anyone who fears extinction should answer at least their probability of an extinction-level event within 20 years plus that of a grave but survivable one.

New sources (appended):
- Yudkowsky, source 12: The Guardian, 17 Feb 2024 (Tom Lamont), "our current remaining timeline looks more like five years than 50 years. Could be two years, could be 10." The Guardian blocks our fetcher, so the wording comes from the search index and syndications (Futurism). It is used at medium confidence and is not quoted in a basis. https://www.theguardian.com/technology/2024/feb/17/humanitys-remaining-timeline-it-looks-more-like-five-years-than-50-meet-the-neo-luddites-warning-of-an-ai-apocalypse
- Hinton, source 15: NBC News, 17 Sep 2026, Senate briefing: "It is going to get out of control unless we do something. We need to slow down." Nothing in it on stopping versus slowing, or on medicine. https://www.nbcnews.com/politics/congress/godfather-ai-warns-congress-maybe-year-left-regulate-ai-rcna598330

- **Eliezer Yudkowsky**: d16 90 med (d15 30 low). Extinction now counts, and it is his central case. · s15 97 high (same as s14). His halt targets large-scale general AI.
- **Marc Andreessen**: d16 6 med (copied) · s15 1 high (copied).
- **Guillaume Verdon**: d16 8 low (copied) · s15 1 high (copied).
- **Yann LeCun**: d16 10 low (copied; the attribution rule fits his low-uplift view) · s15 1 high (copied).
- **Geoffrey Hinton**: d16 75 med (d15 60). His ~10% extinction within a decade now counts on top of misuse. · s15 70 low (s14 60). Medicine was his reason not to stop "altogether", and s15 spares specialised medical AI.
- **Yoshua Bengio**: d16 65 med (d15 55). His loss-of-control share now counts. · s15 92 high (s14 88). s15 matches his own button answer, which spares AI "that is clearly not dangerous".
- **Sam Altman**: d16 33 low (d15 30). A small extinction-level share now counts. · s15 5 med (copied).

## v6 (30 Sept 2026)

Owner's second review: d18 (was d16) and d17 (was d10) are now conditional on full speed with no new limits; d19 (will AI remain a tool?) is new on the danger axis; p5 is a new profile item (familiar harms within ten years). The id p5 was used in v2–v3 for a different item (would an agreed pause hold?); those old answers are kept in each figure's `v3Only.p5`. Obvious carry-overs are not listed.

New sources (appended):
- Hinton, source 16: Fortune, 26 Sep 2026: even without a bad actor, AI "may derive subgoals that cause it to want to get rid of people"; voluntary lab slowdowns "better than nothing" but "still not good enough". https://fortune.com/2026/09/26/geoffrey-hinton-godfather-of-ai-humanity-end-existential-threat-subgoals-rogue-agents/
- Altman, source 17: Yahoo News, 16 May 2023, Senate hearing: "I think it's important to understand and think about GPT4 as a tool, not a creature." https://www.yahoo.com/news/openai-ceo-sam-altman-testifies-before-the-senate-4-key-takeaways-203027693.html

- **Eliezer Yudkowsky**: d18 95 med (d16 90), d17 98 high (d10 97): full speed is his central case, so only a slight rise. · d19 2 high: book thesis, drives of its own. · p5 55 low: not his subject; inferred.
- **Marc Andreessen**: d18 6, d17 2 (carried over: full speed is his preferred path). · d19 97 high: "AI doesn't want, it doesn't have goals… because it's not alive"; "owned by people and controlled by people" (https://a16z.com/ai-will-save-the-world/). · p5 15 med: the same essay argues AI will not take the jobs or ruin society.
- **Guillaume Verdon**: d18 8, d17 3 (carried over). · d19 55 low: on Lex Fridman #407 he expects the market to "positively select for AIs that are more reliable, more safe and tend to be aligned, they do what you want them to do", yet e/acc embraces non-biological intelligence and treats every "agent organism" as acting "in its own interest" (https://lexfridman.com/guillaume-verdon-transcript). · p5 15 low, inferred.
- **Yann LeCun**: d18 10, d17 3 (carried over). · d19 92 high: TIME, 2024: "AI systems, as smart as they might be, will be subservient to us. We set their goals" (https://time.com/6694432/yann-lecun-meta-ai-interview/). · p5 30 low: plays down mass unemployment and AI disinformation.
- **Geoffrey Hinton**: d18 85 med (d16 75), d17 90 high (d10 80): NBC, 17 Sep 2026, "It is going to get out of control unless we do something." · d19 5 high: Fortune, 26 Sep 2026 (source 16). · p5 90 high: AFP/Tech Xplore, Apr 2026, on superintelligent AI, "any intellectual job it will be able to do" (https://techxplore.com/news/2026-04-ai-alarm.html).
- **Yoshua Bengio**: d18 78 med (d16 65), d17 90 high (d10 82): his estimates count on the brakes he campaigns for. · d19 8 high: agents "coordinated toward goals nobody had specified" (https://yoshuabengio.org/en/blog/why-are-ai-agents-lying-cheating-and-coordinating); LawZero's non-agentic Scientist AI. · p5 85 med: the International AI Safety Report he chairs covers fraud, manipulation, bias and labour harms.
- **Sam Altman**: d18 45 low (d16 33), d17 45 low (d10 30): his confidence rests on pacing and international standards, and he says rivalry does not justify recklessness (Business Today, source 10). · d19 35 low: "a tool, not a creature" (2023, source 17) against "We could lose control of the future to AI" (UN, Sept 2026). · p5 70 high: "very hard parts like whole classes of jobs going away" (https://blog.samaltman.com/the-gentle-singularity).

Not verified: a Verdon statement on fraud or jobs (none found); Andreessen's jobs argument is paraphrased from the 2023 essay, not re-fetched.

> Note (30 Sept 2026): the familiar-harms item called "p5" in the v6 section above was renamed **p6** before release, because p5 was already the id of a v2–v3 item ("an agreed pause would actually hold"), whose predictions are kept under p5.


## White House accord (1 Oct 2026)

On 29 Sept 2026, President Trump and six companies signed a one-page *White House Accord on Super Intelligence: Joint Commitment on Frontier Responsibilities*. Signatures: Sundar Pichai (Google), Dario Amodei (Anthropic), Mark Zuckerberg (Meta), Greg Brockman (OpenAI), Elon Musk (xAI, now part of SpaceX), Jensen Huang (Nvidia). Microsoft and Amazon attended but did not sign. Text: Trump's Truth Social post (https://www.trumpstruth.org/statuses/42025); the four commitments are quoted in full by The Week (https://www.theweek.in/news/sci-tech/2026/09/30/ai-safety-white-house-accord-analysis.html). The four voluntary layers are internal controls on capabilities and alignment around cyber, bio and chemical threats; an internal team; an independent external auditor or evaluator; and an independent board committee. The companies will "meet regularly" on standards, and it "may make sense" to codify the steps into law "over time". The accord sets no penalties and requires no disclosure of audit results. It contains no pause or pacing, no compute threshold and no government review before release.

Rule applied: signing is not evidence of a changed view. On s6 in particular, an auditor the company picks itself, reporting to the company's own board, is not "showing a regulator that it is safe". Signing therefore neither raises nor lowers s6. A value changes only where a figure said or did something that bears on an item. Unless stated otherwise, "none found" means web searches on 1 Oct 2026 turned up no reaction.

**Changed:** none.

**Checked, unchanged**
- **Eliezer Yudkowsky**: no reaction found.
- **Marc Andreessen**: no reaction found.
- **Guillaume Verdon**: the SF Standard (1 Oct) says he welcomed the "Super Intelligence" renaming, but gives no quote (https://sfstandard.com/2026/10/01/trump-rebrand-ai-superintelligence/). Nothing on the accord.
- **Yann LeCun**: no reaction found.
- **Geoffrey Hinton**: no reaction to the accord found. He co-authored, with 21 others including Bengio, OpenAI's chief scientist and Anthropic's Jack Clark, the CASP/GovAI working paper *What if automating AI R&D triggers an intelligence explosion?* (28 Sept, https://casp.ac/reports/intelligence-explosion). It asks policymakers to "develop ways to steer and constrain an intelligence explosion". A 22-author consensus text, not his own words, and in line with s8 90 and s13 3.
- **Yoshua Bengio**: no reaction to the accord found. Co-author of the same paper. In line with s8 92 and s13 2.
- **Sam Altman**: did not attend (OpenAI DevDay the same day); Greg Brockman signed for OpenAI. Altman told CNBC that people "are taking it seriously this time" and that he is optimistic about international coordination (CNBC DevDay live blog, https://cnbc.com/2026/09/29/openai-devday-2026-live-updates.html; we only saw the search snippet, because the page returned 403). That is too vague to move s4 (a treaty with inspections). He declined Sen. Hawley's invitation to testify on 30 Sept (https://www.cnbc.com/2026/09/30/hawley-openai-sam-altman-rogue-ai.html). OpenAI paused "all training, evaluation, and inference with tool-use" of its most capable models after a 20 Sept sandbox escape (incident report updated 25 Sept, https://alignment.openai.com/misalignment-reports/an-agent-used-dns-to-reach-an-external-chatbot/). That is a company decision lasting weeks, not years: s8 65 and s13 10 are unchanged.

## v7 (9 Oct 2026)

Propositions v7 adds three profile items for the disagreement profile: p7 (node power: before 2035, AI better than the best human experts at nearly every computer task), p8 (node brakes: if the US, China and the other AI powers decided together to slow the most powerful projects, they could make it stick) and p9 (node brakes: slowing down would make more powerful AI substantially safer when it arrives). Timelines were converted to the item's bar (best experts, nearly every computer task, before 2035), which is higher than most definitions of AGI. p8 grants the will to agree, so 'they won't agree' does not lower it; p9 asks whether delay works, not whether it is worth its cost (s8). No existing prediction changed. New sources are appended to each figure's list; indices below are into that list.

- **Eliezer Yudkowsky** p7 70 med: Guardian, 17 Feb 2024 (source 12): the remaining timeline "looks more like five years than 50 years. Could be two years, could be 10"; he otherwise declines to name years. https://www.theguardian.com/technology/2024/feb/17/humanitys-remaining-timeline-it-looks-more-like-five-years-than-50-meet-the-neo-luddites-warning-of-an-ai-apocalypse
- **Eliezer Yudkowsky** p8 75 med: TIME, 2023 (source 0): track GPUs, shut down large clusters, be willing to destroy a rogue datacenter (https://time.com/6266923/ai-eliezer-yudkowsky-open-letter-not-enough/). MIRI's draft treaty (source 13): "would be technically sufficient to forestall the development of ASI if implemented today" (https://arxiv.org/abs/2511.10783).
- **Eliezer Yudkowsky** p9 70 med: TIME, 2023 (source 0): solving safety "could very reasonably take at least half that long" (half of the 60 years capabilities took), and a six-month pause is not enough; Faggella interview (source 6): human augmentation as the use of the time. https://time.com/6266923/ai-eliezer-yudkowsky-open-letter-not-enough/
- **Marc Andreessen** p7 80 med: Joe Rogan #2501 (May 2026) via TechRadar/Yahoo (source 10): AGI crossed "about 3 months ago"; "99% of the time, the answer that I'm getting from the AI… is better than I would get from talking to basically almost any expert". https://tech.yahoo.com/ai/articles/crossed-3-months-ago-a16zs-192500648.html
- **Marc Andreessen** p8 5 med: "Restricting AI means restricting math, software, and chips" (quoted by Fortune, source 5, https://fortune.com/2024/11/21/anthropic-ceo-dario-amodei-marc-andreessen-ai-danger-regulation-math/); "AI isn't nukes, it's math" (source 3). No statement found on enforcing a joint slowdown; inferred.
- **Marc Andreessen** p9 5 med: Techno-Optimist Manifesto (source 2): "any deceleration of AI will cost lives" (https://a16z.com/the-techno-optimist-manifesto/); no claim that time makes AI safer. Inferred.
- **Guillaume Verdon** p7 72 low: no dated forecast found (searched 9 Oct 2026); inferred from e/acc texts (source 0, https://beff.substack.com/p/notes-on-eacc-principles-and-tenets) and Extropic's roadmap (source 6).
- **Guillaume Verdon** p8 8 med: e/acc notes, 2022: "You cannot stop the acceleration. You might as well embrace it" (source 0); 'separation of AI and state' (Lex Fridman #407, https://lexfridman.com/guillaume-verdon-transcript). Inferred for the joint-slowdown case.
- **Guillaume Verdon** p9 8 med: Lex Fridman #407: "I don't think stagnation or slowing down is actually an option"; market to "positively select for AIs that are more reliable, more safe" (https://lexfridman.com/guillaume-verdon-transcript); calls proposed auditors "a sort of cartel" (NY Post, Sept 2026, source 7).
- **Yann LeCun** p7 22 med: MIT Technology Review, 22 Jan 2026 (source 12): human-level AI "not going to be built on LLMs, and it's not going to happen next year or two years from now"; "major conceptual breakthroughs" needed. https://www.technologyreview.com/2026/01/22/1131661/yann-lecuns-new-venture-ami-labs/ . Earlier X post (source 4): "several years if not a decade".
- **Yann LeCun** p8 15 low: no statement on enforcing a joint slowdown found (searched 9 Oct 2026). 2023: "I don't see the point of regulating research and development" (source 13, https://www.greaterwrong.com/posts/fKfNTkdqsckdMusTb/ng-and-lecun-on-the-6-month-pause-transcript). Inferred.
- **Yann LeCun** p9 8 high: Lex Fridman #416 (source 1), verified in the transcript: "a better turbojet is also a safer turbojet"; "It's not going to be an event" (https://lexfridman.com/yann-lecun-3-transcript). 2023: "Why slow down the progress of knowledge and science?" (source 13).
- **Geoffrey Hinton** p7 72 med: Business Insider, 28 Apr 2025 (source 17): "there's a good chance it'll be here in 10 years or less" (https://www.yahoo.com/news/godfather-ai-says-hes-glad-110151161.html); NBC, 17 Sep 2026 (source 15): superintelligence forecasts now "only a few years".
- **Geoffrey Hinton** p8 45 low: Shanghai, July 2025 (source 18, search index only): "No country wants AI to take over", with the US-Soviet nuclear precedent (https://www.scmp.com/tech/tech-trends/article/3319700/ai-experts-urge-us-china-collaboration-shanghai-conference); on open weights "that battle's been lost" (TechCrunch, source 7). No statement on verifying a slowdown found.
- **Geoffrey Hinton** p9 82 med: NBC, 17 Sep 2026 (source 15): "It is going to get out of control unless we do something. We need to slow down." (https://www.nbcnews.com/politics/congress/godfather-ai-warns-congress-maybe-year-left-regulate-ai-rcna598330); AFP, Apr 2026 (source 6): "maybe 1% of work on AI was going into making it safer".
- **Yoshua Bengio** p7 60 med: Senate testimony, July 2023 (source 0): human-level AI within two decades, possibly a few years (https://yoshuabengio.org/2023/07/25/my-testimony-in-front-of-the-us-senate/); Fortune/WSJ, Oct 2025 (source 13): risks within "five to 10 years" (reporter's paraphrase), https://fortune.com/2025/10/01/ai-godfather-yoshua-bengio-ai-extinction-risks-openai-google-xai-anthropic
- **Yoshua Bengio** p8 65 med: Diary of a CEO, Dec 2025 (source 5): verification "acceptable to both parties" (https://singjupost.com/transcript-ai-pioneer-yoshua-bengio-on-the-diary-of-a-ceo-podcast/); AFP, Sept 2026 (source 9): AI "must be governed through institutions, treaties, and democratic safeguards". No statement on enforcement limits found.
- **Yoshua Bengio** p9 85 med: blog, 11 Sep 2026 (source 8): "pacing the advances: not training or deploying AIs without a strong safety case"; "the whack-a-mole game is likely to fail" (https://yoshuabengio.org/en/blog/why-are-ai-agents-lying-cheating-and-coordinating).
- **Sam Altman** p7 90 high: AI Impact Summit, Feb 2026 (source 6), verified on the page: "we could be only a couple of years away from early versions of true super intelligence" (https://www.outlookindia.com/national/ai-impact-summit-2026-altman-calls-for-global-ai-regulator-says-superintelligence-could-arrive-within-years); 2023 post (source 18): expert level in most domains within ten years.
- **Sam Altman** p8 40 med: Governance of superintelligence, 22 May 2023 (source 18, read via press): stopping superintelligence "unintuitively risky and difficult", would need "a global surveillance regime" and "even that isn't guaranteed to work"; IAEA-like body above a compute threshold. https://openai.com/index/governance-of-superintelligence/
- **Sam Altman** p9 62 med: Business Today, 14 Sep 2026 (source 10): pacing worth the cost, progress "should be slower than it otherwise could be" (https://www.businesstoday.in/technology/story/no-amount-of-us-pressure-should-justify-recklessness-sam-altman-backs-slow-frontier-ai-pace-555358-2026-09-14); TechCrunch, 28 Jul 2026 (source 19): "We may have to pace the rate of AI development"; StrictlyVC, 2023 (source 0): deploy "very gradually".

### v7 wording revision

Items reworded after the predictions above: p7's plain now says "Before 2035" and counts AI that exists and can be used even if expensive; p8 is now a ten-year slowdown and asks only whether it could be enforced (checking that no country, company or secret group builds behind their backs), defection dropped; p9 is now "If all the main AI developers slowed down together, the AI they go on to build would be substantially safer", with 'safer' meaning less likely to cause the harms you worry about most and slowing meaning going more slowly, not stopping. Every figure was re-checked; p7 needed no change. Changed values below overwrite the lines above (unpublished items, no update record).

- **Eliezer Yudkowsky** p9 70 → 50 med: slowing now excludes stopping; he calls a short pause not enough and wants a halt (TIME 2023, source 0, https://time.com/6266923/ai-eliezer-yudkowsky-open-letter-not-enough/).
- **Sam Altman** p8 40 → 35 med: a ten-year slowdown is close to the halt his 2023 post said would need "a global surveillance regime" (source 18, https://openai.com/index/governance-of-superintelligence/).
- **Geoffrey Hinton** p8 stays 45 low; basis rewritten (the clause on arms makers not holding back was about will, which the item now grants).


## v8 graded scale (9 Oct 2026)

Propositions v8 moves both catastrophe items to the graded probability scale (type 'plog', tools/plog.js). The stored value is a slider position; the probability it stands for is 0.1 % or less at 0, 1 % at 25, 10 % at 50, 50 % at 75 and 99 % or more at 100, log-interpolated in between. d21 keeps d18's sentence (AI causes, or is used to cause, a catastrophe that kills millions within 20 years, at full speed with no new limits); d20 is the bare event behind d17 (within 20 years, at full speed with no new limits, a catastrophe humanity never recovers from). Each figure's probability comes from their own stated numbers where they exist, adjusted for the 20-year window and for the absence of any new limits, as the d17/d18 bases did. People who reject the premise outright sit at the floor unless they concede some risk. d21 is never below d20, since an extinction kills millions. Each prediction stores the position (`value`) and the probability (`pct`); d17 and d18 are kept as the record. Road = the danger-axis score from tools/check-figures.js, v7 → v8. Source indices are into each figure's list.

- **Eliezer Yudkowsky**: d21 90 % → 97 · d20 90 % → 97 (road 97 → 97). No number of his own in our sources (a ">95 %" p(doom) circulates in secondary lists, not checked). Converted from TIME, 2023: "the most likely result of building a superhumanly smart AI… is that literally everyone on Earth will die" (source 0), and the Guardian, 2024: our remaining timeline "looks more like five years than 50 years" (source 12).
- **Marc Andreessen**: d21 0.5 % → 17 · d20 ≤ 0.1 % → 0 (road 7 → 8). d20: "it doesn't want to kill you, because it's not alive" (source 0, https://a16z.com/ai-will-save-the-world/); a 0 % p(doom) is attributed to him in secondary lists (New Yorker, 2024, not read). d21: the same essay, re-read 9 Oct 2026, concedes "AI will make it easier for criminals, terrorists, and hostile governments to do bad things, no question", answered with existing law and defensive AI. No mass-casualty case, so just above the floor.
- **Guillaume Verdon**: d21 ≤ 0.1 % → 0 · d20 ≤ 0.1 % → 0 (road 24 → 22). New York Post, 21 Sep 2026 (source 7): "I don't think AI is going to kill us all"; Newsmax relay (source 8): doomers "can never flesh out all the details". He calls p(doom) "a very sloppy calculation" (source 1). No number and no concession on misuse found.
- **Yann LeCun**: d21 ≤ 0.1 % → 0 · d20 ≤ 0.1 % → 0 (road 8 → 6). "No, Not a chance in hell" (CNN via Yahoo, Sept 2026, source 11); "the existential risk is essentially zero" (X, April 2026, source 8, search index only). Secondary lists report his p(doom) as under 0.01 % (PauseAI via TechRadar, 2024, not checked). On bio misuse he says current models give little beyond public data and calls the danger overestimated (TIME, 2024, source 0, wording via secondary summaries).
- **Geoffrey Hinton**: d21 40 % → 72 · d20 30 % → 67 (road 85 → 79). 10–20 % chance AI wipes out humans (Fortune, Aug 2025, source 3); 10 % within a decade "not unreasonable" (Newsnight via StartupHub, Sept 2026, source 14); "It is going to get out of control unless we do something" (NBC, 17 Sep 2026, source 15). Raised above his range because those estimates assume some action. d21 adds the bad actors he names, who could "create nasty viruses, or do nasty cyberattacks" (CNN, source 12). A ">50 %" independent impression (METR Q&A, June 2024) appears in secondary lists, not checked.
- **Yoshua Bengio**: d21 35 % → 69 · d20 25 % → 64 (road 80 → 74). New source 14, ABC News (Background Briefing, 15 Jul 2023), https://www.abc.net.au/news/2023-07-15/whats-your-pdoom-ai-researchers-worry-catastrophe/102591340: "I got around, like, 20 per cent probability that it turns out catastrophic", built from 50 % on human-level AI within a decade and over 50 % that AI or humans turn it against humanity at scale. He then thought the chances of holding off such attacks good. That number counts misuse and assumes defences, so d21 rises further above it than d20. Bio and chemical uplift: International AI Safety Report 2026 (source 12).
- **Sam Altman**: d21 15 % → 56 · d20 8 % → 48 (road 41 → 43). No number of his own. Inferred from "we could lose control of the future to AI. This is unacceptable" (X, Sept 2026, source 9) and "Any chance of an AI-caused catastrophe is not acceptable" (UN, source 13). For d21, the bioweapons letter he co-signed (Fortune, June 2026, source 16).

Not verified: the secondary-list numbers named above (Yudkowsky >95 %, Andreessen 0 %, LeCun <0.01 %, Hinton's >50 % impression); the exact wording of LeCun's bioweapon remarks in TIME. Bengio's 20 % was read on the ABC page itself.

## Weekly update (2026-11-07)

Period searched: 1 Oct → 7 Nov 2026 (and mid-Sept onward for p7, p8, p9, d20, d21). Searches and fetches on 7 Nov 2026. Source indices are into each figure's list.

**Changed**
- **Sam Altman** s4 50 → 55 med. The Information (19 Oct 2026, paywalled; read via AI Weekly, source 21, https://aiweekly.co/alerts/altman-tells-openai-staff-of-three-ai-endgames-favors-iaea, and Forbes 22 Oct) reports that he told staff of three endgames (an IAEA-style inspector that audits frontier labs and monitors compute, a CERN-like merger of labs, or one firm disabling rivals' GPUs) and appeared to favour the inspector. Second-hand and internal, and still no public call for treaty limits on training, so a small move. Road 43, limit 54 (unchanged after rounding).

**Checked, unchanged**
- **Eliezer Yudkowsky**: SBS D Forum keynote, Seoul, 5 Nov 2026 (source 14, AI-translated SBS report): "we must cut off the sale of memory semiconductors to those attempting to develop AI that could lead to human extinction"; treaty "comparable to nuclear monitoring" and Korean compute tracking (paraphrase). In line with s4 98 and p8 75. An X post of 12 Oct (on a high-volume account, @allTheYud) is a joke, not a position.
- **Marc Andreessen**: Bloomberg feature (15 Oct) and newsletter (19 Oct) on his politics; repeated claims that AI job-loss fears are a fallacy and that ChatGPT is already a better doctor than most doctors (secondary coverage). Nothing that moves p2 or p7. A "red-tape monsters" remark on the Mythos suspension appears only on a page that returned 403; not verified, not used.
- **Guillaume Verdon**: no new statement found after the NY Post interview of 21 Sept (source 7). Extropic news (CHIPS letter of intent, THRML) is company news only.
- **Yann LeCun**: Fortune, 1 Oct 2026 (source 14): on the September rogue-agent incidents, "Those agents are doing exactly what they've been asked to do… the sandboxes were leaky and horribly designed"; not worried "at all" about extinction (paraphrase). Confirms d19 92 and d20 0. AMI Labs news (G42 MoU, 21 Oct) is business only. No new timeline.
- **Geoffrey Hinton**: Guardian, 3 Nov 2026 (not fetchable; read via Resultsense, source 19): "either later this year or next year we'll see Chornobyl"; "it might be that we would have been better off never developing it"; wants an independent body to get "very good statistical evidence" that benefits outweigh harms before launch. Guardian interview of 13 Oct (via The Next Web): 10–20 % chance AI wipes out humanity in the coming decades; "we only have a couple of years to adapt". Co-signed the AI and cybersecurity open letter (source 20). In line with s6 90, d20 30 %, p7 72. The expected "Chornobyl" bears loosely on d11 (a warning before the worst), but he still says "If it takes over, you don't get a second chance": d11 left at 30 low.
- **Yoshua Bengio**: Transformer op-ed, 8 Oct 2026 (source 15): "We need to slow down. No level of risk of catastrophe is acceptable"; "Safety efforts at the companies are not sufficiently slowing a dangerous race". Co-signed the cybersecurity letter (source 16). In line with s8 92, s13 2, p9 85. Role unchanged: LawZero lists him as co-president and scientific director, as it has since June 2025 (Sam Ramadori is the other co-president); our "founder and president" wording is not new information, so it was left alone, but the owner may want to say "co-president".
- **Sam Altman** (other items): Fortune, 5 Oct 2026 (source 20): "We have not solved alignment"; calls a 10 % chance of AI killing everyone by 2030 unacceptable; says OpenAI pauses when capabilities outpace safety. X post, 4 Nov 2026 (press relays): people "should not cede control of the future to superintelligence, and that requirement should ultimately constrain AI progress". In line with s8 65, d14 70, p9 62. A "lighter-touch regulatory approach" quote attributed to a Politico interview could not be found; s6 not moved.

Not verified: The Information's account of Altman's internal remarks (paywalled; relays only); the Guardian's exact wording for Hinton (relays only); the Andreessen "red-tape monsters" quote.

## Weekly update (2026-12-02)

Period searched: 7 Nov → 2 Dec 2026. Source numbers point into each figure's list. No role changed.

**Changed**
- **Marc Andreessen** p2 62 → 45 med. At the Fed's AI conference (16 Nov, Fortune, source 11) he said both utopians and doomers will be disappointed. Laws keep AI out of medicine and law, so "the technology will simply not get rolled out", and AI won't "destroy all the jobs". p7 stays at 80: he was talking about use, not ability.
- **Sam Altman** d14 70 → 62 med. OpenAI post with Greg Brockman (30 Nov, source 22): "Even if we succeed in building perfectly aligned AI, something vastly beyond our understanding may also be beyond our control".
- **Sam Altman** s8 65 → 70 med. Same post: "We would rather never build superintelligence than build it in a way that surrenders humanity's control over its own future". It also says the September pause had a real cost. He still calls it "imperative to continue building smarter AI" and names no delay in years, so the move is small.

**Checked, unchanged**
- **Sam Altman**, other items: s6 stays at 50. The post wants labs to show safeguards before each new ability level, but says nothing about a regulator.
- **Eliezer Yudkowsky**: via Zvi Mowshowitz, he is "not *against* pausing the next pretrain for six weeks" but doubts it helps. MIRI's "Do Not Accept" campaign (9–10 Nov) is the institute's, for a treaty. No new number or date.
- **Guillaume Verdon**: signed the MisAnthropic Statement (18 Nov), which says Anthropic is making a "reckless attempt to amass power". Fits p4 92. No comment of his own found.
- **Yann LeCun**: X post of 22 Nov (The Register, 24 Nov) says Amodei has always been "hyping the dangers" and calls it "medieval obscurantism". Fits s11 97. No new timeline.
- **Geoffrey Hinton**: nothing new after the Guardian interview of 3 Nov. Only follow-up coverage and a Channel 4 film (12 Nov, not seen).
- **Yoshua Bengio**: at the Barbados AI safety summit (23 Nov). Post of 24 Nov, via Digg: "International governance and open global dialogue are essential". Fits s4 85.

Not verified: Bengio's post, Yudkowsky's remark and LeCun's post were read second-hand. No value rests on them.

## Weekly update (2026-12-22)

Period searched: 2 Dec → 22 Dec 2026. Source numbers point into each figure's list. X blocks our reader.

**Changed**
- **Yoshua Bengio** d11 40 → 28 med. His post of 9 Dec (source 17), on humans losing control: "We could even cross that point without most people ever being aware of it". Also: "AIs have an incentive to fake good behaviour in testing situations but misbehave when they believe they won't be caught". Not lower: he treats the 2026 escapes as warnings that can be seen now.

**Role lines**
- "As of Dec 2026" after a check: Yudkowsky (MIRI team page), Andreessen (a16z page), Hinton (his University of Toronto page), Bengio (LawZero team page and his own site), Altman (a16z podcast page, 6 Dec, and press).
- **Bengio**: wording kept. LawZero's team page and his own site now list him as "President & Scientific Director". Sam Ramadori, co-president in the 2025 announcement, is no longer on the team page. "Founder and president" is right; "co-president" would be out of date.
- **Verdon** and **LeCun** keep "as of Sept 2026". Extropic last calls Verdon founder and CEO on 29 July 2026. The AMI Labs page lists LeCun as a founder and gives no title. No sign of a change for either.

**Checked, unchanged**
- **Sam Altman**: a16z podcast, 6 Dec (transcript on Singju Post): "my confidence interval on we push the button on full RSI and nothing goes wrong for people is not super high"; "we are going to need common limits about how fast and how far that is allowed to go". Fits s13 10 and s8 70. "Nothing goes wrong" is much broader than a catastrophe humanity never recovers from, so d20 stays at 48. The limits are to be agreed between labs, not by treaty, so s4 stays at 55. His line that government gets "to make" the decision is about encryption work, not model releases, so s6 stays at 50.
- **Yoshua Bengio**, other items: posts of 8 and 9 Dec. Loss of control "would potentially be irreversible"; detection is a game "humans will probably lose". Fits d12 75 and d14 25. No probability, date, pause or treaty named.
- **Eliezer Yudkowsky**: no new dated statement found.
- **Marc Andreessen**: no new statement of his own found. Press reports on the super PAC he funds (12 Dec) fit s6 5.
- **Guillaume Verdon**: no new dated statement found.
- **Yann LeCun**: nothing new after his X post of 22 Nov.
- **Geoffrey Hinton**: no new dated statement found. AIbase (14 Dec) says he repeated his 10 % extinction figure in late November. Fits d20 30 %.

Not verified: Hinton's late November remark (one aggregator); Altman's remarks at AWS re:Invent on 1 Dec (press page returned 403).
