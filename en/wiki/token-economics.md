---
layout: wiki
title: Token Economics
wiki_id: token-economics
kind: concept
updated: 2027-01-01
permalink: /wiki/token-economics/
---

When the group talks about "token economics," it means all the math that revolves around per-token pricing: how far apart subscriptions and the API are, why bills go up even as unit prices fall, how much budget a company should give each employee, and how to get more work out of the same money. The discussions on this page start in mid-April 2026, and new numbers have come in almost every week. Several heavy users have posted daily usage on the order of a billion tokens, so quotas, resets and price cuts directly decide how much they can get done〔2026-06-09-daily#5〕〔2026-07-10-daily#6〕〔2026-07-17-daily#4〕. As of December 2026: subscriptions, converted at API prices, are still worth far more than they cost, but vendors differ a lot, and which one lasts longer keeps changing. In October several members thought the $200 Claude tier lasted longer than [Codex]({{ '/wiki/codex/' | relative_url }}) at the same price〔2026-10-05-daily#3〕; in December, after GPT-6.3 Astra launched, Codex's 3x usage seemed to go a long way for a while〔2026-12-13-daily#2〕; on the 20th members argued over whether the quota had already been cut in half〔2026-12-20-daily#1〕; and from the 21st Claude in turn had a limited-time quota boost of up to double (until January 3, 2027)〔2026-12-21-daily#1〕. Most of a heavy user's usage is cache reads〔2026-10-08-daily#4〕. One heavy user has already moved over 90% of their tasks to cheap models such as [GLM]({{ '/wiki/glm/' | relative_url }}) and [Qwen]({{ '/wiki/qwen/' | relative_url }})〔2026-09-02-daily#4〕. Companies, meanwhile, have shifted from encouraging more usage to setting budget caps〔2026-10-16-daily#9〕.

| Topic | Summary |
|---|---|
| Subscription or API | Heavy users live on subscriptions: converted at API prices, they are worth far more than the fee. In October several members thought the $200 Claude tier lasted longer than Codex at the same price〔2026-10-05-daily#3〕; in December, after GPT-6.3 Astra launched, Codex seemed to go a long way for a while〔2026-12-13-daily#2〕, but whether it was then cut in half is disputed〔2026-12-20-daily#1〕, and from the 21st Claude in turn had a limited-time quota boost of up to double (until January 3, 2027)〔2026-12-21-daily#1〕. Paying the API directly is something two members say they "can't afford"〔2026-11-24-daily#5〕〔2026-11-10-daily#9〕 |
| Where the bill goes | Over 90% of heavy users' usage is cache reads. They are cheap per token but drive the total bill, and they also inflate the usage numbers〔2026-10-08-daily#4〕〔2026-11-10-daily#9〕 |
| Cheap models | One heavy user has moved over 90% of tasks to cheap models such as GLM and Qwen〔2026-09-02-daily#4〕; whether this really saves money is still disputed |
| Corporate budgets | From June on, Meta, Tencent, Tesla, Microsoft, Accenture and others restricted use or cut quotas (mostly from news reports and screenshots)〔2026-06-12-daily#10〕〔2026-06-17-daily#1〕〔2026-07-02-daily#6〕〔2026-09-06-daily#7〕〔2026-10-16-daily#9〕 |
| Usage scale in the group | One member estimates a few billion tokens per person per month in this group, and upward of 10 billion for those running multiple accounts〔2026-11-10-daily#9〕; an indie developer says he uses 100–200 billion a month〔2026-11-23-daily#8〕 |
| Main disagreements | Will tokens get cheaper or more expensive; when will the subsidy window close; do cheap models really save money |

## Core Questions

### How far apart are subscriptions and the API

Bottom line: measured at API list prices, subscriptions give a lot of leverage, and the way heavy users in the group work is built on that gap. But the multiple varies by vendor and over time: in June's spreadsheet ChatGPT Pro came out ahead of Claude, and October's estimate had it the other way round.

| When | Estimate | Source |
|---|---|---|
| April | One member says Anthropic/OpenAI subscriptions cost about 1/30–1/40 of the API price | 〔2026-04-23-daily#8〕 |
| April | One Claude Code plan actually consumes about 20–25 times its price in API-equivalent usage | 〔2026-04-21-daily#7〕 |
| May | Claude's weekly quota dropped from about $2,000 to about $1,200 in API-equivalent value | 〔2026-05-07-daily#2〕 |
| June | A spreadsheet: Max 20x tops out around $8,000, the [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) Pro $200 tier around $14,000 | 〔2026-06-11-daily#8〕 |
| August | Top tier of the GLM coding plan, $60 ≈ $1,200 of API | 〔2026-08-24-daily#10〕 |
| September | An article citing SemiAnalysis estimates: maxing out the $200 ChatGPT Pro is worth about $14,000 and Max 20x about $8,000, a 40–70x subsidy | 〔2026-09-26-daily#3〕 |
| October | A shared estimate: $200 Claude ≈ $3,400/week, $200 Codex ≈ $1,700/week | 〔2026-10-05-daily#3〕 |

- **Claude's quota shrank in May**: one member noticed the weekly-quota cut above, and another called it "token inflation"〔2026-05-07-daily#2〕.
- **In July Codex was propped up by resets**: during the GPT-5.6 era Codex reset everyone's quota several times. One member said he could burn through a week's or even two weeks' quota in a day, and without resets one $200 account wasn't enough〔2026-07-15-daily#5〕〔2026-07-27-daily#16〕. In November a member asked why the resets had stopped, and another pointed out that the person in charge had changed〔2026-11-09-daily#15〕.
- **In October Claude was seen as lasting longer**: a shared estimate said that with caching, [GPT-6 Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) costs about 5 times as much as [Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}) and the gap in how long the quota lasts is about 10x; several members switched to Claude 20x〔2026-10-05-daily#3〕. Around the same time a member said the quota on GPT's $200 coding plan had been cut in half〔2026-10-05-daily#3〕.
- **In December Codex first went a long way, then came the dispute**: right after GPT-6.3 Astra launched, the digest said the 3x usage still "goes a long way"; in an AI-estimated table one member posted (not official figures), maxing out Pro 200 is worth about 23.7 times its annual fee〔2026-12-13-daily#2〕. On the 20th, one member converted at API prices and found that the Pro 200 weekly quota with 6.3 Astra had dropped from about $3,000 in the first two days to about $1,500, or from about three times Sol's to 1.5 times, and considered that a halving; three others also felt that consumption had gone up or that the same goal ran for less time. Another member thought the first day after launch had simply been overcounted: the official "3x" is measured against 6.2 Astra, and by the first member's own numbers $1,500 is exactly three times〔2026-12-20-daily#1〕. It has stayed unsettled since: on the 29th one member asked "Isn't Astra 3x, or was it 2x?"〔2026-12-29-daily#1〕, and on the 31st another held that "the numbers don't show any shrinkage"〔2026-12-31-daily#3〕.
- **In late December both vendors were being generous**: from the 21st Claude had a limited-time quota boost of up to double (until January 3, 2027), and one member estimated it might be 10–20 times better value than GPT〔2026-12-21-daily#1〕; on the 24th another said "I already can't use up Claude's 2x"〔2026-12-24-daily#8〕. From the 25th to the 29th Codex reset almost every day, with some unable to use it all and others hitting the bottom fast〔2026-12-25-daily#1〕〔2026-12-26-daily#1〕〔2026-12-27-daily#3〕〔2026-12-29-daily#1〕; on the 28th a Pro 200 member said it was "used up in half a day"〔2026-12-28-daily#2〕. The 30th was skipped and another reset came on the 31st〔2026-12-30-daily#1〕〔2026-12-31-daily#3〕, and on the afternoon of January 1, 2027 a member found it had reset yet again〔2027-01-01-daily#5〕.
- **A shared pool from December**: according to an [OpenAI]({{ '/wiki/openai/' | relative_url }}) support page relayed in early November, ChatGPT and Codex share one quota pool from December〔2026-11-01-daily#2〕. For details on all of the above, see [Subscriptions and Quotas]({{ '/wiki/subscription/' | relative_url }}).

In October one member measured it with data from his own four plans〔2026-10-08-daily#4〕:

| Plan (his tier) | Weekly API equivalent | Weekly equivalent tokens |
|---|---|---|
| SuperGrok (listed at $300, paid $100) | about $820 | about 1.4B |
| Codex ($500 tier) | about $820–1,370 | about 1.4B |
| [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) ($100 tier) | about $640–840 | about 1.9B |
| Ollama Cloud ($100 tier) | about $150–160 | about 8.0B |

- **Paying the API directly**: two members both say they "can't afford it." One used the roughly $200 of API credit that comes with a ChatGPT subscription to run Pro; a single task cost $312.75 and pushed the balance negative〔2026-11-24-daily#5〕. The other was talking about the Claude API〔2026-11-10-daily#9〕.

### Unit prices fell, so why are bills higher

Bottom line: the per-token price for a given level of performance really is falling, but tokens per task are rising faster. Some members also think frontier model prices haven't come down at all.

- **Unit prices are falling**: an article says GPT-4-class input prices fell from $30 to $0.30 per million tokens in two years〔2026-05-18-daily#1〕; an Epoch report puts the decline in token cost at equal performance at about 47% per quarter〔2026-09-26-daily#3〕.
- **Usage is rising faster**: a widely shared infographic compares a 2024 call of 2,000 tokens costing $0.02 with a 2026 agent task of 500,000 tokens costing $1.25, concluding "unit price down 75% × tokens per task up 250x = you pay more"〔2026-06-10-daily#16〕. Agent token consumption on OpenRouter has grown 14x since February〔2026-09-26-daily#3〕.
- **Newer models use more tokens**: one member compared Opus 4.8 with 4.7 and found about 1.5x the output and about 5x the input〔2026-06-09-daily#8〕; a member described [Kimi]({{ '/wiki/kimi/' | relative_url }}) K3's thinking as 3–5 times as long as other models'〔2026-07-20-daily#4〕; [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) costs about 2x per token and burns through tokens 2–3x as fast〔2026-06-09-daily#7〕.
- **[Multi-agent]({{ '/wiki/multi-agent/' | relative_url }}) setups multiply it**: a long article citing an [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) retrospective says a single agent calling tools repeatedly uses about 4 times the tokens of a plain chat, and multi-agent setups about 15 times; most of it goes to each sub-agent rereading the spec and state〔2026-10-18-daily#1〕.

### Caching: the bulk of the bill, and the padding in the numbers

Bottom line: over 90% of a heavy user's tokens are cache reads. They are cheap per token, but they set the total bill, and they also inflate the "burning billions a day" figures.

- **Share**: in October one member's cache hit rates across his four subscriptions ranged from 95.8% to 100%〔2026-10-08-daily#4〕. In July another member's stats showed 98.2% of a single day's 10.1B tokens were cache_read, because each call in gpt-5.6-sol's long loops reread about 156,000 tokens of context. His total of "19 billion in two days," though, later turned out to be tokscale double-counting in swarm mode; the official codex app stats showed only 2.5B for that day〔2026-07-11-daily#8〕.
- **It's where the savings are**: [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) Flash's October price list charges ¥0.02 per million for cache-hit input during off-peak hours, ¥1 for cache-miss input and ¥4 for output, doubled at peak hours〔2026-10-22-daily#3〕.
- **It can also bite**: from GPT-5.6 on, cache writes are billed at 1.25 times the uncached input price〔2026-07-12-daily#9〕; one Kimi October bill showed ¥328.41 for Context Caching against only ¥85.28 for model inference〔2026-10-25-daily#3〕; on Cerebras, cache reads still count fully toward TPM (tokens per minute), triggering 429 errors within minutes〔2026-09-04-daily#5〕.
- **The Claude API's 5 minutes**: according to an article dissecting Anthropic's S-1, the API's default cache lives only 5 minutes, so coming back after a pause of more than five minutes triggers a full-price reread costing $12–15〔2026-10-31-daily#8〕.
- **Padding in the numbers**: one member pointed out that a long session resends the whole context every time, so figures of 10 billion-plus tokens a month are "padded"〔2026-11-10-daily#9〕.

### How companies do the math

Bottom line: around May some companies were still competing over who used the most, and from June on large companies started setting caps one after another. Most of the table below comes from news reports and screenshots that members shared.

| When | Company | What they did |
|---|---|---|
| May | Meta, Disney | Disney launched a token dashboard; Meta's leaderboard was taken down because people were gaming it〔2026-05-09-daily#7〕 |
| May | Microsoft | A tweet said it canceled internal Claude Code licenses〔2026-05-21-daily#4〕 |
| May | Shopify | Unlimited tokens, use the best model〔2026-05-27-daily#11〕 |
| June | Meta | Sent a memo restricting use after AI costs reached billions of dollars〔2026-06-12-daily#10〕 |
| June | Tencent | A screenshot said the employee quota dropped from $2,000 to ¥3,000 a month〔2026-06-17-daily#1〕 |
| July | Tesla | A $200-per-week cap on employee AI spending〔2026-07-02-daily#6〕 |
| September | Microsoft | Reported to have set budget caps and lowered the cost of the default model〔2026-09-06-daily#7〕 |
| October | Accenture | Claude budget of $29 a month for some employees〔2026-10-16-daily#9〕 |

- **The gaps are orders of magnitude**: per Tomasz Tunguz's figures, the top 1% in the software industry spend $89k per person on AI, versus a median of $137〔2026-07-01-daily#6〕; one member relayed that the median US corporate AI spend is about $12 per person per month〔2026-08-31-daily#2〕.
- **Compare it with labor**: an article argues tokens should be compared with labor costs, not software costs, and two members agreed. The article's numbers: the author estimates the fully loaded cost of a mid-level engineer at a big US tech company at about $1,800/day; per Anthropic's IPO filing, the top 5% of enterprise users by Claude Code spend pay about $1,500/month, roughly $80/day, or about 4.5% of the labor cost〔2026-11-22-daily#8〕.
- **A turn toward cost discipline**: one member thinks software development is moving from "expensive models, unlimited use" to "tiered models + routing + caching + budget control"〔2026-06-17-daily#1〕.

### Cheap models and local deployment

Bottom line: cheap cloud APIs are so cheap that local deployment struggles to pay for itself. One heavy user has moved over 90% of tasks to cheap models, but whether cheap models really save money is disputed (see the section below).

- **The DeepSeek Flash math**: in May one member used about 7 billion tokens in a day, almost all cache hits, for a few hundred yuan〔2026-05-07-daily#1〕; in October someone spent ¥260.44 on 4 billion tokens, nearly all of it deepseek-flash〔2026-10-22-daily#3〕; another person's DeepSeek dashboard showed $38.12 for 2.67 billion tokens〔2026-10-30-daily#2〕.
- **Once prices were equalized, only two got used**: ZenMux priced more than 20 Chinese models at DeepSeek V4 Pro's price, and only DeepSeek and GLM saw real traffic〔2026-06-24-daily#2〕.
- **Local hardware is hard to pay off**: in June a member had GPT build a cost model: Gemma 4 31B in the cloud costs about $0.245/M tokens, less than the $0.42/M it would cost in electricity locally〔2026-06-04-daily#7〕. In October a member figured a 5090 would take about 300 years to pay for itself, or about ten years at 100% utilization, though he considered running it flat out unrealistic〔2026-10-02-daily#4〕. Another ran the numbers for a local V4.1 against DeepSeek's peak prices and concluded "you could grind on it till the end of time and never break even"〔2026-10-23-daily#2〕.
- **A counterexample**: in August a member ran Qwen 3.8 locally for three hours at about $0.15 of electricity; the same usage at V4 Flash's off-peak price would be about $1.47, with a 0% cache hit rate in this case〔2026-08-17-daily#3〕.
- **The break-even point for self-hosting**: a purported law-firm case study said self-hosting pays off once monthly API spend exceeds $20,000, and someone in the group flatly called it "a joke"〔2026-07-29-daily#1〕; in notes from AIE Shanghai, Techcombank put its break-even point at 83 billion tokens a month〔2026-11-14-daily#8〕.

## Key Numbers

| Number | Meaning (product / tier / basis) | When | Source |
|---|---|---|---|
| about 1B / week | One week of ChatGPT $100 Pro; the $200 tier is also about 1B, possibly because the dashboard doesn't apply the fast/ultra multipliers | 2026-07 | 〔2026-07-15-daily#5〕 |
| 62.9B / $54,700 | One member's total July usage and its API-price equivalent, mostly from subscriptions | 2026-07 | 〔2026-08-02-daily#11〕〔2026-07-17-daily#4〕 |
| 64B / month | One member's monthly usage | 2026-11 | 〔2026-11-14-daily#8〕 |
| $22 | Per merged PR for one member, at API prices, 90% Opus | 2026-05–07 | 〔2026-07-08-daily#15〕 |
| $38 | DeepSeek's average inference revenue per GPU per hour at off-peak prices, from a screenshot and a post relaying it | 2026-10 | 〔2026-10-20-daily#1〕 |
| 85.4% / 45.1% | Anthropic's gross margin on inference alone / after including training and research compute | H1 2026 | 〔2026-10-31-daily#8〕 |
| about 26.3% | Share left for salaries and day-to-day operations in the same period after also deducting cloud-channel revenue share | H1 2026 | 〔2026-10-31-daily#8〕 |
| $1,800 vs $80 | Daily fully loaded cost of a mid-level engineer at a big US tech company (author's estimate) vs daily spend of the top 5% of enterprise Claude Code users | Q3 2026 | 〔2026-11-22-daily#8〕 |
| about $550 | API-price equivalent of 8 hours of Fable 5.2 writing the web game Saltline, per the author himself | 2026-11 | 〔2026-11-11-daily#1〕 |

## Debates and Disagreements

### Will tokens get cheaper or more expensive

- **Those who think frontier tokens won't get cheap**: one member says cost and price are different things, and the cost of SOTA tokens isn't falling much〔2026-04-28-daily#3〕. Another member predicted in July that prices won't come back down thanks to Moore's law, and in August said the only trend right now is up; a third member agreed and suggested buying GPUs to run models locally〔2026-07-23-daily#9〕〔2026-08-23-daily#10〕.
- **Those who think tokens will become a commodity**: one member asked what manufactured product ever keeps getting more expensive, arguing that top-end unit prices may rise but overall value for money will keep improving〔2026-08-23-daily#10〕. Benedict Evans, in an interview, judged that models will become commodities〔2026-07-03-daily#8〕. When DeepSeek Flash hit 8T tokens in a day, someone in the group said outright that tokens are a commodity〔2026-08-03-daily#4〕.

### How long will the subscription subsidy window stay open

- **Those who think the window is closing**: in May a member argued that the subsidies are a pre-IPO phenomenon and that people should burn tokens while the window is open to get their workflows running end to end〔2026-05-23-daily#1〕. In September someone said the window for milking subsidies on personal subscriptions is "gradually closing"〔2026-09-26-daily#3〕. After Anthropic filed for its IPO, some worried about quality or quota cuts afterward〔2026-09-28-daily#2〕.
- **Those less worried**: in May a member countered that token prices for similar intelligence may also fall fast, so things could hold up after the subsidies end〔2026-05-23-daily#1〕. In November an indie developer still argued for covering the first 100 billion tokens with four vendors' subscriptions, at a fixed cost of a bit over a thousand dollars a month〔2026-11-23-daily#8〕.

### Do cheap models really save money

- **Those who say yes**: in September one heavy user said over 90% of his tasks had moved to cheap models, he felt no discomfort after canceling Claude, and "model intelligence is already in surplus"〔2026-09-02-daily#4〕. One member burned through his weekly quota in a few rounds with GLM, while with Flash the progress bar barely moved〔2026-08-09-daily#3〕.
- **Those who say no**: one member uses Opus 90% of the time, his teammates use Sonnet 90% of the time, and each merged PR comes out a bit over $20 either way〔2026-07-08-daily#15〕.
- **A different comparison**: after his Claude account was banned, one member switched to GLM, Codex and DeepSeek. His token volume stayed about the same, but he got roughly half as many tasks done, concluding that "opus + sonnet really are token-efficient." This compares Claude with non-Claude models, which are not all cheap models〔2026-11-10-daily#9〕.

### Can orchestration and multi-agent setups save money

- **Those who say no**: having Claude call Codex just burns quota on both sides at once, and the cache naturally misses〔2026-10-11-daily#4〕. The traditional /plan approach (Opus writes the plan, a cheap model implements it) costs 14% more than Opus working alone, because the cheap model has to read the code all over again〔2026-07-23-daily#10〕. Team setups cost 1.8–5.1 times as much as a single agent〔2026-10-18-daily#1〕.
- **Those who say yes**: the advisor tool lets a cheap model do the main work while an expensive model only gives a few hundred tokens of advice〔2026-06-09-daily#4〕. prewalk switches to a cheap model at the first edit, and the stencil blog claims it cut Opus 4.8 costs to 53%〔2026-07-23-daily#10〕.
- **Quality is another matter**: one member used ccswitch to hook Claude Code up to Codex models and felt it did better than Codex on its own, just burning tokens faster〔2026-10-11-daily#4〕.

### Can usage serve as a metric

- **Against**: an article points out that tokens are an input metric and naturally get gamed upward, and some employees already have agents run idle to pump up usage〔2026-05-13-daily#3〕. Another article argues for measuring how much of the token spend gets consolidated into reusable rules, distinguishing one-off deliverables from iterative loops〔2026-06-21-daily#1〕.
- **For**: one member advocates "token maxxing for yourself," arguing that many experiences only come from burning billions of tokens a day; two members seconded it〔2026-08-02-daily#11〕. The Road to a Trillion Tokens argues that since indie developers bear their own costs, steadily rising usage shows the loop pays for itself〔2026-11-23-daily#8〕.

## Practical Tips

- **Check the cache hit rate first**: one team's agent ran 700–1,000 times a week at about 1M tokens each, with a hit rate of only 5%〔2026-07-09-daily#15〕. Cross-model calls naturally miss the cache〔2026-10-11-daily#4〕; with the Claude API, don't pause for more than 5 minutes〔2026-10-31-daily#8〕.
- **Start a new thread on long tasks based on context length**: according to a usage survey a member had AI put together, in the GPT-5.6 era the official advice was to start a new thread once a long task reached 150,000–200,000 tokens of context, and a single input over 272K moved into a 2x input-price tier〔2026-07-12-daily#9〕. In September a member posted material showing that Astra inside Codex has no surcharge up to 1.05M, which doesn't apply on the API〔2026-09-08-daily#7〕.
- **Check which model sub-tasks use**: sub-tasks inherit the main session's model by default. One member had all 108 sub-tasks run on Fable and used up four Max accounts〔2026-07-08-daily#8〕.
- **Don't judge effort levels by per-call price alone**: in September tests of Astra, High scored close to xHigh at a lower price, and one member uses High as his everyday setting〔2026-09-08-daily#7〕. But another report says Medium got stuck in a loop for 122 turns while xHigh finished in 65, using fewer total tokens; this has yet to be reproduced〔2026-09-09-daily#11〕. One member warned that rework on lower settings can end up costing more〔2026-09-05-daily#4〕.
- **Tier your models**: in the GPT-5.6 era one member used Terra day to day and [Sol]({{ '/wiki/gpt-sol/' | relative_url }}) for complex tasks, and another relayed the online consensus: "Sol if you want smart, Luna if you want cheap"〔2026-07-12-daily#9〕. The division of labor in The Road to a Trillion Tokens is: a strong model sets the skeleton and does verification, cheap models handle high-concurrency execution, with periodic spot checks〔2026-11-23-daily#8〕.
- **Hand off the trajectory, not just the plan**: when switching to a cheap model, pass along the context already explored so it doesn't reread the code〔2026-07-23-daily#10〕.
- **Reduce the number of files each feature touches**: one member says a well-planned codebase takes very few tokens to work in; he had 68% of his quota left with nothing to spend it on, and joked that "you can measure how clean code is in tokens now"〔2026-10-16-daily#4〕.
- **Filter first when alert volume is high**: an article suggests that at very high volume, putting a dedicated small model in front of the agent to screen inputs matters more than making each call cheaper〔2026-08-05-daily#8〕.
- **Check how the stats are counted**: tokscale double-counts in swarm mode〔2026-07-11-daily#8〕; whether dashboard token counts include the fast/ultra multipliers, nobody in the group could say for sure〔2026-07-10-daily#6〕〔2026-07-15-daily#5〕.
- **Watch out for bundled API credit**: the API credit that comes with a subscription can be driven negative by a single task〔2026-11-24-daily#5〕.
- **Be skeptical of compression tricks**: a "semi-classical Chinese" mode drew the objection that "classical Chinese doesn't actually use fewer tokens"〔2026-07-03-daily#3〕; Caveman's input proxy reports saving 33.2% of input tokens across 54 Claude Code tests〔2026-08-22-daily#6〕; pxpipe, which renders text as images, was questioned by members〔2026-07-04-daily#5〕.

## Timeline

| Month | Main changes |
|---|---|
| 2026-04 | The group discussed Chinese coding plans losing money on every user every month, and someone predicted coding plans would shrink〔2026-04-21-daily#7〕 |
| 2026-05 | Someone used 7 billion DeepSeek Flash tokens in a day for just a few hundred yuan〔2026-05-07-daily#1〕; a member noticed Claude's weekly quota had shrunk, and another called it "token inflation"〔2026-05-07-daily#2〕; a tweet said Microsoft canceled internal Claude Code licenses〔2026-05-21-daily#4〕 |
| 2026-06 | Fable 5 released〔2026-06-09-daily#5〕; reports said Meta restricted employee token usage〔2026-06-12-daily#10〕, and a screenshot showed Tencent cutting employee quotas〔2026-06-17-daily#1〕 |
| 2026-07 | Reports said Tesla capped employee AI spending at $200 a week〔2026-07-02-daily#6〕; Codex reset everyone's quota several times, and one member likened the frequent resets to high-pressure livestream sales tactics〔2026-07-15-daily#5〕〔2026-07-27-daily#16〕 |
| 2026-08 | DeepSeek V4 Flash 0731 hit 8T tokens in a day on [OpenCode]({{ '/wiki/opencode/' | relative_url }}), and a member said "tokens are a commodity"〔2026-08-03-daily#4〕 |
| 2026-09 | A heavy user said over 90% of his tasks had moved to cheap models〔2026-09-02-daily#4〕; reports said Microsoft set token budget caps for employees〔2026-09-06-daily#7〕; Anthropic filed for its IPO〔2026-09-28-daily#2〕 |
| 2026-10 | A shared estimate said $200 Claude lasts longer than Codex at the same price, and several members switched to Claude〔2026-10-05-daily#3〕; Accenture cut some employees' Claude budget to $29 a month〔2026-10-16-daily#9〕 |
| 2026-11 | The Road to a Trillion Tokens argued for covering the first 100 billion tokens with subscriptions and relying on cheap models after that〔2026-11-23-daily#8〕 |
| 2026-12 | After GPT-6.3 Astra launched, members argued over whether the Codex quota had been cut in half〔2026-12-20-daily#1〕; from the 21st Claude had a limited-time quota boost of up to double (until January 3, 2027)〔2026-12-21-daily#1〕; from the 25th to the 29th Codex reset almost every day, and once more on the 31st〔2026-12-25-daily#1〕〔2026-12-26-daily#1〕〔2026-12-27-daily#3〕〔2026-12-28-daily#2〕〔2026-12-29-daily#1〕〔2026-12-31-daily#3〕 |
