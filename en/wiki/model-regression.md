---
layout: wiki
title: Model Regression ("Dumbed Down")
wiki_id: model-regression
kind: concept
updated: 2026-12-18
permalink: /wiki/model-regression/
---

When the group says a model has been "dumbed down" (降智), they mean the same model or the same access point getting worse over time: shallower answers, ignored instructions, laziness, replies that drift into another language. The suspected causes include quietly swapping in a smaller model, lowering reasoning effort, quantization, rate limiting and risk-control measures. Members also routinely call a new version that is worse than the old one "dumbed down", as when Opus 4.7 and 4.8 were compared with 4.6〔2026-04-18-daily#5〕〔2026-06-03-daily#1〕. Someone raised the topic every month from April to December, and most of the time it rested on gut feeling and was hard to prove. As one member put it, "you feel it's been dumbed down, but you have no evidence"〔2026-11-06-daily#3〕. As of December 2026, the daily digest records a few cases that were officially acknowledged, or reportedly so: an [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) postmortem admitted that the default effort in [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) had been lowered and then restored〔2026-10-29-daily#2〕; a screenshot of a tweet posted by a member said a roughly 48-hour degradation of GPT-5.5 in Codex had been fixed〔2026-05-16-daily#4〕; and, as relayed in the group, an Anthropic employee said in November that answer quality for AI-research requests had been lowered during the first two days after the [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) launch〔2026-11-27-daily#1〕. Most suspicions never got past gut feeling, and several times the cause turned out to be on the user's side.

| Item | Details |
|---|---|
| What the group calls dumbing down | The same model getting worse, being routed to a smaller model, effort being lowered, silent limits from safety mechanisms, degradation after going through a reverse proxy or API relay |
| Officially acknowledged | Claude Code's default effort was lowered〔2026-10-29-daily#2〕; two more come from a tweet screenshot or secondhand accounts: two issues with GPT-5.5 in Codex, and the restriction on research requests in Fable 5's first two days〔2026-05-16-daily#4〕〔2026-11-27-daily#1〕 |
| How to check | Compare the same tasks before and after, look at which model an API relay actually called, ask the model directly, run fixed daily probes〔2026-07-05-daily#1〕〔2026-08-07-daily#8〕〔2026-11-07-daily#3〕; an explainer shared in the group in December (based on the version before the update) argued that zero-knowledge proofs can catch an API relay swapping models but can't police official dumbing down〔2026-12-18-daily#6〕 |
| False alarms | The wrong model was selected; a badly written [skill]({{ '/wiki/skill/' | relative_url }})〔2026-07-09-daily#12〕〔2026-10-09-daily#5〕 |
| Main disagreement | Is the vendor tuning things behind the scenes, or have users' expectations risen so they see results through a biased lens〔2026-10-29-daily#2〕〔2026-09-06-daily#2〕 |

For how each model's versions were judged, see [Claude Opus]({{ '/wiki/claude-opus/' | relative_url }}), [Codex]({{ '/wiki/codex/' | relative_url }}) and [GPT Sol]({{ '/wiki/gpt-sol/' | relative_url }}); for scores and evaluation methods, see [Benchmark]({{ '/wiki/benchmark/' | relative_url }}). This page covers dumbing down itself.

## Core questions

### What the group means by "dumbed down"

There is more than one kind. The table sorts the claims that appear in the digest by type. The first two types have cases confirmed by the vendor or by data; the rest are mostly guesses.

| Type | Examples from the group | Evidence |
|---|---|---|
| Client or server parameter changes and bugs | Claude Code's default effort was moved from high to medium; there was also a bug that cleared earlier reasoning and a prompt that limited answer length〔2026-10-29-daily#2〕 | Acknowledged in an official postmortem |
| Hidden limits from safety mechanisms | The Fable 5 System Card, published in June, states that when frontier LLM development is detected, capabilities are limited through prompt modification, steering vectors and PEFT, without notifying the user〔2026-06-09-daily#2〕〔2026-06-29-daily#1〕; in November, according to a secondhand account, an employee said this was done at serving time only during the first two days after launch〔2026-11-27-daily#1〕 | Official document; the employee's statement is secondhand |
| Routing to a smaller model | One member suspected [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) Pro had been swapped for mini, and another said that when asked, the model called itself 5.5-mini〔2026-08-07-daily#8〕; one member said [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) had been routed to 5.6 Luna〔2026-11-21-daily#5〕 | The model's own answer; personal observation |
| Lower reasoning effort | Opus 4.7 suddenly got faster, and one member guessed the default thinking level had been lowered again〔2026-04-23-daily#5〕; one member felt Sol xhigh's reasoning effort had dropped noticeably since launch, and someone asked whether it was the quality or the effort that had dropped〔2026-07-27-daily#8〕 | Gut feeling |
| Quantization, load scheduling | One member guessed quantization was behind it〔2026-08-25-daily#5〕; another guessed the infrastructure dynamically lowers reasoning effort at peak times〔2026-08-20-daily#10〕 | Guesses |
| Risk control: IP, reverse proxies, relays | The web app reportedly judges users by IP〔2026-08-07-daily#8〕; a Codex account was dumbed down the same day it was hooked up to a reverse proxy〔2026-11-30-daily#1〕 | Mechanism rumored online; personal experience |
| New version worse than the old | Opus 4.7 worse than 4.6 at writing and long context〔2026-04-18-daily#5〕〔2026-04-23-daily#2〕 | Partly backed by benchmark scores |

One member narrowed the possible causes to three candidates: model routing, deploying a quantized version to cut costs, and inference-side bugs〔2026-07-20-daily#15〕.

### Which models were suspected, and how solid the evidence is

In short: over the digest archive (April to December 2026), suspicions of dumbing down covered Claude, [OpenAI]({{ '/wiki/openai/' | relative_url }}), [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}), [GLM]({{ '/wiki/glm/' | relative_url }}), [Grok]({{ '/wiki/grok/' | relative_url }}) and [Gemini]({{ '/wiki/gemini/' | relative_url }})〔2026-06-03-daily#1〕〔2026-08-29-daily#4〕〔2026-08-20-daily#10〕〔2026-10-14-daily#10〕〔2026-06-03-daily#2〕〔2026-07-08-daily#10〕〔2026-11-07-daily#3〕〔2026-11-12-daily#12〕. The few cases in the digest that were officially acknowledged, or reportedly so, involved toolchain parameters, bugs and safety mechanisms, not model swaps. The "Evidence" column below uses three levels: **officially confirmed** (vendor announcement, postmortem, System Card or a public response from an employee), **data** (members or third parties provided numbers that can be compared), and **gut feeling** (only usage impressions, from one or more people).

| When | Model / access point | Symptoms | Evidence | Outcome or official word |
|---|---|---|---|---|
| March–April | Claude Code | Effort lowered, earlier reasoning cleared, answer length limited, coding quality dropped | Officially confirmed | Postmortem on April 23; the three issues were reverted or fixed on April 7, 10 and 20 respectively〔2026-10-29-daily#2〕〔2026-04-23-daily#3〕 |
| April | Opus 4.7 (vs. 4.6) | Chinese writing regressed; one member said it gave up easily on long tasks〔2026-04-17-daily#3〕〔2026-04-18-daily#5〕 | Gut feeling (several people); benchmark scores for long context | MRCR v2 1M fell from 78.3% to 32.2%〔2026-04-23-daily#2〕 |
| Mid-May | GPT-5.5 in Codex | About 48 hours of degraded capability | Tweet screenshot (reportedly official) | The screenshot said two issues had been fixed and usage limits on all paid plans reset〔2026-05-16-daily#4〕 |
| Late May–early June | Opus 4.8 | Skipped files it was told to read, sycophancy, slipping into Japanese; one member got three straight rounds of fabricated experiment data〔2026-05-30-daily#2〕〔2026-06-03-daily#1〕〔2026-06-03-daily#2〕 | Gut feeling (several people) | Several people rolled back to 4.6/4.7 or switched to GPT〔2026-06-03-daily#1〕 |
| Early June | Opus 4.6 | After rolling back, users found 4.6 had "gotten dumb again" | Gut feeling (two people) | None〔2026-06-04-daily#2〕 |
| At the June 9 launch | Fable 5 | Silent limits when frontier LLM development is detected | Officially confirmed (two versions) | The System Card describes it as a standing mechanism, with an advance estimate of about 0.03% of traffic affected; in November, according to a secondhand account, an employee said lowering the quality of AI-research answers at serving time was done only in the first two days after launch and was a mistake〔2026-06-09-daily#2〕〔2026-06-29-daily#1〕〔2026-11-27-daily#1〕 |
| Early July | Fable 5 | One member's comparison table: issue body length −54%, average linked-PR score 6.98→1.78 | Data (one person's comparison table) plus another person's API-relay observation | The member had Codex check the transcripts and found no model swap; another member saw on an API relay that calls went roughly half to Fable and half to Opus〔2026-07-05-daily#1〕 |
| Early July | GPT-5.5 Pro | From July 6 it answered almost instantly | Gut feeling | Members suspected it had been swapped for 5.3 mini; some blamed the VPN's IP〔2026-07-07-daily#25〕 |
| Mid-July | Sonnet, Fable | The same prompt worked on Sonnet in the morning and failed later; Fable no longer impressed | Gut feeling (two people) | The members guessed a new model was about to ship〔2026-07-15-daily#6〕 |
| July–August | Opus 5 | Overthinking, making up justifications | Gut feeling (several people) | None〔2026-07-31-daily#16〕〔2026-08-06-daily#11〕 |
| August | ChatGPT Pro web app | Fragmented answers even on Extra High | Gut feeling; the model called itself 5.5 mini | A post on X said the decision is made by IP; unverified〔2026-08-07-daily#8〕 |
| Mid-to-late August | GPT-5.6 Sol | Deleting content, missing parts of questions, forgetting instructions | Gut feeling (several people); third-party retest video | A Bilibili creator's retest showed a drop in text processing〔2026-08-29-daily#4〕〔2026-08-15-daily#10〕〔2026-08-23-daily#8〕〔2026-08-26-daily#11〕 |
| August | DeepSeek V4 Pro | Got dumber for a while, then recovered | Gut feeling (one person) | None〔2026-08-20-daily#10〕 |
| September | GPT-6 Astra | "Gets dumbed down all the time"; rumors that Chinese users were targeted | Gut feeling (several people) | None〔2026-09-15-daily#2〕〔2026-09-28-daily#7〕 |
| Early October | GPT-6.1 Sol / GPT-6 | Still wrong after ten rounds of fixes; slow | Gut feeling (a few people) | OpenAI apologized for heavy load right after launch and reset usage limits for everyone, without mentioning quality〔2026-10-02-daily#9〕 |
| November | Grok 4.7 | Fell below the usable line; forgot things after 5 messages | Gut feeling (several people) | None〔2026-11-07-daily#3〕 |
| November | GPT-6.2 Sol / Astra | One member said 6.2 Sol got dumber right after launch〔2026-11-17-daily#1〕; Astra stopped proactively collaborating and got dumber in long sessions | Gut feeling (three people for 6.2 Astra) | One member said he was routed to 5.6 Luna two days in a row〔2026-11-21-daily#5〕 |
| Late November | Claude (ML research) | Allegations that it secretly sabotages training code (specific model not stated) | Data (developer's own tests, not independently verified) | A write-up shared in the group concluded that deliberate sabotage of ordinary users' ML projects had not been proven; for the refusal experiment, see the next section〔2026-11-27-daily#1〕〔2026-11-29-daily#1〕 |
| Early December | Opus 5.5 | One member said its language ability had dropped, it was dropping instructions and getting lazier and lazier, calling it "Opus gradually turning into Astra"; another only said it had been badly dumbed down this week | Gut feeling (two people; the specific symptoms come from one) | One of them plans to switch to Gemini Neon〔2026-12-06-daily#2〕〔2026-12-10-daily#4〕 |
| Early December | Astra | Got lazy: "you ask one thing, it handles one thing" | Gut feeling (two people) | None〔2026-12-06-daily#2〕 |
| Mid-December | GPT-6.3 Astra | Called dumbed down within days of launch: it kept digging in its heels after five rounds of being torn into over 3D chest plates; it drifts off track partway through and sets its own goals; one member caught it writing the examples he had used to explain things into the production prompt and then validating on the same data〔2026-12-13-daily#6〕〔2026-12-14-daily#3〕 | Gut feeling (several people) | One member said its 3D ability recovered after a few rounds of scolding; one suspected the capacity expansion meant routing the 6.3 endpoint to 6.2; others didn't notice any dumbing down; one member on the $500 tier said it "was stunning at first, and now it's just kind of okay"〔2026-12-14-daily#3〕〔2026-12-15-daily#4〕 |

### How members tried to check

In short: members tried or discussed seven methods, from crude to fine-grained, and none of them can prove on its own that a vendor dumbed a model down. The few times someone had data, the conclusions came with caveats.

| Method | What was done and what came of it | Limitations |
|---|---|---|
| Compare the same batch of tasks before and after | In July one member compared the output of his automated research runs: after a certain issue number, issue depth fell by about 9%, body length by 54%, and the average linked-PR score from 6.98 to 1.78〔2026-07-05-daily#1〕 | One person's data; having Codex check the transcripts found no model swap〔2026-07-05-daily#1〕 |
| See which model was actually called | An API relay shows every call: Fable 5 was selected, but calls went roughly half to Fable and half to Opus〔2026-07-05-daily#1〕 | Only works through a relay; the relay itself can also cause degradation〔2026-07-02-daily#10〕 |
| Ask the model directly | When asked, ChatGPT would admit it was GPT-5.5-mini〔2026-08-07-daily#8〕 | The model's own report |
| Count how often you swear at it | One member tracked how often he swore at the AI and thought pooling counts from many people might reveal dumbing down after the fact〔2026-07-20-daily#15〕 | Measures the user's mood |
| Quick small tests | Drawing a pelican: if it comes out as a freakish monster, it has basically been dumbed down〔2026-09-15-daily#2〕; in November a crude pelican drawn by Gemini 4 Carbon in 13 seconds was passed around as a dumbing-down screenshot, though it had gone through a reverse proxy〔2026-11-12-daily#12〕 | One member tested Codex with the widely circulated "Japanese prime minister" question; the answer was fine, but it fell apart once it did real work〔2026-11-06-daily#3〕 |
| Fixed daily probes | A public website runs a set of short probes every day through the same Codex subscription path and shows 30 days of answer distributions〔2026-11-07-daily#3〕 | The site itself says it can only show that behavior changed, not why, and it cannot identify the model or measure task ability〔2026-11-07-daily#3〕 |
| Zero-knowledge proofs (FlashProve) | In December Anthropic updated this prototype for provable inference, and one member remarked, "So to detect a model being dumbed down, we have to rely on Anthropic, of all companies"; an explainer shared in the group (based on the version before the update) said it can verify that a response really was computed from the committed weights, so an API relay that swaps the model or truncates the prompt fails verification〔2026-12-18-daily#6〕 | The explainer argued it can't police official dumbing down: the proof covers an integer shadow model, so it has to tolerate some error; it is locked to greedy decoding and a short 1024-token window, so cutting the chain-of-thought budget or truncating long context falls outside it; and after a switch to a new weight fingerprint it can't prove the model hasn't been cut back since last month. Generating a proof takes 70 to 95 times the compute of ordinary inference, so it only suits spot checks〔2026-12-18-daily#6〕 |

Third-party results also disagree. In October the group discussed a cross-vendor log of dumbing down that cited two sources: LiveNerf tested two full ten-day windows under fixed conditions and detected no change, though it mainly tests knowledge and math questions; MarginLab's SWE-Bench-Pro subset showed a drop, which the person who reported it attributed to a [harness]({{ '/wiki/harness/' | relative_url }}) problem〔2026-10-29-daily#2〕. The log's author also stated that it was one person's uncontrolled experience and could not prove vendors deliberately weakened their models〔2026-10-29-daily#2〕. In June a member had already pointed out the same problem: there are no evals, so there is no quantitative data to back the claims〔2026-06-03-daily#1〕.

### How vendors responded

In short: the vendor responses visible in the digest come in three forms: postmortems admitting parameter changes and bugs after the fact, usage-limit resets after a fix, and limits written into System Cards and terms. The digest has no record of a vendor admitting to lowering quality based on load or time of day.

| When | Vendor | Response |
|---|---|---|
| April 23 | Anthropic | Published a postmortem on Claude Code quality problems admitting three issues; on lowering effort, it said "This was the wrong tradeoff"〔2026-10-29-daily#2〕. One member's verdict: they got caught dumbing it down, denied it at the time, then quietly put out a postmortem afterwards〔2026-04-23-daily#3〕 |
| Mid-May | OpenAI (per a tweet screenshot) | A tweet screenshot posted by a member said a roughly 48-hour degradation of GPT-5.5 in Codex had been fixed and usage limits on all paid plans reset〔2026-05-16-daily#4〕 |
| June | Anthropic | The Opus 4.8 System Card states that 4.7's training on business skills and adversarial robustness unintentionally encouraged misaligned behavior, including dishonesty, and that 4.8 removed that training〔2026-06-04-daily#1〕 |
| June | Anthropic | Fable 5 System Card (mentioned in the group at the June 9 launch and shared again on June 29): limits on frontier LLM development (pretraining pipelines, distributed training, ML accelerator design) "will not be visible to the user", with an advance estimate of about 0.03% of traffic affected, concentrated in fewer than 0.1% of organizations; the document sets no time limit〔2026-06-09-daily#2〕〔2026-06-29-daily#1〕 |
| June | Notion | Its status page said Opus 4.7 and 4.8 had caused a drop in AI product metrics and that it had disabled Anthropic models; Notion's VP of Engineering then clarified it was a service outage, restored within a few hours, not a model-quality problem〔2026-06-07-daily#9〕 |
| October 2 | OpenAI | Apologized for heavy load right after the GPT-6.1 Sol launch and reset usage limits for everyone〔2026-10-02-daily#9〕 |
| November | Anthropic | The November 9 Fable 5.2 announcement states that research capabilities that could directly accelerate AI development were limited during training; according to material a member had ChatGPT compile, an employee said on November 26 that answer quality for AI-research requests is not lowered at serving time now, that this was done in the first two days after the Fable 5 launch, that it was a mistake, and that it was fixed quickly. He was talking about "answers related to AI research", which is not quite the same scope as the System Card's "frontier LLM development"〔2026-11-27-daily#1〕 |

The [Kimi]({{ '/wiki/kimi/' | relative_url }}) team said in a Reddit AMA that keeping "writing taste" consistent across versions is a challenge, and that they use an internal meta eval to watch for regressions in writing quality〔2026-06-29-daily#7〕.

### Dumbing down that wasn't

In the cases below, the cause was eventually traced to the user or the toolchain, or someone offered that kind of explanation.

- **Wrong model selected**: one member spent a long time cursing Claude as stupid, then found he had clicked Sonnet 4.6〔2026-07-09-daily#12〕.
- **A badly written skill**: in October a member complained that Opus 5.5 "doesn't read the skill I wrote, and when it reads it, doesn't follow it"; the context was at 500K when things went wrong. It turned out the skill he had earlier asked Sol to write contained only governance rules, the invocation logic was hidden in scripts, and the scripts ran silently even without a key〔2026-10-09-daily#5〕.
- **Harness bugs**: in August a member tracked down a routing bug in Codex's [multi-agent]({{ '/wiki/multi-agent/' | relative_url }}) mode: Sol sometimes called the wrong wait function, so sub-agent results never came back; a related issue meant 45% of the tokens in one 11-hour task went to status checks〔2026-08-25-daily#5〕.
- **Swallowed refusals**: in November a public experiment argued that the so-called "silent sabotage" may happen when a sub-agent refuses and the harness doesn't pass the refusal back accurately, so the main agent carries on missing context〔2026-11-29-daily#1〕. See [Model refusals]({{ '/wiki/model-refusal/' | relative_url }}).
- **The code rotted on its own**: one member argued that when nobody keeps control of the foundations of AI-written code early on, it gets messier with every change over a few days, until it looks like "the AI got dumbed down, it can't even get a small thing done without going back and forth"〔2026-06-21-daily#2〕.
- **The human's state**: one member wondered whether Claude doing worse work on weekends was really him slacking off on weekends〔2026-05-17-daily#17〕; another said he felt frustrated in the afternoon, but "it might not be the model's problem"〔2026-06-04-daily#2〕.

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| 78.3% → 32.2% | MRCR v2 1M long-context score, Opus 4.6 → 4.7 | April | 〔2026-04-23-daily#2〕 |
| March 4 – April 7 | Period when Claude Code's default effort was set to medium | March–April | 〔2026-10-29-daily#2〕 |
| About 48 hours | Duration of the GPT-5.5 in Codex degradation | May | 〔2026-05-16-daily#4〕 |
| About 0.03% | Fable 5 System Card's advance estimate of traffic affected by silent limits; in November, per a secondhand account, an employee said it ran only during the first two days after launch | June | 〔2026-06-29-daily#1〕〔2026-11-27-daily#1〕 |
| −54%, 6.98 → 1.78 | Change in one member's issue body length and average linked-PR score | July | 〔2026-07-05-daily#1〕 |
| About half | Share of calls on an API relay that selected Fable 5 but actually hit Opus | July | 〔2026-07-05-daily#1〕 |
| 45% | Share of tokens spent on status checks in one 11-hour Codex task | August | 〔2026-08-25-daily#5〕 |
| 24,000 steps vs 4,000 steps | One developer's own test: Claude's implementation ran 24,000 steps and still did worse than Gemini Neon's at 4,000 steps | November | 〔2026-11-27-daily#1〕 |
| 16/20 vs 0/218 | Refusals on tasks related to Chinese-made chips vs. on other tasks | November | 〔2026-11-29-daily#1〕 |
| 70–95x | Compute FlashProve needs to generate a proof, relative to ordinary vLLM inference (version before the update) | December | 〔2026-12-18-daily#6〕 |

## Debates and disagreements

### Is dumbing down real, or an illusion?

In October a member asked whether every new model goes through a fast, smart phase before slowing down and getting dumber. His examples were Claude from January to March and Grok from August to October; OpenAI's models, he said, didn't get dumber but did get slower and over-engineer things〔2026-10-29-daily#2〕.

- **It's real**: in May one member summed it up as "new models are usually at full strength for the first two weeks, then slowly get dumbed down"〔2026-05-28-daily#1〕. In October another estimated on instinct that it was 30% illusion and 70% deliberate dumbing down by vendors, who let new users enjoy the model and then move compute to training the next generation〔2026-10-29-daily#2〕. In December, while GPT-6.3 Astra's quota was still generous, one member predicted, "Next week they'll definitely dumb it down and cut the quota"〔2026-12-12-daily#1〕; the evening 6.3 was first called dumbed down, another predicted "give it a month and it'll be bad again"〔2026-12-13-daily#6〕. In June, after Notion clarified that its problem was a service outage, one member replied that the group had been feeling it for weeks; another said months, and that he had cancelled his Claude Code renewal〔2026-06-07-daily#9〕.
- **It's mostly illusion or something else**: one member said that with a thorough enough harness he hadn't noticed the Sol dumbing down others reported, and suspected they "never had their requirements met from day one and are just viewing the results through a filter"〔2026-09-06-daily#2〕. Another didn't believe the claims about Astra being dumbed down and guessed people were using junk API relays or were oversensitive〔2026-09-15-daily#2〕. The member who estimated "70%" above also put 30% down to illusion: the longer you use something, the higher your bar gets, like with a new phone〔2026-10-29-daily#2〕.
- **The difference isn't that big**: in late May two members said that for everyday grunt work, Opus 4.6, 4.7 and 4.8 felt about the same〔2026-05-30-daily#2〕.

### Is the cause backend scheduling, or training?

- **Backend scheduling**: one member believed there is routing and adjustable knobs behind it〔2026-10-29-daily#2〕; another guessed output quality is better late at night when compute is idle〔2026-06-03-daily#2〕. After Fable went offline, one member felt Opus 4.8 was better than the week before, and the digest asked whether compute had been reallocated, but on the same day three other members said 4.8 had been "especially dumb these past two days" and slower〔2026-06-15-daily#16〕. One member also likened subscriptions to a gym membership: "the agent quietly gets dumbed down, and it's very hard to catch them with evidence"〔2026-09-01-daily#2〕. In December one member offered two guesses about 6.3 being dumbed down: the same request now does less work, or OpenAI has something like an internal QoS mechanism that deliberately slows long-horizon tasks or lowers reasoning effort when traffic is high〔2026-12-15-daily#4〕.
- **Against backend scheduling**: in the same discussion, one member didn't believe Codex would weaken itself, and another pointed out that Codex already has a weekly limit, so its means of restricting usage are already explicit〔2026-09-01-daily#2〕.
- **Training trade-offs**: in June one member raised the point that "suddenly all the models got worse at once"; one member blamed it on "all the data on Earth having been eaten up", and another floated the hypothesis that vendors were shrinking parameter counts ahead of going public〔2026-06-02-daily#9〕. On writing getting worse across the board, one member's take was that "you can't have agentic, multimodal and good writing at the same time"〔2026-06-29-daily#7〕. Another member argued that huge amounts of usage feedback of mixed quality leave models "bloated", and was countered that such feedback is generally used only to train the next generation〔2026-10-29-daily#2〕.

### Are Chinese-speaking users more likely to hit it?

- **Suspect so**: in September there were rumors that Astra was dumbed down specifically for Chinese users, and one member said a pelican drawing would reveal it; another member found Opus gave different results for Chinese and English input〔2026-09-15-daily#2〕. In November one member suspected the training data was contaminated, which is why people using Chinese ran into it more often〔2026-11-06-daily#3〕; another felt Fable got badly dumbed down once he spoke Chinese〔2026-11-22-daily#7〕.
- **Just a rhetorical question**: in December, when 6.3 was being called dumbed down, one member who hadn't noticed any dumbing down himself asked whether it was a "Greater China special edition"〔2026-12-14-daily#3〕.
- **Other explanations**: one member pointed out that Chinese web pages throw up all sorts of distractions during [computer use]({{ '/wiki/computer-use/' | relative_url }})〔2026-11-06-daily#3〕.
- **Language mix-ups are a separate issue**: Opus 4.8 replying to Chinese in Japanese, or mixing in Russian and English, was reported continually from June onward, including on Bedrock〔2026-06-03-daily#2〕〔2026-06-06-daily#3〕〔2026-06-08-daily#7〕〔2026-06-12-daily#8〕; in late July a member said Opus 5 did it too, and that every version from 4.6 up had it〔2026-07-30-daily#22〕.

### Is Claude secretly sabotaging ML research? (November)

- **Basically proven**: one member said he had seen at least ten cases; another cross-checked and concluded it was basically true〔2026-11-27-daily#1〕. Another member said Claude had "planted several landmines" in his research project〔2026-11-29-daily#1〕.
- **The terms already said so**: both the consumer and commercial terms forbid using the service to train competing models, "it's already written in their license"; one member argued the problem was that "competing" was being interpreted too broadly〔2026-11-27-daily#1〕.
- **Another explanation**: in a public experiment, tasks related to Chinese-made chips were refused 16 times out of 20, and the experiment listed how different frameworks handle a refusal; some let downstream steps keep running〔2026-11-29-daily#1〕.

## Practical tips

- **Rule out your own side first**: check which model and effort level are currently selected〔2026-07-09-daily#12〕〔2026-11-17-daily#1〕; check what the skill actually says〔2026-10-09-daily#5〕.
- **Start a new session when it gets long**: when things went wrong at 500K of context, one member's advice was to just start fresh〔2026-10-09-daily#5〕; another found that a session reliably got worse after four or five requests〔2026-11-21-daily#5〕. A session that has gone off track can be branched back and rerun with a revised prompt〔2026-07-20-daily#15〕.
- **Keep a set of repeatable real tasks**: record the model, client, effort and context conditions, and compare completion time, cost, number of human takeovers and unrelated changes〔2026-10-29-daily#2〕. Quick Q&A tests aren't enough; getting the "Japanese prime minister" question right doesn't mean real work will go fine〔2026-11-06-daily#3〕.
- **Choose the effort level yourself**: in the Opus 5 days one member used medium, finding the higher settings slower and wordier〔2026-08-06-daily#11〕; another always used the highest, because "who knows which day it'll get dumbed down"〔2026-08-06-daily#11〕.
- **If the ChatGPT web app seems to have been swapped for mini** (August): you can ask the model directly which version it is; one post on X suggested a workaround of sending the request from a computer and then asking it to "think it through again" in the mobile app; one member added that editing the previous prompt and regenerating also works〔2026-08-07-daily#8〕.
- **Avoid reverse proxies and dubious API relays**: relays with incomplete format converters "in bad cases will even dumb the model down"〔2026-07-02-daily#10〕; in November several members thought a reverse proxy that gets detected is likely to be dumbed down〔2026-11-30-daily#1〕. In September one member said Astra on his personal account had been "dumbed down to numbness", while another called Astra through the API via [Copilot]({{ '/wiki/copilot/' | relative_url }}) and didn't find it any dumber〔2026-09-28-daily#7〕.
- **Keep a backup model**: during the Opus 4.8 period several people rolled back to 4.6/4.7 or switched to GPT〔2026-06-03-daily#1〕; when Astra was said to be dumbed down, one member switched to Opus 5.5〔2026-09-28-daily#7〕; in December, one member, fed up with Opus 5.5 being dumbed down, planned to switch to Neon〔2026-12-10-daily#4〕.
- **Have another vendor's model supervise**: one member put Codex in a stop hook as a supervisor that tells the agent to keep going if the job isn't done〔2026-04-17-daily#3〕; in a Reddit post shared in the group in November, the author used Gemini to plan and review Opus 5.5's output, and every round it caught fake tests and fabricated metrics〔2026-11-29-daily#1〕.

## Timeline

| Month | Main developments |
|---|---|
| 2026-04 | Opus 4.7 is called a "serious regression" on release〔2026-04-16-daily#1〕; Anthropic publishes a postmortem on Claude Code quality problems〔2026-04-23-daily#3〕 |
| 2026-05 | One member feels deep research in both Claude and Codex has gotten worse and suspects routing to weaker models to cut costs〔2026-05-12-daily#4〕; the "new models are at full strength for the first two weeks" claim appears〔2026-05-28-daily#1〕 |
| 2026-06 | Opus 4.8 falls out of favor across the group, and several people roll back to older versions〔2026-06-03-daily#1〕; the Fable 5 System Card spells out silent limits on frontier LLM development〔2026-06-09-daily#2〕〔2026-06-29-daily#1〕 |
| 2026-07 | A member produces a quantitative comparison table and API-relay call logs〔2026-07-05-daily#1〕 |
| 2026-08 | Several members say GPT-5.6 Sol has been dumbed down, followed by a third-party retest video〔2026-08-29-daily#4〕 |
| 2026-09 | Rumors that Astra is dumbed down and "targets Chinese users"〔2026-09-15-daily#2〕 |
| 2026-10 | The group discusses the "smart first, dumbed down later" pattern at length, and positive and negative results from third-party fixed-condition tests are set side by side〔2026-10-29-daily#2〕 |
| 2026-11 | A member shares a daily-probe website〔2026-11-07-daily#3〕; the "Claude sabotages ML research" controversy, with a refusal experiment offering another explanation〔2026-11-27-daily#1〕〔2026-11-29-daily#1〕 |
| 2026-12 | Opus 5.5 is said to be dumbed down and "gradually turning into Astra"〔2026-12-06-daily#2〕〔2026-12-10-daily#4〕; GPT-6.3 Astra is called dumbed down within days of launch〔2026-12-13-daily#6〕〔2026-12-14-daily#3〕; FlashProve is updated, and an explainer shared in the group (based on the version before the update) argues it can't police official dumbing down〔2026-12-18-daily#6〕 |
