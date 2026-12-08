---
layout: wiki
title: OpenCode
wiki_id: opencode
kind: tool
updated: 2026-10-23
permalink: /wiki/opencode/
---

OpenCode is an open-source coding agent tool and also a [Harness]({{ '/wiki/harness/' | relative_url }}). Group members use it to plug in a [Codex]({{ '/wiki/codex/' | relative_url }}) subscription or Chinese models such as [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) and [GLM]({{ '/wiki/glm/' | relative_url }}), and one member runs subagents in parallel with it for a day or two at a stretch〔2026-04-27-daily#4〕〔2026-05-14-daily#4〕. In May the group debated whether to install the Oh My OpenCode (OMO) plugin. By the end of the month two members said they had uninstalled it, and a third, whose plugin had been deleted by an agent by mistake, found the built-in features were enough anyway〔2026-05-29-daily#3〕. In July someone noticed that [GPT-5.6 Sol]({{ '/wiki/gpt-sol/' | relative_url }}) Pro could be selected in OpenCode; three days later it turned out everyone had been getting plain Sol all along〔2026-07-13-daily#8〕. As of October 2026, most OpenCode talk in the group revolves around a third-party mobile client built by one member, with few new opinions on OpenCode itself〔2026-10-17-daily#8〕〔2026-10-18-daily#11〕.

| Item | Details |
|---|---|
| How the group uses it | With a Codex subscription〔2026-07-15-daily#12〕, or with DeepSeek or GLM〔2026-05-14-daily#4〕; driving agents remotely from a phone〔2026-07-15-daily#12〕 |
| What you can't plug in | An [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) subscription: using it through OpenCode violates the ToS〔2026-07-15-daily#12〕 |
| OpenCode's own services | The Zen inference service and the Go plan〔2026-07-31-daily#7〕〔2026-06-22-daily#4〕; in August Go was suspected of quietly serving weaker models at peak hours〔2026-08-18-daily#3〕 |
| Main complaints | One member said the same task runs much slower than in native Codex〔2026-07-15-daily#12〕; the OMO plugin is slow and gets in the way〔2026-05-29-daily#3〕 |
| User numbers | An article shared in July claimed 13 million monthly active users and ARR of nearly $60 million〔2026-07-31-daily#7〕 |

## Current Assessment

Based only on discussion from late August through October. In that period the group mostly talked about a third-party OpenCode client open-sourced by one member and about home deployments〔2026-08-26-daily#10〕〔2026-09-20-daily#4〕〔2026-10-17-daily#8〕〔2026-10-18-daily#11〕. On the platform side, the only thing that drew discussion was Ox Alpha, offered free for a limited time at the end of August (see Timeline)〔2026-08-21-daily#6〕. There was no fresh round of opinions on OpenCode as a harness.

- **The client moves fast and forks can't keep up**: by late August the client let you add and remove models dynamically inside the app, and its author wrote a shim so the Web API of [DSH]({{ '/wiki/dsh/' | relative_url }}) could connect straight to OpenCode. @80-HD said his own fork of the iOS app had already fallen far behind〔2026-08-26-daily#10〕. In October @Calm Elk had an agent port over all 83 PRs merged upstream between July 18 and October 18; the most useful part, in his view, was being able to "browse files and chat at the same time" on an iPhone〔2026-10-18-daily#11〕.
- **Voice entry point**: in October this iOS client replaced the experimental Car Mode with a full-duplex Ambient Mode. You can submit new jobs by voice, check progress, and keep steering older jobs. The author talked to it for half an hour straight: "she plays PM, I just ask how things are going"〔2026-10-17-daily#8〕. Of the July Car Mode, the author himself had said it was "basically useless", and @80-HD also found the experience mediocre〔2026-07-28-daily#18〕.
- **For family members**: in September @80-HD found the client had too many features and hacked together a simplified chat interface for his family〔2026-09-20-daily#4〕.
- **Usage**: one member had an agent tally his usage: from October 1 to 23 he opened 530 sessions in OpenCode, 241 main sessions and 289 subagent sessions〔2026-10-23-daily#9〕.

## Typical Uses

| Use | How | Source |
|---|---|---|
| Dispatching subagents in natural language | "100 tasks, run in parallel in groups of 5, use GLM subagents, QA each group when done, and finally use GPT to improve the worst 10." When the quota runs out it waits and retries automatically, so it can run for a day or two (one member, April) | 〔2026-04-27-daily#4〕 |
| Driving Codex from a phone | Almost all of @80-HD's Codex traffic goes through OpenCode: "really handy for firing off ideas from my phone"; the client supports switching between multiple servers (July) | 〔2026-07-15-daily#12〕 |
| Private multi-user deployment | A deployment setup open-sourced by one member: an SSH gateway plus one OpenCode container per user, with BYOK provider keys; non-technical users just enter an IP and port | 〔2026-06-24-daily#6〕〔2026-07-26-daily#8〕 |
| Physical button as entry point | An open-source ESP32 client on a keychain-sized M5Stick: hold to record, release to transcribe and start a new session | 〔2026-08-03-daily#8〕 |
| Using [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) in [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) via Zen | @Calm Elk's workaround after his account was banned; see "Practical Tips and Pitfalls" below (July) | 〔2026-07-02-daily#10〕 |

The author of the multi-user deployment said the motivation was to pair it with the client so his family could use it〔2026-06-24-daily#6〕, and his family did end up using it〔2026-07-26-daily#8〕. @80-HD's family version is also a heavily modified build on top of it〔2026-09-20-daily#4〕. It often comes up together with [Lao Ya Tang]({{ '/wiki/lao-ya-tang/' | relative_url }}) (老鸭汤, "old duck soup"); the daily digest called it "Lao Ya Tang, bulk edition"〔2026-06-24-daily#6〕. An audit the author published in June showed his version differs very little from the official one: it just adds a layer of private runtime patches on top of the official dev build〔2026-06-30-daily#12〕.

## Controversies and Disagreements

### Whether to install Oh My OpenCode

OMO bills itself as OpenCode's official No.1 plugin (167K stars) and dispatches subagents automatically〔2026-05-29-daily#8〕〔2026-05-14-daily#4〕. In mid-May the group was split on it; by the end of the month several members had stopped using it.

- **Used it and liked it**: @Calm Elk adopted it early, valuing how proactive its subagents are and how it drives itself through long tasks, though in mid-May he also said its features now overlap heavily with Codex and Cowork〔2026-05-14-daily#4〕. At the end of May @Cautious Sloth felt native OpenCode didn't think deeply enough, and that DeepSeek v4 pro with OMO beat Sonnet 4.6, "but it's just slow"〔2026-05-29-daily#3〕.
- **Too heavy, too slow, or dropped**: @Witty Dolphin said there's no simple way to turn it off, it's overkill for small tasks, and once Codex moved to 5.5 and got goals it was "not much use anymore"〔2026-05-14-daily#4〕. At the end of May one member's OMO was deleted by an agent by mistake and he was happier without it: "all the features I use regularly are already in OpenCode now". @Low-key Polar Bear uninstalled it the day he downloaded it, @Composed Rabbit said "they all just fucking get in the way", and @80-HD said it was much slower than native〔2026-05-29-daily#3〕.
- **Try native first**: in May a member said vanilla OpenCode is "pretty much a Codex replacement on its own", and that adding OMO brings features but also a lot of costs〔2026-05-14-daily#4〕.

### Is it slower than native Codex?

In July @Composed Squirrel said the same workload ran much slower than in native Codex; @80-HD said it was somewhat slower but acceptable; another member added that OpenCode already has a fast mode〔2026-07-15-daily#12〕.

## Practical Tips and Pitfalls

- **Don't trust the model list for Sol Pro** (July): on July 10 a member found that GPT-5.6 Sol Pro could be selected in OpenCode, billed against the Codex quota〔2026-07-10-daily#11〕〔2026-07-11-daily#1〕; one member's 20-minute long task used 15% of the 5-hour quota〔2026-07-11-daily#1〕. [issue #36392](https://github.com/anomalyco/opencode/issues/36392) showed that OpenCode set `reasoning.mode = "pro"`, but the field was dropped when going through the Codex plugin, so everyone had been getting plain gpt-5.6 all along; the fix PR hid the Pro models from the GUI. The member who posted the issue then ran an A/B test and concluded that Sol is just wordy by nature, with long output whether or not Pro is on〔2026-07-13-daily#8〕.
- **Connecting Zen to Claude Code means stripping fields** (July): Claude Code requests carry three fields Zen doesn't support, `thinking`, `output_config` and `context_management`, so the upstream returns 400, while a minimal curl request goes through fine. The fix is a local proxy in between that strips just those three fields and forwards everything else unchanged〔2026-07-02-daily#10〕.
- **When Go feels worse, compare against the official API** (August): one user suspected Go routes DeepSeek V4 Flash requests to the cheaper MIMO at peak hours, since switching to the official API made things normal again. @Composed Hamster's explanation was that third-party vendors have a hard time controlling the underlying model version, or it could be differences between quantized versions〔2026-08-18-daily#3〕.
- **Use Flash to save quota** (August): @Pragmatic Grizzly burned through his weekly quota with a few rounds of Lao Ya Tang on GLM; after switching to Flash the usage bar barely moved〔2026-08-09-daily#3〕.
- **Prune plugins regularly**: @Lively Alpaca suggests running a project with and without OMO side by side to compare how it feels, then checking whether OpenCode has built the useful parts of the plugin into the core〔2026-05-29-daily#3〕.

## Timeline

| Month | Key changes |
|---|---|
| 2026-05 | The OMO team accused Anthropic's ultracode and Dynamic Workflow of copying its features; Dax had earlier called OmO a "token burner" and said he had heard Anthropic was using it as a reason to ban third-party clients〔2026-05-29-daily#8〕 |
| 2026-06 | Public stats dashboard: daily active users 88K on May 28 and 136K on June 22; by model share DeepSeek had 53.6%, GLM 5.2 ranked third, and neither Anthropic nor [OpenAI]({{ '/wiki/openai/' | relative_url }}) appeared〔2026-06-22-daily#4〕 |
| 2026-07 | The Sol Pro episode went from "free lunch" to debunked within three days〔2026-07-13-daily#8〕; a shared article claimed DAU surged after Anthropic's ban in January, and that Zen reached an annualized run rate of nearly $40 million eight months after launch〔2026-07-31-daily#7〕 |
| 2026-08 | Dax tweeted that OpenCode wants to be the cheapest AI provider〔2026-08-09-daily#3〕; DeepSeek V4 Flash usage rose 165% to 58T tokens, taking the top spot〔2026-08-11-daily#5〕; Ox Alpha was free for a limited time, and a member confirmed with an insider that it is GLM〔2026-08-20-daily#8〕〔2026-08-21-daily#6〕 |
| 2026-10 | A member's third-party iOS client added Ambient Mode, letting you hand work to OpenCode by voice〔2026-10-17-daily#8〕 |
