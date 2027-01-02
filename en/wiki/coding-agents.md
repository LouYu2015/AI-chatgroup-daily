---
layout: wiki
title: Coding Agents
wiki_id: coding-agents
kind: hub
updated: 2026-12-31
permalink: /wiki/coding-agents/
---

This page compares the six coding agent tools the group uses most: the model makers' own Claude Code, Codex and Antigravity; OpenCode, a third-party harness; Cursor, which started out as an IDE; and Copilot, which members mostly get through their employers. When the daily digests began in April 2026, some members were already heavy users of Claude Code and of Codex, and at least one had already switched from the former to the latter as their main tool〔2026-04-15-daily#2〕〔2026-04-23-daily#14〕. A large share of the talk about these two is about quota and resets, and people's main tool shifts back and forth with quota and with the underlying models: in October several members who felt [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) burned through quota moved from Codex to Claude〔2026-10-05-daily#3〕, and in late December more members announced they were dropping Claude for GPT-6.3 Astra plus Gemini 4 Neon〔2026-12-24-daily#1〕. As of December 2026, some members treat Antigravity as the way in to [Gemini 4]({{ '/wiki/gemini/' | relative_url }}) Argon, and others have it and other agents call each other〔2026-10-25-daily#4〕〔2026-11-18-daily#8〕〔2026-12-24-daily#6〕. Cursor and Copilot get little discussion in the group.

## Comparison

| Tool | What it is | Price / barrier to entry | What the group says | Current status |
|---|---|---|---|---|
| [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) | [Anthropic]({{ '/wiki/anthropic/' | relative_url }})'s own agent, available as a CLI, an app and cloud sessions〔2026-05-18-daily#13〕〔2026-06-10-daily#13〕〔2026-09-23-daily#2〕 | In April, news shared by a member said Claude Code had been removed from the $20 Pro plan for new users〔2026-04-21-daily#6〕; the daily digests don't say whether it was later restored, and both the doubling of Claude Code's 5-hour limit in May and the Cloud Sessions trial credit in September included Pro〔2026-05-06-daily#1〕〔2026-09-23-daily#2〕; in May two members found the $20 tier runs out too fast〔2026-05-15-daily#2〕 | In May and June members complained about running out of quota and waiting for resets〔2026-05-11-daily#14〕〔2026-06-18-daily#11〕; in November one Codex user still said Claude keeps making you wait for a reset〔2026-11-16-daily#8〕 | November talk was mostly configuration details〔2026-11-17-daily#8〕; Opus 5.6 and Sonnet 5.6 launched on December 21 at the same prices as the previous generation, with up to double usage on subscriptions (a limited-time promotion from December 21, 2026 to January 3, 2027)〔2026-12-21-daily#1〕 |
| [Codex]({{ '/wiki/codex/' | relative_url }}) | [OpenAI]({{ '/wiki/openai/' | relative_url }})'s own agent, a CLI and a desktop app, merged into the [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) app in July〔2026-07-09-daily#1〕 | Plus has a 5-hour limit〔2026-08-25-daily#5〕; Pro ($100/$200/$500) does not〔2026-11-08-daily#1〕 | Can run autonomously for long stretches〔2026-06-16-daily#13〕; several members find it over-engineers〔2026-08-04-daily#9〕〔2026-09-20-daily#1〕 | Opinions are split〔2026-11-16-daily#8〕; from December it shares a quota pool with ChatGPT〔2026-11-01-daily#2〕; GPT-6.3 Astra launched on December 11, and OpenAI says the same plan gets 3 times the usage allowance of 6.2 Astra〔2026-12-11-daily#1〕, though accounts differ on how fast the quota drains〔2026-12-18-daily#7〕〔2026-12-26-daily#1〕; from December 25 to 29 there were resets almost every day, and one more on the 31st〔2026-12-25-daily#1〕〔2026-12-26-daily#1〕〔2026-12-27-daily#3〕〔2026-12-28-daily#2〕〔2026-12-29-daily#1〕〔2026-12-31-daily#3〕 |
| [Antigravity]({{ '/wiki/antigravity/' | relative_url }}) | [Google]({{ '/wiki/google/' | relative_url }}); a desktop app, an IDE and the `agy` CLI; Gemini CLI stopped serving Pro/Ultra subscribers from June 18〔2026-05-19-daily#4〕 | Comes with a Gemini subscription: Pro $20, Ultra $100/$200〔2026-11-23-daily#4〕〔2026-11-13-daily#7〕 | Some members praise the Gemini 4 inside it for writing and planning〔2026-10-25-daily#4〕〔2026-11-30-daily#3〕; the software itself is clunky〔2026-11-21-daily#6〕 | Quota rules keep changing〔2026-11-29-daily#3〕, with one reset on December 24〔2026-12-24-daily#8〕; strict checks on account region〔2026-11-23-daily#6〕 |
| [OpenCode]({{ '/wiki/opencode/' | relative_url }}) | Third-party harness that works with a Codex subscription or with [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) and [GLM]({{ '/wiki/glm/' | relative_url }})〔2026-07-15-daily#12〕〔2026-05-14-daily#4〕 | Has its own inference service, Zen〔2026-07-31-daily#7〕; using an Anthropic subscription through it violates the ToS〔2026-07-15-daily#12〕 | In July one member said it is much slower than native Codex〔2026-07-15-daily#12〕; by late May several no longer used the OMO plugin〔2026-05-29-daily#3〕 | August to October discussion centered on open-source third-party mobile clients for it〔2026-08-26-daily#10〕〔2026-10-17-daily#8〕〔2026-10-18-daily#11〕 |
| [Cursor]({{ '/wiki/cursor/' | relative_url }}) | AI coding IDE with its own Composer model〔2026-05-18-daily#3〕 | According to one member, quota is granted per 30 days〔2026-07-11-daily#16〕, with no 5-hour or weekly cap (as of July)〔2026-07-29-daily#8〕 | In July a member wondered what use cases still call for it〔2026-07-29-daily#8〕 | Acquired by SpaceX〔2026-06-16-daily#5〕; OpenAI was reportedly (secondhand) set to stop supplying it models on November 12, with no follow-up in the digests〔2026-08-29-daily#1〕 |
| [Copilot]({{ '/wiki/copilot/' | relative_url }}) | Microsoft/GitHub; members mostly use it because it is the only tool their company provides〔2026-05-12-daily#7〕 | Switch to usage-based billing announced in late April〔2026-04-27-daily#1〕; quota inside companies varies widely〔2026-09-01-daily#8〕 | In May some members found the Windows integration flaky〔2026-05-12-daily#7〕; in June one said it had been reduced to a Claude Code launcher〔2026-06-17-daily#16〕; in October one said the CLI hangs on long tasks〔2026-10-29-daily#11〕 | Microsoft released Copilot Code in September〔2026-09-25-daily#4〕; the Microsoft team rewriting Windows 11's Photos app reportedly switched from Claude Code to GitHub Copilot in May〔2026-12-25-daily#3〕 |

For each vendor's subscription tiers and reset rules, see [Subscriptions and quota]({{ '/wiki/subscription/' | relative_url }}); for a comparison of the underlying models, see [Frontier models]({{ '/wiki/frontier-models/' | relative_url }}).

## Choosing and combining tools

Below is how members combine these tools. The motives mostly come down to separate quota pools and to each vendor's models being good at different things〔2026-07-13-daily#9〕〔2026-09-16-daily#2〕. Each item notes the period and how many people were involved; none of it speaks for the whole group.

### Where each tool stands in the group

- **Codex has the most hands-on users**: in early December a member used a group-chat [MCP]({{ '/wiki/mcp/' | relative_url }}) to tally three weeks of chat across 7 AI-focused groups. After de-duplicating people across groups, 87 were clearly using these tools hands-on: 54 used Codex, 33 Antigravity and 20 Claude Code (only these three tools were compared, and some people use several)〔2026-12-01-daily#2〕.
- **Claude Code vs. Codex is the most debated pairing**: the comparisons mostly concern how far the same price goes and the models' temperaments; see "Switching main tools" and "Disputes and disagreements" below.
- **Antigravity is the way in to Argon**: in October a member said that to use Gemini 4 Argon you have to go through Antigravity, and exporting its token to other tools gets the account banned〔2026-10-25-daily#4〕. As of November Claude was also available inside it, but several members said the quota was tiny〔2026-11-13-daily#7〕〔2026-11-20-daily#7〕〔2026-11-30-daily#3〕.
- **OpenCode is a shell for plugging in other vendors' subscriptions and Chinese models**: one member had used DeepSeek as his main development model in it for two weeks and said it handles simple and medium-difficulty iterations but not deep, complex work〔2026-06-03-daily#5〕.
- **Cursor and Copilot are often provided by employers**: one member's company issues Cursor to everyone〔2026-04-15-daily#9〕, while another company only allows Copilot〔2026-05-12-daily#7〕. In October a member argued that in China, going through channels like Cursor or Copilot is the way to use Anthropic models without getting banned (see [Claude account bans]({{ '/wiki/claude-ban/' | relative_url }}))〔2026-10-05-daily#3〕; in late September another member called Astra via API through Copilot and did not find it dumbed down〔2026-09-28-daily#7〕.

### Mixing tools

| Approach | Period and number of people |
|---|---|
| The ChatGPT Pro web app plans through a read-only MCP and hands off to Codex for execution, so planning did not eat Codex quota at the time | An article shared in September; two members use a similar setup〔2026-09-16-daily#2〕; with the quota pools merged in December, saving quota may no longer be a reason to do this〔2026-11-01-daily#2〕〔2026-12-25-daily#1〕 |
| Claude Code writes the plan, then the Pro web app reviews it | One member, November〔2026-11-15-daily#2〕 |
| Claude Code as the orchestrator, with calls to `agy` wrapped in a [skill]({{ '/wiki/skill/' | relative_url }}) so Gemini does initial searches and polishing | One member, November〔2026-11-18-daily#8〕 |
| Codex running [GPT-6.2 Sol]({{ '/wiki/gpt-sol/' | relative_url }}) calls Neon inside Antigravity, with `/goal` running for a whole day | One member, November; he said Antigravity "is made for AI to use"〔2026-11-21-daily#6〕 |
| Inside Antigravity, Neon plans while Astra fills gaps and executes | One member, late November〔2026-11-30-daily#3〕 |
| Neon as the orchestrator: Astra does a read-only survey, Neon drafts the task file, then hands off to Opus 5.6 | One member, late December; separately, according to another member, several members use the Neon inside Antigravity to call Codex or Claude directly, which they find works better than calling them through Orca〔2026-12-24-daily#6〕 |
| Plugging GPT-5.6 into Claude Code through a proxy (claudex) | One member tried it in July; he prefers Claude Code, but Codex is generous with quota〔2026-07-13-daily#9〕 |
| Routing most Codex traffic through OpenCode and controlling it from a phone | One member, July〔2026-07-15-daily#12〕 |
| In OpenCode, GLM subagents work in parallel groups, then GPT improves the weakest few results | One member, April〔2026-04-27-daily#4〕 |

Work is also often split by reasoning level within a single tool: in August a member used xhigh in Codex to write an RFC, then opened a new session at medium to implement it〔2026-08-20-daily#15〕; in September another first had Astra Ultra expand the task document, then opened a new session at xHigh to execute it〔2026-09-08-daily#10〕.

Examples of picking a tool by task (one member each):

- **Browser work and troubleshooting**: in late September a member who uses [Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}) at medium day to day still found Astra in Codex better for browser operations, while Opus was more proactive when triaging incidents〔2026-09-28-daily#7〕.
- **Timed tasks**: in August an interviewer recounted that one candidate used Cursor's Composer throughout; the model is weaker but responds fast, and the result beat every candidate who used Claude Code with Opus〔2026-08-08-daily#7〕.
- **Not slacking on the core task**: in June a member said Claude Code dodged the core task, claiming the session was too long, while Codex "didn't slack off at all"〔2026-06-25-daily#8〕.

### Switching main tools

Movement between Claude Code and Codex has followed quota policy and the underlying models:

1. **July, Codex quota is generous**: Codex temporarily dropped its 5-hour limit (restored for Plus in August〔2026-08-25-daily#5〕) and used user-count milestones as occasions for frequent resets for all users〔2026-07-12-daily#2〕〔2026-07-15-daily#1〕; one member plugged GPT-5.6 into Claude Code for this reason〔2026-07-13-daily#9〕.
2. **Late September, Astra is said to be [dumbed down]({{ '/wiki/model-regression/' | relative_url }})**: several members reported Astra had been dumbed down, one saying his personal account had been "dumbed down to numbness"; another's prescription was "use Opus 5.5"〔2026-09-28-daily#7〕.
3. **Early October, the numbers match the gut feeling and a wave of people move to Claude**: after several days of complaints in the group that Astra burned through quota, a calculation shared into the group found that, on the $200 tier for both, a week of Claude Code was worth about twice as much as Codex at API prices; the digest said this confirmed what the group had been feeling. The calculation predates the December launch of GPT-6.3 Astra〔2026-12-11-daily#1〕. One member announced he was switching to Claude 20x and keeping only the $20 GPT tier for image generation, and several others did the same〔2026-10-05-daily#3〕.
4. **Late October through November, no clear winner**: after Codex doubled the usage caps on all Pro tiers (for the $200 tier, this meant cancelling a planned cut), one member still concluded they "can't cancel Claude"〔2026-10-29-daily#1〕, while another had used Codex as their main tool for months, partly because the Pro tier has no 5-hour limit〔2026-11-16-daily#8〕.
5. **Late December, more people leave Claude**: while Claude's double quota was running, a member who writes agent code worried it would break their core code and found GPT-6.3 Astra paired with Neon works very well; another announced they were dropping Claude and made the same combination their main setup; a third said you never know when it has been dumbed down, and tracking down the cause costs so much that it isn't worth using anymore〔2026-12-24-daily#1〕. The digest only recorded which models they switched to, not which tools they use.

Migration has its own cost: in the December 20 digest, a member on Claude's $200 tier said so much of their stuff lives in Claude Code that it is hard to move; one member suggested just having Codex do the migration, and another thought memory and context should be kept outside every vendor's harness from the start〔2026-12-20-daily#6〕.

## Disputes and disagreements

### How big is the gap between Claude Code and Codex

In mid-November the group split into several camps on this〔2026-11-16-daily#8〕.

- **The gap is big and Claude is better**: one member said Claude aligns with a repo's history within two or three rounds, while Astra "just brute-forces it on raw IQ"; another felt development is still more efficient with Claude.
- **Codex is good enough**: one member uses 6.1 Sol high day to day and Astra for review and design; another said having no 5-hour cap is what he likes most about Codex, and that Astra works better for people who can define for themselves what "good" looks like.
- **There is little difference**: one member said models already have more intelligence than most work needs, and another said people have been saying that for at least three months.

### Does agent-written code still need human sign-off

On December 25 a member argued that human capacity for review has become the bottleneck, so AI should propose plans on its own while people only make choices and watch business metrics. Quite a few members disagreed. One of them said that letting go makes the code rot and sends later token consumption soaring; their answer is to refactor continuously so that review gets fast〔2026-12-25-daily#2〕. For specific review practices, see [Code review]({{ '/wiki/code-review/' | relative_url }}).

### Can a subscription be used to power other tools

The three vendors take different positions on whether subscription quota can be used in other tools, and the group is divided too.

| Event | Reaction in the group |
|---|---|
| In May Anthropic announced that `claude -p` would move to separate credits; the change was canceled on June 15〔2026-05-13-daily#2〕〔2026-06-15-daily#8〕 | Some members felt subscriptions were being used as an API relay and the restriction made sense; members who rely on `-p` for orchestration opposed it〔2026-06-14-daily#1〕 |
| In July someone plugged GPT-5.6 into Claude Code, and OpenAI's Tibo replied "we're not picky about harnesses"〔2026-07-13-daily#9〕; an Anthropic subscription, by contrast, cannot be used through OpenCode〔2026-07-15-daily#12〕 | One member followed the recipe and got it working, motivated by using Codex's quota〔2026-07-13-daily#9〕 |
| In late November `agy`'s `--agent` was charged at 4x quota, which was later said to be reversed; someone who turned a subscription into an API got banned〔2026-11-29-daily#3〕〔2026-11-30-daily#1〕 | One member only uses `agy` through ACP; another felt this was a way to force people to use Antigravity itself〔2026-11-29-daily#3〕 |

For issues at the tool-wrapper layer, see also [Harness]({{ '/wiki/harness/' | relative_url }}).

### Are Copilot and Cursor still worth using

- **Not worth it; avoid them if you can**: in April, when GitHub Copilot announced usage-based billing, one member said if it costs the same as Codex he would pick Codex, and another asked why bother with a "crippled version" instead of using Claude Code and Codex directly〔2026-04-27-daily#1〕; in June a member said "Copilot in VS is garbage, I quit it"〔2026-06-17-daily#16〕. In late July another member also wondered what use cases still need Cursor〔2026-07-29-daily#8〕.
- **It's how you use them**: in October a member using the Copilot his company provides picked Astra max, told it up front about likely obstacles, and saved each task that worked as a job, making it part of his daily routine〔2026-10-13-daily#10〕; in July another member ran [Grok]({{ '/wiki/grok/' | relative_url }}) on his personal old $20 Cursor plan and used more than 20 times the plan's nominal allowance〔2026-07-29-daily#8〕.

## How the field has shifted

| Month | Main changes |
|---|---|
| 2026-04–05 | In April, news shared by a member says Claude Code was removed from the $20 Pro plan for new users〔2026-04-21-daily#6〕, and GitHub Copilot announces usage-based billing〔2026-04-27-daily#1〕; in May Antigravity 2.0 and `agy` are released, and Gemini CLI is announced to stop serving Pro/Ultra subscribers from June 18〔2026-05-19-daily#4〕 |
| 2026-06 | SpaceX announces it will acquire Cursor〔2026-06-16-daily#5〕; the plan to take `claude -p` off subscription quota is canceled on the day it was to take effect〔2026-06-15-daily#8〕 |
| 2026-07 | Codex temporarily drops the 5-hour limit and resets frequently〔2026-07-12-daily#2〕 |
| 2026-08 | Codex moves to paid resets and Plus gets its 5-hour limit back〔2026-08-18-daily#2〕〔2026-08-25-daily#5〕; OpenAI reportedly (secondhand) will stop supplying models to Cursor〔2026-08-29-daily#1〕 |
| 2026-09 | Microsoft releases Copilot Code〔2026-09-25-daily#4〕; at month's end several members say Astra has been dumbed down, and some switch to Opus 5.5〔2026-09-28-daily#7〕 |
| 2026-10 | Several members move from Codex to Claude because its quota lasts longer〔2026-10-05-daily#3〕; Codex doubles the usage caps on all Pro tiers, and the $200 tier is no longer cut〔2026-10-29-daily#1〕 |
| 2026-11 | Codex announces its quota will be pooled with ChatGPT's in December〔2026-11-01-daily#2〕; the `agy` 4x charging controversy and bans for reverse proxying〔2026-11-29-daily#3〕〔2026-11-30-daily#1〕 |
| 2026-12 | GPT-6.3 Astra launches in Codex, with OpenAI saying the same plan gets 3 times the usage allowance of 6.2 Astra〔2026-12-11-daily#1〕; Claude moves to Opus 5.6, with up to double usage for a limited time〔2026-12-21-daily#1〕; on the 24th more members drop Claude〔2026-12-24-daily#1〕 |
