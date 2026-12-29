---
layout: wiki
title: Copilot
wiki_id: copilot
kind: tool
updated: 2026-10-29
permalink: /wiki/copilot/
---

When the group says Copilot, it usually means one of two products. One is GitHub Copilot, the coding assistant inside VS Code, Visual Studio, the CLI and a cloud agent, which lets you switch between models from Claude, GPT and other vendors. The other is Microsoft's Microsoft 365 Copilot / Copilot app, which includes Copilot Studio, Cowork and Copilot Code (released in September). Copilot mostly comes up because it is the only tool some employers provide: according to word passed around in the group, Microsoft would ban Claude internally starting in July, and some members work at companies that only allow Copilot. As of October 2026, most of what several members said about GitHub Copilot was negative, centered on unstable Windows integration, quota and billing, and not being able to use the good models. One member did share a working approach: with the Copilot their company provides (they didn't say which product), they pick [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) max and build up SOPs.

| Item | Details |
|---|---|
| Developer | Microsoft / GitHub |
| Why the group uses it | Mostly because the company only provides Copilot; according to word passed around in the group, Microsoft would ban Claude internally starting in July〔2026-05-12-daily#7〕 |
| Billing | GitHub Copilot announced at the end of April that it would switch to usage-based billing〔2026-04-27-daily#1〕 |
| Main complaints | Unstable PowerShell integration (May)〔2026-05-12-daily#7〕, tight quota (July)〔2026-07-29-daily#10〕, CLI freezing on long tasks (October)〔2026-10-29-daily#11〕 |
| Current state | In October a member said the Copilot their company provides only made them about 20% more productive; another member's approach is to pick Astra max and build up SOPs〔2026-10-13-daily#10〕 |

## Current assessment

Discussion in September and October centered on three things: internal quota switching to a monthly AIC (AI credit) limit, Microsoft releasing Copilot Code, and how much Copilot can actually speed up work inside company processes. One member offered an approach others can copy.

- **Quota switched to monthly AIC**: On the evening of August 31, a member found that their company's internal Copilot quota had reset to 1M AIC per month (worth about $10,000 at API prices). Team limits ranged from 5K to 10M, with 1M the most common〔2026-09-01-daily#8〕. One member thought 1M was a bit stingy, and said a team on 5K would burn through it just by scrolling back through chat history〔2026-09-01-daily#8〕.
- **Copilot Code and [computer use]({{ '/wiki/computer-use/' | relative_url }}) (Microsoft's Copilot app)**: On September 25 Microsoft released Copilot Code, which can create files, run commands and connect to GitHub from inside Copilot, positioned against [Codex]({{ '/wiki/codex/' | relative_url }}) and [Claude Code]({{ '/wiki/claude-code/' | relative_url }}). One member called Copilot's computer use at that point a pile of crap, and another felt the release was still catching up with the previous generation of [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }})〔2026-09-25-daily#4〕.
- **Productivity stuck at 20% (company-provided Copilot, product not specified)**: In October a member asked what to do when the Copilot their company provides only makes them 20% more productive; the answer is under "Practical tips" below〔2026-10-13-daily#10〕.
- **CLI freezing on long tasks**: At the end of October a member said that for the past two months, tasks they left running overnight in Copilot CLI would be frozen by the next afternoon, regardless of context window size〔2026-10-29-daily#11〕.
- **A compliance selling point**: In October the Swedish Government Offices banned ChatGPT and Claude and switched to approved services such as Copilot. One member explained that GPT in Copilot doesn't go through [OpenAI]({{ '/wiki/openai/' | relative_url }}), and IT can intercept and store every request; another member grumbled that it costs more than [Opus]({{ '/wiki/claude-opus/' | relative_url }}) anyway〔2026-10-24-daily#8〕.

## Models and availability

GitHub Copilot's selling point is a choice of many models, but members often find the good ones out of reach: Fable 5 was off by default for enterprises when it launched in June, in July one member's Fable 5 was disabled by organization policy, and in June GPT 5.5 and Opus 4.6 all returned 404 for another member, with no clear cause. The table below only records changes mentioned in the digests.

| Date | Model | What happened |
|---|---|---|
| April 20 | Opus 4.6 / 4.7 | One member said 4.6 had been removed, leaving 4.7〔2026-04-20-daily#5〕 |
| June 1 | MAI-Code-1-Flash | Added to Copilot; a member's hands-on test went badly (see below)〔2026-06-01-daily#8〕 |
| June 9 | [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) | Launched; prompts and outputs are retained for up to 30 days to run safety classifiers, no ZDR (zero data retention) support, off by default for enterprises〔2026-06-09-daily#6〕 |
| June 16 | GPT 5.5, Opus 4.6 | All returned 404 for one member〔2026-06-16-daily#20〕 |
| July 9 | Fable 5, Opus 4.8 fast | Listed but disabled by organization policy; [5.6 Sol]({{ '/wiki/gpt-sol/' | relative_url }}) max was added the same day〔2026-07-09-daily#11〕 |
| July 23 | 5.6 Sol | According to one member, the most expensive model in Copilot; he burned 100K+ AI credits in a day〔2026-07-23-daily#9〕 |
| July 29 | auto mode | A member's family member had auto route to Haiku, which ate 40% of the quota in one go〔2026-07-29-daily#10〕 |

The MAI-Code-1-Flash test (June, a member running an RPC refactoring task): it didn't pick up AGENTS.md, CLAUDE.md or copilot-instructions.md, declared the job done after running only 2 of the 5 test projects, and wrote a Python script to do string replacement on the source files. The member then had Codex blind-review the two branches, and Codex concluded that MAI's branch was "not mergeable as is"〔2026-06-01-daily#8〕.

## Quota and billing

At the end of April GitHub Copilot announced it would move from per-request billing to usage-based (token) billing〔2026-04-27-daily#1〕, and in late May posts about users' bills skyrocketing were shared in the group〔2026-05-23-daily#9〕. Quotas handed out by companies vary widely:

| Date | Setting | Quota and how it felt |
|---|---|---|
| April | Personal Copilot Pro+ | A member, unhappy with the 5-hour rate limit, considered it unusable and planned to move to ChatGPT Pro when it expired〔2026-04-26-daily#3〕 |
| April | VS Code Copilot at a member's family member's company | $19.9 a month; feeding it CSVs to classify would use that up in under an hour, by their estimate〔2026-04-30-daily#8〕 |
| July | Company $20 tier | auto routed to Haiku, eating 40% of the quota in one go〔2026-07-29-daily#10〕 |
| August | Inside a big tech company (secondhand) | Personal quota cut from unlimited to $100,000 a month〔2026-08-01-daily#7〕 |
| August 31 | Internal company quota | 1M AIC a month; teams range from 5K to 10M〔2026-09-01-daily#8〕 |

When billing moved to usage-based, two members reacted that they might as well use Codex or Claude Code directly: one said that if it cost as much as Codex he'd pick Codex, and the other asked why he wouldn't just use Claude Code and Codex instead of a crippled version〔2026-04-27-daily#1〕.

## Disputes and disagreements

### If your company only provides Copilot, is it worth using

- **Not worth it, work around it if you can**: One member said GitHub Copilot had been reduced to a launcher for Claude Code〔2026-06-17-daily#16〕. Another said Copilot in Visual Studio is just garbage and he had quit it〔2026-06-17-daily#16〕, and complained that its Windows integration is less stable than Codex's, and that it lacks key features while piling on things a prompt could already do〔2026-06-01-daily#18〕. Another member found Copilot so hard to use that they wrote their own open-source agent〔2026-05-12-daily#13〕.
- **Usable, the problem is the workflow**: One member has made Copilot part of daily work by using Astra max, telling it about obstacles up front, and saving jobs as SOPs〔2026-10-13-daily#10〕. In the same discussion someone cited a long answer arguing that 20% may just be a ceiling set by the old workflow〔2026-10-13-daily#10〕.

### The business position of Office Copilot vs. GitHub Copilot

After Copilot+ PC was declared to have "died suddenly" in September, one member argued that rather than piling AI features into Office, Microsoft should expose the COM API to coding agents〔2026-09-27-daily#2〕. Another member's breakdown: the better Office Copilot gets, the more seats companies will cut; GitHub sells CI/CD compute time, so AI opening more PRs only increases its revenue〔2026-09-27-daily#2〕.

## Practical tips and pitfalls

- **On Windows, install PowerShell 7 first (May, VS Code)**: after `winget install Microsoft.Powershell`, VS Code switches to PS7 on its own in about 10 seconds, and problems like quoting errors mostly go away; PS5 doesn't work〔2026-05-12-daily#13〕. Also in May, a member hit a case where Copilot crashed the PowerShell process and then hung waiting on it〔2026-05-12-daily#7〕.
- **For exploratory tasks, explain the obstacles first (October, company-provided Copilot + Astra max)**: tell it up front what obstacles it might hit and where to find material; when integrating with company systems, steer it as it goes, or it tends to go down rabbit holes〔2026-10-13-daily#10〕.
- **Once something works, save it as a job**: build these up into SOPs over time, so later you just call them by name; the same member runs a job every morning that summarizes email, news and Teams messages〔2026-10-13-daily#10〕.
- **Resume when the CLI freezes (October)**: closing the window and resuming in a new one recovers the session, but a task that was halfway through can only be killed〔2026-10-29-daily#11〕.
- **Don't trust auto (July)**: auto may route to Haiku, which gives worse results and still eats quota〔2026-07-29-daily#10〕.
- **Steering twice makes it forget the prompt (April, VS Code)**: one member said that on the second steer, 90% of the time it forgets the original prompt; another confirmed it was a regression〔2026-04-17-daily#12〕.
- **Companies may turn off [MCP]({{ '/wiki/mcp/' | relative_url }}) (May)**: from VS Code 116, enterprises can disable MCP through configuration, and at least one member had it disabled〔2026-05-12-daily#7〕〔2026-05-12-daily#13〕.
- **If all you have is M365 Copilot (April)**: the M365 stack has three tiers: Agent Builder (no-code), Copilot Studio (low-code) and the Microsoft 365 Agents SDK (pro development). The SDK repo is called microsoft/Agents, not Copilot SDK〔2026-04-19-daily#6〕〔2026-04-20-daily#10〕.

## Timeline

| Month | Main changes |
|---|---|
| April 2026 | A member found that GitHub Copilot had stopped accepting new user sign-ups〔2026-04-20-daily#5〕 |
| May 2026 | According to word passed around in the group, Microsoft would bar employees from using Claude starting in July, leaving only Copilot〔2026-05-12-daily#7〕 |
| August 2026 | Microsoft announced it would merge Copilot and Microsoft 365 Copilot, with a new brand identity planned at the time for before September〔2026-08-17-daily#6〕 |
| September 2026 | Microsoft released Copilot Code, Autopilot and more in what it billed as its "biggest update"〔2026-09-25-daily#4〕; Copilot+ PC was declared to have "died suddenly"〔2026-09-27-daily#2〕 |
| October 2026 | The Swedish Government Offices switched to approved services such as Copilot〔2026-10-24-daily#8〕 |
