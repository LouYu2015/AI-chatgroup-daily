---
layout: wiki
title: Tokenmaxxing
wiki_id: tokenmaxxing
kind: concept
updated: 2026-11-23
permalink: /wiki/tokenmaxxing/
---

Tokenmaxxing means treating token consumption as a measure of AI adoption, or even of individual output: companies build usage dashboards and leaderboards, and employees pump up their usage to climb the rankings. A news report shared in the daily digest in May called it a trend taking hold in Silicon Valley and in China; the same report said Meta's leaderboard was pulled after people gamed it〔2026-05-09-daily#7〕, and at the end of May came news that Amazon had shut down Kirorank〔2026-05-28-daily#14〕. In discussions from May through July, the group was mostly critical of companies grading employees on usage, with members citing Goodhart's law〔2026-05-11-daily#8〕 and the cobra effect〔2026-07-05-daily#12〕. On burning heavily for your own sake, one member argued in early August that it is a necessary investment for building hands-on intuition〔2026-08-02-daily#11〕. As of November 2026, the most recent article on the topic argued that usage is a good metric for independent developers who pay their own way〔2026-11-23-daily#8〕. For corporate budgets and quotas see [AI in the enterprise]({{ '/wiki/enterprise-ai/' | relative_url }}); for the math of subscriptions versus the API see [Token economics]({{ '/wiki/token-economics/' | relative_url }}).

| Item | Details |
|---|---|
| What it means | Using token consumption to measure AI adoption or employee output, which leads to leaderboards and usage padding〔2026-05-09-daily#7〕 |
| Public cases | Disney's dashboard, Meta's leaderboard taken down, Amazon shutting Kirorank (all reported in May)〔2026-05-09-daily#7〕〔2026-05-28-daily#14〕 |
| Usage vs. output | On one member's company leaderboard, a colleague who spent about 70k had fewer than a quarter of the PRs of someone who spent 3k〔2026-04-24-daily#21〕 |
| Prevailing view in the group | Usage is an input metric; as soon as you grade people on it, it gets gamed〔2026-05-13-daily#3〕〔2026-07-23-daily#14〕 |
| Main disagreements | Whether usage can be a good metric at all; whether heavy personal burning is waste or investment |

## Core questions

### Why usage gets gamed

Bottom line: tokens are an input, not an output. Rank people on them and they optimize for the rank. Every case relayed in the group comes down to this.

- **Input metrics naturally get inflated**: the core argument of an article in mid-May was that tokens measure consumption, not output; it said employees inside Amazon and Meta were already having agents run pointless tasks to push their usage up〔2026-05-13-daily#3〕.
- **Amazon**: in May it shut down Kirorank, its internal AI-usage leaderboard, because employees were creating unnecessary AI usage to raise their rank and driving up R&D spending. Senior Vice President Dave Treadwell said employees were "deliberately using AI to make themselves look good at using AI"〔2026-05-28-daily#14〕. In July a member mentioned that a token leaderboard one Amazon employee had built on his own was shut down: "once a leaderboard exists, people optimize for the leaderboard"〔2026-07-05-daily#12〕.
- **Meta**: the May report said Meta's staff burned 60 trillion tokens in 30 days, and that its leaderboard went viral and was quickly pulled because people were gaming it〔2026-05-09-daily#7〕. In June, a screenshot of a tweet, relaying a claim by CDM Capital, said the employee at the top of Meta's usage board burned about $90K of tokens in a single day and was fired a few days later〔2026-06-22-daily#13〕. In November an article said Meta had removed the token dashboard from performance reviews this fall〔2026-11-23-daily#8〕.
- **Gaming it is easy**: in July a member said that if you want to climb the company token leaderboard, "just start a knowledge base project and run data through it to burn tokens." Another member admitted to doing exactly that for two days, then stopped after burning 1B tokens because it felt like too much〔2026-07-14-daily#17〕.

### How far apart usage and output are

Bottom line: every bit of firsthand data seen in the group shows the two are out of proportion, but each is a single anecdote.

- **70k vs. 3k**: in April a member looked at his company's internal leaderboard. One colleague had spent nearly 70k on [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) year to date (YTD) and had just over 30 PRs; the member himself had spent 3k and produced 160 PRs〔2026-04-24-daily#21〕.
- **A multiplier left on**: on the same board, another colleague had spent 40k on [Cursor]({{ '/wiki/cursor/' | relative_url }}) because he had turned on a mode with a 3–10x cost multiplier and forgot to turn it off〔2026-04-24-daily#21〕.
- **A manager's view**: in July a member who leads a team said that when his company looked at usage, it found "most people are just messing around": either they don't know how to use it and flail, or they do know and are busy with their own side projects〔2026-07-14-daily#17〕.
- **Great engineering numbers, no product impact users notice**: at the end of June someone shared an analysis of Spotify. Its promotional figures cite 4,500 production deploys a day and 73% of PRs being AI-assisted, yet users can't perceive any improvement in the product. One member called it "the same old tokenmaxxing narrative"〔2026-06-30-daily#10〕.

### Switching to PR count or throughput doesn't help

Bottom line: the group thinks that swapping tokens for PR count or throughput just turns into a different test to cram for.

- **PR count**: in May a member said his company expected PR counts to rise after AI adoption. His response: "If you want PR numbers, I can give you a hundred a day... as long as you give me enough tokens." He thought emphasizing PR count would produce the same result as tokenmaxxing〔2026-05-11-daily#8〕.
- **Throughput**: at the end of June a member said that after management asked to see higher throughput, colleagues reached a tacit agreement to approve any AI-written PR without obvious problems and fix whatever turned up in a later PR〔2026-06-30-daily#10〕.
- **Keeping your head down**: in July a member said he deliberately keeps his PR count around the top 30% of his team, because "the bird that sticks its head out gets shot"〔2026-07-14-daily#17〕.

### Alternative metrics

The mid-May article listed two candidates: Salesforce's AWU (one unit per completed, verifiable task, with no charge for failures) and Baidu's DAA (daily active agents). Counting tasks has a granularity problem, and counting heads runs into the fact that "active" doesn't mean "productive"〔2026-05-13-daily#3〕. One member suggested flipping it around and using token consumption to quantify silos and communication friction between departments〔2026-05-13-daily#3〕. A long essay by Hebbia's CEO shared in July, ["You Just Hired a Million 'Bad Employees'"](https://mp.weixin.qq.com/s?__biz=MzkwMDI2ODE0OQ==&mid=2247504100&idx=1&sn=ad18aa4ee14a1f38044e621332df9081&chksm=c1eaedb66732e7514f558ba0d350fad06bd584a701b0c0a349696feeb638f851661c6195a69c#rd) compared token-maxxing to human-wave tactics and evals to the new OKRs〔2026-07-23-daily#14〕.

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| Nearly 70k / just over 30 PRs | A colleague's YTD Claude Code spend and output on a member's company leaderboard | April | 〔2026-04-24-daily#21〕 |
| 3k / 160 PRs | The member himself, on the same board | April | 〔2026-04-24-daily#21〕 |
| About 460,000 in 9 working days | Number of Claude calls by one employee on Disney's dashboard (reported) | May | 〔2026-05-09-daily#7〕 |
| 60 trillion tokens in 30 days | Meta company-wide usage (reported) | May | 〔2026-05-09-daily#7〕 |
| $500K salary, $250K burned | Jensen Huang said he'd be uneasy if an engineer paid $500K a year didn't burn $250K in tokens | May | 〔2026-05-09-daily#7〕 |
| About $90K in one day | Usage of the top employee on Meta's board (per CDM Capital) | June | 〔2026-06-22-daily#13〕 |
| About $15K a month | One member's usage at his company in one month | July | 〔2026-07-14-daily#17〕 |
| 62.9B in July, about $54.7K | One member's personal usage, almost entirely through subscriptions | Early August | 〔2026-08-02-daily#11〕〔2026-07-17-daily#4〕 |

## Debates and disagreements

### Can usage be a metric?

- **Those who say no**: in late July @Do-Gooder Mao Yiren said that "at no stage of AI's development should anyone think that burning more is better." Several members agreed, comparing it to lines-of-code KPIs and to doing mass gacha pulls in hopes of an SSR〔2026-07-23-daily#14〕. Two other members, on separate occasions, boiled the problem down to KPIs that aren't tied directly to project results〔2026-06-15-daily#13〕〔2026-07-05-daily#12〕.
- **Those who say yes, under conditions**: the author of a November article acknowledged that usage padding happens in companies, but argued that for an independent developer who pays their own way, sustained growth in usage shows they have a loop running that actually makes money〔2026-11-23-daily#8〕.
- **The vendors' position**: at the end of June a member said "of course [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) wants everyone tokenmaxxing"〔2026-06-30-daily#10〕; Jensen Huang's remark in the May report also sides with burning more〔2026-05-09-daily#7〕.

### Is heavy personal burning waste or investment?

- **Investment**: in early August @Composed Hamster said "you still have to do token maxxing for yourself," since a lot of hands-on understanding only comes once you burn through billions of tokens a day. Two members agreed, and one added that today's subsidized subscriptions are a windfall of the moment〔2026-08-02-daily#11〕. In July people in the group repeatedly posted daily usage ranging from several hundred million to over two billion tokens〔2026-07-10-daily#6〕〔2026-07-17-daily#4〕.
- **Worry about being asked whether it's worth it**: in July a member pointed out that "the boss has a boss too." Anyone spending company quota could be challenged on whether it's worth the money, and he had switched to paying for [Codex]({{ '/wiki/codex/' | relative_url }}) out of his own pocket〔2026-07-14-daily#17〕.

### Who should get quota?

In July a member who leads a team said there is only one kind of person he'll give more quota to without a second thought: one team used AI to build an agent that runs their ad buying, and doubled ad volume while still meeting their ROI target. "For something like that, spend however you like"〔2026-07-14-daily#17〕. In the same discussion, the member with the heavy usage said he wasn't actually worried about being asked whether it was worth it〔2026-07-14-daily#17〕.

## Practical advice

- **Don't build usage leaderboards**: in the Amazon and Meta cases cited in the group, the boards got gamed as soon as they went up〔2026-05-28-daily#14〕〔2026-07-05-daily#12〕. For more on quotas and performance reviews see [AI in the enterprise]({{ '/wiki/enterprise-ai/' | relative_url }}).
- **Tilt quota toward teams with measurable results**: decide whether to loosen limits based on business metrics, such as ad volume at a target ROI〔2026-07-14-daily#17〕.
- **Check what a usage dashboard actually counts**: in July a member asked whether the numbers on a dashboard were real tokens or billed usage already multiplied by ultra/fast coefficients, and nobody could answer〔2026-07-10-daily#6〕. Several members who posted their numbers explained that their heavy usage came mainly through subscriptions〔2026-07-17-daily#4〕; for subscription quotas see [Subscriptions]({{ '/wiki/subscription/' | relative_url }}).
- **Check for high-multiplier modes you forgot to turn off**: the 40k Cursor bill from April came from exactly that〔2026-04-24-daily#21〕.

## Timeline

| Month | Main developments |
|---|---|
| 2026-04 | A member shares his company's AI usage leaderboard: spending more doesn't mean producing more〔2026-04-24-daily#21〕 |
| 2026-05 | A report calls tokenmaxxing a trend; Amazon shuts down Kirorank〔2026-05-09-daily#7〕〔2026-05-28-daily#14〕 |
| 2026-06 | A secondhand story circulates that Meta's top user burned about $90K in a day and was then fired〔2026-06-22-daily#13〕 |
| 2026-07 | Some companies start tracking employee usage and calling people in for talks; the group piles criticism on tokenmaxxing〔2026-07-14-daily#17〕〔2026-07-23-daily#14〕 |
| 2026-08 | The phrase "token maxxing for yourself" appears〔2026-08-02-daily#11〕 |
| 2026-11 | A member posts a live leaderboard of concurrent token burn and says it feels like watching total hashrate back in the crypto-mining days〔2026-11-02-daily#10〕; an article says Meta removed its token dashboard from performance reviews this fall〔2026-11-23-daily#8〕 |
