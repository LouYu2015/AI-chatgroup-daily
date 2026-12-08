---
layout: wiki
title: AI in the Enterprise
wiki_id: enterprise-ai
kind: concept
updated: 2026-11-19
permalink: /wiki/enterprise-ai/
---

This page covers how companies use AI internally: which tools they buy, how much quota employees get, whether usage is mandated and tied to performance reviews, and the compliance and organizational friction along the way. As early as April 2026 a group member was complaining about the approval process for his company's [Cursor]({{ '/wiki/cursor/' | relative_url }}) quota〔2026-04-15-daily#9〕, and since then almost every month has brought news of a big company capping, banning or ranking AI usage〔2026-05-28-daily#14〕〔2026-06-19-daily#1〕〔2026-07-03-daily#6〕. Members have also shared their own experience pushing AI inside their teams〔2026-04-22-daily#16〕〔2026-06-15-daily#6〕. As of November 2026 the rough trajectory looks like this. In the first half of the year some companies encouraged heavy use with no cap〔2026-05-27-daily#11〕, while quota approvals and cost pressure had already appeared elsewhere〔2026-04-15-daily#9〕〔2026-05-26-daily#11〕. From June onward, public reports of caps and quota cuts became more frequent〔2026-06-17-daily#1〕〔2026-07-02-daily#6〕〔2026-10-16-daily#9〕. According to one member, larger companies buy only API access for compliance reasons and do not let employees use personal subscriptions〔2026-11-19-daily#3〕. On results, the several surveys forwarded to the group all show that most companies have yet to see a clear financial return〔2026-05-16-daily#2〕〔2026-08-20-daily#13〕.

| Topic | Summary |
|---|---|
| How companies buy | According to one member, large companies mostly go through the API (discounted, billed by usage) because subscriptions can't pass compliance; small companies can buy a team plan〔2026-11-19-daily#3〕〔2026-05-02-daily#5〕; some large companies have employees pay up front and get reimbursed〔2026-06-17-daily#1〕 |
| Quotas | More and more companies are moving from "no cap" to caps per person, per week or per department, with approval needed for overages〔2026-07-02-daily#6〕〔2026-10-16-daily#9〕 |
| Mandates and reviews | Some companies write AI usage into performance reviews; one shut down its leaderboard after employees gamed usage〔2026-10-05-daily#7〕〔2026-05-28-daily#14〕 |
| Results | Survey data: 88% of organizations use AI regularly, 39% say it has affected EBIT〔2026-08-20-daily#13〕 |
| Main obstacles | Data retention and compliance, cost, and nobody in the organization with authority to decide〔2026-06-10-daily#6〕〔2026-06-19-daily#1〕〔2026-10-23-daily#6〕 |
| Main disagreements | Whether runaway costs are Claude's fault or the way it's used; whether AI adoption needs the top boss or can come bottom-up; whether usage can serve as a metric |

## Core questions

### What companies buy and through which channel

Bottom line: according to one member, larger companies mostly procure through the API; some route every AI call through a gateway and log it; and the models and tools available are largely determined by the cloud vendor and compliance requirements, not by employee preference.

| Route | Examples from the group |
|---|---|
| Build a unified entry point | In April a member was setting up an AI sandbox for his company and wanted to use a single OpenRouter key to reach both Chinese and overseas models; after other members pressed him with questions he said he "probably won't use it after all," and someone suggested checking the model catalog in his cloud vendor's AI Foundry first〔2026-04-18-daily#4〕〔2026-04-19-daily#5〕 |
| Log everything through a gateway | In May a member suggested companies build a gateway that logs every AI call, and another member said his company already does this〔2026-05-02-daily#5〕; AI gateways and PII redaction also came up in April〔2026-04-19-daily#6〕 |
| M365 [Copilot]({{ '/wiki/copilot/' | relative_url }}) only | When a company only provides M365 Copilot, employees can still build agents at three levels: Agent Builder, Copilot Studio and the Microsoft 365 Agents SDK〔2026-04-19-daily#6〕 |
| Resale through cloud platforms | In late July a member forwarded news that [Claude Opus 5]({{ '/wiki/claude-opus/' | relative_url }}) had launched on the international version of Microsoft Foundry; members explained it serves Chinese companies operating overseas, with servers located abroad〔2026-07-27-daily#9〕 |
| Domestic office agents | Alibaba plans to fold Wukong and MuleRun into QoderWork〔2026-07-02-daily#8〕; in August an article said Tencent's WorkBuddy was the fastest to reach one million daily active users〔2026-08-03-daily#7〕 |

- **Why large companies can only buy the API**: In November @80-HD explained that data from personal plans may be used for training, while enterprises need zero data retention (ZDR). [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) doesn't sell subscriptions to large companies, so they have to go through the API, and the same goes for [OpenAI]({{ '/wiki/openai/' | relative_url }})〔2026-11-19-daily#3〕. In June a member suggested a company would save money by opening a few subscription accounts, and another member replied that the main reasons against it are compliance and control〔2026-06-17-daily#1〕. Yet the same screenshot showed ByteDance using a "pay up front, get reimbursed later" approach〔2026-06-17-daily#1〕.
- **Vendors' enterprise pricing is shifting**: In May a member revealed that OpenAI was considering a new enterprise subscription model. Until then it had been $20/seat plus usage-based billing for [Codex]({{ '/wiki/codex/' | relative_url }}), and he guessed the new model would "most likely still be something like $100"〔2026-05-27-daily#8〕. At DevDay in September, OpenAI announced that Codex Enterprise natively supports open-weight models such as [GLM-5.3]({{ '/wiki/glm/' | relative_url }}) Flash and [Kimi]({{ '/wiki/kimi/' | relative_url }}) K3, with that spending counting toward a company's OpenAI committed spend〔2026-09-29-daily#4〕. Claude Tag, released in August, is billed by API usage〔2026-08-10-daily#1〕.
- **Companies are mixing in cheaper models**: In July the WSJ reported that US companies had started mixing cheaper models (including Chinese ones) alongside OpenAI and Anthropic〔2026-07-25-daily#6〕. In November, per a Menlo Ventures report as relayed in a Yicai (a Chinese financial news outlet) news flash, 89% of US enterprise spending on open-weight models went to Chinese models: Kimi 61%, [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) 15%, GLM 11% (the news flash didn't specify the denominator). One member didn't believe Kimi's 61% share; another guessed it was propped up by Kimi's higher per-token price〔2026-11-06-daily#4〕.

### Budgets and quotas: from "use more" to "use less"

Bottom line: in April and May some companies encouraged heavy use, while others already required quota approvals and token thrift. From June, caps showed up more often in news reports and members' own accounts. Restrictions range from an overall budget and per-person monthly quotas to "cheap model by default, with a warning when you pick an expensive one."

| Company | When | Policy | Source |
|---|---|---|---|
| A member's company | April | Cursor at $120 per person per month; going over $200 requires a department head's approval | Member's own account〔2026-04-15-daily#9〕 |
| Uber | May | The CTO said the entire 2026 [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) budget had been burned through by April | Interview screenshot〔2026-05-26-daily#11〕 |
| Shopify | May | No token cap, use the best model | Shared by the CTO〔2026-05-27-daily#11〕 |
| Tencent | June | Cut from $2000 a month (billed by actual tokens) to ¥3000, tiered between ¥1000 and ¥5000 | Screenshot〔2026-06-17-daily#1〕 |
| ByteDance | June | Pay up front and get reimbursed; $1000 a year for technical roles, $300 for others | Same screenshot〔2026-06-17-daily#1〕 |
| Tesla | From July 6 | $200 per person per week, approval needed beyond that; xAI beta versions excluded | The Information〔2026-07-02-daily#6〕 |
| Accenture | From October 1 | Central Claude budget of $29 a month for some employees; beyond that, go to the project team | 404 Media〔2026-10-16-daily#9〕 |

- **How members' companies ration it**: In May one company sent a mass email asking employees to go easy on Codex〔2026-05-23-daily#7〕. In July a member said his company nudges him to switch to a cheaper model whenever he uses Opus〔2026-07-14-daily#17〕. In October a member said his company sets AI quotas per organization rather than per person〔2026-10-05-daily#7〕. In November a member said that at work he can only use Sonnet by default: "At home I eat abalone and sea cucumber every day; at the office all I get is a boxed lunch of three dishes and a soup"〔2026-11-19-daily#3〕.
- **When the quota runs short**: In October a member said he knows people in the US who pay for Claude Code out of pocket to use at work, "and not just one," and the same happens in China〔2026-10-01-daily#10〕. In July one member simply skipped the company quota and paid for Codex himself〔2026-07-14-daily#17〕.
- **Token-billed quotas don't go far**: A member pointed out that Tencent's earlier $2000 quota, billed by actual tokens, didn't stretch as far as a $200 subscription〔2026-06-17-daily#1〕. In October a member gave an example: spending $500 of company money and 18 hours of runtime just to find out which of eight feature gates crashes the product when turned on〔2026-10-16-daily#9〕.

### Mandated use and performance reviews

Bottom line: quite a few companies treat "using AI" as a goal in itself, which has two side effects: people inflate their usage, and employees get squeezed between "use more" and "review everything properly."

- **Top-down mandates**: In April a member said his boss required that "everything be tried with AI first, otherwise it's not in line with company strategy"〔2026-04-15-daily#9〕. At Shopify, employees who switch to smaller models to save money get told to switch back〔2026-05-27-daily#11〕.
- **Low usage counts against you**: In October a member mentioned a company that demands careful review of AI-written PRs while also penalizing low AI usage in performance reviews. Another member said all he can do is glance at each file and deal with breakage when it happens, but if he uses AI less he worries about his review, so he's caught both ways〔2026-10-05-daily#7〕.
- **Leaderboards get gamed**: In May Amazon shut down its internal AI usage leaderboard, Kirorank. Senior Vice President Dave Treadwell said employees were "deliberately using AI to make themselves look good at AI," and Meta had seen something similar〔2026-05-28-daily#14〕. For more on inflated usage and usage rankings, see [Tokenmaxxing]({{ '/wiki/tokenmaxxing/' | relative_url }}).
- **Assessing employees' AI skills**: In October a member questioned whether products of this kind meet any real need; @80-HD argued that what they sell is relief for the boss's anxiety about "not knowing whether the money spent on AI for employees is doing anything"〔2026-10-07-daily#12〕.

### Results and data

Bottom line: the public data points both ways. Vendors and individual companies report big jumps in output, while cross-industry surveys show most companies haven't seen a financial return. Members' first-hand accounts are few and scattered.

- **More output, more problems**: At Shopify, month-over-month growth in PR count rose from 10% to 30%, and AI-written code had a lower error rate per line, but the absolute number of bugs went up and CI/CD needed to be rebuilt〔2026-05-27-daily#11〕.
- **Concentrated in a few people**: In October an enterprise observation forwarded to the group claimed that 10% of employees accounted for 90% of the gains in AI productivity and token usage, and that training didn't change this distribution; a member questioned how that ratio was calculated〔2026-10-28-daily#10〕. In July a member said his company had looked at usage and "most people are just messing around," but one ad-buying team built an AI-managed ad-placement agent that doubled placement volume while still meeting its ROI targets〔2026-07-14-daily#17〕.
- **Replacing staff backfired**: In June a tweet claimed that after Ford replaced many senior engineers with AI it was forced to hire back several hundred people, and it had 51 recalls in the first half of the year〔2026-06-30-daily#5〕.
- **Data agents are hard**: In August a member described how traditional companies build agents that answer questions about their data in natural language. The hardest part is that the boss demands 100% accuracy; after the team finally reached 85% and explained why that was reasonable, the boss got sidetracked again by a feel-good hype article〔2026-08-19-daily#10〕.
- **Built but never launched**: In October an article forwarded to the group described a company that used AI to rewrite its internal CRM. A few people worked on it for several months and it never went live. The quoting module had the most problems, and the root cause was that nobody could clearly state the pricing rules in the first place〔2026-10-23-daily#6〕.

### Obstacle one: compliance and data security

Bottom line: when companies ban or restrict a model, the public reasons are mostly data retention, [export controls]({{ '/wiki/export-control/' | relative_url }}) and security risk; some members think cost is the real reason.

- **Data retention**: In June The Verge reported that Microsoft restricted employee use of Fable because [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) has to retain prompts and outputs for up to 30 days to run safety classifiers and doesn't support zero data retention〔2026-06-10-daily#6〕. The same day, a member said his company had also stopped using Fable; the digest didn't give the reason〔2026-06-10-daily#6〕.
- **Export controls**: In June JPMorgan Chase cut off Claude access for its Hong Kong employees; Goldman Sachs had done the same in May〔2026-06-19-daily#1〕.
- **High-risk software lists**: On July 3, GeekPark (a Chinese tech media outlet) learned from Alibaba insiders that Alibaba had put Claude Code on its list of high-risk software, banning employees from using it in the office environment from July 10 and recommending Qoder instead; members pointed out that people had been "using it on the sly" before that anyway〔2026-07-03-daily#6〕. In October another member said his company's IT checks for it, and Claude Code counts as a high-risk tool there〔2026-10-01-daily#10〕.
- **Internal permissions**: In July a member's company blocked all personal GitHub repos〔2026-07-06-daily#20〕. In August a member said getting permissions for a single bot at his company took many rounds of fighting〔2026-08-10-daily#1〕.
- **Knowledge leaking out**: In July Satya Nadella described a "reverse information paradox": employees' prompts, tool calls and corrections may end up helping model vendors improve their products, so he urged companies to keep what they learn in their own hands〔2026-07-12-daily#12〕.

### Obstacle two: organization and people

Bottom line: when the group talks about organizational friction, the phrases that keep coming up are "the top boss" and "who gets to decide." Tools aren't the bottleneck; what's missing is someone with authority to make the call and own the outcome.

- **Fear among those who benefit from the status quo**: In June a member pointed out that AI will restructure how a company distributes rewards, and the people who benefited from the old arrangement tend to be very afraid〔2026-06-15-daily#6〕.
- **Slow to roll out**: One member said it takes his team three to six months on average to get people using AI, and at first everyone "probably still thinks this idiot leader is making trouble again"〔2026-06-15-daily#6〕.
- **Picking safe projects**: In August an article said the standard playbook for enterprise AI transformation is to pick projects that don't touch core interests, such as knowledge bases, customer-service bots, meeting notes and hackathons, while the core business stays exactly as it was; several members agreed〔2026-08-20-daily#13〕.
- **Companies need their own knowledge base**: In June a member argued that a company must have its own memory; his team started from one huge wiki and redid every task with AI〔2026-06-15-daily#5〕. In May the group discussed what makes a shared knowledge base hard: team members need to be able to contribute, but agents must not be allowed to mess with core knowledge〔2026-05-01-daily#9〕. Having everyone share their session logs, one member said, "basically amounts to volunteering to be distilled"〔2026-05-02-daily#5〕.

## Public cases from large companies

All of the following are reports, screenshots or public statements relayed in the digests, with the source in parentheses.

| Company | When | Event |
|---|---|---|
| Anthropic | May | Kept all 11 of its GTM SaaS tools and tied them together with Claude; proposal preparation time cut from 45 minutes to 4 (SaaStr)〔2026-05-13-daily#4〕 |
| Microsoft | May | Fortune reported that a Microsoft report found the real cost of AI had exceeded the cost of hiring people〔2026-05-23-daily#7〕 |
| Amazon | May | Shut down its internal AI usage leaderboard, Kirorank〔2026-05-28-daily#14〕 |
| Microsoft | June | Restricted employee use of Fable over data retention (The Verge)〔2026-06-10-daily#6〕 |
| JPMorgan Chase | June | Cut off Claude access for Hong Kong employees〔2026-06-19-daily#1〕 |
| Ford | June | Hired back several hundred people after replacing engineers with AI (tweet)〔2026-06-30-daily#5〕 |
| Alibaba | July | Banned Claude Code from July 10 (GeekPark)〔2026-07-03-daily#6〕 |
| Microsoft | July | Evaluating Kimi K3 to take over some Copilot features, aiming to save $600 million (Crypto Briefing)〔2026-07-20-daily#6〕 |
| Anthropic | August | 65% of the product team's code generated by Claude Tag〔2026-08-10-daily#1〕 |

For the quota policies at Uber, Shopify, Tencent, ByteDance, Tesla and Accenture, see the budget table above.

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| 78% / 19% | McKinsey: share of companies that have deployed AI / share with revenue growth above 5% | May | 〔2026-05-16-daily#2〕 |
| 88% / 39% | McKinsey 2025: organizations using AI regularly / those saying it has affected EBIT | August | 〔2026-08-20-daily#13〕 |
| About 95% | Enterprise GenAI projects with no measurable financial impact (cited in an article) | July | 〔2026-07-05-daily#12〕 |
| 54% | Share of Anthropic's new enterprise customers that signed up through self-serve | May | 〔2026-05-13-daily#4〕 |
| 11% | Fable 5's share of enterprise spending on Anthropic models (Ramp), mainly because it's too expensive | August | 〔2026-08-12-daily#4〕 |
| 89% | Share of US enterprise open-weight model spending going to Chinese models (Menlo, as relayed by Yicai) | November | 〔2026-11-06-daily#4〕 |
| 83 billion tokens a month | The break-even point for self-hosted deployment calculated by Techcombank; above it, estimated savings of 30–50% | November | 〔2026-11-09-daily#13〕 |
| 10% / 90% | An unnamed enterprise observation: 10% of employees account for 90% of the gains in AI productivity and token usage (methodology unclear, questioned by members) | October | 〔2026-10-28-daily#10〕 |

## Debates and disagreements

### Runaway costs: blame Claude or blame how it's used

These views come from discussions at different times, so the month is noted for each:

- **It's because Claude is too expensive**: In May, after the news that Uber had burned through its budget, a member said "this is a Claude problem, not an AI problem. If he'd used GPT, the same budget would have lasted past year-end." Others suggested switching to DeepSeek, or said the best value that month was [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) Pro〔2026-05-26-daily#11〕.
- **Companies should self-host**: Also in May, a member praised Airbnb for "self-hosting [Qwen]({{ '/wiki/qwen/' | relative_url }}) across the whole stack early on"〔2026-05-26-daily#11〕.
- **It's about usage and incentives**: The Amazon leaderboard example in May shows that part of the spending comes from deliberately inflated usage〔2026-05-28-daily#14〕. In July a member said most people at his company use AI aimlessly, but for teams that can show quantifiable output he would raise their quota without a second thought〔2026-07-14-daily#17〕.

### Banning a model: compliance or cost

- **The reason given in reports**: Microsoft restricted Fable because of its 30-day data retention〔2026-06-10-daily#6〕.
- **Members' suspicion**: One member's verdict was "an excuse; they think it's too expensive"〔2026-06-10-daily#6〕.
- **Circumstantial evidence**: Separately, Ramp data from August showed that price was the main reason companies overall bought less Fable 5〔2026-08-12-daily#4〕, though that isn't about Microsoft's restriction.

### Subscriptions can't get into large companies: real compliance need or vendor design

- **A real compliance need**: @80-HD argued that personal-plan data may be used for training, so enterprises must have ZDR〔2026-11-19-daily#3〕.
- **Deliberate on the vendor's part**: @Cheerful Penguin argued that subscription terms are deliberately written so they can't pass enterprise compliance, pushing procurement to buy the API: "Is ZDR really such an expensive thing?"〔2026-11-19-daily#3〕

### Pushing AI: from the top boss or bottom-up

- **Bottom-up, lead by example**: In April a member suggested that an individual contributor (IC) with no organizational leverage shouldn't force it; just use AI well yourself and find two or three like-minded people to produce a champion case. Another member added that people who don't want it "will bring up AI hallucinations every day to block you"〔2026-04-22-daily#16〕.
- **It has to be the top boss**: In June a member argued that in large companies, super-individuals are walled off into modules, so AI transformation must be driven by the top boss or it's a false boom; the top boss only needs to make business judgments and grant permissions〔2026-06-15-daily#6〕. In October, during a discussion of [FDE]({{ '/wiki/fde/' | relative_url }}), a member also argued that in the end it comes down to whoever is in charge, though even the person in charge who wants to push it may not be able to〔2026-10-17-daily#7〕.

### Should AI-written PRs get careful review

October: on one side, a company requires careful review of AI-written PRs; on the other, a member said "reviewing AI's PRs is a form of arrogance," and someone else only glances at which files were changed〔2026-10-05-daily#7〕.

## Practical approaches

- **Check your cloud vendor's catalog before choosing a unified entry point**: A company already on a given cloud should first see whether that vendor's model catalog covers its needs before considering an aggregator like OpenRouter〔2026-04-19-daily#5〕.
- **Route all calls through a gateway and log them**: This helps with auditing and PII redaction; in May, while discussing shared knowledge, a member also saw it as a way to collect usage records〔2026-04-19-daily#6〕〔2026-05-02-daily#5〕.
- **Design costs around "tiered models + routing + caching + budget controls"**: This was one member's judgment in June that enterprise AI use was entering a phase of cost discipline〔2026-06-17-daily#1〕. In a November talk, Harvey found by replaying its own repositories that DeepSeek V4.1 Flash came close to Opus at code review〔2026-11-09-daily#13〕.
- **Tie quotas to output, not usage**: Don't build usage leaderboards〔2026-05-28-daily#14〕; teams that can show business results can have their quotas opened up〔2026-07-14-daily#17〕.
- **Settle "who decides" first, then write the definitions**: Give metric definitions IDs, write down the reasoning, add tests, and keep them in the same repo as the code, and even weak models can get them right〔2026-10-23-daily#6〕.
- **For data agents, organize the data assets first**: A member suggested using an agent to restructure the data assets and build a knowledge graph in one go, rather than throwing compute at every query〔2026-08-19-daily#10〕.
- **Set boundaries for human intervention on outward-facing agents**: One member's example: if an agent negotiates prices with suppliers, you need human-in-the-loop guardrails that define when a real person must step in. "You don't want the AI to place a 5M order for you halfway through a negotiation, do you?"〔2026-10-17-daily#7〕

For AI's impact on jobs and layoffs, see [AI and Careers]({{ '/wiki/ai-career/' | relative_url }}); for AI eating SaaS and software getting harder to sell, see [AI Business Models and Startups]({{ '/wiki/business-model/' | relative_url }})〔2026-05-11-daily#3〕〔2026-05-16-daily#2〕.

## Timeline

| Month | Main developments |
|---|---|
| April 2026 | Members discussed picking an AI sandbox for their companies and what agents can do in an M365 environment〔2026-04-19-daily#5〕〔2026-04-19-daily#6〕 |
| May | Uber burned through its budget early and Amazon shut down its leaderboard; enterprise cost problems came to the surface〔2026-05-26-daily#11〕〔2026-05-28-daily#14〕 |
| June | Microsoft restricted Fable, JPMorgan Chase cut off Claude for Hong Kong employees, Tencent cut quotas〔2026-06-10-daily#6〕〔2026-06-19-daily#1〕〔2026-06-17-daily#1〕 |
| July | Alibaba banned Claude Code, Tesla set weekly caps, the WSJ said companies were shifting to a mix of cheaper models〔2026-07-03-daily#6〕〔2026-07-02-daily#6〕〔2026-07-25-daily#6〕 |
| August | Claude Tag released; Ramp showed weak enterprise uptake of Fable 5〔2026-08-10-daily#1〕〔2026-08-12-daily#4〕 |
| September | Codex Enterprise added open-weight models, with spending counted toward committed spend〔2026-09-29-daily#4〕 |
| October | Accenture's $29/month budget; members mentioned companies setting quotas per organization and low AI usage hurting performance reviews〔2026-10-16-daily#9〕〔2026-10-05-daily#7〕 |
| November | Menlo report: Chinese models took 89% of US enterprise open-weight spending; the group discussed why large companies can only buy the API〔2026-11-06-daily#4〕〔2026-11-19-daily#3〕 |
