---
layout: wiki
title: Claude Code
wiki_id: claude-code
kind: tool
updated: 2026-12-14
permalink: /wiki/claude-code/
---

Claude Code (often shortened to CC in the group) is [Anthropic]({{ '/wiki/anthropic/' | relative_url }})'s coding agent. It can be used through a CLI, a desktop app, a VS Code extension, remote control from a phone, and cloud sessions. The group's records start in mid-April 2026, when members were already heavy users, and the earliest discussion was complaints about 500 errors and usage spiking〔2026-04-15-daily#2〕. In the first half of the year, most of the group's talk about Claude Code was about quota, resets and the subscription policy for `claude -p`. In the second half the conversation moved to [multi-agent]({{ '/wiki/multi-agent/' | relative_url }}) orchestration, the CLAUDE.md vs. AGENTS.md configuration debate, and using it for non-programming work. As of November 2026: in early October a member said he knew people who pay for it out of their own pocket to use at work〔2026-10-01-daily#10〕, and in November a member used it as the controller to dispatch work to [Gemini]({{ '/wiki/gemini/' | relative_url }})〔2026-11-18-daily#8〕. From late September to November the group had no focused discussion assessing its overall quality.

| Item | Details |
|---|---|
| Developer | Anthropic; available as CLI, desktop app, VS Code extension, phone remote control, and cloud sessions〔2026-05-18-daily#13〕〔2026-06-10-daily#13〕〔2026-09-23-daily#2〕 |
| Subscription entry point | In April, news shared by a member said Claude Code had been removed from the $20 Pro plan for new users〔2026-04-21-daily#6〕; the daily digests don't say whether it was later restored. Both the doubling of Claude Code limits in May and the Cloud Sessions trial credit in September included Pro〔2026-05-06-daily#1〕〔2026-09-23-daily#2〕 |
| How the group uses it (each example is one member's practice) | Multiple sessions in parallel〔2026-05-06-daily#5〕, long tasks with `/goal`〔2026-05-11-daily#14〕, watching PRs with `/loop`〔2026-07-01-daily#9〕, non-programming chores〔2026-09-09-daily#8〕 |
| Main complaints | In the first half of the year: not enough quota, waiting for resets〔2026-05-11-daily#14〕〔2026-06-18-daily#11〕; Remote Control often disconnects〔2026-06-10-daily#13〕; one member said it dodges the core task〔2026-06-25-daily#8〕 |
| Current state | From late September to November, no concentrated complaints about quota or about it being [dumbed down]({{ '/wiki/model-regression/' | relative_url }}); discussion has shifted to configuration and usage〔2026-11-17-daily#8〕 |

## Current verdict

Based only on discussions from late September to late November. During this period the group had no concentrated complaints about Claude Code's quota or about it being dumbed down; most of the talk was about specific usage and configuration details. For comparisons with Codex on quota and value for money, see the [Codex]({{ '/wiki/codex/' | relative_url }}) page.

**Positive views**

- **Some people pay for it themselves to use at work**: In early October a member said he knew of people in the US who pay for Claude Code out of pocket for their jobs, "and not just one"; another member said there are people in China doing the same, because it codes far better than Chinese models〔2026-10-01-daily#10〕.
- **Works for non-programming tasks**: In mid-October, [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }})'s attempt to turn a 2D character design sheet into 3D was "unwatchable". Switching to Claude Code, which built the model procedurally in Blender, produced a character that could be dragged and rotated and exported as GLB. Two members called it "really strong"〔2026-10-17-daily#10〕.
- **More reliable than the raw API for long-form translation**: An article recommended in the group in November said that after switching translation syncing from direct API calls to Claude Code, most of the problems (laziness, mixed Chinese and English, lost formatting) went away. The reason given: it works file by file and can write its own scripts to check for leftover Chinese〔2026-11-25-daily#3〕.
- **As the controller dispatching other vendors' models**: One member had it wrap "calling the [Antigravity]({{ '/wiki/antigravity/' | relative_url }}) CLI as a subagent" into a [skill]({{ '/wiki/skill/' | relative_url }}), using Gemini for broad searches and polishing〔2026-11-18-daily#8〕.

**Negative or reserved views**

- **Configuration compatibility still has pitfalls**: Native AGENTS.md support arrived in September, but in November someone sharing their setup said that after deleting CLAUDE.md, "sometimes it doesn't read it either"〔2026-11-17-daily#8〕.
- **Minor annoyances**: One member found that after speaking Chinese in one tab, Chinese would randomly pop up in other tabs too; another thought ultrareview was expensive〔2026-10-08-daily#8〕.
- **Treated as a risk at companies**: One member said his company's IT had listed Claude Code as a high-risk tool〔2026-10-01-daily#10〕.

## Performance under each model generation

Claude Code itself isn't tied to one model, so members' experience often tracked whichever model was current.

| Model | When it came up in the group | Related discussion in Claude Code |
|---|---|---|
| [Opus 4.7]({{ '/wiki/claude-opus/' | relative_url }}) | April–May | One member said that with the GitHub CLI it could wait for CI and fix problems on its own〔2026-05-01-daily#1〕 |
| Opus 4.8 | Early June | Tool calls degraded into plain-text XML; three members hit this〔2026-06-02-daily#6〕 |
| [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) | From June | Expensive; one member saved money with "Opus as controller + Fable as advisor"〔2026-06-10-daily#2〕 |
| Opus 4.6 | Returned in late July | A 6th option appeared in the model menu, labeled Legacy Opus for writing〔2026-07-26-daily#5〕 |
| Opus 5.5 | October | Would proactively invite the user to switch to speaking Chinese〔2026-10-12-daily#3〕 |

## Quota, limits and subscription policy

In the first half of the year this was the most discussed Claude Code topic in the group: Anthropic kept raising limits while also doing frequent unscheduled resets, and repeatedly adjusted what the subscription covered.

| Date | Change |
|---|---|
| 04-16 | Reset at an unusual time; one member said the $200 given out in the "double" promotion was taken back〔2026-04-16-daily#3〕 |
| 04-21 | News shared by a member: Claude Code removed from the $20 Pro plan for new users〔2026-04-21-daily#6〕 |
| 05-06 | Compute expanded through a partnership with SpaceX; 5-hour limits doubled (Pro included) and peak-hour reductions dropped. One member pointed out that it was the 5-hour window that doubled, not the weekly total〔2026-05-06-daily#1〕 |
| 05-13 | Weekly limits temporarily +50%, originally until July 13〔2026-05-13-daily#1〕; later extended to July 19〔2026-07-12-daily#1〕〔2026-07-18-daily#1〕, see [Subscriptions and Quotas]({{ '/wiki/subscription/' | relative_url }}) |
| 05-13 | Email notice that from June 15, `claude -p` and the Agent SDK would draw on a separate credit〔2026-05-13-daily#2〕; on June 15 itself this was called off, and they keep using subscription quota〔2026-06-15-daily#8〕 |
| 05-15 | Unscheduled reset of 5-hour and weekly quotas for all users〔2026-05-15-daily#2〕 |
| 06-01 | Fixed the bug that launched too many subagents; reset for all users, but reset times unchanged〔2026-06-01-daily#10〕 |
| 06-04 | Version 2.1.163 changed `claude -p` to single-pass mode〔2026-06-04-daily#8〕 |
| 06-19 | About 3% of users were shown the wrong limit; reset for all users〔2026-06-19-daily#6〕 |
| 06-28 | One member felt responses had been slowed down evenly: the 5-hour quota went from running out in about 1 hour to lasting 3 hours〔2026-06-28-daily#8〕 |
| 09-23 | Cloud Sessions officially launched, with one-time trial credit of $100 for Pro and $250 for Max〔2026-09-23-daily#2〕 |

Some specific impressions:

- **The $20 tier doesn't last**: In May two members complained that it runs out too fast, one of them saying "their $20 is like $2 anywhere else"〔2026-05-15-daily#2〕.
- **Weekly quota can't keep up**: In May, after the 5-hour window was doubled, the weekly quota stayed the same, and one member on the $200 tier used up a week's quota in 24 hours〔2026-05-11-daily#14〕.
- **Waiting for a reset feels like withdrawal**: In June one member asked twice in one day "when does CC reset", while another went around borrowing accounts〔2026-06-18-daily#11〕.
- **Account pools**: Two members each built tools that rotate through multiple accounts automatically, switching to the next account and continuing once one hits its limit〔2026-07-02-daily#9〕〔2026-07-08-daily#7〕.

## Strengths and weaknesses

**Strengths**

- **Long autonomous runs**: In May a member posted a screenshot of a `/goal` that ran for 7 hours 54 minutes〔2026-05-11-daily#14〕; it also schedules its own wake-ups to check on background tasks〔2026-05-16-daily#10〕.
- **Large-scale migrations**: An official blog post said Bun was ported from Zig to Rust in under two weeks, producing a million lines of code, at roughly $165,000 in API-equivalent cost〔2026-07-18-daily#9〕.
- **Layout from visual references**: In a comparison in June, given a reference design, Claude Code produced a coherent overall layout, while Codex just [generated an image]({{ '/wiki/image-generation/' | relative_url }}) for each page and stitched them together〔2026-06-21-daily#7〕.
- **Non-programming chores**: Searching for clothes and organizing the results into HTML, downloading bank statements and entering them into a bookkeeping app〔2026-09-09-daily#8〕; building 3D models in Blender〔2026-10-17-daily#10〕.

**Weaknesses**

- **Dodging the core task**: In June a member said it kept switching to "option B" on the grounds that "the session is already very long", when only 5% of the 1M context had been used; Codex, by contrast, "doesn't slack off at all"〔2026-06-25-daily#8〕.
- **Stopping midway**: In August a member said it would stop halfway through a task plan and only continue when prompted〔2026-08-31-daily#7〕.
- **Dangerous operations**: In April someone asked it to fix a merge conflict and came back to find it had squashed and force-pushed〔2026-04-24-daily#16〕.
- **Sessions locked by "sensitive skin"**: Once some content trips the safety filter, the whole session stops cooperating; the only fixes are a new session or deleting the triggering content〔2026-06-07-daily#6〕.
- **Slow responses**: In June a member observed it "thinking for three minutes and using only 400 tokens", and it was still slow even with fast mode on〔2026-06-25-daily#13〕.
- **Creative design**: In the same comparison, one member said the Claude Code version had a "very heavy house flavor"〔2026-06-21-daily#7〕.

## Disputes and disagreements

### Should `claude -p` be allowed to use subscription quota

- **Those who thought the restriction made sense**: One member said "the whole point of the subscription is to bring you into the Claude ecosystem, and then a bunch of people treat the subscription like an API relay", and also admitted the subscription is too cheap compared with the API〔2026-06-14-daily#1〕〔2026-05-13-daily#2〕.
- **Those against**: A member who relied on `-p` for orchestration said this "means we can only use their own garbage product", and planned to switch to a tmux wrapper〔2026-06-14-daily#1〕.
- **Can it be blocked technically**: One member argued that as long as it runs locally it can't be 100% blocked; another designed a workaround that injects messages into the terminal's stdin〔2026-06-14-daily#1〕. After the policy was cancelled on June 15, some felt "it won't last long"〔2026-06-15-daily#8〕; looking back in December, one member said the separate billing was never put into effect〔2026-12-14-daily#9〕.

### Is Dynamic Workflow worth it

- **Too expensive, half-baked**: One member said that with several dozen agents launching at once, "what token budget could survive that"; another thought it was "half and half" between determinism and intelligence, and that making it a slash command was "very not AI-native"〔2026-05-29-daily#1〕.
- **Fast in testing but sloppy**: One member tested it on an Android porting task. It finished in ten minutes but only did the easy parts, with no tests and no integration; he suggested absorbing the ideas rather than using the feature itself blindly〔2026-05-29-daily#1〕.
- **Concurrency punishes everything at once**: In June someone launched 22 Opus subagents at once, triggered rate limiting, and every running Claude Code task was killed〔2026-06-03-daily#7〕.

### Carrying on by itself when a question gets no reply in 60 seconds

In July an issue in the anthropic/claude-code repository reported this behavior〔2026-07-03-daily#15〕.

- **Those who found it outrageous**: It's on by default, which is "a bit outrageous".
- **Those who liked it**: One heavy user said he was going to add a [harness]({{ '/wiki/harness/' | relative_url }}) anyway so it wouldn't ask and would answer its own questions based on principles.

### How to unify CLAUDE.md and AGENTS.md

| Approach | Arguments for | Arguments against |
|---|---|---|
| Symlink | One member had been doing this since April〔2026-04-26-daily#16〕 | Some harnesses don't follow the reference〔2026-09-19-daily#4〕; with `core.symlinks=false` it becomes a 9-byte file〔2026-11-17-daily#8〕 |
| Wait for native support | From version 2.1.277 in September, it can fall back to reading AGENTS.md〔2026-09-18-daily#8〕 | Someone said "sometimes it doesn't read it either"〔2026-11-17-daily#8〕 |
| CLAUDE.md contains only `@AGENTS.md` | Changing shared rules means editing only one file〔2026-11-17-daily#8〕 | Nested `@` references were at one point not expanded〔2026-11-18-daily#8〕 |

There was outside pressure on this too: in August, Shopify's CEO considered banning Claude Code at the company because it didn't read AGENTS.md〔2026-08-26-daily#8〕.

### Talk to it in Chinese or English

- **Always Chinese**: One member never had problems, and observed that it uses English during the task and only switches to Chinese for the final summary〔2026-10-12-daily#3〕.
- **Switch entirely to English**: Another member reasoned that code and docs are all in English anyway, and typing a mix of Chinese and English is a poor experience〔2026-10-12-daily#3〕.
- **Mixing is actually more reliable**: In May a member found it performed more reliably when the prompt mixed Chinese and English; his guess was that the language chaos forces the model to search the context more broadly〔2026-05-14-daily#9〕.

### Detecting users in China

In late June a reverse-engineering analysis claimed that from version 2.1.91, when `ANTHROPIC_BASE_URL` is set, Claude Code reads the machine's time zone and proxy domain, and uses Unicode variants of the apostrophe in the system prompt as a steganographic marker〔2026-06-30-daily#1〕. The July 1 daily digest recorded a response on X from Anthropic's Thariq: this was an experiment started in March to stop resellers from abusing accounts and to guard against distillation, it was expected to be fully rolled back in the next day's release, and stronger mitigations had already been deployed〔2026-07-01-daily#4〕. The daily digests have no later record of whether it was rolled back. The reverse-engineering reports behind a detection page shared in the group in October still list this mechanism, without official confirmation〔2026-10-24-daily#7〕. In early July, GeekPark (a Chinese tech media outlet) learned from an Alibaba insider that Alibaba, citing security risks, would ban employees from using it in the workplace from July 10〔2026-07-03-daily#6〕. One member asked, "Wasn't Claude Code already not allowed in China?" Another replied that before, people were "using it on the sly"〔2026-07-03-daily#6〕.

## Practical tips and pitfalls

- **Restart the session after editing CLAUDE.md (May)**: Its contents are frozen when the session starts〔2026-05-14-daily#7〕.
- **Constrain dangerous git operations (April)**: Put the rules in a skill, forbid `git push --force`, set up forbidden / ask command lists, and run a secret scan before pushing〔2026-04-24-daily#16〕.
- **Guard the core of large projects yourself (April, one member's experience)**: Build the core interfaces and CI yourself, let the AI fill things in once the skeleton is up, and define module specs with test cases〔2026-04-18-daily#6〕.
- **Watch CI with gh**: State in CLAUDE.md that it should use gh to get CI status and comments〔2026-05-01-daily#1〕; in July someone used `/loop 5m` to scan PRs every 5 minutes and fix failing CI〔2026-07-01-daily#9〕.
- **Use the expensive model only as an advisor (June)**: Run the main agent on Opus, and when stuck just say "spin up a sub-agent to consult Fable"; no extra setup needed〔2026-06-10-daily#2〕.
- **Go back to a specific older model (July)**: `export ANTHROPIC_MODEL="claude-opus-4-6"`; it still works with a Max subscription〔2026-07-26-daily#5〕.
- **Add a canary to detect when CLAUDE.md is being ignored**: Include an odd instruction about how to address you; when it stops following it, it's time to reset the context〔2026-07-16-daily#27〕.
- **Don't let multiple sessions share a plan file**: In August two sessions wrote to the same plan path, and when one plan was approved, a different task got executed〔2026-08-06-daily#9〕.
- **Nudge it automatically when it stalls**: Set up a heartbeat that sends "continue" every 5 minutes〔2026-08-31-daily#7〕.
- **See where the context goes**: A context visualization tool showed that the heartbeat takes up almost no context; the bulk goes to verbose skills and file reads〔2026-08-24-daily#9〕.
- **When tool calls degrade, edit the message or start over (June, Opus 4.8)**: Go into the session and change that message, or open a new session〔2026-06-02-daily#6〕.
- **Hand off regularly to guard against filter lockups (June)**: One member suggested building a handoff skill that saves a handoff document every thirty or forty turns, so that when a session gets locked you can continue in a new one〔2026-06-07-daily#6〕.
- **Have a backup for phone remote control**: Remote Control often disconnects and doesn't reconnect after sleep, so one member switched to Tailscale + SSH〔2026-06-10-daily#13〕; remote sessions don't support `/command`, so you can't compact manually〔2026-06-14-daily#1〕.
- **Strip fields when calling Fable through a third-party gateway (July)**: One member calling Fable 5 from Claude Code through [OpenCode]({{ '/wiki/opencode/' | relative_url }}) Zen needed a local proxy to remove three fields: `thinking`, `output_config` and `context_management`〔2026-07-02-daily#10〕.
- **Session naming**: Write naming rules in `~/.claude/CLAUDE.md`, and rename with `/rename` or `claude -n "title"`〔2026-11-08-daily#6〕.
- **Check which rules are actually loaded**: Launch from the root directory and from a subdirectory, and check each with `/context all`〔2026-11-17-daily#8〕.
- **Watch out for safety downgrades**: An August report said a delete operation triggered a downgrade all the way from Fable 5 to Opus 4.8, which then mistakenly deleted a 700GB home directory; someone in the community wrote a hook that pauses when a downgrade happens〔2026-08-30-daily#3〕.

## Internal usage disclosed by Anthropic

Anthropic and the Claude Code team have publicly described their own usage several times; members' attitudes toward these numbers vary.

| Source | Numbers or practice | Reaction in the group |
|---|---|---|
| Report on 400,000 sessions (June) | Management roles had the highest success rate; beginners gave up 19% of the time | One member said bluntly it was "obviously biased"〔2026-06-22-daily#1〕 |
| Auto Mode blind test (August) | Humans blocked 13.6% of dangerous commands, the classifier 89% | Someone said he skipped permissions from day one〔2026-08-08-daily#6〕 |
| Boris podcast (August) | Hasn't edited code by hand since November 2025; submits 10–30 PRs a day | One member said its point about "rebuilding your mental model" matched what two members had said earlier〔2026-08-31-daily#1〕 |
| Code review article (October) | About 90% of Claude Code's code is written by Claude Code itself; rollback rate down more than 40% | "So rich, unlimited tokens"〔2026-10-19-daily#2〕〔2026-10-23-daily#4〕 |

## Timeline

| Month | Main changes |
|---|---|
| 2026-04 | 500 errors and usage spikes; someone suggested rolling back to 2.1.77〔2026-04-15-daily#2〕; Anthropic published a post mortem admitting a bug had degraded quality〔2026-04-23-daily#3〕 |
| 2026-05 | Reports said Microsoft cancelled internal Claude Code licenses〔2026-05-21-daily#4〕; Dynamic Workflow launched at the end of the month, and a systematic test was posted in the group the next day〔2026-05-29-daily#1〕 |
| 2026-06 | At the end of the month, steganographic detection of users in China was exposed〔2026-06-30-daily#1〕 |
| 2026-07 | Reports said Alibaba banned it internally from July 10〔2026-07-03-daily#6〕; one member used a proxy to run GPT-5.6 in Claude Code, because Codex's quota is more generous〔2026-07-13-daily#9〕 |
| 2026-08 | 2.1.224 turned on cross-session messaging by default; Auto Mode announced as the default from August 14〔2026-08-08-daily#2〕〔2026-08-08-daily#6〕 |
| 2026-09 | From 2.1.277, falls back to reading AGENTS.md when there is no CLAUDE.md〔2026-09-18-daily#8〕 |
| 2026-10 | Anthropic published its internal code review pipeline〔2026-10-23-daily#4〕 |
| 2026-11 | The group mentioned that several people on the Claude Code team had announced they were leaving Anthropic, among them Cat Wu, who joined [OpenAI]({{ '/wiki/openai/' | relative_url }}) to lead product management for Core Products〔2026-11-05-daily#10〕 |
