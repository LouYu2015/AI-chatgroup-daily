---
layout: wiki
title: GLM
wiki_id: glm
kind: model
updated: 2026-11-24
permalink: /wiki/glm/
---

GLM is Zhipu's family of open-weight models. In the group, people mostly use it through Zhipu's Coding Plan, Ollama Cloud, OpenRouter and [Cursor]({{ '/wiki/cursor/' | relative_url }}). On June 12, the day access to [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) was cut off, GLM-5.2 opened to all Coding Plan users, and the month or so after that was when the group talked about it most〔2026-06-12-daily#11〕. One heavy user said it "can do pretty much anything... and it's cheap"〔2026-07-02-daily#13〕. The complaints: the official channels are slow, the plans are hard to buy, and it can't read images〔2026-06-20-daily#5〕〔2026-06-13-daily#6〕〔2026-06-26-daily#2〕〔2026-06-17-daily#8〕. From August the lineup moved to GLM-5.3 and GLM-5.3-Flash. Their [benchmark scores]({{ '/wiki/benchmark/' | relative_url }}) were high, but one member found 5.3-Flash extremely slow and another reported heavy hallucination〔2026-08-26-daily#1〕. As of November 2026, the latest discussion is one member hosting GLM-5.3-Flash locally〔2026-11-24-daily#7〕, and GLM-5.4 quietly showing up in the Coding Plan with no settled opinion on it yet〔2026-11-23-daily#7〕.

| Item | Details |
|---|---|
| Current status | GLM-5.4 appeared in the Z.AI Coding Plan menu on November 23, with image/video/PDF input and 1M context〔2026-11-23-daily#7〕; in the September–November digests, the member using GLM daily was on GLM-5.3-Flash (the same member both times)〔2026-09-29-daily#12〕〔2026-11-24-daily#7〕 |
| Price | On OpenRouter, GLM-5.2 cost $0.91 input / $2.86 output per million tokens in July〔2026-07-06-daily#16〕; in August one provider cut that by 95% to $0.07 / $0.22〔2026-08-10-daily#2〕; for the Coding Plan, see the table below |
| What the group uses it for | Examples (all from the same heavy user): main daily coding model〔2026-07-02-daily#13〕, regular blog writing〔2026-07-05-daily#16〕, AI news research〔2026-09-29-daily#12〕, batch tagging〔2026-11-24-daily#7〕; other members switched to it when they ran out of quota elsewhere〔2026-07-02-daily#13〕〔2026-07-24-daily#24〕 |
| Main complaints | Zhipu's own channels are slow: the same GLM-5.3-Flash weights ran at 20 tps on the Coding Plan and 70 tps on Ollama Cloud〔2026-09-04-daily#6〕; 5.2 can't read images, which hurts for frontend work〔2026-06-17-daily#8〕〔2026-06-20-daily#6〕 |
| Choosing a channel | In late June one member said repeatedly that GLM on Ollama Cloud was 5–10x faster than the official service, and another also found it fast on Ollama〔2026-06-26-daily#3〕〔2026-06-28-daily#7〕; for a comparison of plan tiers, see [Subscriptions and Quotas]({{ '/wiki/subscription/' | relative_url }}) |

## Current assessment

Over the last two months (late September to November) there hasn't been much GLM talk in the group: mainly daily use and local deployment of GLM-5.3-Flash, plus the GLM-5.4 launch. No new overall verdict has emerged.

- **GLM-5.3-Flash as a daily driver**: In late September one member said he uses it every day for AI news research〔2026-09-29-daily#12〕. In November the same member hosted it on a 512GB M5 Ultra Mac Studio, getting 65.6 t/s decode and 1663 t/s prefill. His own verdict: "right on the line between usable and not usable." It was more reliable than [Qwen 3.8]({{ '/wiki/qwen/' | relative_url }}) and suited his tagging task, but still too slow for the volume of work〔2026-11-24-daily#7〕.
- **GLM-5.4 just launched, with only one line of feedback**: On November 23 a member found the Coding Plan had "suddenly stopped working." Another member looked into it and concluded it was a transient Z.ai server-side failure during the 5.4 rollout window; it recovered on its own after 15:00, with occasional disconnects that a retry fixes. One member tried it in [OpenCode]({{ '/wiki/opencode/' | relative_url }}) and found it "really slow"〔2026-11-23-daily#7〕.
- **GLM-5.3 enters security and industry discussions**: On September 29 Anthropic's Frontier Red Team published a report saying GLM-5.3's ability to build end-to-end exploits is close to Claude Mythos Preview, with bypass rates of 64%–100% for simple attacks〔2026-09-29-daily#5〕. In November a company continued training on top of GLM-5.3 to produce Hydrogen-1.0, a 753B science model, and released its weights〔2026-11-04-daily#6〕.

Earlier, in August, one member's overall take on GLM-5.3-Flash was that it's "usable as a main model," while the complaints at the time were speed and hallucination; see the version table and the disputes below.

## Versions and channels

### Versions

| Version | Date | Positioning / changes | What the group thought |
|---|---|---|---|
| GLM-5.1 | Already in use in May | MoE with 744B total and 40B active parameters; the high-speed version holds a steady 400 tokens/s using Zhipu's in-house TileRT engine〔2026-05-22-daily#3〕 | In June members recommended it as a cheaper substitute; one said it's "quite usable" in OpenCode〔2026-06-12-daily#11〕 |
| GLM-5.2 | 06-12 | Opened to all Coding Plan users, 1M context; the API and MIT-licensed open weights were announced for the following week〔2026-06-12-daily#11〕, and by June 20 it was under the MIT License〔2026-06-20-daily#5〕 | Praise peaked in June–July; one member called it "the most usable open model right now"〔2026-06-17-daily#8〕; at the same time others said it falls short of GPT-5.5〔2026-06-17-daily#8〕〔2026-07-16-daily#3〕 |
| GLM-5.3 | Evening of 08-13 | Same base model as 5.2, only post-training changed; Terminal Bench 3.0 went from 4.6 to 28.3〔2026-08-14-daily#4〕 | One member found it pushy to use; another found the official API too slow〔2026-08-14-daily#4〕 |
| GLM-5.3-Flash | 08-26 | 321B-A18B (321B total, 18B active); MoE + sparse + linear attention, with no global attention〔2026-08-26-daily#1〕〔2026-08-26-daily#3〕 | One member said it's usable as a main model but extremely slow; another reported heavy hallucination〔2026-08-26-daily#1〕 |
| GLM-5.4 | 11-23 | Appeared in the Coding Plan menu without an announcement; multimodal input, 1M context〔2026-11-23-daily#7〕 | One member found it slow in OpenCode〔2026-11-23-daily#7〕 |

On August 21, a member confirmed with an insider that "Ox Alpha," a stealth model offered free for a limited time on OpenCode, was GLM, and also heard that a GLM-5.3 Vision version was coming soon〔2026-08-21-daily#6〕. The digests have no record of a Vision version launching since.

### Channels

The same model can differ a lot in speed and quota depending on the channel. All speed comparisons in the table below come from members' own tests or impressions.

| Channel | When | Situation |
|---|---|---|
| Zhipu Coding Plan (China region) | June | Sold out across the board when 5.2 first opened; in late June one member said new stock is released at 10 a.m. each day and all of it gets grabbed by scripts〔2026-06-13-daily#6〕〔2026-06-26-daily#2〕 |
| Zhipu Coding Plan | June–September | One member called it "slow as shit"〔2026-06-20-daily#5〕; in September, a 30-day dataset of 73,000 samples put 5.3-Flash at 20 tps, last of 17 models〔2026-09-04-daily#6〕 |
| Ollama Cloud | From June | Two tiers, $20 and $100, with the $100 tier giving exactly five times the quota of the $20 one; its selling point is zero data retention〔2026-06-20-daily#5〕〔2026-06-26-daily#3〕. The same 5.3-Flash weights reached 70 tps there〔2026-09-04-daily#6〕 |
| OpenRouter | July | 5.2 could be routed across 26 providers〔2026-07-06-daily#16〕 |
| Cursor | From July | Added GLM 5.2 in early July, subsidized〔2026-07-02-daily#13〕 |
| OpenCode Go | June | $5 for the first month, then $10/month, covering more than ten models including GLM-5.2; one member found the quota too small〔2026-06-26-daily#2〕 |
| Volcano Engine and other Chinese third parties | June | Short on 5.2 capacity; many only offered 5.1〔2026-06-26-daily#2〕 |

The group has two explanations for the speed gap between channels, and they point in different directions. In June one member had heard that Zhipu's own inference optimization is better, so GLM hosted by other Chinese companies is "either expensive or slow"〔2026-06-26-daily#2〕. In September another member explained the official service's slowness by saying that in China the good GPUs go to training first, and inference mostly runs on domestic Chinese chips〔2026-09-04-daily#6〕. Neither explanation has been confirmed.

## Zhipu Coding Plan pricing and quotas

| Item | Figures | When |
|---|---|---|
| Old plans discontinued | Monthly price went from 30 to 72; old plans bought before February gave 50% more usage at the same tier with no weekly cap, and Zhipu went back on its promise to let existing users renew them after just one month〔2026-04-22-daily#3〕 | April |
| China-region Max | ¥375/month, or ¥4,502 per year (about $620)〔2026-06-13-daily#6〕 | June |
| US-region Max | $1,920 per year, $1,344 on promotion, about 2.5x the China-region price〔2026-06-13-daily#6〕 | June |
| International version | One member said $150/month〔2026-06-15-daily#19〕 | June |
| Max weekly cap | One member measured about 0.8–1B tokens/week; another said usage counts triple at peak hours〔2026-06-13-daily#6〕 | June |
| Old Lite plan | No weekly cap; one member could use 300–500M tokens a week〔2026-06-13-daily#6〕 | June |
| Hangzhou citywide Coding program | Pro quarterly pass costs ¥903.84 after subsidy, annual pass ¥3,163.44; Shangcheng District businesses get a 55% subsidy on annual passes〔2026-09-10-daily#6〕 | 9-10 to 12-09 |
| ZCode Global Build | Coding Plan users running 5.3-Flash inside ZCode were billed at 0x usage, for 10 hours a day〔2026-09-03-daily#5〕 | 9-03 to 9-18 |

On July 10 a member complained that after switching to the new plan, 5.2's limits had become noticeably stricter, and on the Pro tier "even a small throwaway frontend means waiting hours"〔2026-07-10-daily#14〕.

## Strengths and weaknesses

Strengths:

- **Does everything, and cheap**: In early July one member made GLM 5.2 his go-to model and was its top user for several days running. His verdict: "very well-rounded... no weak spots (except reading images), and it's cheap"〔2026-07-02-daily#13〕.
- **Strong among open models under 1T parameters**: In late June one member said GLM is the strongest open model under 1T, and gives more control than the big three labs' models; another agreed〔2026-06-24-daily#9〕.
- **Stable on long-running tasks (early 5.2)**: In mid-June one member ran four hours of tasks that all got solved in one go without disconnecting, with only two dropped connections in three days〔2026-06-13-daily#6〕〔2026-06-16-daily#12〕.
- **Automation with closed-loop verification**: One member used 5.2 on Ollama with Playwright to click around a website at random. It found a pile of bugs and could verify the fixes on its own through SSO, email and other interfaces〔2026-06-27-daily#6〕.
- **1M context**: Supported since 5.2, and listed by one member as a plus〔2026-06-17-daily#8〕.

Weaknesses:

- **Images and frontend**: 5.2 can't read images〔2026-06-17-daily#8〕. In June one member had GLM build a chord practice tool; the notes ended up in the wrong positions, and it insisted there was "no difference at all." Two members agreed that without multimodality it can't do frontend well〔2026-06-20-daily#6〕. 5.4 now supports image input〔2026-11-23-daily#7〕.
- **Writing**: In June a member compared it and found its writing worse than [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}); two others said its writing is "nothing to brag about"〔2026-06-17-daily#8〕. One member said 5.2 "can't talk like a human at all"〔2026-06-14-daily#12〕.
- **Doesn't read referenced files on its own**: In July a member found that 5.2 won't follow file paths listed in agents.md and read them, while GPT does〔2026-07-07-daily#20〕.
- **Mixed Chinese-English output and repetition loops**: In June a member posted GLM output full of half-Chinese lines like "让 me read" and "让 me verify" ("让" means "let")〔2026-06-21-daily#11〕. In July a member hit a case in Plan mode where it repeated one sentence hundreds of times〔2026-07-08-daily#10〕.
- **5.3-Flash lacks initiative**: One member gave it a goal and it took 70 rounds to barely finish one feature, while GPT-5.6-Luna finished it in one go without a goal〔2026-08-28-daily#8〕.

## Disputes and disagreements

### Just how strong is 5.2

- **Those who think it's close to the frontier**: On June 13 one member said that for day-to-day work it felt about the same as GPT-5.5 (complex tasks untested)〔2026-06-13-daily#6〕. On June 27 another said he used to disagree that "Chinese models have caught up with [OpenAI]({{ '/wiki/openai/' | relative_url }})," but "now it feels close"〔2026-06-27-daily#6〕. In early July a member wondered whether Fable felt less impressive after switching back because GLM was just that good〔2026-07-02-daily#13〕. On July 16 a member pushed back: "5.2 is pretty good, except it's slow"〔2026-07-16-daily#3〕.
- **Those who think it's a notch below**: On June 17, the same member who called it "the most usable open model right now" also said it's a bit behind 5.5, with slightly weaker instruction following〔2026-06-17-daily#8〕. On July 16 one member said its leaderboard scores are decent but in practice it's worse than 5.5; another said it's not even clearly better than 5.4: "it follows instructions fine, it's just not smart"〔2026-07-16-daily#3〕.
- A middle-ground workflow: "make your wish to 5.5 first, then have GLM-5.2 implement it"〔2026-06-17-daily#8〕.

### Benchmarks vs. real-world feel

- **Benchmarks**: The scores posted at 5.3-Flash's launch matched or beat [Opus 4.8]({{ '/wiki/claude-opus/' | relative_url }}) and GPT-5.6 Terra on six benchmarks, with an Artificial Analysis Intelligence Index of 57 and about $0.045 per task〔2026-08-26-daily#1〕. On the Agentic Index, GLM-5.3 (max) scored 59, tied with Opus 5 (max), and 5.3-Flash scored 58〔2026-08-27-daily#4〕.
- **Real-world feel**: At the same time, members reported 5.3-Flash as extremely slow and prone to heavy hallucination〔2026-08-26-daily#1〕. Back in July a member had already used 5.2 as an example that for Chinese models "the scores and the actual performance don't match"〔2026-07-16-daily#3〕.
- **Token efficiency**: A quantitative analysis in July cited HN developers saying 5.2 uses about 42K tokens per task, similar to Opus 4.8, versus about 16K for GPT-5.5, so part of its per-token price advantage disappears at the task level〔2026-07-02-daily#1〕. In August Fireworks delayed its 5.3-Flash launch by two days because on the open-source inference engine the model's thinking ran twice as long as on the official API〔2026-08-30-daily#8〕.

### Data and privacy

- **Official channels keep your data**: One member said that whether through the API or the Coding Plan, GLM stores your data for training, which was one reason he moved to Ollama with its zero data retention〔2026-06-26-daily#3〕.
- **ZCode uploading .git**: In September a forensic write-up claimed that ZCode 3.12.3 still encrypted and uploaded the workspace, including its full .git history, even with "repository snapshot indexing" turned off. Zhipu then apologized and compensated users with one weekly quota reset〔2026-09-18-daily#2〕.
- **Security report**: The [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) red team report criticized GLM-5.3 for lacking safeguards. One member read it and pointed out that the attack was a jailbreak by modifying the weights, which works on any open-weight model, and argued that the report's real target was open models〔2026-09-29-daily#5〕.

## Practical tips and pitfalls

- **If you want speed, skip the official channel** (June–September): One member switched from the Coding Plan to Ollama Cloud and said it was "flying," roughly 5 to 10 times faster〔2026-06-20-daily#5〕〔2026-06-28-daily#7〕; the September stats also showed a 3.6x gap for the same 5.3-Flash weights〔2026-09-04-daily#6〕.
- **For light use, Ollama's $20 tier is enough**: One member makes a few changes, goes off to do something else, and by the time he's back the 5-hour session has reset〔2026-06-28-daily#7〕. Extra usage isn't worth it, though: one member burned $5 writing a single [Skill]({{ '/wiki/skill/' | relative_url }})〔2026-06-26-daily#3〕. Using Ollama from mainland China requires a VPN, and one member said "it seems you also need TUN mode on"〔2026-07-09-daily#16〕.
- **Ollama has occasional glitches**: repeating a big chunk of output, or malformed tool calls〔2026-06-26-daily#3〕.
- **Use [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) as the [harness]({{ '/wiki/harness/' | relative_url }})**: In June a member asked which harness to pair with 5.2, and the answer was Claude Code; another said Z.ai's compliance terms explicitly allow connecting it to Claude Code〔2026-06-28-daily#7〕.
- **Look for the API on OpenRouter**: In July a member thought the API only went up to 5.1, because Zhipu's official site only listed up to 5.1, when in fact 5.2 had long been on OpenRouter〔2026-07-06-daily#16〕.
- **Emphasize references in agents.md**: 5.2 doesn't follow reference file paths on its own; emphasizing them fixes it, though another member warned this approach doesn't scale〔2026-07-07-daily#20〕.
- **When frontend work needs vision, switch models or hook up a subagent**: One member tried having GLM call a multimodal [Kimi]({{ '/wiki/kimi/' | relative_url }}) subagent, but the context didn't carry over properly〔2026-06-20-daily#6〕.
- **The Coding Plan has fair-usage bans**: In July a member was blocked under the fair usage policy and asked how to get unblocked, with no replies〔2026-07-08-daily#10〕; in June another member had his IP banned by Zhipu〔2026-06-26-daily#3〕.
- **Reference numbers for running 5.3-Flash locally**: dual GB10 tuned from about 24 tok/s to 46.9 tok/s single-stream〔2026-08-27-daily#4〕〔2026-08-28-daily#8〕; M5 Ultra at 65.6 t/s decode〔2026-11-24-daily#7〕. The MXFP4 quantized version of 5.2 is 395GB〔2026-06-26-daily#2〕.

## Timeline

| Month | Key changes |
|---|---|
| 2026-04 | Zhipu discontinued the old plans and added weekly caps across the board; the monthly price went from 30 to 72〔2026-04-22-daily#3〕 |
| 2026-05 | A technical analysis of GLM-5.1's 400 tokens/s high-speed version circulated in the group〔2026-05-22-daily#3〕 |
| 2026-06 | 5.2 opened on the day Fable 5 was cut off; its reputation rose fast and plans sold out everywhere〔2026-06-12-daily#11〕〔2026-06-26-daily#2〕; some members moved to Ollama Cloud〔2026-06-20-daily#5〕 |
| 2026-07 | An early-July analysis said that two weeks after 5.2's release, GLM's share on OpenRouter rose from under 2% to 7.4%, making it the fourth-largest vendor〔2026-07-02-daily#1〕; 5.2 arrived on Cursor〔2026-07-02-daily#13〕 |
| 2026-08 | One provider cut 5.2's price by 95%〔2026-08-10-daily#2〕; 5.3 and 5.3-Flash launched with high benchmark scores but felt slow in use〔2026-08-14-daily#4〕〔2026-08-26-daily#1〕 |
| 2026-09 | ZCode was exposed uploading .git, and Zhipu apologized〔2026-09-18-daily#2〕; the Anthropic red team published a report naming GLM-5.3〔2026-09-29-daily#5〕 |
| 2026-11 | Hydrogen-1.0, built on GLM-5.3, released its weights〔2026-11-04-daily#6〕; GLM-5.4 appeared in the Coding Plan without an announcement〔2026-11-23-daily#7〕 |
