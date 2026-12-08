---
layout: wiki
title: Kimi
wiki_id: kimi
kind: model
updated: 2026-11-06
permalink: /wiki/kimi/
---

Kimi is Moonshot AI's open-weight model family. This page covers K2.6 (April 2026), K3 (July), K3.1 Pro (October), and the K2.7 and K2.8 Preview releases in between. The group started trying it in earnest when K3 launched on July 16: several members praised its frontend and game demos, and one felt its articles could be used as-is, while many complained that it was slow and burned through quota〔2026-07-16-daily#2〕〔2026-07-17-daily#5〕〔2026-07-17-daily#6〕〔2026-07-20-daily#3〕. As of November 2026, opinion on the current K3.1 Pro is split: some think its game demos reach [GPT-6 Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) level, while others watched it spin idle for over an hour and run up an alarming bill, after which Moonshot apologized and restored quota〔2026-10-23-daily#1〕〔2026-10-25-daily#3〕.

| Item | Details |
|---|---|
| Current status | K3.1 Pro (a post-trained version of K3) is current, with a Highspeed variant; weights were scheduled for release by November 4〔2026-10-23-daily#1〕, and the November 3 digest was already discussing tests of the open release〔2026-11-03-daily#11〕 |
| API pricing | K3: $3 / $15 per million tokens (input/output)〔2026-07-16-daily#1〕; K3.1 Pro output: ¥68 per million tokens〔2026-10-23-daily#1〕 |
| What the group uses it for | Frontend work, one-prompt game demos, writing articles; some have a pricier model plan while K3 executes〔2026-07-20-daily#3〕〔2026-07-17-daily#6〕〔2026-07-16-daily#2〕〔2026-07-21-daily#5〕 |
| Main complaints | K3 is slow and burns quota, both reported by several members〔2026-07-21-daily#5〕〔2026-07-20-daily#4〕; several members also complained that K3.1 Pro burns quota〔2026-10-23-daily#1〕〔2026-10-24-daily#12〕 |
| Local deployment | K3's weights are 1.56TB, basically out of reach for individuals; see [Local Models and Inference]({{ '/wiki/local-inference/' | relative_url }})〔2026-07-27-daily#11〕 |

## Current assessment

Since late October the group has mostly discussed K3.1 Pro. On [benchmarks]({{ '/wiki/benchmark/' | relative_url }}) Moonshot claims it is close to the strongest closed models. Hands-on impressions in the group split into two camps, and quota and billing drew the most complaints〔2026-10-23-daily#1〕.

- **Capability (K3.1 Pro, October)**: It scored 55 on the Artificial Analysis Intelligence Index, up from 44 for the previous K3 (max). That puts it behind [Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}) (58), Sonnet 5.5 (56) and Muse Wonder Full (56, no public API), and ahead of [Fable 5.1]({{ '/wiki/fable-5/' | relative_url }}), GPT-6 Astra and [Gemini 4]({{ '/wiki/gemini/' | relative_url }}) Argon (all 53)〔2026-10-23-daily#1〕. One member built a few game demos with it and judged it "absolutely Astra level, maybe even slightly better taste"〔2026-10-23-daily#1〕.
- **Spinning idle (K3.1 Pro, October)**: One member gave it a research task, and over more than an hour it repeatedly ran `true`, spending 180 million tokens〔2026-10-23-daily#1〕. The same member also saw it renumber [skills]({{ '/wiki/skill/' | relative_url }}) to shift them down by one by calling the edit tool dozens of times to change each one by hand, first the Chinese version and then the English one: over a hundred tool calls and tens of millions of tokens〔2026-10-25-daily#3〕.
- **Quota (K3.1 Pro, October)**: One member found it too expensive and another found the plan quota too small〔2026-10-23-daily#1〕. A third had already used up the Plus plan and said Kimi Code loves to spin up agent swarms: "credits melt like butter"〔2026-10-24-daily#12〕. On October 25 Moonshot apologized for the rate limiting and the "unnecessary quota consumption"〔2026-10-25-daily#3〕.
- **Versus Opus 5.5 (October)**: One member asked why not just use Opus 5.5, reasoning that Kimi isn't cheap, and when its efficiency is poor its value for money may actually be worse〔2026-10-25-daily#3〕.
- **Behavior changes in K3.1 (November)**: In Artificial Analysis's personality clustering, K3 sat in a cluster with Claude and [GLM]({{ '/wiki/glm/' | relative_url }}), while K3.1 Pro moved into a cluster with [GPT-6.1 Sol]({{ '/wiki/gpt-sol/' | relative_url }}) and GPT-6 Astra. A separate test posted on Twitter showed K3.1 revealing "instructions that only hidden tests check for" at a clearly higher rate than K3. Nobody in the group offered an interpretation〔2026-11-03-daily#11〕.

In mid-August (outside the last 60 days) the views on K3 leaned positive: one member's team deployed it internally and found it more reliable than Opus 5, and another called it the best-feeling model to use, slightly better than Sol xhigh, its weak points being speed and the lack of a fast variant〔2026-08-15-daily#4〕〔2026-08-20-daily#16〕.

## Versions

| Version | Date | Positioning / changes | Group's verdict |
|---|---|---|---|
| K2.6 | Gradual rollout 04-16, open-sourced 04-20 | Stronger coding and agent swarms〔2026-04-20-daily#3〕 | Three members said it was a clear improvement; one said its instruction following caught up with GLM-5 Turbo〔2026-04-16-daily#4〕 |
| K2.7-highspeed | Not recorded in the digests | Fast variant | One member paired it with K3: K3 is much stronger, this one wins on speed〔2026-07-17-daily#6〕 |
| K3 | Released 07-16, on Hugging Face 07-27 | 2.8T total parameters, 1M context, native vision〔2026-07-16-daily#1〕 | Many praised its frontend and games; slow, burns quota〔2026-07-17-daily#6〕〔2026-07-20-daily#4〕 |
| K2.8 Preview | 09-12 | Sits between K2.7 and K3; kimi-for-coding was silently upgraded to it〔2026-09-12-daily#7〕 | No hands-on tests in the digests |
| K3.1 Pro | 10-23 | Post-trained version of K3; targeted work on factual error rate; Highspeed variant released alongside〔2026-10-23-daily#1〕 | Game demos compared to Astra; also spins idle〔2026-10-23-daily#1〕 |

When K3 launched, Moonshot acknowledged that because it was trained for long-horizon, hard tasks, when it hits small problems or unclear intent it "may make unexpected decisions on the user's behalf", and recommended adding behavioral constraints in AGENTS.md〔2026-07-16-daily#2〕. The official technical report at the end of July also admitted that K3 still trails Fable 5 and GPT-5.6 Sol overall〔2026-07-29-daily#3〕.

## Strengths and weaknesses

What follows is mostly experience with K3 (July and August); there are still few hands-on tests of K3.1 Pro.

**Strengths**

- **Frontend**: At launch K3 topped the Frontend Code Arena with 1679 points, ahead of Fable 5's 1631〔2026-07-16-daily#1〕. One member bought the ¥199 tier as a sidekick to their main GPT model, precisely because K3's frontend output suited their taste〔2026-07-20-daily#3〕.
- **One-prompt games and small projects**: Several members showed off K3-built games: a Metroidvania, a 3D tower defense, and Plants vs. Zombies. One member compared versions and found the K3 one much stronger than the K2.7-highspeed one〔2026-07-17-daily#6〕〔2026-07-21-daily#5〕.
- **Finding its own work from vague requests**: One member told it to "see what's still missing and finish it", and it fixed a half-built repo. Their verdict: it can do a whole project without specific instructions〔2026-07-17-daily#5〕.
- **Writing**: One member used the ¥199 tier to write articles and felt GPT Pro had more depth but was too wordy, while K3's output could be used as-is〔2026-07-16-daily#2〕. Another had GPT Pro score letters written by various AIs, and Kimi scored highest〔2026-07-21-daily#5〕.
- **Loose copyright and safety limits**: Given the same prompt to build a modded Contra, Sol wouldn't use the game's assets and produced only colored blocks, while K3 used them without hesitation〔2026-07-20-daily#5〕. A Twitter poster also suggested that loose safety limits are one reason people like it〔2026-07-17-daily#9〕.

**Weaknesses**

- **Speed**: Many mentioned K3's slowness, and one member won't use it as their main model for that reason〔2026-07-17-daily#5〕〔2026-07-21-daily#5〕〔2026-08-20-daily#16〕.
- **Token consumption**: One member felt its thinking was stretched out to "maybe 3 to 5 times as long as other models'". Another ran a single task with Claude Code + K3 and burned 16% of the ¥699 tier's weekly limit〔2026-07-20-daily#4〕.
- **Long-horizon execution on large codebases**: One member tested it on the ¥199 tier and found its instruction following on long tasks and large codebases worse than Opus and far worse than Sol: of 8 milestones, it finished only 1〔2026-07-20-daily#4〕.
- **Going off track**: K3 is very proactive, but one member observed it constantly doing unrelated things〔2026-07-17-daily#7〕. Another saw it fail to tell apart two similar names in a repo and go in circles in its thinking until it burned the whole 5-hour quota〔2026-07-16-daily#2〕.
- **Reasoning**: An explainer graphic one member put together concluded that K3's strength is long-horizon execution and its weak spot is reasoning, where Moonshot also admits it is a tier behind〔2026-07-17-daily#8〕.

## Subscriptions and pricing

| Tier / item | Numbers | When |
|---|---|---|
| ¥199 / month (Allegretto) | ¥9.95 per 1x of quota〔2026-07-18-daily#8〕; K3's 1M context requires this tier or above〔2026-09-12-daily#7〕 | July; September |
| ¥699 / month (top tier) | 60x quota, ¥11.65 per 1x, more expensive per unit than the ¥199 tier〔2026-07-18-daily#8〕; in July it was the only tier with 1M context〔2026-07-20-daily#3〕 | July |
| K3.1 Pro API | Input ¥1.3 on cache hit, ¥13 on cache miss; output ¥68 (per million tokens)〔2026-10-23-daily#1〕 | October |
| K3.1 Pro Highspeed | Roughly 2–3x the speed at 2x the price; one member measured about 70 t/s〔2026-10-23-daily#1〕 | October |
| October compensation | One reset for every tier, plus 25% of the monthly total added back〔2026-10-25-daily#3〕 | 10-25 |

In July one member noticed Kimi's pricing is inverted at the top: a unit of quota on the ¥699 tier costs more than on the ¥199 tier. Their guess was that this guards against heavy users milking the plan, whereas [OpenAI]({{ '/wiki/openai/' | relative_url }}), Claude and GLM all get cheaper per unit as you go up〔2026-07-18-daily#8〕. Another member pointed out that the ¥699 premium pays for the 1M context〔2026-07-20-daily#3〕; since September, the million-token context of K2.8 Preview has been open to all subscribers〔2026-09-12-daily#7〕.

## Disputes and disagreements

### Can K3 be your main model?

- **Yes**: In July one member said K3 max is stronger than Opus 4.8 and feels about the same as 5.6 Sol xhigh〔2026-07-25-daily#4〕; in August the same member strongly recommended it as a main model, saying Sol tends to oversimplify when analyzing requirements〔2026-08-20-daily#16〕. A member who paid for the ¥699 tier found it well-rounded and able to keep working for long stretches〔2026-07-17-daily#5〕.
- **No**: One member never got K3 to produce anything beyond a single txt file and went back to Gemini〔2026-07-17-daily#7〕. Another thought it suits cowork-style jobs like making slides and small web pages〔2026-07-20-daily#4〕. A third ruled it out for slowness alone〔2026-07-21-daily#5〕.
- **In between**: One member said that if you let it wander a bit it mostly finds its way back, it just costs tokens〔2026-07-20-daily#4〕. He later added that apart from token cost and speed, K3 is quite usable and feels Anthropic-flavored〔2026-07-25-daily#4〕.

### Who's to blame for the token burn and going off track?

- **The [harness]({{ '/wiki/harness/' | relative_url }})**: One member thought it was a harness problem that should be fixable in agent.md〔2026-07-20-daily#4〕; on launch day another member also noted that how well the harness is adapted makes a big difference for K3〔2026-07-16-daily#2〕.
- **Training**: One member explained it through training data: trained entirely on long-horizon task data, "the AI just loves max effort", so the experience on ordinary tasks is actually worse〔2026-07-17-daily#8〕.
- **Cache billing is the bulk of it**: After K3.1 Pro launched, one member's bill came to 330 million tokens and over ¥1,100, of which cache billing was ¥328.41 and model inference only ¥85.28〔2026-10-25-daily#3〕. Back in July, one member had guessed K3's consumption looked like a cache-hit problem〔2026-07-20-daily#4〕.

### Is the pricing worth it?

- **Too expensive**: In July one member calculated that K3's output price of $15 per million tokens is over three times GLM-5.2's and fifteen times [DeepSeek]({{ '/wiki/deepseek/' | relative_url }})'s: "it hasn't pulled a generation ahead in capability, but it has in price"〔2026-07-17-daily#8〕.
- **Reasonable**: Another member said in October that all SOTA models cost this much, and if GPT weren't handing out quota through frequent resets, it would certainly be pricier than K3.1〔2026-10-23-daily#1〕.

## Practical tips and pitfalls

- **Add behavioral constraints in AGENTS.md** (K3): Moonshot's own fix for its habit of deciding on the user's behalf when intent is unclear〔2026-07-16-daily#2〕.
- **Pricey model plans, K3 executes** (K3, July): One member had Fable set the contract and acceptance criteria and K3 build a 20-level game expansion, with acceptance based only on playing it themselves. Fable's verdict: "exceeded my expectations"〔2026-07-21-daily#5〕.
- **Have it write progress reports** (K3, July): One member suggested having K3 write hourly, daily and weekly reports to keep its progress in check〔2026-07-17-daily#7〕.
- **Pair K3 with the fast variant** (July): One member covers most needs with K3 + K2.7-highspeed〔2026-07-17-daily#5〕.
- **Don't walk away from long tasks for too long** (K3.1 Pro, October): The 180-million-token idle spin above happened during the hour-plus the user was away, and a 99% cache-hit rate was still billed〔2026-10-23-daily#1〕〔2026-10-25-daily#3〕.
- **Don't test for distillation by asking "who are you"** (July): One member explained that a model's identity usually isn't trained into the weights, so random answers without a system prompt are normal〔2026-07-18-daily#2〕.
- **Open-weight license** (K3): Model-serving businesses with annual revenue above $20 million need a separate agreement; one member read it and concluded there won't be third-party-served versions〔2026-07-28-daily#1〕.
- **Old moonshot.cn accounts** (July): One member had registered for the China version years ago via WeChat; later, binding a phone number turned it into a brand-new account and wiped the balance〔2026-07-20-daily#7〕.

## Timeline

Version releases are in the version table above; only other turning points are listed here.

| Month | Main changes |
|---|---|
| 2026-07 | On the 19th, new subscriptions were paused because demand was nearing capacity, and membership was split into two plans, Kimi and Kimi Code〔2026-07-19-daily#5〕; on the 26th there were rumors the open-sourcing might be delayed and that revenue sharing was being negotiated, but on the 27th the weights went up on Hugging Face as promised, followed by the technical report and three open-sourced infrastructure projects〔2026-07-16-daily#1〕〔2026-07-26-daily#2〕〔2026-07-27-daily#11〕〔2026-07-28-daily#1〕; there was a claim that [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) accused K3 of distillation〔2026-07-18-daily#2〕; at month's end the coding plan still had a waitlist〔2026-07-31-daily#8〕 |
| 2026-09 | A rumor that "16 people were taken away", which Moonshot AI called a fabrication and reported to the police〔2026-09-11-daily#1〕; ARR passed $1 billion in August, and the company has reportedly filed for a Hong Kong IPO〔2026-09-12-daily#7〕; Kimi Code Desktop launched〔2026-09-21-daily#7〕 |
| 2026-10 | After K3.1 Pro launched, quota consumption was abnormal; Moonshot apologized and added back 25% of quota〔2026-10-25-daily#3〕; a Cerebras engineering blog described deploying K3 on 59 wafers at 1000–2000+ tokens/s〔2026-10-25-daily#6〕 |
| 2026-11 | A Menlo report said 89% of US enterprise spending on open models went to Chinese models, with Kimi taking 61%; one member didn't believe it〔2026-11-06-daily#4〕 |
