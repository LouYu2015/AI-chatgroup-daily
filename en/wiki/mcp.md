---
layout: wiki
title: MCP
wiki_id: mcp
kind: concept
updated: 2026-11-01
permalink: /wiki/mcp/
---

MCP (Model Context Protocol) is a protocol that lets agents call external tools and data. In the group it plays two roles. On one side it is a universal plug for connecting all kinds of services: the MCPs members have used or recommended range from Microsoft's official integrations and browsers to phones and reverse-engineering tools. On the other side, members complain that the instructions are too long and that adding auth is painful, an article showed with examples how much context tool definitions eat, and from July 2026 one member replaced all of his MCPs with [Skills]({{ '/wiki/skill/' | relative_url }}). As of October 2026, most uses mentioned in the group over the previous two months treat MCP as a bridge: connecting local projects, production data or a phone to the [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) or Claude web app. Meanwhile, some members have never been convinced by the protocol's design.

| Item | Details |
|---|---|
| What the group uses it for | Connecting the office suite, browsers, phones and reverse-engineering tools; in September some members connected data to the Pro web app to save [Codex]({{ '/wiki/codex/' | relative_url }}) quota (the two pools are merged from December on)〔2026-09-16-daily#2〕〔2026-11-01-daily#2〕 |
| Main complaints | Tool definitions eat context; wrapping an existing API means maintaining one more layer; adding auth is a pain |
| Main disagreements | MCP vs. Skills/CLI; whether auth is really that hard |
| Security | In April an article exposed security flaws in the protocol; in September both cases of connecting production data to the Pro web app used read-only servers |
| Current state | The new spec in July made it stateless; many new open-source tools still ship as MCP servers |

## Core questions

### Context usage: more tools, dumber model

The group has seen three pieces of material on tool definitions eating context, and only one of them is a member's own complaint:

- **Mapping an API one-to-one doesn't work**: an article on "rewriting tools for AI" gave the example of Cloudflare, which has 2594 API endpoints. Mapping them one-to-one to MCP tools would take 244K tokens, so Cloudflare compressed them into two tools, search + execute, and has the agent write JS in a sandbox to make the calls. The article cites [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) data showing that with 134K tokens of tool definitions, [Opus 4]({{ '/wiki/claude-opus/' | relative_url }}) was only 49% accurate〔2026-05-17-daily#8〕.
- **Instructions longer than the code**: one member's own MCP tool has 1623 lines of code, while its protocol description still runs to 1774 lines after compression. He felt he'd be "better off just feeding it the source code"〔2026-04-22-daily#15〕.
- **Tool authors are economizing too**: REA, a reverse-engineering tool from October, uses a slimmed-down MCP input schema by default to cut context overhead, with an environment variable to switch to the full field descriptions when needed〔2026-10-22-daily#6〕.

### Security: "MCP == YOLO"

MCP lets an agent act directly on external systems, and the group's worries center on the lack of a constraint layer:

- **Protocol security flaws (April)**: a member shared an article about security flaws found in the MCP protocol ("one line of config can take over your computer"). He thought the root cause was that Anthropic took a research-grade protocol and promoted it as an engineering protocol, and the hype quickly turned it into a de facto standard. Another member compared the situation to "the PC market before free firewalls became common"〔2026-04-20-daily#2〕.
- **No approval layer (April)**: one member wanted to control an agent's outbound actions (for example, automated emails may only go to certain people) and needed an approve layer that works with both Codex and Claude. He considered a shim at the OS level or hooking up Temporal for human approval〔2026-04-26-daily#20〕.
- **An MCP that can place trades (June)**: Robinhood launched an agentic account (Beta) that lets AI analyze holdings and even place orders via MCP. The member who shared it summed it up as "MCP == YOLO"〔2026-06-05-daily#3〕.
- **Read-only as the boundary (September)**: an article that connected production logs and databases to the Pro web app used a read-only MCP, and the private MCP one member hooked up to Web Pro that same evening also did read-only analysis only〔2026-09-16-daily#2〕. codex-with-chatgpt, which connects a local code repository, has 9 MCP tools, all read-only; write, delete and shell tools simply don't exist on the server〔2026-09-17-daily#5〕. Around the same time, another member's workflow had GPT open PRs and update task status, so it was not read-only〔2026-09-16-daily#2〕.

### Auth: the trouble with a middle layer

In October one member was building a unified MCP at his company, putting all third-party services behind a single entry point. His conclusion: "MCP is only fit for running naked; adding auth is torture." The hard part is the middle layer: every service behind it has its own auth, MCP has to redo it on the user's behalf, and it has to support both service-to-service auth and OAuth at the same time. He thought building it as a CLI would let it reuse existing auth directly〔2026-10-23-daily#5〕. For the opposing views, see "Disputes and disagreements" below.

### Is an extra wrapper layer worth it

In April a member pointed out a common situation: there is already a complete API server, then someone wraps it in MCP, and now two services need maintaining. Worse still, some wrap another CLI layer on top for skills to use, ending up with a skill→cli→mcp→api architecture. Another member said he had done exactly that, and "whoever takes it over next is out of luck"〔2026-04-22-daily#15〕. In October one member joked that "MCP is just the OLE that was in fashion in 2025", and in the same discussion another member argued for having Codex call Office's COM components directly through PowerShell and turning the VBA docs into a skill〔2026-10-14-daily#6〕.

### Working around official MCPs that don't do the job

In June one member complained that the official MCPs of BI tools like Sigma "can't do anything", so he switched to driving the UI directly with Playwright to build dashboards. He thought these SaaS companies "half-heartedly putting out a readonly version is worse than not doing it at all"〔2026-06-03-daily#12〕. The member who shared the Robinhood MCP noted that it has to be invoked actively within an AI conversation and can't be set to manage holdings on a schedule (unless you use OpenClaw or Hermes Agent)〔2026-06-05-daily#3〕.

## MCP servers used or mentioned in the group

| Category | MCP / project | Usage and verdict |
|---|---|---|
| Microsoft suite | Azure DevOps, WorkIQ, the MS365 family | Azure DevOps search was added in June and called "the last piece of the puzzle"〔2026-06-23-daily#9〕; in September a member built an AI secretary on top of these〔2026-09-01-daily#6〕 |
| Browser | Chrome DevTools MCP, Chrome MCP | Each recommended by one member in a June discussion of browser automation〔2026-06-19-daily#12〕 |
| Local dev environment | codex-with-chatgpt, WebCodex | The former lets ChatGPT pull code read-only for review; the latter exposes your local dev environment to any cloud agent〔2026-09-17-daily#5〕 |
| Phone | iphone-use; a self-built Android setup | The author measured reading the iPhone screen at about 0.1 seconds〔2026-10-20-daily#4〕; the Android setup operates purely by vision and was then wrapped as an MCP〔2026-10-13-daily#8〕 |
| Desktop WeChat | wxauto-mcp | Needs Windows and a logged-in WeChat, plus activating wxautox4〔2026-10-13-daily#8〕 |
| Reverse engineering | REA | Connects Hopper, Ghidra and IDA for local analysis〔2026-10-22-daily#6〕 |
| Memory | Stash | Postgres + pgvector, with a built-in MCP server〔2026-08-29-daily#9〕 |
| Open data | Lenny's Data | Podcast and newsletter archives opened up as MCP data; someone in the group suggested doing the same〔2026-06-09-daily#13〕 |
| Finance | Robinhood agentic trading | Can place orders, Beta〔2026-06-05-daily#3〕 |

Members have built plenty of their own MCPs too. One member, finding [Copilot]({{ '/wiki/copilot/' | relative_url }}) hard to use, built an open-source agent whose tools are served by MCP servers〔2026-05-12-daily#13〕. Another built a check-in log MCP so that a ChatGPT scheduled task could cross-check credit card spending: out of 47 transactions in the past month, it picked out 23 in-person purchases and checked them one by one〔2026-08-18-daily#6〕. And one member used another member's MCP to read chat records (an archive of about 14,600 messages) and built a digital twin〔2026-10-30-daily#8〕.

## Key numbers

| Number | Meaning | Date | Source |
|---|---|---|---|
| 244K tokens | Cost of mapping Cloudflare's 2594 endpoints one-to-one to MCP tools | 2026-05 | 〔2026-05-17-daily#8〕 |
| 49% | Opus 4's accuracy with 134K tokens of tool definitions (Anthropic data) | 2026-05 | 〔2026-05-17-daily#8〕 |
| 1774 lines vs. 1623 lines | One member's MCP tool: protocol description vs. code | 2026-04 | 〔2026-04-22-daily#15〕 |
| 400M+ | Monthly MCP SDK downloads, up 4x within 2026 (as of July; official blog) | 2026-07 | 〔2026-07-28-daily#6〕 |
| About 4% | Share of the weekly Codex quota spent on execution when the Pro web app plans and Codex executes (before the pools were merged) | 2026-09 | 〔2026-09-16-daily#2〕 |
| About 200 vs. 20-some | Pro turns per account per week vs. weekly turns used by an automation that fires every 6 hours (before the pools were merged) | 2026-09 | 〔2026-09-17-daily#5〕 |

## Disputes and disagreements

### MCP or Skills / CLI

- **Those giving up on MCP**: in July one member had his agent delete all of his MCPs and replace them all with skills; another member doesn't even use skills, writing a three-level directory into markdown and letting the AI discover things on its own〔2026-07-31-daily#13〕. Back in April a member had already suggested converting MCP instructions straight into skills, or having the AI run curl to call MCP〔2026-04-26-daily#20〕.
- **Those preferring CLI**: the member building the unified MCP thought a CLI can reuse existing auth directly〔2026-10-23-daily#5〕; in the browser automation discussion, one member also said "playwright-cli is the one made for agents"〔2026-06-19-daily#12〕.
- **Those sticking with MCP**: in September and October, connecting local projects and production data to the ChatGPT web app, and hooking up phones and reverse-engineering tools, were all done with MCP〔2026-09-16-daily#2〕〔2026-09-25-daily#9〕〔2026-10-13-daily#8〕〔2026-10-20-daily#4〕〔2026-10-22-daily#6〕. In the same browser discussion, one member said Chrome MCP is the better pick for agent use because "you don't have to deal with logging in"〔2026-06-19-daily#12〕.

### Is adding auth hard

| It's hard | It's not that hard |
|---|---|
| The middle layer has to redo auth for every backend service; "adding auth is torture"〔2026-10-23-daily#5〕 | One member found OAuth easy to use; another pointed out that a CLI has to go through OAuth just the same〔2026-10-23-daily#5〕 |
| Token exchange is missing; with it, "it's not that hard after all"〔2026-10-23-daily#5〕 | It comes down to "whether your suite is uniform enough": when every service shares one account system it's "super smooth"〔2026-10-23-daily#5〕 |

### Protocol design: is stateless the right call

The new spec on July 28 made the core stateless request/response. Someone in the group shared an article from early July arguing that MCP's state management had been revised three times in a year and a half, each time pushed along by adoption, while [OpenAI]({{ '/wiki/openai/' | relative_url }}) went the other way and added state with the Responses API. One member, on the other hand, thought stateless is right, because an agent's runtime is the context window〔2026-07-28-daily#6〕.

## Practical tips

- **Use a read-only MCP to feed data to the Pro web app (September)**: at the time, the Pro web app's chat quota and the Codex quota were counted as separate pools; from December on the two are merged, so saving quota may no longer hold as a reason〔2026-11-01-daily#2〕. One article's approach was to have Codex build a read-only MCP connected to production logs and databases, let GPT-6 Pro work out a plan in the web app, and then hand it to Codex to execute〔2026-09-16-daily#2〕. One member planned to wrap the APIs of all sorts of automation tasks as MCPs and run them through the web app; another reminded him that the number of turns is capped〔2026-09-17-daily#5〕.
- **A fallback for when Codex is down (September)**: connect a local project to the ChatGPT web app through an MCP connector and have GPT Pro read AGENTS.md and the rules, then work on it directly〔2026-09-25-daily#9〕. In the same discussion someone floated the idea of a team chipping in on one shared plan; a member warned even then that once the quotas were merged, this kind of plan sharing might stop working〔2026-09-25-daily#9〕.
- **Few, coarse tools**: follow Cloudflare's two-tool search + execute design instead of mapping an API one-to-one into tools〔2026-05-17-daily#8〕.
- **Use an API over UI automation whenever you can**: when connecting apps like WeChat that have no open interface, one member's rule is to go through an API or bot if one exists, with UIA (UI Automation) as the last resort〔2026-10-13-daily#8〕.
- **Watch for enterprise policies**: starting with VS Code version 116, enterprises can configure MCP to be turned off; entry points independent of VS Code are not affected〔2026-05-12-daily#13〕.
- **If your [harness]({{ '/wiki/harness/' | relative_url }}) has no built-in MCP, have the AI add it**: in July a member found that pi has no built-in MCP and leaves it to extensions; another member's fix was to have the AI build one modeled on [Claude Code]({{ '/wiki/claude-code/' | relative_url }})'s MCP feature〔2026-07-31-daily#13〕.

## Timeline

| Month | Main changes |
|---|---|
| 2026-04 | Security flaws in MCP come to light and the group criticizes the protocol as immature; people start suggesting converting MCPs into skills〔2026-04-20-daily#2〕〔2026-04-26-daily#20〕 |
| 2026-05 | From VS Code 116, enterprises can turn off MCP〔2026-05-12-daily#13〕; an article uses Cloudflare as an example to argue against translating an API one-to-one into MCP〔2026-05-17-daily#8〕 |
| 2026-06 | Robinhood launches an MCP that can place orders〔2026-06-05-daily#3〕; Azure DevOps search gets MCP access〔2026-06-23-daily#9〕 |
| 2026-07 | The new spec switches to a stateless core〔2026-07-28-daily#6〕; a member replaces all his MCPs with skills〔2026-07-31-daily#13〕 |
| 2026-09 | Several members try using MCP to feed data to the Pro web app and get around the Codex quota〔2026-09-16-daily#2〕〔2026-09-17-daily#5〕 |
| 2026-10 | MCP setups for phones, WeChat and reverse-engineering tools appear in the group〔2026-10-13-daily#8〕〔2026-10-20-daily#4〕〔2026-10-22-daily#6〕; the debate over auth for a unified MCP〔2026-10-23-daily#5〕 |
