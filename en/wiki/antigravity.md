---
layout: wiki
title: Antigravity
wiki_id: antigravity
kind: tool
updated: 2026-12-24
permalink: /wiki/antigravity/
---

Antigravity is [Google]({{ '/wiki/google/' | relative_url }})'s coding agent tool. Version 2.0, launched at Google I/O in May 2026, turned it from an IDE plugin into a standalone desktop app and added a command-line tool, `agy`; Gemini CLI was then shut off for Pro/Ultra users〔2026-05-19-daily#4〕. If you want to use [Gemini]({{ '/wiki/gemini/' | relative_url }}) 4 Argon through your subscription, Antigravity is the way in〔2026-10-25-daily#4〕. As of November 2026, some members praise Argon and Neon for writing〔2026-10-25-daily#4〕〔2026-11-20-daily#7〕 and planning〔2026-11-30-daily#3〕, but complaints about Antigravity as a piece of software have never let up: it is buggy and awkward to use〔2026-11-21-daily#6〕, the quota rules keep changing〔2026-11-23-daily#4〕〔2026-11-29-daily#3〕, and the account region check is strict〔2026-11-23-daily#6〕〔2026-11-27-daily#2〕. One member simply has other agents drive it instead〔2026-11-21-daily#6〕.

| Item | Details |
|---|---|
| Developer and form | Google; a desktop app, the Antigravity IDE and the `agy` CLI all coexist, plus a mobile app〔2026-05-19-daily#4〕〔2026-11-20-daily#7〕〔2026-10-18-daily#8〕 |
| Subscription required | Comes with a Gemini subscription (US prices): Pro at $20, Ultra at $100/$200〔2026-05-19-daily#4〕〔2026-11-23-daily#4〕〔2026-11-13-daily#7〕. Subscription quota can't be used in third-party tools (as stated in June), but the $10 monthly API credit that comes with Pro can〔2026-06-02-daily#7〕〔2026-11-27-daily#2〕 |
| How the group uses it | Writing and planning with the Gemini 4 models〔2026-10-25-daily#4〕〔2026-11-30-daily#3〕; some also have [Codex]({{ '/wiki/codex/' | relative_url }}) or [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) call `agy` as a subagent〔2026-11-18-daily#8〕〔2026-11-21-daily#6〕 |
| Main complaints | Buggy software and an awkward interface〔2026-06-29-daily#12〕〔2026-11-21-daily#6〕; if Google decides your account is in China, it won't work at all〔2026-11-23-daily#6〕〔2026-11-27-daily#2〕 |
| Current status | Quota was reset several times in November, with the resets on the 23rd and at Thanksgiving applying to all users〔2026-11-18-daily#13〕〔2026-11-27-daily#3〕, and on the 30th some members were reset early again〔2026-12-01-daily#4〕; another reset came on December 24, with the weekly reset time unchanged〔2026-12-24-daily#8〕; Google says the change that charged `--agent` runs 4x quota has been rolled back〔2026-11-23-daily#4〕〔2026-11-29-daily#3〕 |

## Current verdict

Based only on discussion from October and November. Over those two months, the praise in the group went mostly to the models inside; when people talked about the Antigravity software itself, it was almost all complaints.

- **Awkward software**: in mid-October two members tore into the mobile app〔2026-10-18-daily#8〕. In November one member said the [harness]({{ '/wiki/harness/' | relative_url }}) itself is poor〔2026-11-13-daily#7〕; another said sessions on a remote machine can't be connected to from the local desktop app, only from the web version, and two more also found it awkward to use〔2026-11-21-daily#6〕.
- **"Not made for humans, made for AI"**: one member had Codex ([GPT-6.2 Sol]({{ '/wiki/gpt-sol/' | relative_url }})) call Neon inside Antigravity to build a 3D head model. A `/goal` run went all day and used less than 10% of the tokens〔2026-11-21-daily#6〕. Another member drives it remotely with acpx. In his per-CLI stats, Antigravity has the most sessions (399, versus 120 for Claude and 305 for Codex), but its total time is only about 430 minutes, less than Claude's 1238 and Codex's 998〔2026-11-21-daily#6〕.
- **A confusing model menu**: the November 20 menu listed Gemini 4 Neon, Argon, Hydrogen, two Orchestrators and Gemini 3.8 Flash, plus Claude and GPT-OSS. One member's reaction: if you're not familiar with them, who can tell which is which〔2026-11-20-daily#7〕. A week earlier the menu also had Carbon〔2026-11-13-daily#7〕.
- **One member calls Gemini "a true god"**: at the end of November he said Gemini "gets work done, talks like a human, and can even pick up the whip and flog Codex." He was using it inside agy to direct Codex〔2026-11-30-daily#3〕.

### The Claude inside is mostly for show

In November, Antigravity's model list included [Claude Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}) and Sonnet 5.5, and using them there carried no risk of an [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) account ban (see [Claude account bans]({{ '/wiki/claude-ban/' | relative_url }}))〔2026-11-13-daily#7〕. As for why Antigravity can offer Claude at all, one member's explanation is that Claude is deployed on GCP, the same way [OpenAI]({{ '/wiki/openai/' | relative_url }}) is available on Azure〔2026-11-20-daily#7〕. But several members agree the quota is tiny:

- "Gone in no time"; another member estimated about 10 minutes〔2026-11-13-daily#7〕.
- "The Opus you get in Gemini's $100 plan doesn't even match what you get in Claude's $20 plan. It's just a mascot."〔2026-11-20-daily#7〕
- A Pro user: "Very little quota, better than nothing." For heavy Claude use he still goes back to Anthropic directly〔2026-11-30-daily#3〕.

## Typical uses

| Use | How | Source |
|---|---|---|
| Writing | Write articles with Argon rather than routing through GPT; one member only uses agy for a polish pass before exporting | 〔2026-10-25-daily#4〕 |
| Subagent for Claude Code | Have Claude wrap "call the Antigravity CLI" into a [skill]({{ '/wiki/skill/' | relative_url }}), used for broad first-pass searches and polishing | 〔2026-11-18-daily#8〕 |
| Called by Codex | Codex calls Neon, reviews the output and adjusts how it makes the calls | 〔2026-11-21-daily#6〕 |
| Split planning and execution | Neon plans in Knowledge Work mode, [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) executes | 〔2026-11-30-daily#3〕 |

In the writing row, two members prefer Argon and another only uses agy for polishing; each of the other three rows is one member's setup. Back in June, one member was already recommending feeding the whole harness documentation to 3.5 Flash as context and relying on its speed to have it debate itself over and over〔2026-06-02-daily#7〕.

## Disputes and disagreements

### Is it stable?

The same member has said both: model calls are stable, the software isn't.

- **Stable for calling Gemini**: in June one member said Gemini's biggest pain point is stopping halfway through a task, and Antigravity is a harness where that happens less〔2026-06-19-daily#13〕. He later added that Gemini often crashes midway in third-party harnesses like [OpenCode]({{ '/wiki/opencode/' | relative_url }}), while Antigravity has been consistently stable〔2026-06-29-daily#12〕.
- **Buggy software**: the same day, he also said the software has too many bugs: "killed it nearly ten times in one afternoon"〔2026-06-29-daily#12〕. Also in June, members ran into subagents not inheriting `--dangerously-skip-permissions`, so every action had to be approved by hand〔2026-06-06-daily#11〕, plus a deleted database〔2026-06-19-daily#15〕 and a score column filled with random numbers〔2026-06-17-daily#18〕. At the end of July a screenshot showed it, after failing to fix Codex, solemnly announcing that "Codex has been renamed Antigravity"〔2026-07-28-daily#17〕.

### Reverse proxies and ACP access

- **Google tightening up**: starting with `agy` CLI 1.5.17, running a custom agent with `--agent` was charged at 4x quota, which the release notes didn't mention. On November 27 a Google collaborator closed the issue, calling it "intended by design"; a later capture of the page showed the change had been rolled back. At the time, one article recommended setting `AGY_CLI_DISABLE_AUTO_UPDATE=1` to pin the version〔2026-11-29-daily#3〕. On November 29 one member used magpie to turn his subscription into an API, and his Antigravity account was banned〔2026-11-30-daily#1〕.
- **The group's view**: one member only uses agy through ACP; another thinks the point is to force people to use AGY itself, not just its models〔2026-11-29-daily#3〕. Several members believe that even if a reverse proxy doesn't get you banned, it will very likely get you a [dumbed-down]({{ '/wiki/model-regression/' | relative_url }}) model〔2026-11-30-daily#1〕.

## Practical tips and pitfalls

- **Know which app is which**: the Antigravity desktop app is like today's [Cursor]({{ '/wiki/cursor/' | relative_url }}) agent or Claude Code, the Antigravity IDE is like the old Cursor IDE, and then there is the Gemini app. One member only then realized he had installed the old one〔2026-11-20-daily#7〕. In June there were also three command-line tools, `gemini`, `agy` and `agy-ide`, and one member suspected "these three each report to a different VP"〔2026-06-29-daily#12〕.
- **Remote development only supports Linux hosts** (as of June): one member found that Mac and other systems aren't supported as remote hosts; another said this is a long-standing Windsurf issue〔2026-06-28-daily#11〕.
- **Gemini working on the web doesn't mean agy will**: web Gemini and agy run separate region checks〔2026-11-27-daily#2〕.
- **Check your account's region first** (November): when you get "not currently available in your location" while web Gemini works fine, two cases in November turned out to be accounts that Google had assigned to China〔2026-11-13-daily#7〕〔2026-11-23-daily#6〕; in a third, a member judged it was the same cause and said no proxy setting would help〔2026-11-27-daily#2〕. Log in and look at which country version the [Google Terms of Service page](https://policies.google.com/terms) shows; the assignment doesn't depend on the IP you log in from〔2026-11-27-daily#2〕.
- **Changing the region**: one member submitted a change request to Google and was moved from China to Singapore the same day〔2026-11-13-daily#7〕; another had three requests rejected, then spent a day watching YouTube on a Japanese IP and got through on the next try〔2026-11-27-daily#2〕.
- **Only route two domains**: sending `cloudcode-pa.googleapis.com` and `daily-cloudcode-pa.googleapis.com` through a Japanese node is enough; the whole machine doesn't need to go through the proxy〔2026-11-30-daily#2〕. On Windows, someone also recommended the [antigravity-proxy](https://github.com/yuaotian/antigravity-proxy) patch, which routes only the Antigravity process through the proxy〔2026-11-27-daily#2〕.
- **A ban may lift on its own**: in October one member's Antigravity account was flagged with a region-unavailable error, and two appeals got no reply; he said the previous time, an unban email arrived after ten days to two weeks. Another member had earlier been banned for "violating the terms of service"; the appeal went nowhere, and a month later the ban was suddenly lifted〔2026-10-16-daily#6〕.
- **Don't turn your subscription into an API**: one member said exporting the token to other tools gets accounts banned〔2026-10-25-daily#4〕, and by the end of November someone had been banned for exactly that〔2026-11-30-daily#1〕.
- **Try Knowledge Work mode**: one member measured Neon spending more than twice as long reading documents and thinking in this mode as in Software Engineering mode; another guessed the modes use different effort settings〔2026-11-30-daily#3〕.
- **Telemetry traffic rumor**: a tweet claimed it uploads about 100 GB a day in the background, that turning off telemetry doesn't help, and that blocking `play.googleapis.com` fixes it. This is a single unverified claim; nobody in the group checked it〔2026-11-23-daily#6〕.
- **Quota drains fast**: in June one member on the $20 plan used it all up before a single task finished〔2026-06-06-daily#11〕; after the November 23 reset two members felt it was draining faster than before〔2026-11-23-daily#4〕, and someone else "burned through a week's quota in two hours"〔2026-11-27-daily#3〕.

## Timeline

| Month | Main changes |
|---|---|
| 2026-05 | 2.0 and the CLI launched at I/O; Gemini CLI stopped serving Pro/Ultra users from June 18〔2026-05-19-daily#4〕; a Codex folder was visible in the launch video〔2026-05-21-daily#13〕 |
| 2026-06 | Members tried it out; feedback centered on subagent approvals, a deleted database, software bugs and insufficient quota〔2026-06-06-daily#11〕〔2026-06-19-daily#15〕〔2026-06-29-daily#12〕 |
| 2026-07 | Gemini 3.6 Flash added along with a weekly quota reset for all users; the group shrugged〔2026-07-22-daily#13〕 |
| 2026-10 | Region checks tightened and some accounts were flagged as unavailable〔2026-10-13-daily#2〕〔2026-10-16-daily#6〕; two members picked Argon as their first choice for writing, accessed through agy〔2026-10-25-daily#4〕 |
| 2026-11 | Several resets on November 18, November 23 and around Thanksgiving, and Carbon opened to the Pro tier〔2026-11-18-daily#13〕〔2026-11-23-daily#4〕〔2026-11-27-daily#3〕; the `--agent` 4x-charge controversy and bans for reverse-proxy use〔2026-11-29-daily#3〕〔2026-11-30-daily#1〕 |
| 2026-12 | A mid-week quota reset on the 24th left the weekly cycle unchanged; one member called it "basically a free extra week"〔2026-12-24-daily#8〕 |
