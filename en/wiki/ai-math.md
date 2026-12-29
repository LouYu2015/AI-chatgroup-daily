---
layout: wiki
title: AI and Mathematics
wiki_id: ai-math
kind: concept
updated: 2026-12-16
permalink: /wiki/ai-math/
---

When the group talks about "AI and mathematics", it means frontier models working on open problems, proving or disproving conjectures, formal verification in Lean, and how mathematicians themselves use AI in their research. The daily digests first mentioned the topic in April, with a report on an amateur who used [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) to crack an old conjecture〔2026-04-26-daily#6〕. Discussion picked up in May after an [OpenAI]({{ '/wiki/openai/' | relative_url }}) internal model disproved the Erdős unit distance conjecture〔2026-05-22-daily#1〕. Since then some company has announced new results almost every month, several of them accompanied by disputes over verification, citation or credit〔2026-08-13-daily#8〕〔2026-09-08-daily#2〕〔2026-10-09-daily#1〕. The member with the most first-hand experience is @Steadfast Marten: in June he was already using AI in his research and experimenting with writing a math [harness]({{ '/wiki/harness/' | relative_url }})〔2026-06-06-daily#4〕, and from July on he used [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) and [GPT-5.6 Sol]({{ '/wiki/gpt-sol/' | relative_url }}) to attack his own open problems, and shared his workflow〔2026-07-02-daily#4〕〔2026-07-11-daily#4〕〔2026-07-18-daily#15〕. In November the focus was the proof of the Riemann hypothesis announced by [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) mathematician Levent Alpöge together with Claude. According to reports, it passed both the Lean checks and independent rechecking, but as of the end of November there was no human-readable paper, and the Clay Mathematics Institute still listed the problem as unsolved〔2026-11-20-daily#1〕〔2026-11-21-daily#1〕〔2026-11-29-daily#7〕. In early December Alpöge claimed a further batch of results obtained with heavy use of Claude, including the abc conjecture, and the group argued again over who deserves the credit〔2026-12-08-daily#1〕. As of mid-December 2026, several members were also using GPT-6.3 Astra's persistent mode to "pull" on an open problem in combinatorial optimization themselves. The original problem remains unsolved; what came out was a Lean-formalized counterexample and a batch of candidate proofs awaiting review〔2026-12-13-daily#1〕〔2026-12-16-daily#1〕.

| Item | Details |
|---|---|
| Where results come from | Mostly official announcements from OpenAI or Anthropic, or posts by their researchers; the models are mostly unreleased internal versions〔2026-08-01-daily#3〕〔2026-10-06-daily#1〕〔2026-11-30-daily#4〕 |
| How to tell if they're real | Nobody in the group can follow most of the proofs, so discussion centers on whether there is a Lean formalization and whether the Lean statement faithfully matches the original problem〔2026-10-06-daily#2〕〔2026-11-20-daily#2〕 |
| Results that were challenged | The Jacobian counterexample traced back to a paper from 60 years ago; at least two of [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }})'s ten results were said to have failed to cite prior work; 3 of the 722 manuscripts were withdrawn〔2026-07-20-daily#1〕〔2026-08-13-daily#8〕〔2026-10-10-daily#13〕 |
| Members' own experience | In July one researcher tried 10 open problems in ten days and succeeded on 3, and judged that most math harnesses at the time did worse than simply prompting a new model directly; in December several members did long runs with 6.3 Astra's persistent mode (@80-HD's ran for nearly 70 hours), and the original problem was not solved〔2026-07-18-daily#15〕〔2026-07-27-daily#2〕〔2026-12-16-daily#1〕 |
| Main disagreements | Does the credit go to the AI or to the person guiding it; does passing Lean mean the proof is done; is mathematics "finished" or about to make huge progress |

## Core questions

### 1. What has AI actually achieved

Bottom line: from May to December, results went from "a single conjecture disproved" to "batch releases of results on open problems" to "the Riemann hypothesis". But most of them come from company announcements or media reports, and almost nobody in the group can independently check the mathematics itself. The table is ordered by digest date, and the "Source" column separates official releases from secondhand reports.

| Date | Result | Model / team | Source | Verification or challenges |
|---|---|---|---|---|
| May | Disproved the Erdős unit distance conjecture | OpenAI internal general-purpose reasoning model | Reported in an article | After reviewing it, Gowers said that if a human had submitted it to the Annals as a paper, he would recommend acceptance without hesitation〔2026-05-22-daily#1〕 |
| July | Disproved the Jacobian conjecture | Fable | News passed on by a member | The next day it was pointed out that the counterexample came directly from an old paper by Vitushkin〔2026-07-19-daily#1〕〔2026-07-20-daily#1〕 |
| August | Ten open problems stuck for over a decade (sphere packing and others) | GPT-6 Astra | OpenAI official | Came with Lean certificates; Scientific American said at least two did not properly cite prior work〔2026-08-01-daily#3〕〔2026-08-13-daily#8〕 |
| August | Lower bound on the proportion of ζ zeros on the critical line raised from 41.6% to 67.2% | Research version of Claude | Anthropic official | Nobody in the group could assess it〔2026-08-10-daily#4〕 |
| August | Crouzeix conjecture | A medical doctor self-taught in mathematics + GPT-5.6 Sol | Paper and media reports | Reviewers confirmed it within hours; 8 days later another group gave a different five-page proof〔2026-08-12-daily#6〕〔2026-08-13-daily#12〕 |
| August | Sendov conjecture | Not stated | Zhihu (a Chinese Q&A site) discussion | No verification details seen〔2026-08-15-daily#3〕 |
| August | Perfect score of 42/42 at IMO 2026 | A branch version of Xiaohongshu's dots3-note | Release post | The post claims official certification〔2026-08-18-daily#1〕 |
| September | Finite-time blowup for Navier–Stokes | OpenAI internal model (said to be stronger than Astra) | OpenAI official | The announcement said the Lean formalization took another 17 hours (done by Astra); priority dispute〔2026-09-08-daily#1〕〔2026-09-08-daily#2〕〔2026-11-03-daily#4〕 |
| September | Nine-loop six-particle amplitude (physics) | Fable 5.1 | Anthropic official blog | Lance Dixon spent two weeks verifying it independently〔2026-09-28-daily#3〕 |
| October | 722 manuscripts / 372 result families | Unnamed OpenAI internal model | OpenAI repository | About 42% formalized, 3 withdrawn〔2026-10-06-daily#1〕〔2026-10-11-daily#6〕 |
| October | Kakeya, refuting ETH, and more | OpenAI | A screenshot of an announcement summary | The group didn't discuss whether it held up〔2026-10-26-daily#8〕 |
| November | Riemann hypothesis and GRH | Levent Alpöge + Claude | His own statement | Reportedly passed checks by multiple kernels; no human-readable paper〔2026-11-20-daily#1〕〔2026-11-21-daily#1〕〔2026-11-29-daily#7〕 |
| November | Matrix multiplication exponent = 9/4; strongly polynomial linear programming | Credited to OpenAI | Paper screenshots | Abstracts only; nobody in the group checked them〔2026-11-24-daily#1〕 |
| November | VP≠VNP (two papers) | One each from Claude and OpenAI | Paper screenshots | The abstract of the Claude paper says it has been formalized in Lean; not verified〔2026-11-24-daily#1〕 |
| November | Quantum quasi-polynomial-time solution to search Module-LWE | Anthropic internal research version of Claude | Anthropic repository | The repository states it is not practical against real-world parameters such as ML-KEM's〔2026-11-30-daily#4〕 |
| December | Settled the invariant subspace problem with a counterexample (5-page paper) | Not stated; said to be written by AI | A tweet retelling a Terence Tao live video | According to the retelling, Tao reviewed it page by page and at the end had [Kimi]({{ '/wiki/kimi/' | relative_url }}) break down the algebraic details, and was satisfied with the result; nobody in the group checked the original video〔2026-12-07-daily#6〕 |
| December | Claimed the abc conjecture (uniform version over number fields) and a batch of other results | Alpöge + an anonymous colleague + Claude | His own tweet | No verification seen in the group; the debate centered on credit〔2026-12-08-daily#1〕 |
| December | A 10-vertex graph counterexample disproving Conjecture 1.6 of Mori et al., published in April 2026 | GPT-6.3 Astra persistent mode (run by members themselves) | Members' own tests | Formalized in Lean; the model said it found no record of anyone using this graph to disprove the conjecture〔2026-12-13-daily#1〕 |

A few caveats:

- **The unit distance conjecture** was described in an article that quoted assessments from Shankar, Sawin, Gowers and others〔2026-05-22-daily#1〕.
- **There are two figures for October's formalization rate**: the first reports said 235 of the 372 families came with Lean, about 63%; a later interview by The Verge said 300 core results were formalized, about 42%, and the repository's notes say about 42% of top-level results〔2026-10-06-daily#1〕〔2026-10-10-daily#13〕〔2026-10-11-daily#6〕. OpenAI admitted that the unformalized parts "may have problems"〔2026-10-06-daily#1〕.
- **The headline results in the October batch** included a quasi-Riemann hypothesis with θ = 7/8, a claimed proof of the Unique Games Conjecture, and isomorphism of free group factors; nobody in the group checked them one by one〔2026-10-06-daily#1〕.
- **Verification of the Riemann hypothesis proof**: as of November 21, only one outlet, Xinzhiyuan (a Chinese AI news account), had reported the joint statement; the next day a member posted the full text of the statement〔2026-11-21-daily#1〕〔2026-11-22-daily#1〕.

### 2. Does "passing Lean" mean the proof is done

Bottom line: when the group debates whether a result is real, it mainly looks at whether there is a Lean formalization, but two gaps have come up repeatedly: whether the Lean statement is faithful to the original theorem, and the fact that "verified" doesn't mean "someone understands it".

- **The deciding factor is whether the statement is faithful**: in October one member had [Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}) analyze the OpenAI manuscripts. It concluded that the proofs themselves were actually secondary, and recommended asking an expert to read just the three Comparator statements and then run `lake env comparator`〔2026-10-06-daily#2〕. The Verge's interview also noted that even with Lean attached, you still have to confirm the formalization proves the proposition the paper claims〔2026-10-10-daily#13〕.
- **Lean has had bugs too**: when the Riemann hypothesis proof was first announced, a member asked "what if Lean has a bug", and another confirmed it has had bugs before, adding that the proof's reliability is "currently about on par with how much the math community already believes the Riemann hypothesis is true"〔2026-11-20-daily#2〕.
- **The checks that followed**: according to reports, the Lean FRO and the Mathlib Initiative certified the proof in a joint statement, and the checks followed Kevin Buzzard's four criteria and were replayed on several independent kernels. A November 29 report said the compact version is only 76,000 lines, and MIT ran it offline on six kernels, all of which passed; the University of Waterloo also independently rebuilt all the modules〔2026-11-21-daily#1〕〔2026-11-29-daily#7〕.
- **Claude is in almost every link of the verification chain**: the checks were run with [Claude Code]({{ '/wiki/claude-code/' | relative_url }}), and the con-leche kernel was also written by Claude〔2026-11-21-daily#1〕. Anthropic's lattice cryptography repository states that so far only AI readers have checked "whether the statements are faithful to the paper"〔2026-11-30-daily#4〕.
- **Verified is not understood**: Terence Tao said the proof "seems to bring to bear the full force of the Langlands program and modern developments in arithmetic geometry", and digesting it will take time〔2026-11-21-daily#1〕; Maynard and Shing-Tung Yau also pointed out that "confirming it is true" and "understanding why it is true" are two different things〔2026-11-29-daily#7〕.
- **An AI paper reviewed by a human with AI's help**: a tweet shared in the group in early December said Terence Tao recorded an hour-long video reviewing the invariant subspace paper above. He first insisted on reading it the hard way without AI, and complained that the AI had deleted every trace of trial and error, like pulling a rabbit out of a hat; the proof turned out to be surprisingly elementary; near the end he had Kimi break down the algebraic details〔2026-12-07-daily#6〕.
- **Blind reconstruction when there's no Lean**: when members were pulling on an open problem in December, the key lemma was checked by first rebuilding the proof into a 42-page write-up, then having a brand-new [Codex]({{ '/wiki/codex/' | relative_url }}) agent that had not seen the original proof write its own argument for Lemma 9 independently; comparing the two turned up no substantive gaps. Lean verified only some of the lemmas, and every proof is still marked "pending independent review"〔2026-12-16-daily#1〕.
- **Human proofs get reviewed by AI too**: a purely human-written GRH draft made public the same day had problems spotted by several mathematicians using AI about 8 hours later; the update didn't say whether they were fatal〔2026-11-20-daily#3〕.

### 3. Who gets the credit

Bottom line: at least five results have drawn disputes over credit, in three forms: AI reusing old work without citing it, companies colliding with human researchers, and the question of whether the human guide or the AI did the main work.

| Event | Point of dispute | Views in the group |
|---|---|---|
| Jacobian counterexample | A Bilibili (a Chinese video site) comment said the author of the old paper deserved at least 90% of the credit | One member forwarded the screenshot to another member, saying "now it looks normal"〔2026-07-20-daily#1〕 |
| Astra's ten results | The key argument for sphere packing had already appeared in a 2016 preprint | OpenAI added the citation but issued no item-by-item corrections〔2026-08-13-daily#8〕 |
| Navier–Stokes | Buckmaster said OpenAI asked for a collaborator who works at Anthropic to be removed from the author list | One member basically believes Buckmaster; another thinks there's no hard evidence of stolen data〔2026-09-08-daily#2〕 |
| Riemann hypothesis | A Zhihu user claiming to be Alpöge's classmate said it was "by no means done by AI on its own" | Some said the AI proved it; others said he chose the right game and wrote a good verifier〔2026-11-21-daily#2〕〔2026-11-22-daily#3〕 |
| abc conjecture | Acer tweeted that most mathematicians with unlimited use of a powerful internal model could do much the same | Split into two camps; see "Big results: the model or the person" below〔2026-12-08-daily#1〕 |

Another recurring claim is that the companies' internal models are stronger than the public ones. In July a Zhihu user said that "as far as he knows" all three companies have larger internal base models, available to fewer than a hundred scholars. One member worried this means ordinary people using public models can no longer produce results like these; another wasn't so sure〔2026-07-20-daily#2〕. In December @Steadfast Marten said they couldn't get Levent-level results out of the public models, because the internal models are far stronger; another member guessed that Anthropic's internal model isn't necessarily stronger than OpenAI's〔2026-12-08-daily#1〕.

### 4. What happens to mathematicians

Bottom line: the group keeps citing Terence Tao's and Gowers's view that mathematics is moving from "a scarcity of proofs" to "a glut of proofs", with refereeing and digesting results becoming the bottleneck. But some members have explicitly pushed back on the claim that "mathematics is finished".

- **A glut of proofs**: according to @Steadfast Marten, Tao said at the ICM that the race in future will be over who digests the answers first, not who solves the problem first〔2026-07-27-daily#4〕; in a November talk at Harvard, his advice to students was to sort out which abilities to keep for themselves and which to hand off to tools〔2026-11-30-daily#5〕.
- **A refereeing crunch**: a joint statement by mathematicians said "releasing 700-plus files at once is not a display of scholarship but a display of power"〔2026-10-09-daily#1〕; 771 scholars came out against "slop mathematics", and OpenAI withdrew its sponsorship of Caltech's Mathathon〔2026-09-12-daily#6〕.
- **Career impact**: one member passed on that a PhD advisor isn't planning to take on any more students, "in large part" because he thinks they may not find jobs afterwards〔2026-06-23-daily#6〕; another member said young researchers who don't yet have faculty positions can't write papers fast enough to keep up with the pace of new results〔2026-07-27-daily#3〕. The Verge's interview said probability, combinatorics and theoretical computer science are the most visibly affected〔2026-10-10-daily#13〕.
- **Turning into gacha**: in December @80-HD said mathematics is turning into a gacha-style game of pulls, like some bench sciences. In his view the biggest effect is on something that used to be possible: spending a long time on one problem and still graduating or getting promoted without a big result〔2026-12-08-daily#1〕. A few days later he passed on what a friend who used to work on the Navier–Stokes equations said: "glad I already graduated." Asked what the point of doing research is anymore, he answered: "Maybe there isn't one. It's just gacha pulls"〔2026-12-12-daily#4〕.
- **AI fills the gaps**: one member drew an analogy with software reverse engineering. He thinks AI covers finding tricks, verifying tricks and doing the grunt work, so mathematicians can focus more on theory building; but the closer you get to open problems like P=NP, the harder it gets〔2026-12-08-daily#1〕.
- **The economic view**: one member thinks value is shifting from "solving problems" to "posing and formulating problems", comparing it to online stores hitting brick-and-mortar shops: "at bottom it's an economic problem"〔2026-10-11-daily#6〕.

### 5. Members try a pull themselves: "deterministic exact matching"

Bottom line: in mid-December several members used GPT-6.3 Astra's persistent mode to attack an open problem that one member cared about, each running a separate session. One of them, @80-HD's, ran for nearly 70 hours before it was stopped, and the original problem on general graphs is still open. The runs produced a Lean-formalized counterexample and several sub-results awaiting review, and the model drifted off-topic several times along the way〔2026-12-13-daily#1〕〔2026-12-16-daily#1〕.

The problem: given an undirected graph, a set of red edges and an integer k, can you decide in deterministic polynomial time whether there is a perfect matching with exactly k red edges? (A randomized algorithm already exists.) 6.3 found on its own that a paper from this year claiming to solve the bipartite case had been retracted on December 7 because the proof was wrong; the member who posed the problem hadn't known〔2026-12-12-daily#4〕.

| Result | Status |
|---|---|
| A 10-vertex graph counterexample disproves Conjecture 1.6 of Mori et al.; @80-HD's session went further and claimed a negative answer to Problem 1.4 of Asratian and Casselgren | The counterexample is formalized in Lean; the model said it "can't yet confirm this is a world first"〔2026-12-13-daily#1〕 |
| Took apart the retracted paper and built a strict counterexample | Constructed by the model〔2026-12-13-daily#1〕 |
| On general graphs, turned the original problem into equivalent problems about "two odd cycles" and "strings in which every letter appears twice" | Passed only the model's own review; the problem's poser felt it "hadn't gotten any simpler"〔2026-12-14-daily#6〕 |
| "Fixed-prime edge-locking theorem": with the modulus fixed to a prime, there is a deterministic polynomial-time algorithm on general graphs | Candidate proof awaiting review; solving the original problem would also need the algorithm to stay polynomial when the prime grows with the graph size〔2026-12-16-daily#1〕 |
| Bipartite graphs, any fixed finite abelian group | Draft; the accompanying Python implementation checked 10,883 small inputs by enumeration, plus 168 larger examples〔2026-12-16-daily#1〕 |
| Dense graphs | The repository says there is a deterministic polynomial-time algorithm〔2026-12-16-daily#1〕 |

Views on the fixed-prime result differ: @Open-minded Grizzly's agent judged it "very likely true", and he himself considers it the biggest breakthrough so far; @80-HD is more cautious and thinks it may still be an incremental result〔2026-12-16-daily#1〕. The poser's rule is "if it can't be done in a day, wait for the next generation of models"〔2026-12-14-daily#6〕, and when the runs stopped the poser remarked: "The gap between a Fields Medal and me is now smaller than the gap between a Fields Medal and the AI of 3 months ago"〔2026-12-16-daily#1〕.

## Key numbers

| Number | Meaning | Time | Source |
|---|---|---|---|
| 46 minutes | Time GPT-5.6 Sol ultra took to solve an open problem from a member's paper (he said it "seems" solved; Fable's recheck judged it correct) | July | 〔2026-07-11-daily#4〕 |
| 3 out of 10 | Open problems solved by one member's agent workflow in ten days of attempts | July | 〔2026-07-18-daily#15〕 |
| About $2,000 | Total inference cost of Astra's ten results (converted at Sol API prices) | August | 〔2026-08-01-daily#3〕 |
| 10,000 agents / 88 hours | Scale and duration of OpenAI's Navier–Stokes run | September | 〔2026-09-08-daily#1〕 |
| 300 billion tokens | Output across all problems OpenAI attempted; a member estimated about $15 million at API prices | September | 〔2026-09-09-daily#5〕 |
| About 3 hours | Average ChatGPT Pro thinking compute per result in the OpenAI manuscripts | October | 〔2026-10-11-daily#6〕 |
| About 4,000 | Number of research problems OpenAI fed to the model | October | 〔2026-10-11-daily#6〕 |
| 250,000 pages | Length of the Claude-generated draft of the Riemann hypothesis proof | November | 〔2026-11-20-daily#1〕 |
| 17.4 million → 76,000 lines | Original and compact versions of the Lean proof of the Riemann hypothesis | November | 〔2026-11-29-daily#7〕 |
| 67,000 | Open problems collected on mathdb.com, which a member recommended for "pulling gacha" (rolling for a problem to attack) | August | 〔2026-08-13-daily#12〕 |
| 62,720 / 53,839 | Total problems on lefttosolve.com / of which unsolved | December | 〔2026-12-07-daily#7〕 |
| 13 hours / under 20% | Quota used by @80-HD's 6.3 Astra session at the 13-hour mark (it had run nearly 70 hours when stopped) | December | 〔2026-12-13-daily#1〕〔2026-12-16-daily#1〕 |
| 3.348 billion tokens / about $2,727 | Usage of one "gacha" run's main session plus blind review / converted at API prices (not actually charged that much) | December | 〔2026-12-16-daily#1〕 |

## Debates and disagreements

### Are math harnesses useful

- **Those who think harnesses help**: a June digest, discussing the second batch of 1stproof results, said the early results seemed to confirm that harnesses calling public models beat bare models〔2026-06-15-daily#11〕; @Steadfast Marten's orchestration protocol in July solved several problems using sub-agents and multiple layers of auditing〔2026-07-18-daily#15〕; in August he was still developing his own harness, aiming to match the same results with 1/10 of the tokens〔2026-08-15-daily#9〕.
- **Those who think they're worse than just using a new model**: the same person said in late July, "I think most ai4math harnesses on the market are worse than just giving gpt-5.6-sol ultra a prompt", and expected his own AI4Math attempts would most likely be obsolete before the next generation of models even arrived〔2026-07-27-daily#2〕; in August he said most current task-specific agents are guesswork, and publicly asked for controlled experiments showing an agent beating zero-shot〔2026-08-17-daily#9〕.

### Big results: the model or the person

After Alpöge claimed the abc conjecture with Claude's help in December, nobody in the group questioned his ability; the disagreement was over how to split the credit〔2026-12-08-daily#1〕.

- **Those who think the model and compute are what matter**: @Steadfast Marten described an experiment in a math group he belongs to. One person claimed his results came from the way he guided the AI; others had people who knew nothing about the area simply hand the problem description to `/goal` without even reading the output, and every result came out, some of them better. His judgment is that with enough money to burn, Levent not giving a direction might have cost only about a week. @80-HD summed it up: pulling big results takes two things, unlimited tokens and a top-tier internal model〔2026-12-08-daily#1〕.
- **Those who think human + AI still beats AI alone**: @80-HD also said you need real ability to get these results out: "if you can pull it out, chances are I can't". Another member thinks Levent stands out among the people pushing hard with AI, and that the experiment may simply have used problems that were too easy. Yet another added that picking the wrong direction just burns tokens for nothing; whether you can burn your way to a result depends on whether anyone has explored the path before, and may still take a flash of insight〔2026-12-08-daily#1〕.

### Should logical reasoning use natural language or formal language

- **The formal side**: one member suggested handing logical reasoning to formal languages〔2026-08-04-daily#10〕; in October, when asked "what tool should logical reasoning use", two members both answered Lean, one because it's fast, the other because it doesn't have to explain why it's correct〔2026-10-06-daily#3〕.
- **The natural-language side**: in August @Steadfast Marten argued that models' natural-language reasoning was by then far ahead of formal reasoning, and that formal reasoning can be done by programs〔2026-08-04-daily#10〕.
- **Where formalization falls short**: in July he relayed that "a large group" in the math community believes AI + formalization is the future; he himself sees formalization as the weak spot, mainly because many definitions aren't in mathlib yet, a gap that human effort alone could fill〔2026-07-19-daily#3〕.

### Is mathematics "finished"

- **Those who say it's finished**: Gowers said he had twice seen GPT 5.6 Pro one-shot problems he had thought about for a long time; quoting this, @Steadfast Marten declared that "mathematics is finished"〔2026-07-27-daily#1〕.
- **Those who disagree**: one member thinks mathematics is about to make huge progress and research methods will change dramatically: "you can't equate the people who do math with mathematics itself"〔2026-07-27-daily#1〕.
- **Can AI do abduction**: DeepMind's position paper "LLMs can't jump" argues that models can't do abductive reasoning; the group wasn't convinced, and @Steadfast Marten's verdict was "just moving the goal post"〔2026-08-01-daily#4〕.

## Practical approaches

Most of the July–August practices below are the experience of one person, @Steadfast Marten, and "he" refers to him throughout〔2026-07-18-daily#15〕; the December items come from other members.

- **Split models: one searches for proofs, one verifies**: in July he used Sol ultra to search for proofs and Fable 5 for final verification〔2026-07-18-daily#15〕; at STOC in June someone also showed a pipeline where GPT-5.5 Pro generates and Claude Opus 4.8 verifies〔2026-06-26-daily#5〕.
- **Keep state in files**: the problem and success criteria are fixed in STATEMENT.md, routes are recorded in REGISTRY.md, obstacles on failed routes in FAILED.md, and verified lemmas in PROVED.md〔2026-07-18-daily#15〕.
- **Audit across model families**: an explainer article summarized that candidate proofs should go through adversarial audits and blind reconstruction by a fresh agent, and that earning "independently audited" requires crossing model families, since instances from the same family tend to make the same mistakes〔2026-07-21-daily#15〕.
- **Long reasoning runs need to be resumable**: in July he had Fable 5 tackle an open problem in a single API call; after reasoning for 2 hours 9 minutes it hit the 128K output limit and was cut off. Two members suggested, respectively, having it output intermediate results, and having it output Lean proofs as checkpoints〔2026-07-02-daily#4〕.
- **Try banning code**: in August he found that models did better when not allowed to write code and barely allowed to edit files; pure reasoning was enough to find counterexamples〔2026-08-04-daily#10〕.
- **Budget your tokens**: in July his protocol burned through six weeks of token quota in just a few days〔2026-07-18-daily#15〕; in August he observed quite a few people running Danus projects until their tokens ran out without producing anything〔2026-08-15-daily#9〕.
- **Spare tokens? Go grind problems**: in December a member recommended spending leftover tokens on lefttosolve.com before your quota resets. Agents work on public hard problems, a Lean proof checker grades them online, and the first solver's GitHub name is recorded permanently along with the agent and model used; some problems carry cash prizes, including the 5 Clay Millennium Prize problems〔2026-12-07-daily#7〕.
- **Guard long runs against drifting off-topic** (December, 6.3 Astra persistent mode): one member grills it like a boss who understands nothing about the work: "Are you doing [fake work]({{ '/wiki/fake-work/' | relative_url }})? Have you looked at the big picture? Are you going down a rabbit hole?" Another said those questions "usually hit the mark every time", and someone suggested collecting twenty or thirty such prompts and injecting them at random on a timer〔2026-12-13-daily#1〕. You can also open a separate session to review the whole route, or have a side session draft a reminder that always keeps the original problem as the primary goal and send it to the main session〔2026-12-14-daily#6〕.
- **Don't fully trust the model's self-assessment**: 6.3 has a routine of "ask once and it's a major breakthrough; ask again and it's basically no chance tonight, but you keep going"〔2026-12-14-daily#6〕. On December 14, asked whether an intermediate reduction could go to STOC or FOCS, it said no but ESA or ICALP would work; two days later it said proving the original problem would be a breakthrough toward P=RP, that it needed at least three to five more months of running, and suggested FOCS. At one point it also wanted to enumerate 2⁶⁶ combinations〔2026-12-16-daily#1〕.
- **Mix vendors in a swarm**: two members mentioned that when OpenAI used unlimited tokens internally to prove the Navier–Stokes equations, it ran hundreds or thousands of agents at once that shared results, and the problem is cost; another member thinks you need to plug in agents from different vendors, since many copies of the same one don't add much〔2026-12-14-daily#6〕.
- **Test new models on your backlog of old problems**: @Steadfast Marten said they have a set of problems that have been knocked down one by one since the 5.2 era, and in the 5.4 era they solved a "somewhat important problem" for the first time〔2026-07-11-daily#4〕. Another member noted that whenever a new model comes out it feels like "getting hit by an atomic bomb", but pulling out your old problems and actually testing brings you back to your senses; that time, though, @Steadfast Marten's problem really was solved〔2026-07-11-daily#4〕.

## Timeline

| Month | Main developments |
|---|---|
| 2026-05 | OpenAI's internal model disproved the unit distance conjecture, and the group began discussing how incentives in mathematics will be restructured〔2026-05-22-daily#1〕〔2026-05-23-daily#6〕 |
| 2026-06 | Second batch of 1stproof results; a PhD advisor stopped taking students because of AI〔2026-06-15-daily#11〕〔2026-06-23-daily#6〕 |
| 2026-07 | A member said an open problem from his paper "seems" to have been solved in 46 minutes; the Jacobian counterexample and the reversal when its origin was traced; Gowers declined to sign the Leiden Declaration〔2026-07-11-daily#4〕〔2026-07-20-daily#1〕〔2026-07-27-daily#1〕 |
| 2026-08 | Astra's ten results and the citation challenges; the Crouzeix and Sendov conjectures〔2026-08-13-daily#8〕〔2026-08-12-daily#6〕〔2026-08-15-daily#3〕 |
| 2026-09 | OpenAI announced it had solved Navier–Stokes, sparking a priority dispute; OpenAI withdrew from Caltech's Mathathon〔2026-09-08-daily#1〕〔2026-09-12-daily#6〕 |
| 2026-10 | openai/math released 722 manuscripts, and mathematicians issued a joint statement against it; Shing-Tung Yau led the founding of an alliance〔2026-10-06-daily#1〕〔2026-10-09-daily#1〕〔2026-10-11-daily#6〕 |
| 2026-11 | Alpöge and Claude announced a proof of the Riemann hypothesis, which reportedly passed Lean checks; Anthropic released a lattice cryptography result〔2026-11-20-daily#1〕〔2026-11-21-daily#1〕〔2026-11-29-daily#7〕〔2026-11-30-daily#4〕 |
| 2026-12 | Alpöge claimed the abc conjecture with Claude's help, reigniting the credit dispute (internal models vs. personal skill); a Terence Tao live video reviewing the AI-written invariant subspace paper, according to a retelling; several members used 6.3 Astra to pull on an open problem, and the original problem was not solved〔2026-12-08-daily#1〕〔2026-12-07-daily#6〕〔2026-12-16-daily#1〕 |
