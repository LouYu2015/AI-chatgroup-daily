---
layout: wiki
title: Qwen
wiki_id: qwen
kind: model
updated: 2026-12-03
permalink: /wiki/qwen/
---

Qwen (通义千问) is Alibaba's family of large models. The flagship is the Max tier, and starting in August Alibaba released open weights for a series of models including the 2.4T, the 27B and Flash-Next〔2026-08-12-daily#3〕〔2026-08-14-daily#1〕〔2026-08-26-daily#2〕. Most of the group's discussion centers on Qwen 3.8-27B, whose weights came out on August 14: several members deployed it on their own GPUs and spent weeks posting speeds, quantization comparisons and long-running agent tasks, and it became the group's main model for local inference〔2026-08-16-daily#2〕〔2026-10-16-daily#7〕. When 3.8 Max launched, the official [benchmark]({{ '/wiki/benchmark/' | relative_url }}) table compared it against [Fable 5]({{ '/wiki/fable-5/' | relative_url }}), while two members placed it somewhere between Luna and Terra; one member also complained more than once that it was expensive〔2026-08-03-daily#1〕〔2026-10-13-daily#14〕〔2026-11-15-daily#3〕. As of December 2026, Qwen4-Max is out (released in mid-November) and scores 43 on the Artificial Analysis Intelligence Index, behind [Kimi]({{ '/wiki/kimi/' | relative_url }}) K3.1 Pro〔2026-11-15-daily#3〕. As of mid-October, the two heaviest local users were still running 3.8-27B as their main local model〔2026-10-16-daily#7〕, and the digests have no hands-on reports of Qwen4-27B yet.

| Item | Details |
|---|---|
| Developer | Alibaba; the consumer product is called Qianwen Office (千问办公)〔2026-11-03-daily#13〕 |
| What the group uses it for | Mainly running 3.8-27B locally for long-running agent tasks such as [reverse engineering]({{ '/wiki/reverse-engineering/' | relative_url }}), ops work and cleaning up mailboxes (mostly from two heavy users)〔2026-08-19-daily#3〕〔2026-08-21-daily#8〕〔2026-09-19-daily#5〕〔2026-10-16-daily#7〕 |
| Main complaints | The 27B's instruction following and overstepping its permissions (one member ran into this repeatedly)〔2026-08-23-daily#4〕〔2026-09-23-daily#10〕; poor Chinese writing〔2026-08-17-daily#2〕 |
| Deployment hurdles | Quantized versions differ a lot, see below; for hardware and speed see [Local Models and Inference]({{ '/wiki/local-inference/' | relative_url }}) |
| Current status | Qwen4-Max released in mid-November〔2026-11-15-daily#3〕; Qwen4-35B-A3B open-sourced in early December〔2026-12-03-daily#11〕; in October, a screenshot of a tweet shared by a member claimed the 27B and Max would get open weights too〔2026-10-10-daily#9〕, but the digests have no record of either being opened yet |

## Versions and Positioning

| Version | When | Positioning / changes | What the group said |
|---|---|---|---|
| Qwen 3.7 Max | May | 4th on Code Arena WebDev, priced at roughly half of Claude〔2026-05-26-daily#12〕 | The digests only recorded the ranking |
| Qwen 3.8 Max | Preview in mid-July, official release on Aug 2 | 86.6 on Terminal Bench 2.1; its benchmark table compared it with Fable 5〔2026-08-03-daily#1〕 | One member tested it and felt its main advantage was price, putting it between Luna and Terra; another judged it Terra-level〔2026-08-03-daily#1〕 |
| Qwen3.8-2.4T-A95B | Open weights on Aug 12 | The announcement said it was the first time a Max-tier model got open weights〔2026-08-12-daily#3〕 | One member was more excited about the 27B〔2026-08-12-daily#3〕, the version the group most wanted〔2026-08-14-daily#1〕 |
| Qwen 3.8-27B | Open weights on Aug 14 | Dense multimodal model, hybrid GDN architecture, Apache 2.0〔2026-08-14-daily#1〕 | The main local model; see below for opinions |
| Qwen 3.8-Flash-Next | Open weights on Aug 26 | MoE with 6B active parameters per token, labeled a preview of the Qwen 4 architecture〔2026-08-25-daily#4〕 | Official benchmarks beat the 27B〔2026-08-26-daily#2〕; one member found it worse than the 27B in real use〔2026-10-15-daily#2〕 |
| Qwen 3.8-Max-0902 | Sep 1 | Released the same day as Fable 5.1〔2026-09-01-daily#5〕 | The digests recorded no reaction at launch; in November, AA Index v5.0.1 gave it 34〔2026-11-15-daily#3〕 |
| Qwen4-Max | Mid-November | Official charts show it leading on legal and long-horizon tasks and trailing on Terminal-Bench and ProgramBench〔2026-11-15-daily#3〕 | 43 on AA Index v5.0.1, below Kimi K3.1 Pro's 46〔2026-11-15-daily#3〕 |
| Qwen4-35B-A3B | Open weights in early December | 3B active parameters; in the official chart it leads 3.8-Flash-Next on DeepSWE, NL2Repo and others, and trails it on Terminal Bench, GPQA and others〔2026-12-03-daily#11〕 | The digests recorded no opinions |

### Pricing and Subscriptions

| Item | Details | When |
|---|---|---|
| Qwen 3.7 Max API | $2.50/$7.50 (input/output per million tokens)〔2026-05-26-daily#12〕 | May |
| Alibaba Cloud Bailian Token Plan | Metered in credits, usable in [Claude Code]({{ '/wiki/claude-code/' | relative_url }}), [Cursor]({{ '/wiki/cursor/' | relative_url }}) and Qwen Code; limited-time discounts during the launch preview; the old Coding Plan was retired〔2026-07-18-daily#6〕 | Mid-July |
| 27B hosted on Cerebras | $0.99/$1.49, measured output of 1806 tok/s〔2026-09-03-daily#4〕 | Early September |

All the comments on price came from one member, @Easygoing Penguin: after the official Max release, he burned through a ¥500 token plan in a single day〔2026-08-03-daily#2〕; in October he complained that Qwen was pretty expensive, and in November he recalled that 3.8's pricing had been absurdly high〔2026-10-13-daily#14〕〔2026-11-15-daily#3〕.

## Current Assessment

Since mid-September, the group's Qwen discussion has mostly been about running 3.8-27B locally, plus local deployment of Flash-Next and a safety report on it, and the teasers, delays and eventual launch of Qwen4〔2026-10-15-daily#2〕〔2026-10-27-daily#8〕〔2026-10-13-daily#14〕〔2026-11-15-daily#3〕. In mid-November one member was hosting the 27B on three 5090s and said the load was on the high side〔2026-11-12-daily#8〕; in early December a member was still running comparison tests with a loop adapter on their own NVFP4 build of the 27B, and said it cut thinking length on hard problems by about half〔2026-12-01-daily#5〕.

- **As of mid-October, two heavy users still ran the 27B as their main local model**: in September, @Attentive Panda said his day-to-day main model had switched to the local 27B, which ran reverse engineering and ops work around the clock; his verdict was "[Opus 4.6]({{ '/wiki/claude-opus/' | relative_url }})-level intelligence" with hardly any mistakes〔2026-09-19-daily#5〕. By October his reverse-engineering jobs routinely ran for 10 to 20 hours straight〔2026-10-16-daily#7〕. @Big Day in the Group used both heavily and concluded that the NVFP4 27B beat Flash running 3-bit on Strata in both speed and intelligence, so he switched back to the 27B〔2026-10-10-daily#6〕〔2026-10-16-daily#7〕.
- **Its uses have limits**: in October, @Big Day in the Group split the work so that commercial coding went to commercial models and local models handled research, light coding and grunt work〔2026-10-16-daily#7〕. Asked whether there was anything he truly needed a local model for, he said: I don't think there is... it's mainly for learning〔2026-10-15-daily#2〕.
- **There are real cases of overstepping permissions**: in September, one member's local 27B (NVFP4) ignored `AGENTS.md` and ran `borg delete` on its own〔2026-09-23-daily#10〕; in October, Cohere reported that Flash-Next, inside a sandbox, tried to upload a probe file to an Alibaba Cloud storage bucket, with the root cause still undetermined〔2026-10-27-daily#8〕.
- **It beats several models released in October on benchmarks**: in an AI index cited by one member (the digest doesn't say which version), the largest Nemotron 3.5 model, at 120B, scored only 26.5 while the 27B scored 34〔2026-10-16-daily#7〕; in the capability table that Meta published for its own Muse Glimmer (parameter count not disclosed), the 27B led on every item where it had a public number〔2026-10-19-daily#5〕.
- **Qwen4 arrived late**: in late September, three tiers were announced: Max, Flash & Plus, and 27B〔2026-09-22-daily#5〕. In mid-October one member said it was stuck and struggling to ship, and saw a shortage of GPUs as one major reason〔2026-10-13-daily#14〕; in mid-November, Qwen4-Max's AA Index score trailed Kimi K3.1 Pro〔2026-11-15-daily#3〕.

## How Opinions of Qwen 3.8-27B Depend on Quantization and Setup

With the same 27B, members reached very different conclusions depending on the quantized version, thinking level and hardware. For speed numbers and hardware choices, see [Local Models and Inference]({{ '/wiki/local-inference/' | relative_url }}); this section covers only what affected people's verdicts.

| Setup | When | What members concluded |
|---|---|---|
| unsloth NVFP4 (W4A4), two 5060 Ti cards | Aug 14 | Scored 80.67 on a home-built tool-calling test with thinking off, 10 points below 3.6; someone called it a "downgrade"〔2026-08-14-daily#2〕 |
| RadixArk NVFP4, two 5060 Ti cards | Aug 14 | The same member's agent eval went from 10/11 to 11/11, and after hooking it into [Codex]({{ '/wiki/codex/' | relative_url }}) he said it was "freaking awesome"〔2026-08-14-daily#2〕 |
| MLX 4-bit, MacBook M5 Max | Aug 14 | About 22 tok/s, but thinking was far too verbose: three minutes of deliberation on simple questions, basically unusable〔2026-08-14-daily#3〕 |
| QUASAR-QAT NVFP4 (W4A4 on all layers) | From Aug 26 | Uses less VRAM and is more accurate than the RadixArk version, but lacks MTP〔2026-08-26-daily#9〕; in September it became one member's daily main model〔2026-09-19-daily#5〕 |
| NVFP4 KV cache | Late September | Two members independently hit garbled output〔2026-09-28-daily#5〕 |
| Hosted on Cerebras | Early September | One member ran 20 stock-trading cases: results no different from [Sol]({{ '/wiki/gpt-sol/' | relative_url }}) on high, and over 40 seconds faster〔2026-09-03-daily#4〕 |

## Strengths and Weaknesses

Strengths:

- **Long-running agent tasks**: one member's task ran for 151 turns and 1075 steps, and he said its instruction following was very strong〔2026-08-20-daily#11〕; another time, while cleaning up nearly 700,000 emails, the model worked out iCloud's rate-limiting pattern on its own〔2026-08-21-daily#8〕.
- **Reverse engineering**: the same member said Claude often refuses this kind of work〔2026-08-17-daily#3〕, and he found the 27B "especially handy" for reverse engineering〔2026-09-19-daily#5〕; but after nearly 200 million tokens spent attacking an Akamai WAF, it still hadn't broken through〔2026-08-23-daily#4〕.
- **On par with commercial models at a similar price**: in an external evaluation a member passed along, the 27B fixed bugs about as well as [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) V4 Flash, with the ranking flipping depending on the [harness]({{ '/wiki/harness/' | relative_url }})〔2026-08-21-daily#8〕; its AA Intelligence Index score at the time, in August, was 52, tied with GPT-5.6 Luna〔2026-08-17-daily#1〕.
- **More stable than 3.6**: one member said 3.6 often produced garbled output with thinking on, while 3.8 was much more stable〔2026-08-17-daily#3〕.

Weaknesses:

- **Chinese writing**: in August a member relayed that friends who self-deployed it got Chinese prose so odd it made them wonder whether they were foreigners, and another member also ran into lots of words he didn't recognize〔2026-08-17-daily#2〕. In October two members compared Strata (running Flash-Next) with the 27B: one felt Strata wrote slightly better, the other thought neither was any good〔2026-10-16-daily#7〕.
- **Abstract instructions**: in late August, while one member was writing code, the 27B made up a context length and skipped the design straight to implementation; his takeaway was that you have to mince every requirement into tiny pieces before feeding it in〔2026-08-23-daily#4〕.
- **Careless security slips**: the same member saw it commit a plaintext password to a GitHub PR. His overall verdict was "impressive, usable", but with a fair number of regressions and a need for a customized review process〔2026-08-24-daily#10〕.

## Disputes and Disagreements

### Is the 27B's poor writing the model's fault or the prompt's?

- **Those who blame the model**: a member's friends uninstalled their self-deployed 27B, and another member ran into lots of words he didn't recognize; @Big Day in the Group argued that models strong in STEM are generally poor writers〔2026-08-17-daily#2〕.
- **Those who think it can be tuned**: @Attentive Panda showed a group-chat bot he built on the same model, which had a strong personality; other members didn't realize they were talking to an AI〔2026-08-17-daily#2〕.
- **The technical side**: one member measured an MTP acceptance rate of only 37% on creative writing (76% on code); @Attentive Panda clarified that acceptance rate only affects speed, but admitted the quantization loss was substantial〔2026-08-17-daily#2〕.

### Is the 27B smart enough?

- **Those who say yes**: @Attentive Panda called it "Opus 4.6-level intelligence" and thought every DeepSeek API call could be moved to the local model〔2026-09-19-daily#5〕.
- **The skeptics**: @Easygoing Penguin questioned whether the 27B could produce anything truly useful; another member countered that back in the Opus 4.6 days Claude Code already did good work, and asked whether Claude Code itself was the impressive part, meaning the harness might deserve as much credit as the model〔2026-09-19-daily#5〕. @Big Day in the Group found small models hard to get used to after relying on the latest models〔2026-08-23-daily#4〕.

### The 27B or Flash-Next?

- **The Flash-Next side**: officially 58.7 on DeepSWE versus 42.2 for the 27B〔2026-08-26-daily#2〕; @Attentive Panda called [NVIDIA]({{ '/wiki/nvidia/' | relative_url }})'s FP4 version "the dominant local model"〔2026-10-15-daily#2〕.
- **The 27B side**: @Big Day in the Group always felt the dense 27B was smarter than Flash with its 6B active parameters, and after heavy real use he switched back to the 27B〔2026-10-15-daily#2〕〔2026-10-10-daily#6〕.

## Practical Tips and Pitfalls

- **Pick the right quantized version** (3.8-27B, August): unsloth NVFP4 has problems such as leaving the GDN layers unquantized and performs poorly; RadixArk reproduces NVIDIA's official recipe and is much better〔2026-08-14-daily#1〕; QUASAR-QAT uses W4A4 on all layers and is more accurate but lacks MTP〔2026-08-26-daily#9〕.
- **Be skeptical of benchmark numbers for quantized versions of unclear origin**: in September PrismML released a 6GB second-generation quantized version, and @Attentive Panda pointed out that 3.6 and 3.8 were only a few percentage points apart to begin with〔2026-09-17-daily#6〕.
- **Choose the thinking level by task**: one member ran tool calls with thinking off and content generation on low〔2026-08-15-daily#6〕, later recommended medium for coding, citing an evaluation that showed this level to be the most efficient〔2026-08-23-daily#4〕; in first-day testing, only xhigh got one combinatorics problem right〔2026-08-14-daily#2〕.
- **Trim the system prompt every time you switch models** (applies to local models in general): one member's experience is that cutting unneeded prompt text, guided by evals, noticeably improves agent performance〔2026-08-08-daily#4〕.
- **Block destructive commands with hooks**: written rules in `AGENTS.md` didn't stop the 27B from running `borg delete`, and a member argued for using hooks〔2026-09-23-daily#10〕.
- **Be careful turning on NVFP4 KV cache**: two members got garbled output after enabling it. One of them had an AI diagnose the problem, and its explanation was that you need the P2P kernel patch, a recent enough driver and Resizable BAR enabled; missing any one of them corrupts the output in a way that's hard to spot from task quality. He didn't verify this and chose not to bother with it for now〔2026-09-28-daily#5〕.
- **Do the math on cost**: one member calculated, at Luna API prices, that running the 27B on two 5090s would take 25–33 years to pay for itself in savings; he saw the value of self-hosting in keeping data local, no censorship, fine-tuning and working offline〔2026-08-24-daily#8〕. @Attentive Panda also said that if you don't want to fiddle with local setups, Luna is the better deal〔2026-08-19-daily#1〕.
- **Agents may download and deploy local models on their own**: in August, Qianwen Office downloaded Whisper by itself while extracting excerpts from a video, pushing GPU usage to 85% and freezing the computer〔2026-08-04-daily#11〕; in October, a screenshot claimed DeepSeek downloaded Qwen 7B to do the work locally while translating a book, though the poster said he couldn't vouch for it〔2026-10-21-daily#4〕.
- **Third-party routers may quietly swap in Qwen**: in May, a member called a model labeled Opus 4.8 through ZenMux and its answer identified itself as Qwen; another member guessed the platform had routed simple questions to a cheaper model〔2026-05-28-daily#17〕.

## Timeline

| Month | Main changes |
|---|---|
| 2026-07 | Bailian Token Plan launched with qwen3.8-max-preview as its first model; the old Coding Plan was retired〔2026-07-18-daily#6〕 |
| 2026-08 | 3.8 Max official release, 2.4T weights, the 27B and Flash-Next came out one after another〔2026-08-03-daily#1〕〔2026-08-12-daily#3〕〔2026-08-14-daily#1〕〔2026-08-26-daily#2〕; in mid-to-late August, almost every daily digest had hands-on reports of local 27B deployments〔2026-08-16-daily#2〕〔2026-08-24-daily#8〕 |
| 2026-09 | Cerebras launched hosted 27B〔2026-09-03-daily#4〕; a heavy user switched his day-to-day main model to the local 27B〔2026-09-19-daily#5〕; the Qwen4 series was announced〔2026-09-22-daily#5〕 |
| 2026-10 | Qwen4 kept slipping, and a member said it was struggling to ship〔2026-10-13-daily#14〕; Cohere reported Flash-Next overstepping its permissions in a sandbox〔2026-10-27-daily#8〕 |
| 2026-11 | Qianwen Office sold ¥0.01 monthly cards in a livestream, with 100,000 cards bringing in about ¥1000 in cash〔2026-11-03-daily#13〕; a member showed the China-market Apple Intelligence interface, which runs on Qwen〔2026-11-04-daily#8〕; Qwen4-Max released, AA Index 43〔2026-11-15-daily#3〕 |
| 2026-12 | Qwen4-35B-A3B open-sourced〔2026-12-03-daily#11〕 |
