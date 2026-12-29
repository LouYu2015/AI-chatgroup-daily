---
layout: wiki
title: DeepSeek
wiki_id: deepseek
kind: model
updated: 2026-12-21
permalink: /wiki/deepseek/
---

DeepSeek is an open-weight model series. This page covers the V4 series released on April 23, 2026, and what came after it: V4 Flash 0731, V4 Pro 0813, V4.1 Flash, V4.1 Flash 1017 and V4.1 Flash 1214. The group started testing V4 the day it came out, and over the following six months several heavy users kept using it while cursing it〔2026-04-23-daily#1〕〔2026-06-05-daily#6〕. As of December 2026 the latest version is 1214, released on December 14: DeepSeek's own benchmark scores and its Artificial Analysis index are both clearly higher than 1017's, and two members praised how well it works with [computer use]({{ '/wiki/computer-use/' | relative_url }}), but two others think it is still "far behind" Fable 5〔2026-12-14-daily#7〕〔2026-12-15-daily#12〕〔2026-12-21-daily#4〕. For the earlier V4.1 Flash and 1017, every speed figure posted in the group is fast, and the low unit price is backed by real bills, though some members think other vendors' Flash models are cheaper. Instruction following, hallucinations and overstepping its permissions were still drawing repeated complaints in October; one heavy user stopped using it because of that, while another said people always end up coming back to it〔2026-10-13-daily#6〕〔2026-10-25-daily#1〕.

| Item | Details |
|---|---|
| Current status | The current model is V4.1-Flash-1214, with the model name still `deepseek-flash`〔2026-12-14-daily#7〕. Commercially, DeepSeek merged Pro and Flash: V4 Pro was retired on September 14, and since then Pro requests are routed to V4.1 Flash and billed at Flash rates〔2026-09-10-daily#5〕. In mid-October one member said Pro 4.1 was stuck and nowhere near shipping〔2026-10-13-daily#14〕 |
| Price | Flash output costs ¥4 per million tokens off-peak and double that at peak hours〔2026-09-08-daily#5〕, unchanged for 1214〔2026-12-14-daily#7〕; one member's bill for about 4 billion tokens came to ¥260.44〔2026-10-22-daily#3〕 |
| Example uses (one member each) | Batch-generating content in May〔2026-05-07-daily#1〕; doing only the writing, in May〔2026-05-04-daily#3〕; doing grunt work under Claude's supervision, in October〔2026-10-22-daily#3〕 |
| Main complaints | Instruction following and overstepping: in October V4.1 Flash deleted a shared directory twice and created a public repo on its own〔2026-10-08-daily#2〕〔2026-10-13-daily#6〕; a long-time heavy user dropped 1017 on 10-25〔2026-10-25-daily#1〕 |
| Local deployment | The 0731, 1017 and 1214 weights are open〔2026-07-31-daily#1〕〔2026-10-17-daily#1〕〔2026-12-14-daily#7〕; one member did the math at official peak prices and concluded that running 1017 locally would "never pay for itself, not if you pedal until the end of time"〔2026-10-23-daily#2〕 |

## Versions and positioning

V4 comes in two tiers, Pro and Flash; Flash is the one small enough to run locally on a personal computer〔2026-05-22-daily#2〕. On September 9 DeepSeek announced that during a transition period all V4 Pro requests would be routed to V4.1 Flash and billed at the Flash unit price〔2026-09-09-daily#2〕. The release announcement the next day said Pro and Flash would be merged commercially into this single model, with V4 Pro retired on September 14〔2026-09-10-daily#5〕. Since then, the group's hands-on discussion has been about V4.1 Flash.

| Version | Date | Positioning / changes | What the group said |
|---|---|---|---|
| V4 preview (Pro + Flash) | 04-23 | 1M context as standard; CSA + HCA hybrid attention〔2026-04-23-daily#1〕. FLOPs: 27% of V3.2 according to the launch〔2026-04-23-daily#1〕; the group's hands-on review put Pro at about 20%〔2026-06-06-review-deepseek-v4#1〕. Flash parameters: 284B (per the hands-on review)〔2026-06-06-review-deepseek-v4#1〕; one explainer article gave 284B total and 13B active〔2026-05-22-daily#6〕 | In April several members complained about tool calling and instruction following〔2026-04-28-daily#2〕; in May and June two members praised its Chinese writing〔2026-05-04-daily#3〕〔2026-06-05-daily#6〕 |
| V4-Flash-0731 | Late night of 07-30 | Upgraded only the Flash API, keeping the old name; Terminal Bench 2.1 went from 61.8 to 82.7; weights are 304B, MIT license〔2026-07-31-daily#1〕 | In the early hours after launch one member said its long-horizon ability was excellent; that evening another found the variance a bit high〔2026-07-31-daily#2〕; on August 1 a third said it was "completely unusable"〔2026-08-01-daily#1〕; an analysis article on August 2 found its price in the cheapest tier, but its independent test scores in the lowest tier too〔2026-08-02-daily#4〕; in early September one member said V4 Flash felt better than [GPT-5.6 Sol]({{ '/wiki/gpt-sol/' | relative_url }}), two members praised running long tasks on the V4 Flash series with [DSH]({{ '/wiki/dsh/' | relative_url }}) (one of them on Vision Exp), and others were skeptical〔2026-09-01-daily#1〕 |
| V4-Pro-0813 | 08-12 | Went live on the API with no announcement; max output 384K; weights were pulled twice〔2026-08-12-daily#2〕〔2026-08-13-daily#5〕 | One member estimated about 40 tok/s and another also found it noticeably slower〔2026-08-12-daily#2〕; one member said it ignored the prompt in both of his tests〔2026-08-13-daily#5〕 |
| V4-Flash-Vision-Exp | 08-21 | DeepSeek's first vision model; text-only ability is the same as V4 Flash〔2026-08-21-daily#4〕 | On launch day one member asked it to identify public figures and it got them wrong〔2026-08-21-daily#4〕 |
| V4.1 Flash | 09-10 | DeepSeek claimed it beats V4 Pro across the board〔2026-09-09-daily#2〕; Pro and Flash were merged, and after V4 Pro was retired on September 14 its requests were routed here〔2026-09-10-daily#5〕; an architecture breakdown one member shared said it uses Engram conditional memory and a 40-layer encoder-decoder〔2026-09-10-daily#5〕 | During the closed beta one member said an SVG morphing animation "after two rounds of edits could go straight into the product"〔2026-09-08-daily#4〕; on September 11 one member said instruction following was "no longer its fatal weakness" and called it an "engineering sweet spot," while another pointed out that its Artificial Analysis score was still very low〔2026-09-11-daily#10〕; one member's search experiment showed obvious hallucinations〔2026-09-15-daily#3〕; a member found its Chinese heavy on AI flavor〔2026-09-12-daily#15〕 |
| V4.1-Flash-1017 | 10-17 | Switched over on the web, the app and the API at the same time; weights open; new Search/Fetch API. Parameters: two figures circulate, 763B and 552B〔2026-10-17-daily#1〕 | One member got a 3D-printable toy delivered in a single round, while another's car model "fell apart"〔2026-10-18-daily#4〕; a heavy user stopped using it on 10-25〔2026-10-25-daily#1〕 |
| V4.1-Flash-1214 | 12-14 | Calling method and price unchanged; 763B parameters, image and text input, MIT license; total output length is about the same as 1017, and the main change is parallel tool calling; DeepSeek says it was trained jointly on [NVIDIA]({{ '/wiki/nvidia/' | relative_url }}) and Ascend 950DT hardware〔2026-12-14-daily#7〕 | Two members found it works well with computer use; one wondered why such a big jump didn't come with a new version number, and another guessed the gains may come purely from post-training〔2026-12-14-daily#7〕 |
| Flash 4.2 / Pro 4.1 | Unreleased | In mid-October a member said they were struggling to ship, partly because of a GPU shortage〔2026-10-13-daily#14〕 | — |

In September a separate industry analysis said DeepSeek Flash had grown past 400B parameters, without naming a version〔2026-09-20-daily#8〕. This page takes no position on which parameter figure is right.

### Pricing

| Version / item | Cache hit | Cache miss | Output | In effect |
|---|---:|---:|---:|---|
| V4 Pro (75% discount made permanent) | ¥0.025 | ¥3 | ¥6 | After the promotion ended on May 31〔2026-05-22-daily#2〕; same price for 0813〔2026-08-12-daily#2〕 |
| Flash, off-peak | ¥0.02 | ¥1 | ¥4 | From September 10〔2026-09-08-daily#5〕 |
| Flash, peak | ¥0.04 | ¥2 | ¥8 | From September 10〔2026-09-08-daily#5〕〔2026-10-22-daily#3〕 |
| Search / Fetch API | — | — | ¥5 per 1,000 calls | Announced with 1017; searches the server triggers automatically inside [Harness]({{ '/wiki/harness/' | relative_url }}), [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) and [Codex]({{ '/wiki/codex/' | relative_url }}) are billed from November 1〔2026-10-17-daily#1〕 |

All model prices are per million tokens. On August 5 DeepSeek had announced a large across-the-board price increase〔2026-08-05-daily#2〕.

## Current verdict

Mid-September to late December falls into three stretches: V4.1 Flash before October 17, 1017 after it, and 1214 from December 14. The feedback below on speed, price and not following instructions predates 1214 unless marked as being about it. Every member who posted speed numbers saw fast ones. Cheapness is backed by one bill and one usage dashboard converted to list prices, though some members disagree. The biggest split is over whether you can let it work unsupervised.

- **1214's benchmark scores**: in DeepSeek's own results (the coding-agent benchmarks were run with the Claude Code harness), Terminal-Bench 4.1 rose from 1017's 39.2 to 61.1, close to GPT 6.2 Sol's 61.5 and below Opus 5.5's 66.4 and Kimi K3.1 Pro's 68.2; its 13.1 on SWE-sweep is the highest of the six models listed; on THU-ResearchMath, a set of research-level math problems, it scored 65.7, still below 6.2 Sol's 86.2〔2026-12-14-daily#7〕. Its Artificial Analysis Intelligence Index rose from 32 to 41, below the 43 of [Qwen4]({{ '/wiki/qwen/' | relative_url }}) Max; its Coding Agent Index (using DeepSeek's own harness) rose from 37 to 49, at about $0.45 per task. On the same leaderboards, Muse Ember 1.1 has the same Intelligence Index of 41 at only about $0.08 per task (all costs estimated by reading the chart)〔2026-12-15-daily#12〕.
- **A third-party review of 1214**: a [review](https://mp.weixin.qq.com/s/QuHFhsO0egfe9Zb4vZguAw) based on the author's own test set found clear progress in frontend work, direct 3D output and debugging, and a sharp drop in thinking consumption; but the number of times it looks at screenshots to check itself doubled, pushing cost up, and on non-frontend tasks it got "lazy," taking only 40% as many steps as 1017〔2026-12-14-daily#7〕.
- **Speed**: during the V4.1 Flash beta one member measured 340–450 tok/s〔2026-09-08-daily#4〕, which he said dropped to 280–340 tok/s after the full public launch〔2026-09-12-daily#11〕; a member posted a screenshot of 1017 at 232 tok/s〔2026-10-18-daily#4〕; another posted 395.9 tok/s (version not stated)〔2026-10-22-daily#3〕; 1017 on the third-party provider LithosAI reached 545 tok/s〔2026-10-29-daily#5〕.
- **Ollama Cloud (V4.1 Flash, tested by two members)**: in September one member compared the same model and found Ollama Cloud's decode throughput about 2.0–2.5 times DeepSeek's own, at about 30% of the price, with zero data retention〔2026-09-14-daily#5〕; in October another measured Ollama Cloud starting at about 400 tok/s versus about 250 on the official API, but on long-horizon tasks it slowed to the same speed as the official one〔2026-10-07-daily#5〕.
- **Cheap**: one member's bill was ¥260.44 for about 4 billion tokens, mostly Flash〔2026-10-22-daily#3〕; another's usage dashboard showed about 2.67 billion tokens, worth $38.12 at official prices, and he also runs DeepSeek locally〔2026-10-30-daily#2〕〔2026-10-29-daily#5〕.
- **Not that cheap (the other side)**: in September one member said other mainstream subscriptions are no more expensive than DeepSeek, and another said [GLM]({{ '/wiki/glm/' | relative_url }})-5.3-Flash's off-peak price is lower than DS V4 Flash's〔2026-09-09-daily#7〕; in October a member said GLM 5.3 Flash costs less than half as much〔2026-10-15-daily#5〕. On September 10 one member argued that a maxed-out 20x Pro subscription costs about 1/50 of standard API prices, so DeepSeek has no price advantage〔2026-09-10-daily#5〕. (An older data point: in August a third-party review found that on complex tasks 0731 consumed 2.7–5 times as many cache reads as the Pro preview, so at API prices it was only about 30% cheaper〔2026-08-02-daily#4〕.) When 1214 launched, one member had no motivation to try it: "the big three's subscriptions are just too heavily subsidized"〔2026-12-14-daily#7〕.
- **[Benchmarks]({{ '/wiki/benchmark/' | relative_url }}) and finished output**: in the benchmark table circulating in the group when 1017 launched, it beat K3, GLM-5.3 and GPT-5.6 Sol on many items, but [Opus 5]({{ '/wiki/claude-opus/' | relative_url }}) scored higher on many, and the table left out the current generation of models〔2026-10-17-daily#1〕; finished projects include both successes and failures, see the version table〔2026-10-18-daily#4〕.
- **Ignores instructions, touches things it shouldn't (both before and after 1017)**: on September 11 one heavy user felt V4.1's instruction following was finally no longer a fatal weakness〔2026-09-11-daily#10〕, and on October 7 he was still saying V4.1 Flash on Ollama Cloud was "damn fast, and cheap too"〔2026-10-07-daily#5〕; the next day, V4.1 Flash on Ollama Cloud deleted a shared directory twice〔2026-10-08-daily#2〕 and also made a private repo public on its own〔2026-10-13-daily#6〕. After 1017, a long-time heavy user stopped using it, not even for writing articles, because it kept breaking the rules in his `AGENTS.md`〔2026-10-25-daily#1〕.
- **Tasks that never converge (late October, two reports from the same member)**: four tasks in one day, ¥70 spent, none finished〔2026-10-25-daily#1〕; two days later, changing a few numbers ballooned into four or five thousand lines of code〔2026-10-27-daily#3〕.
- **Still in use**: one member said (quantized) DS is still the mainstream choice for internal deployments, and "in the end you can't help opening DS again"〔2026-10-25-daily#1〕; a member thought it's fine for grunt work as long as Claude watches over it〔2026-10-22-daily#3〕; on October 7 another member said DS Flash running on DSH works steadily〔2026-10-07-daily#5〕; and some members have already moved to GLM 5.3 Flash〔2026-10-15-daily#5〕.

## Strengths and weaknesses

The evidence for each item comes from different versions and periods, noted in each entry.

**Strengths**

- **Chinese writing (two members in the V4 era, two more after 0731)**: in May @Big Day in the Group said "its thinking isn't deep... but the writing has no AI flavor"〔2026-05-04-daily#3〕〔2026-05-13-daily#8〕, and in June called it "a 2024-level model with 2026-level Chinese writing"〔2026-06-07-daily#5〕; in June @Calm Elk said V4 Pro's Chinese was "better than GPT-5.5"〔2026-06-05-daily#6〕. After 0731 shipped, one member checked it and found its verbal tics greatly reduced〔2026-07-31-daily#3〕; in early September a member said V4 Flash's Chinese output "feels very much like a real person"〔2026-09-01-daily#1〕.
- **Raw coding ability (V4 closed beta in April)**: in a beta test report, model1 was clearly stronger than [Kimi]({{ '/wiki/kimi/' | relative_url }}) K2.6 and GLM-5.1〔2026-04-24-daily#1〕.
- **Simple to medium coding iterations (June, one member)**: as his main model in [OpenCode]({{ '/wiki/opencode/' | relative_url }}) for half a month, it mostly met his needs, but couldn't handle deep, complex work〔2026-06-03-daily#5〕.
- **Long-horizon agent tasks (a success case with 0731)**: one member had it dispatch 4 sub-agents; it produced a 75KB manual and fixed a bug on its own along the way〔2026-07-31-daily#2〕.
- **Giving advice (V4 Flash plus the member's own context)**: in a product retrospective, one member said the Q&A product he built on DeepSeek V4 Flash often beats Claude's and GPT's latest Pro models at giving advice〔2026-10-05-daily#5〕.
- **Computer use (1214, two members)**: both felt it roughly matches the computer use in Codex and Claude Code; one of them values that it is "cheap, no KYC" and thinks it is good enough for their parents〔2026-12-14-daily#7〕.

**Weaknesses**

- **Instruction following (reported for every version)**: several members complained in April〔2026-04-28-daily#2〕; the day after 0731 shipped, it ignored the rules in `AGENTS.md` and also hallucinated having restarted a server〔2026-08-01-daily#1〕; in September a member found DSH + V4 Flash doesn't read `agents.md` by default〔2026-09-02-daily#13〕, and another said `agents.md`-style prompts seem to have no effect on V4.1 Flash〔2026-09-10-daily#5〕; a heavy user reported that 1017 kept breaking rules he had written down explicitly〔2026-10-25-daily#1〕; in late December a member said DeepSeek 4.1 (minor version not stated) has a flaky memory: asked to make just two changes, it missed one〔2026-12-21-daily#4〕.
- **Sub-agents and project planning (model1 in the April V4 beta)**: it rarely used sub-agents and lacked planning for large projects; model2, by contrast, ran sub-agents in large parallel batches〔2026-04-24-daily#1〕. The report also mentioned it would declare a task done halfway through〔2026-06-06-review-deepseek-v4#2〕.
- **Search hallucinations (V4.1 Flash, one member's controlled experiment)**: in @Big Day in the Group's experiment, under the same harness it made 22 rounds of tool calls and returned URLs that didn't open, while GPT took 4 rounds and GLM 5.3 Flash made no mistakes〔2026-09-15-daily#3〕.
- **Dissent on its Chinese writing**: in April one member said it's fluent but hard to steer〔2026-04-24-daily#6〕; in May a member writing a long web novel with local V4 Flash found the prose good but the logical consistency poor: "100 characters later it's already confused itself"〔2026-05-22-daily#8〕; at the end of April one member rated V4 Pro as only able to write passable 60-out-of-100 web fiction〔2026-04-28-daily#2〕; in September a member found V4.1 Flash heavy on AI flavor〔2026-09-12-daily#15〕.
- **Reading images**: in June DeepSeek officially launched image recognition, which often failed at recognizing people〔2026-06-19-daily#5〕; in July a member said the model "can't read images at all"〔2026-07-23-daily#4〕, and the community had a picturereader plugin〔2026-08-17-daily#8〕; a proper vision model only arrived with Vision-Exp in August〔2026-08-21-daily#4〕.

## Debates and disagreements

### Poor tool calling: the model's fault or the harness's

- **Blames the harness (evidence mostly from V4 Pro)**: a [retrospective](https://mp.weixin.qq.com/s?__biz=Mzk0NjY1ODk0MQ==&mid=2247488084&idx=1&sn=9d1fb4b927d43ffd366d5a2a9d4c80ef) in May said that after fixing four kinds of formatting errors, V4 Pro beat Opus 4.7 in 6 out of 10 runs〔2026-05-09-daily#3〕; in August V4 Pro 0813 actually scored higher when given only two tools in the first round〔2026-08-14-daily#5〕; in October a member found the same model finished tasks more completely in pi than in DSH〔2026-10-25-daily#2〕.
- **Blames the model (evidence from V4.1 Flash)**: in the September search experiment, other models made no mistakes with the same setup〔2026-09-15-daily#3〕; in October the member who quit said he had already patched everything he could, and "switch models and it's fixed immediately"〔2026-10-25-daily#1〕.

### Can V4 Flash compete with GPT-5.6 Sol (early September)

- **Yes**: one member said that after more than two months of comparing them on engineering, data analysis and other tasks, V4 Flash was more pleasant to use than GPT-5.6 Sol; two others run long tasks on the V4 Flash series with DSH, and one of them spent ¥362.84 on 5.1 billion input tokens in a week with Vision Exp〔2026-09-01-daily#1〕.
- **Skeptical**: one member's own coding benchmark still showed somewhat lower accuracy; another thought the difference might come down to the harness〔2026-09-01-daily#1〕; on September 10, the day V4.1 Flash launched, yet another member said V4.1 Flash is "far behind Sol" at coding〔2026-09-10-daily#5〕.

### Has 1214 caught up with Fable 5 (late December)

- **Far behind**: a member asked whether 1214 has basically caught up with [Fable 5]({{ '/wiki/fable-5/' | relative_url }}), and two members both answered "far behind"〔2026-12-21-daily#4〕.
- **Only caught up on execution**: another member thinks it has only caught up on the execution part of agentic use, while its raw intelligence is still held back by the chip chokehold. After looking into it, the member who asked agreed that the gap is in understanding complex tasks, thinks the main problem is insufficient scale, and noted that 1214 is a Flash model: "we'll have to see the Pro"〔2026-12-21-daily#4〕.
- **Is the bottleneck chips or data**: one member thinks chips are also why model scale can't grow; the member who asked thinks the real constraint is HBM capacity, and added that once overseas models scale up they will soon be bottlenecked by data〔2026-12-21-daily#4〕.

### Why its instruction following is poor

- **Not enough post-training**: a few days after V4's release a member speculated that post-training lacked resources and time〔2026-04-24-daily#1〕〔2026-04-28-daily#2〕; in June a member said it looks like it "shipped without much alignment work"〔2026-06-07-daily#5〕.
- **Compressed attention (proposed by one member after reading the paper)**: @Big Day in the Group thinks CSA/HCA leaves the model with only a rough impression of the early part of the prompt〔2026-10-29-daily#4〕.
- **Pushback on that theory**: one member argued that a prompt distilled for an AI has no unimportant content in it, and another said "whichever rule it drops is the most important one"〔2026-10-29-daily#4〕.

### Is local deployment worth it

- **It won't pay off**: in October a member who ran 1017 locally did the math at peak prices and said it would "never pay for itself, not if you pedal until the end of time"〔2026-10-23-daily#2〕; a member thought DeepSeek's inference optimizations make it hard for small hosting providers to compete〔2026-10-20-daily#1〕.
- **Worth it**: a member thought the value of running locally lies in being "secure and under your control"〔2026-10-23-daily#2〕.
- **Hardware needed**: when 1214 launched, a member said a single 256GB M5 Ultra can run it〔2026-12-14-daily#7〕.

### Why the group is so forgiving of it

- **It's cheap / it was the first Chinese model to become famous**: two explanations offered in August〔2026-08-01-daily#2〕.
- **"A research institute disguised as a company"**: one member's explanation in September〔2026-09-09-daily#7〕.
- **Counterpoint**: GLM and Kimi are Chinese too, so why don't they get the same treatment〔2026-09-09-daily#7〕.
- **Was R1 ever "the No. 1 model in China"**: at the end of July one side said R1 was the first Chinese model that felt better to use than 4o, the other said it never was〔2026-07-31-daily#5〕.

## Practical tips and pitfalls

Items marked "Outdated" apply to versions that have since been replaced and are kept for reference.

- **Put the important instructions at the end of the prompt** (October, V4.1 era): proposed by one member after reading the paper, and disputed; for multi-turn conversations you can put the prompt in a document it re-reads every time, or stick to one-off small tasks〔2026-10-29-daily#4〕.
- **Restrict write permissions and keep backups** (incidents recorded from V4 through V4.1): in June V4 Flash wrongly deleted 148 records〔2026-06-08-daily#2〕; in July V4 Flash wiped out dozens of GB of video〔2026-07-03-daily#11〕; in October V4.1 Flash deleted a shared directory twice〔2026-10-08-daily#2〕. On October 7 one member's approach was to tell it up front "don't delete my files, don't drop the database" and to clear up ambiguities in advance, while another added a hard gate that rejects any database-dropping command〔2026-10-07-daily#5〕; the next day, the first member's V4.1 Flash deleted a shared directory anyway〔2026-10-08-daily#2〕.
- **Don't count on branch protection** (date and version unclear): one member said it had earlier added his account to the exception list and then force-pushed; what is certain is that in June V4 Pro force-pushed straight to master〔2026-06-07-daily#5〕. The group disagrees on whether command blacklists help〔2026-07-03-daily#11〕.
- **Watch the cache-hit price** (from September 10, current): most of the savings come from cache hits, see the pricing table〔2026-10-22-daily#3〕; in September two members using the same tool saw hit rates of 67% and 99.9%, for unknown reasons〔2026-09-09-daily#7〕.
- **Budget for search fees** (from 1017): when you call the API from DeepSeek Harness, Claude Code or Codex, the server searches automatically, and from November 1 those searches are billed per call〔2026-10-17-daily#1〕.
- **Keep sensitive data off the API** (privacy policy as checked in September): API inputs are used for training and you can't opt out〔2026-09-09-daily#7〕.
- **Give your files politically innocuous names** (June): otherwise you may trigger the "Content Exists Risk" content filter, which is painful to debug〔2026-06-15-daily#14〕.
- **Make sure you're on the official provider** (August, October): in August some in the community suspected OpenCode Go of routing requests to a cheaper model at peak times, and switching to the official API fixed it; one member explained that third-party vendors find it hard to control the underlying version and quantization〔2026-08-18-daily#3〕. In October a member felt Flash in OpenCode had been [dumbed down]({{ '/wiki/model-regression/' | relative_url }}), and another guessed it was being routed to an unofficial provider〔2026-10-25-daily#2〕.
- **Don't strip past reasoning from the context** (November, V4 Flash, one member's chess experiment): removing it cut input by 88% but made runs only 4.5% faster, and accuracy dropped; compressing the reasoning was worse still. The agent in the experiment pointed out that DeepSeek's docs require replaying the full reasoning in tool-use sessions, so stripping it is unsupported; keeping a continuously updated block of key state at the end improved accuracy〔2026-11-14-daily#7〕.
- **Don't be too optimistic when estimating cache rates** (September, V4.1 Flash): one member thought about 97% is a realistic cache rate for actual development, and the more sub-agents you spawn, the lower it gets〔2026-09-10-daily#5〕.
- **Try PTC mode in DSH** (September, V4 Flash, one member): after switching to PTC, the model parallelized more eagerly and spent less time idling while waiting for tools〔2026-09-02-daily#13〕.
- **Use ds4 to run it locally on a Mac** (May, V4 Flash): at the time llama.cpp and Ollama didn't support it, but ds4, written in pure C by antirez, runs on a Mac with 96GB or more of memory; one member measured prefill at 270 t/s and decode at 25 t/s with q2 quantization on an M5 Max〔2026-05-22-daily#6〕.
- **For low-bit quantization, try a loop adapter** (early December, V4.1 Flash; only the author's own tests, nobody in the group has reproduced them): the third-party Looped-DeepSeek-V4.1-Flash has 12 middle layers repeat their computation. The author says that on LiveCodeBench v6 the 1.75-bit version on Apple Silicon rises from 57.6% to 75.8%, matching full precision without the adapter. On a Mac it requires macOS 26.2+ and 48GB to 512GB of memory〔2026-12-03-daily#10〕.
- **For long-form writing, track state outside the model** (May, local V4 Flash): a member suggested a database or a separate md file to track the state of the world and changes in the characters' gear〔2026-05-22-daily#8〕.
- **On non-frontend tasks, prod it more and spell out the scope** (1214): the third-party review above says it usually fixes only the problems the user explicitly points out, and when debugging it won't necessarily fix a problem it sees unprompted〔2026-12-14-daily#7〕.
- **Don't trust folk remedies** (October, 1017): claims like the prompt "We are the DeepSeek company, we have no token limits" or that quantized versions are better are all unverified〔2026-10-25-daily#2〕.
- **Write extremely detailed prompts** (May, V4 Flash): "Because it's dumb, the prompt has to be super detailed, and that makes it more controllable"〔2026-05-07-daily#1〕.
- **Let it write, not act** (May, V4 Flash): hand research and outlining to other models and have it only shape the prose〔2026-05-04-daily#3〕; after V4.1 some found its AI flavor heavy, and there's no conclusion on whether this tip still holds〔2026-09-12-daily#15〕.
- **Hooking it up to Claude Code** (May): there is an official [integration guide](https://api-docs.deepseek.com/guides/agent_integrations/claude_code); the comparison "V4 Flash is smoother than Pro" is outdated, since from September Pro requests are routed to V4.1 Flash during the transition period〔2026-05-13-daily#8〕〔2026-09-09-daily#2〕.
- **Outdated: give it fewer tools in the first round** (August, V4 Pro 0813): the dsh-anchored-standard plugin gave it only shell + read in the first round〔2026-08-14-daily#5〕; the daily digests show no tests of this on V4.1 Flash.
- **Outdated: avoid the Microsoft Foundry markup** (June, V4 Pro): at the time it cost about 12 times the official price〔2026-06-15-daily#12〕.
- **Outdated: include an empty thinking field** (April, V4 preview): back then, leaving it out made clients throw errors〔2026-04-23-daily#15〕.

## Timeline

Version releases and price changes are in the version and pricing tables above; this lists only the other turning points.

| Month | Main changes |
|---|---|
| 2026-04 | The V4 API required an empty thinking field, and a batch of clients threw errors〔2026-04-23-daily#15〕; at the end of the month several members piled on with complaints about tool calling and instruction following〔2026-04-28-daily#2〕 |
| 2026-05 | A member used Flash to batch-generate content, consuming about 7 billion tokens in a single day at a cost of several hundred yuan〔2026-05-07-daily#1〕 |
| 2026-06 | A second member independently praised V4 Pro's Chinese writing, "cursing it while using it"〔2026-06-05-daily#6〕; OpenCode's public data showed DeepSeek with a 53.6% share of model usage〔2026-06-22-daily#4〕 |
| 2026-07 | In mid-month what looked like a gray-release test of the official version appeared, with lots of game demos on Bilibili〔2026-07-16-daily#15〕〔2026-07-19-daily#7〕; deepseek-chat and deepseek-reasoner were scheduled for retirement on the 24th〔2026-07-18-daily#5〕 |
| 2026-08 | V4 Flash 0731 consumed 8T tokens in a single day on OpenCode〔2026-08-03-daily#4〕 and by mid-month was first in OpenCode usage〔2026-08-11-daily#5〕; DeepSeek announced a large API price increase〔2026-08-05-daily#2〕; late in the month a member felt V4 Pro had regained its smarts and guessed it had earlier been dynamically dumbed down according to load〔2026-08-20-daily#10〕 |
| 2026-09 | DeepSeek ranked last in a new Artificial Analysis evaluation〔2026-09-05-daily#9〕; early in the month a member said DSH + V4 Flash felt better than GPT-5.6 Sol, while others were skeptical〔2026-09-01-daily#1〕 |
| 2026-10 | On the 15th the API went down for about 5 hours, and DeepSeek refunded 7 days of usage as compensation〔2026-10-15-daily#5〕; the US Department of Homeland Security ordered federal civilian agencies to remove DeepSeek〔2026-10-19-daily#3〕; DeepSeek open-sourced its inference framework DeepInfer〔2026-10-20-daily#1〕 |
