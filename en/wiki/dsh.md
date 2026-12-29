---
layout: wiki
title: DSH (DeepSeek Harness)
wiki_id: dsh
kind: tool
updated: 2026-11-14
permalink: /wiki/dsh/
---

DSH (DeepSeek Harness) is an agent harness open-sourced by DeepSeek itself. Its core idea is "everything is a plugin": built-in capabilities such as goal, tmux, subagent, web, todo and workflow are all organized as plugins, and even the agent loop itself can be swapped out at runtime〔2026-08-13-daily#1〕〔2026-08-13-daily#2〕. It launched as a developer preview on August 13, 2026, and the group started trying it the same day〔2026-08-13-daily#1〕. From late August into early September, two or three members paired it with [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) V4 Flash as their main setup, and for a while it felt better to them than [Codex]({{ '/wiki/codex/' | relative_url }}) + [Sol]({{ '/wiki/gpt-sol/' | relative_url }}). Others complained that results came slowly, that they couldn't keep up with the releases, or used it only for simple tasks〔2026-09-01-daily#1〕〔2026-09-03-daily#8〕. As of November 2026 opinion is split: some still use it to run [local models]({{ '/wiki/local-inference/' | relative_url }}), while others find Pi more rigorous or simply call DSH "real garbage"〔2026-10-25-daily#2〕. DeepSeek has open-sourced a Super-agent prototype〔2026-10-31-daily#1〕, and in early October a member relayed that it was preparing a plugin marketplace〔2026-10-01-daily#4〕.

| Item | Details |
|---|---|
| Developer | DeepSeek, open source in a [GitHub repository](https://github.com/deepseek-ai/deepseek-harness)〔2026-08-13-daily#1〕 |
| First discussed in the group | August 12, 2026 (screenshots from the closed-beta group)〔2026-08-12-daily#5〕 |
| Cost of entry | No subscription; pay per API usage. Local models also work〔2026-09-01-daily#2〕〔2026-08-17-daily#3〕 |
| How the group uses it | From late August to early September, with V4 Flash for long-running tasks; with a local [Qwen 3.8]({{ '/wiki/qwen/' | relative_url }}) for overnight jobs〔2026-09-01-daily#1〕〔2026-08-18-daily#4〕 |
| Main complaints | Too many releases and breaking changes; tool ecosystem not as mature as Codex's〔2026-09-03-daily#8〕〔2026-09-12-daily#11〕 |
| Current status | On version 0.2.x in October, with a plugin marketplace reportedly in preparation (per a member); Super-agent prototype open-sourced at the end of the month〔2026-10-17-daily#1〕〔2026-10-01-daily#4〕〔2026-10-31-daily#1〕 |

## What it is

DSH is driven by the Cordis framework, so an agent can change its own behavior by loading or replacing plugins. On launch day one member called this a kind of "self-evolution"〔2026-08-13-daily#1〕. Cordis had already been used in practice by more than 3,000 plugins in Koishi, a chatbot framework〔2026-08-13-daily#3〕. Another member said DSH "seems" to be built on the Pi framework, and someone else felt it was very similar to Pi but more flexible〔2026-08-17-daily#3〕.

Several readings of the architecture came up on launch day:

- **Compared with Codex**: one analysis argued that DSH's imperative plugin model and Codex's declarative one have roughly the same ceiling. DSH plugins are heavier to write, but come with more ready-made infrastructure (undo management, dependency notifications, transactional hot reload, and so on)〔2026-08-13-daily#2〕.
- **A structural advantage**: the same analysis noted that in DSH the agent loop is itself a plugin and can be replaced wholesale at runtime, whereas Codex's agent loop is hard-coded in its Rust core. Every mechanism in Cordis exists to serve this〔2026-08-13-daily#2〕.
- **A bet on the end state**: a separate study based on reading the source code concluded that DSH is betting agents will end up as persistent, multi-session runtimes that can modify themselves. If that bet is right, the machinery is indispensable; if it's wrong, it's just extra complexity〔2026-08-13-daily#3〕.
- **Formal foundations**: @Steadfast Marten argued that DSH rests on a formal system in which "every operation has an inverse", something no other harness has〔2026-08-13-daily#2〕.

For the broader debate about general-purpose harnesses, see [Harness]({{ '/wiki/harness/' | relative_url }}).

## Version history

DSH iterated fast after launch. On September 3 a member put it as "17 releases in 24 days since launch"〔2026-09-03-daily#8〕. The "Date" column below is the date a daily digest mentioned the version, not necessarily its release date.

| Version | Date | What it is / what changed | What the group said |
|---|---|---|---|
| Closed beta | August 12 | Closed-beta group announcement: the last beta build would ship on the 13th before switching to public beta, and plugins could be moved under users' own accounts and published publicly〔2026-08-12-daily#5〕 | Someone said they'd wait for the release to try it〔2026-08-12-daily#5〕 |
| Developer preview | August 13 | Open-sourced on GitHub〔2026-08-13-daily#1〕 | First trials: fixing a few bugs cost ¥1.5, writing a web UI cost ¥1.7〔2026-08-13-daily#1〕 |
| 0.1.0-rc.5 | Seen August 13 | A security audit found 4 proof-of-concept vulnerabilities〔2026-08-13-daily#4〕 | See "Tips and pitfalls" below |
| v0.1.2-alpha.4 | September 1 | Two-way `send_message` between parent and child agents, search and filtering in the model catalog, better rendering for long sessions〔2026-09-01-daily#1〕 | A member recommended using the alpha channel〔2026-09-01-daily#1〕 |
| Cross-session @ | Late August | On September 5 a member said DSH had added cross-session @-mentions "last week"〔2026-09-05-daily#3〕 | — |
| Desktop app 0.1.7-rc.1 | September 24 | Installers for Win x64 and Mac arm64; dropped support for the chat API, keeping only the response API〔2026-09-24-daily#4〕 | A member added that the chat completion API is already officially recommended for deprecation〔2026-09-24-daily#4〕 |
| 0.2.1-rc.1 | Seen October 17 | DeepSeek V4.1-Flash-1017 was optimized for DSH and requires this version or later〔2026-10-17-daily#1〕 | — |

Other official moves in the same period:

- **Search API**: from October 17, calls to the DeepSeek API from DSH, [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) or Codex automatically trigger server-side search. DeepSeek's plan at the time was per-call billing (¥5 per 1,000 calls) from November 1, and no charge before that〔2026-10-17-daily#1〕.
- **Plugin marketplace**: on October 1 a member relayed that DeepSeek is preparing a plugin marketplace, which it called "the embryo of an AiOS"〔2026-10-01-daily#4〕.
- **Super-agent prototype**: on October 31 the DSH team published a [Super-agent design article](https://mp.weixin.qq.com/s/zoS7GlReWPhfCjENGxXCdg) and open-sourced [dsh-superagent-prototype](https://github.com/deepseek-ai/dsh-superagent-prototype). A persistent Router only dispatches work and has no Bash access, while isolated Workers do the work concurrently. Under a synthetic load, p95 completion time was 15.7 minutes, versus 29.5 minutes for a single session with subagents. The team stated that this is research code, not a product〔2026-10-31-daily#1〕. The asynchronous ReAct loop described in the article is already implemented in the harness but not yet on by default〔2026-10-31-daily#1〕.
- **Bilibili account**: around November 2, DeepSeek Harness opened an account on Bilibili (a Chinese video site); its first video got 47,000 views〔2026-11-02-daily#10〕.

## Current verdict

Since mid-September the group hasn't reached a shared view of DSH: some people have used it steadily for a long time, while others have clearly moved away or written it off.

| Period | View | Source |
|---|---|---|
| Mid-September | One member moved the server and supporting tools of a game project entirely to DSH + V4.1 Flash, keeping the client on Codex | 〔2026-09-12-daily#11〕 |
| Mid-September | One member used DSH to fill the gap when the Codex 20x quota ran out | 〔2026-09-13-daily#1〕 |
| Mid-September | One member's daily main setup was sglang + DSH running a local Qwen 3.8 27B around the clock | 〔2026-09-19-daily#5〕 |
| Early October | One member found DS Flash running on DSH quite reliable for real work | 〔2026-10-07-daily#5〕 |
| Late October | One member found Pi much more rigorous than DSH: the same model finishes tasks more completely in Pi, most noticeably with DeepSeek. Another just said "real garbage" | 〔2026-10-25-daily#2〕 |
| Late October | The member running DSH locally was still using it, and had added a bill that converts usage at official API prices | 〔2026-10-23-daily#2〕〔2026-10-25-daily#2〕 |

## How the group uses it

### With DeepSeek V4 Flash for long tasks

Discussion peaked from late August to early September, and several members each used it differently〔2026-09-01-daily#1〕:

- **294 rounds in a week**: one member ran DSH + V4 Flash Vision Exp (Max thinking) from 6 p.m. to 6 a.m. every day for a week: 294 rounds, 11,318 steps, 5.1 billion input tokens, a 99.8% cache hit rate, ¥362.84 in total〔2026-09-01-daily#1〕.
- **A two-day refactor**: another member, after two weeks of being burned by Codex, switched to DSH + V4 Flash Max and refactored his codebase in two days〔2026-09-01-daily#1〕. He later said he had recently burned through nearly ¥1,000〔2026-09-02-daily#13〕.
- **"Continue" keeps it going for hours**: the member behind the 294 rounds felt DSH needs no plan or goal; a single "continue" keeps it running for hours. The chain of thought is fully visible, so programmers can learn from following it〔2026-09-01-daily#1〕.

### Running local models

One member uses DSH as the harness for local models:

| Date | Model | Task size |
|---|---|---|
| August 17 | Local Qwen 3.8 | Reverse-engineering a website: 190 minutes, 488 steps, rated highly for stability〔2026-08-17-daily#3〕 |
| August 18 | Local Qwen 3.8-27B | 22 rounds, 1,886 steps, 846 minutes, 103 million input tokens; ran all night without crashing〔2026-08-18-daily#4〕 |
| October 25 | A locally deployed model | About $0.75 per hour when converted at official peak-hour API prices〔2026-10-25-daily#2〕 |

### Mixing with other harnesses

| Compared with | What the group said |
|---|---|
| Codex | One member felt the best setup for each model is Sol on Codex and V4 Flash on DSH〔2026-09-01-daily#1〕; DSH's tool ecosystem is less complete than Codex's, so a lot has to be configured by hand〔2026-09-12-daily#11〕 |
| Claude Code / Codex / [OpenCode]({{ '/wiki/opencode/' | relative_url }}) | One member mainly uses these three, on the view that tools with the most users and the longest iteration are the ones that work well; DSH only gets simple jobs like second-pass checks〔2026-09-03-daily#8〕 |
| OpenCode | One member mixes DSH and OpenCode as harnesses〔2026-09-02-daily#4〕, and wrote a shim that translates DSH's Web API into OpenCode's format〔2026-08-26-daily#10〕 |
| Claude Code mods | Some members felt mods have a DSH flavor; one analysis held that mods are just one step away from DSH's approach〔2026-10-08-daily#9〕 |
| Pi | In August someone said they would switch over from Pi once DSH stabilizes〔2026-08-17-daily#3〕; in October someone considered Pi more rigorous〔2026-10-25-daily#2〕, see "Current verdict" |

For more side-by-side comparisons, see [Coding Agents]({{ '/wiki/coding-agents/' | relative_url }}).

## Plugin ecosystem

Community plugins appeared on launch day, and members have kept sharing more in the group since. Everything below is a public repository; "shared" means posted in the group and does not imply the sharer wrote it.

| Plugin | What it does | When it appeared |
|---|---|---|
| [dsh-deep-whale](https://github.com/Small-tailqwq/dsh-deep-whale) | A skin themed on an anime-style whale-girl mascot | August 13〔2026-08-13-daily#1〕 |
| [dsh-xiaohei](https://github.com/opensetk/dsh-xiaohei) | A Luo Xiaohei (a Chinese animated cat character) desktop pet that changes pose with the agent's running state; an example of a plugin split into a host half and a browser half | August 13〔2026-08-13-daily#1〕 |
| [dsh-anchored-standard](https://github.com/xiaobright/dsh-anchored-standard) | Gives only two tools, shell + read, on the first turn, working around V4 Pro's sensitivity to the first-turn tool set | August 14〔2026-08-14-daily#5〕 |
| [picturereader](https://github.com/jing-hy/picturereader) | Adds image reading to text-only models (a DSH/ZCode plugin) | August 17〔2026-08-17-daily#8〕 |
| [seedance-video-generator](https://github.com/Malenia12/seedance-video-generator) | Registers tool-seedance and goes from idea to storyboard to generated video | October 1〔2026-10-01-daily#4〕 |
| [dsh-tavern](https://github.com/flizzywine/dsh-tavern) | SillyTavern-style roleplay, compatible with character cards (657 stars at the time) | October 4〔2026-10-04-daily#3〕 |
| Quota plugin | Adds weekly/monthly limits to DSH modeled on [Kimi]({{ '/wiki/kimi/' | relative_url }})'s old plan tiers, to keep the human from overworking | October 12〔2026-10-12-daily#9〕 |
| [dsh-hongguo](https://github.com/frostming/dsh-hongguo) | Plays Hongguo (a short-drama app) videos in the right sidebar while the agent works, pausing when the agent stops | November 6〔2026-11-06-daily#9〕 |

Other notes:

- **Reactions to the quota plugin**: its author said DSH is "great in every way, except it has no weekly or monthly limits". One member's verdict: "inventing a need where there isn't one"〔2026-10-12-daily#9〕.
- **Members' own builds**: one member built a personal-assistant plugin on DSH〔2026-11-03-daily#1〕; someone else suggested packaging experiments as DSH plugins to run them〔2026-11-14-daily#7〕.
- **Just for laughs**: the day after launch, someone restyled the Web UI to look like a screen full of mobile-game ads〔2026-08-14-daily#15〕.

## Debates and disagreements

### Is "everything is a plugin" worth it?

- **The over-engineering camp**: one member argued that [MCP]({{ '/wiki/mcp/' | relative_url }}), [skills]({{ '/wiki/skill/' | relative_url }}) and plugins keep stacking up layer on layer, each patching holes in the one before, and a simpler approach would be better〔2026-08-13-daily#2〕. Another drew an analogy to microkernel operating systems like Plan 9: users care about the experience, not the kernel design, and in the agent era fork + modify + redeploy is already cheap〔2026-08-13-daily#3〕. Someone else pointed to Android, where replaceable components never ended up working well together〔2026-08-13-daily#3〕.
- **The "there's something new here" camp**: one member argued that its theoretical foundation is something other harnesses lack〔2026-08-13-daily#2〕, though in the same day's discussion someone predicted that the good ideas would eventually be copied by other tools〔2026-08-13-daily#3〕.
- **Middle ground**: one member's final take was that the approach is radical and thought-provoking, but you can't just use it the way you use Codex; you have to understand the design philosophy first〔2026-08-13-daily#2〕.

On August 14 a member rounded up reactions on Twitter: programming-language-theory people found it too trivial, engineers found it vague and airy, and the suggestion was to move it to DeepSeek Labs as an experimental project〔2026-08-14-daily#15〕.

### Is it really fast?

- **Fast**: V4 Flash on DSH runs at 130–150 tok/s, and "right now, fast is good"〔2026-09-01-daily#1〕〔2026-09-02-daily#13〕; during the V4.1 Flash closed beta it ran at 340–450 tok/s on DSH〔2026-09-08-daily#4〕.
- **Slow**: one member's impression was that it looks fast but delivers results slowly: a task that should take ten minutes turned out to have taken 30 when he came back to check〔2026-09-03-daily#8〕.

### Is it the model or the harness?

On September 1, while discussing whether V4 Flash beats Sol, one member suggested the difference might come from the harness, and Sol might well be stronger on DSH. Another countered that pairing each model with its best harness is what a real production comparison looks like〔2026-09-01-daily#1〕. The same day, another member offered an explanation: [OpenAI]({{ '/wiki/openai/' | relative_url }}) and [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) sell subscriptions, so their harnesses implicitly cap how hard you use them, while DSH is pay-as-you-go and doesn't mind how much you burn. Skeptics didn't believe Codex would hobble itself〔2026-09-01-daily#2〕.

## Tips and pitfalls

- **Watch out for security issues in early versions**: on August 13 a security audit used V4 Pro to review 0.1.0-rc.5 and found 4 proof-of-concept vulnerabilities, including `!!js` config evaluation that executes code at load time, and a read-only sandbox configured as `--ro-bind / /` that can read credentials such as `~/.ssh` and `.env`〔2026-08-13-daily#4〕. The group never discussed whether later versions fixed them.
- **Remind it to read agents.md**: in early September a member found that DSH doesn't read agents.md by default; a reminder is enough〔2026-09-02-daily#13〕.
- **Switch to PTC mode for long contexts**: in early September, after switching to PTC mode, the model called tools in parallel more readily instead of running a tool and sitting idle〔2026-09-02-daily#13〕. The same member suggested using creative mode to have the AI write plugins, and PTC mode for writing code yourself〔2026-09-12-daily#11〕.
- **Give V4 Pro fewer tools on the first turn**: in mid-August, community tests showed V4 Pro scoring 91/92 in DSH's official Standard/PTC modes, but 99/96 in Minimal mode with only shell + read. The anchored-standard plugin in the table above works around this, though one member had reservations about its real value〔2026-08-14-daily#5〕. In a separate benchmark, v4pro-dsh scored 79 (C+), slightly above v4pro-arc on the ARC framework (75); adding the J-Space prompt to the ARC setup raised it to 93, and DSH + J-Space was not tested〔2026-08-18-daily#5〕.
- **Add a hard block on deletion commands**: in October, the member who found DS Flash on DSH reliable said he had also added a hard gate that refuses any command that wipes a repository or database〔2026-10-07-daily#5〕.
- **Don't trust the token speed in the UI**: in August, with multiple subagents running, the DSH UI summed tokens across concurrent requests, once making someone think a single GPU was doing 310,000 tok/s〔2026-08-17-daily#15〕.
- **Cache hit rates vary**: on September 9 two members both ran V4.1 Flash on DSH; one got a 67% cache hit rate, the other 99.9%, for unknown reasons〔2026-09-09-daily#7〕.
- **Only use it if you can keep up with upgrades**: in early September a member decided to wait until it stabilized, because of the many breaking changes and frequent restarts〔2026-09-03-daily#8〕. On September 24 the desktop app dropped the chat API, so check your version before connecting a service that only supports chat completion〔2026-09-24-daily#4〕.
- **Reverse-proxying other platforms' free quotas**: in October a member recommended [ai-proxy-hub](https://github.com/vagunreal/ai-proxy-hub), which aggregates credentials from platforms such as Qoder into a local API for DSH. Its admin endpoint has no authentication and it relies on non-public reverse-engineered APIs, so it should only listen on 127.0.0.1〔2026-10-19-daily#6〕.
- **The "confidence boost" prompt in the repo**: DSH's repository has a `testing.zh.md` that says "We are DeepSeek, don't hold back on real API testing". In late October someone used a similar line as a prompt for 1017 (V4.1-Flash-1017); screenshots claimed it helped but increased token usage. This has not been rigorously verified〔2026-10-24-daily#12〕〔2026-10-25-daily#2〕.

## Timeline

| Month | Main changes |
|---|---|
| 2026-08 | Open-sourced on the 13th, with community plugins, architecture debates and a security audit the same day〔2026-08-13-daily#1〕〔2026-08-13-daily#4〕; local Qwen ran overnight jobs in DSH〔2026-08-18-daily#4〕 |
| 2026-09 | Early in the month several members used DSH + V4 Flash instead of Codex for real work〔2026-09-01-daily#1〕; others paused because of breaking changes〔2026-09-03-daily#8〕 |
| 2026-10 | DeepSeek reportedly preparing a plugin marketplace, per a member〔2026-10-01-daily#4〕; Super-agent prototype open-sourced on the 31st〔2026-10-31-daily#1〕 |
| 2026-11 | Joined Bilibili〔2026-11-02-daily#10〕; community plugins kept appearing〔2026-11-06-daily#9〕 |
