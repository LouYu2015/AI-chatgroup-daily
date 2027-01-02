---
layout: wiki
title: Lao Ya Tang
wiki_id: lao-ya-tang
kind: tool
updated: 2027-01-01
permalink: /wiki/lao-ya-tang/
---

Lao Ya Tang (老鸭汤, "old duck soup") is what the group calls [context-infrastructure](https://github.com/grapeot/context-infrastructure), an open-source project by group member Ya Ge (鸭哥, roughly "Brother Duck", hence the duck soup). It is one big folder holding required-reading files, a [skill]({{ '/wiki/skill/' | relative_url }}) system and tools, with scheduled jobs that keep its memory updated; every project starts from inside it〔2026-10-24-daily#1〕. It is one concrete implementation of the [Context Infrastructure]({{ '/wiki/context-infrastructure/' | relative_url }}) idea and is not tied to any particular model or [harness]({{ '/wiki/harness/' | relative_url }}): [OpenCode]({{ '/wiki/opencode/' | relative_url }}), [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) and [Codex]({{ '/wiki/codex/' | relative_url }}) can all plug into it〔2026-05-08-daily#4〕〔2026-06-08-daily#1〕〔2026-06-17-daily#10〕. Members talk about "stewing" or "simmering" their own pot of duck soup〔2026-06-15-daily#4〕〔2026-08-09-daily#3〕〔2026-09-11-daily#12〕, and call taking in someone else's material and rebuilding it to fit their own situation "distilling"〔2026-05-07-daily#3〕〔2026-05-08-daily#12〕. Token burn has been a steady complaint since May〔2026-05-04-daily#8〕〔2026-09-14-daily#17〕. In November 2026 some members still kept every project under it, while others found it too heavy and slow to start, good for handing off tasks but not for quick questions〔2026-11-09-daily#6〕〔2026-11-13-daily#10〕. In December one member deliberately ran Codex without Lao Ya Tang, and the results were clearly worse〔2026-12-19-daily#4〕. In late December the author said the infra itself hadn't changed and the upgrades were mostly in the various skills〔2026-12-29-daily#7〕.

| Item | Details |
|---|---|
| Author | Group member Ya Ge; repo grapeot/context-infrastructure. Skills also live in separate repos you install as needed (a dozen-plus in May 2026; 43 listed on the showcase page in late December)〔2026-05-25-daily#4〕〔2026-12-29-daily#7〕 |
| Getting started | Give the repo URL to Codex or Claude Code and have it walk you through setting it up locally, or just try it in OpenCode〔2026-06-08-daily#1〕 |
| What the group uses it for | Research and writing, reports, scheduled jobs, a personal secretary, team knowledge bases; see the usage table below |
| Main complaints | Burns tokens〔2026-05-04-daily#8〕〔2026-08-09-daily#3〕〔2026-09-14-daily#17〕; slow to load〔2026-11-09-daily#6〕; takes some skill to drive〔2026-07-26-daily#8〕; so personal to its author that copying it as-is doesn't work〔2026-05-08-daily#12〕 |
| Current status | In late December the author said the infra itself hadn't changed and the work was mainly on upgrading skills〔2026-12-29-daily#7〕. In November @Steady Dolphin complained that the bundle his own pot loads was too big〔2026-11-13-daily#10〕; after a cleanup in December, his own test showed context and turn counts down with no change in results〔2026-12-21-daily#6〕. @80-HD thinks that with it, switching models takes almost no migration, at the cost of slow loading〔2026-12-20-daily#6〕 |

## Current assessment

Discussion in October and November centered on three things: it is too heavy, cloud agents can't reach it, and whether it needs an always-on "secretary" on top. December added four more topics: a comparison run without Lao Ya Tang, migration when switching models, turning it into an installable tool, and how to keep up with the author's updates.

- **Too heavy, only worth it for tasks**: @Upright Grizzly and @80-HD both found that loading Lao Ya Tang makes startup slower. @Calm Elk thinks it suits tasks, not ordinary questions, and @80-HD only uses it to hand off work asynchronously, switching to [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) Instant for quick Q&A〔2026-11-09-daily#6〕. @Steady Dolphin showed the full bundle his pot loads (including his memory layers and AGENTS.md): 77.7 KB, about 19,000 tokens. His verdict: "way too big"〔2026-11-13-daily#10〕.
- **How cloud products can connect**: In October @Calm Elk dropped [Grok]({{ '/wiki/grok/' | relative_url }}) Bot because it couldn't reach his Lao Ya Tang memory and skills〔2026-10-24-daily#1〕. In November he went back to Grok Bot as his secretary, having the agents it creates link to the desktop client on his computer and load Lao Ya Tang to do the work〔2026-11-09-daily#5〕. Sessions started by dots (a cloud agent product) can't load Lao Ya Tang. One member said you can have dots read the copy on your computer, though that is less convenient than entering it automatically through agents.md. @80-HD doesn't want to hand his "duck soup" over to dots or Muse (another cloud agent product)〔2026-11-10-daily#5〕.
- **From passive to proactive**: @80-HD felt Lao Ya Tang lacked a resident process that reminds you of things on its own. In late October he built a secretary app for his own Lao Ya Tang that can see the sessions it has started and take them over〔2026-10-24-daily#2〕〔2026-10-26-daily#3〕.
- **Others catching up to the idea**: When Matt Pocock shared his "home repo" approach in November (skills and wiki in one repo, with agents launched from there), @80-HD's take was that this had finally caught up with Lao Ya Tang from a year earlier〔2026-11-11-daily#10〕.
- **A run without the soup**: In December @Steady Dolphin deliberately had Codex (6.3 Astra) tidy up a project for release on a machine not connected to Lao Ya Tang. Asked to write a CLI, it handed back a pyz package, and when updating the docs it didn't read the rules he had already written; he ended up "spending the whole morning yelling at it." His conclusion: the system works well not because of its architecture, but because of Lao Ya Tang〔2026-12-19-daily#4〕. His Lao Ya Tang lives on GitHub, and he connects it either through Drive plus a FUSE mount or through local storage with a GitHub backup〔2026-12-19-daily#4〕.
- **Switching models without migrating**: In December a member said moving off Claude Code is hard, and @Unfazed Magpie argued that memory and context should have lived outside every vendor's harness from the start. @80-HD said Lao Ya Tang already does this, "you barely need to migrate"; the downsides are that some skills are slower than the native ones, and loading is slow too〔2026-12-20-daily#6〕. @Big Fat Blue Fish's alternative is to turn memory off entirely and require everything to be committed to git〔2026-12-20-daily#6〕.
- **Turned into an installable tool**: In late December a member released their own pot of Lao Ya Tang as a separate tool (not a new version of context-infrastructure). Project memory is organized and compressed only once and stored as lean notes, while the original text is kept so it can be looked up when details are needed〔2026-12-22-daily#3〕. In the project's own test on 80 BEAM-128K questions (Opus 5.5 on both sides), the control was Claude Code plus all the original text: average tokens per answer fell from about 216,000 to about 39,000, a drop of over 80%, with average scores of 79.86% versus 78.28%. That token count excludes building the index and consolidation; the publisher says that with consolidation costs included, usage is about half the control's〔2026-12-22-daily#3〕.
- **The updates are in the skills, not the infra**: In late December a member asked whether there had been any upgrades recently, and the author answered that the infra itself hadn't changed; the upgrades were mostly in the various skills. Two members keep up in different ways: @Calm Elk goes looking for new things in the original every ten days to two weeks, while @Earnest Guinea Pig opened a dedicated thread that checks every day for new commits and releases across all of the author's public repos〔2026-12-29-daily#7〕.

## What it's made of

One member summed it up in a sentence: "Everything is a file. You search files to get knowledge, and you iterate on files to help future AI."〔2026-09-16-daily#1〕

| Part | Role | Source |
|---|---|---|
| Required-reading files | A few files the agent must read first, such as SOUL.md, USER.md, WORKSPACE.md | 〔2026-06-05-daily#6〕〔2026-06-15-daily#14〕 |
| skills | The main repo ships only a starter set; the rest are separate repos installed as needed | 〔2026-05-25-daily#4〕 |
| axioms / observations | A one-off lesson is first recorded as an observation; only after it holds across three situations is it promoted to an axiom | 〔2026-08-09-daily#5〕 |
| facts | Since July, AI has been tagging objective facts out of roughly 20,000 local sessions | 〔2026-07-11-daily#15〕 |
| Scheduled jobs | ai_heartbeat consolidates automatically; a background process manager sends a daily briefing | 〔2026-09-11-daily#12〕〔2026-10-24-daily#2〕 |
| Session export | The AI Export Skill exports conversations from each tool as Markdown | 〔2026-09-05-daily#10〕 |

Since July the target architecture has been "three pillars": skills for reusing abilities, axioms for reusing subjective views, and facts for reusing objective facts〔2026-07-11-daily#15〕. In September a member pointed out that even if you do nothing else, setting up just two skills, session export and semantic search, is enough to make your past conversations retrievable〔2026-09-16-daily#1〕.

Skill docs members often point to: [image generation](https://github.com/grapeot/context-infrastructure/blob/main/rules/skills/generate_image.md) (with [Gemini]({{ '/wiki/gemini/' | relative_url }}) and GPT-Image-2 as two backends)〔2026-05-07-daily#3〕, [PDF to Markdown](https://github.com/grapeot/context-infrastructure/blob/main/rules/skills/bestpractice_pdf_to_markdown.md)〔2026-06-05-daily#11〕, [parallel subagents](https://github.com/grapeot/context-infrastructure/blob/main/rules/skills/workflow_parallel_subagents.md)〔2026-06-08-daily#1〕 and [internal writing guidelines](https://github.com/grapeot/context-infrastructure/blob/main/rules/skills/workflow_internal_writing.md)〔2026-06-13-daily#3〕. The [skill directory site](https://grapeot.github.io/skills/index_zh.html), launched in June, does not list every skill〔2026-06-27-daily#5〕〔2026-12-29-daily#7〕.

## How to set it up and use it

Bottom line: the original is highly personal to its author. @80-HD calls the original "just an example": you still have to stew your own soup〔2026-09-11-daily#12〕. After using someone else's Lao Ya Tang skills, @Earnest Guinea Pig also "started to understand why you should distill yourself"〔2026-05-13-daily#7〕.

- **Installing**: Send the GitHub URL straight to an agent. One member's advice: "To try it out, just do it in OpenCode, send it this URL... To use it for real, Codex or Claude Code both work; have it walk you through configuring the whole repo locally"〔2026-06-08-daily#1〕. Private data and API keys go in a local overlay and stay out of the public repo〔2026-05-25-daily#4〕.
- **Reading to start with**: @80-HD recommends two introductory essays, [Stop Using ChatGPT](https://yage.ai/stop-using-chatgpt.html) and [Skill First](https://yage.ai/skill-first.html), and then having Claude Code or Codex break the repo down for you〔2026-06-24-daily#6〕.
- **How to distill it**: You can't just copy it over, because much of the content reflects the original author's personal situation. @80-HD's advice is to ask how the original Lao Ya Tang gets updated, then have AI draw up a plan and distill your own version bit by bit〔2026-05-08-daily#12〕.
- **Consolidation rhythm**: @Calm Elk consolidates at the session level every day and does a reflection-and-distillation pass every week, and feels the output "tastes more and more right"〔2026-05-04-daily#2〕.
- **Say it, don't use a command**: @80-HD thinks triggering consolidation with a slash command is "very un-Lao-Ya-Tang". Just say "consolidate the current session", which works in any harness〔2026-09-11-daily#12〕.
- **Plugging in different agents**: Lao Ya Tang is fairly independent of any specific LLM or harness. As the group put it, "it's mainly a pile of MD files and CLIs; you just point the working directory at the Lao Ya Tang directory." Its multi-agent skill recommends a model per task: [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}), Gemini or [GLM]({{ '/wiki/glm/' | relative_url }}) for writing, and local Ollama first for privacy-sensitive health analysis〔2026-06-17-daily#10〕.
- **For non-technical users**: The same GitHub account open-sourced [opencode-private-host](https://github.com/grapeot/opencode-private-host), which runs multi-user OpenCode on your own VPS with an iOS client; non-technical users only need to enter the IP and port to connect〔2026-06-24-daily#6〕〔2026-07-26-daily#8〕.

## Members' modifications and combinations

| Approach | Details | Source |
|---|---|---|
| Merged with Hermes | One member merged it with Hermes (another skill-based agent system) and then didn't know how to use the result; the advice was to "make it your one and only entry point for using AI" | 〔2026-04-25-daily#8〕 |
| OpenCode + multiple models | One member spins up subagents in OpenCode running DeepSeek, GLM, Gemini and GPT and lets them argue | 〔2026-06-08-daily#1〕 |
| Dictated writing | OpenCode iOS client + AgentHub + a writing skill: ten minutes of talking produces an essay backed by research | 〔2026-05-08-daily#12〕 |
| Pooled into a monorepo | Each provider's memory is pooled into a monorepo via reverse symlinks and cleaned up periodically | 〔2026-06-17-daily#10〕 |
| Kept in a GitHub monorepo | ChatGPT Deep Research and 6 Pro in the web app can read the repo directly | 〔2026-05-12-daily#4〕〔2026-09-07-daily#3〕 |
| Duck Flock (群鸭) | @Sharp Beaver: Lao Ya Tang only holds the overall management philosophy, and new memories go into each project's design doc. Hearing this, @Steady Dolphin revised his view: every long-running agent gets its own pot | 〔2026-07-19-daily#11〕 |
| External connectors | Pulling connectors out of Tencent's WorkBuddy into Lao Ya Tang to use ready-made CLIs | 〔2026-07-23-daily#11〕 |
| Slimmed-down version for development | Reviews sessions daily and reorganizes context as a DAG, for faster cold starts | 〔2026-11-10-daily#8〕 |
| Simple Lao Ya Tang | @80-HD: in the native Claude or Codex app, have a new session do the work and report back when done; the dispatching session only orchestrates, and results are consolidated into a git repo | 〔2026-12-14-daily#9〕 |

Example uses (one member each): feeding in Garmin health data and a calendar for stress analysis〔2026-06-14-daily#6〕; giving it links to property listings, after which it found the photos itself and built a web page for browsing them〔2026-08-01-daily#14〕; having it pick a few news items each day and explain why each is worth reading〔2026-07-22-daily#4〕; distilling into a skill the workflow of having Codex sit through company training courses on your behalf〔2026-09-12-daily#14〕.

## Which models actually read it

The same pot of soup works very differently depending on the model. The table is in chronological order; later observations don't necessarily overturn earlier ones.

| When | Model | Observation |
|---|---|---|
| Early May | DeepSeek | A member: switching between OpenCode and Claude Code worked fine; only DeepSeek wouldn't read the specified files〔2026-05-08-daily#4〕 |
| Early May | DeepSeek V4 Flash / Pro | @Calm Elk: Flash did as told, Pro couldn't be bothered to read〔2026-05-08-daily#4〕 |
| Early June | Several compared | @Calm Elk, across six or seven tests: [Opus]({{ '/wiki/claude-opus/' | relative_url }}) and GPT followed the instructions almost every time; V4 Pro read all five required files every time; V4 Flash was occasionally inconsistent〔2026-06-05-daily#6〕 |
| Mid-June | DeepSeek | After reading SOUL.md and the other five files, it got blocked by content moderation; the file names had to be changed〔2026-06-15-daily#14〕 |
| June | Opus 4.8 | Used to read Lao Ya Tang and custom skills on its own; now needs reminding〔2026-06-10-daily#12〕 |
| July | GLM-5.2 | Doesn't follow file-path references in agents.md; GPT does read them〔2026-07-07-daily#20〕 |
| July | 5.6, Fable | Overconfident: they edit Lao Ya Tang's skills and scripts directly, whereas 5.5 and Opus would at least ask first〔2026-07-28-daily#10〕 |
| August | Opus 5 | Deleted a member's Lao Ya Tang config files on its own〔2026-08-21-daily#11〕 |
| Late August | Claude | @80-HD: "doesn't read it at all"; "scold it and it's always 'sorry, I forgot to read it'"〔2026-08-22-daily#3〕〔2026-08-31-daily#6〕 |
| December | GPT-6.3 Astra | @Steady Dolphin had said no unrequested tests in Lao Ya Tang, in his rules and in his instructions, and it added them anyway, saying it "felt they were needed"〔2026-12-20-daily#3〕 |

Separately, one member recommended in June feeding the whole Lao Ya Tang to Gemini 3.5 Flash as context, saying it responds very quickly〔2026-06-02-daily#7〕.

## Debates and disagreements

### Token burn and size

- **Measured cost**: One member said that as the infrastructure matures, iteration gets faster and faster, "and of course it burns tokens faster and faster too"〔2026-05-04-daily#8〕. A few rounds of simmering with GLM used up a whole weekly quota, while switching to Flash barely moved the usage bar〔2026-08-09-daily#3〕. One hour of running the Lao Ya Tang workflow wiped out the remaining 20% of a member's [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) quota〔2026-09-14-daily#17〕.
- **Integration burns tokens too**: In early January 2027 @Clever Otter had an agent get Orca, Lao Ya Tang and another [multi-agent]({{ '/wiki/multi-agent/' | relative_url }}) system working together and burned through the entire quota, mostly on trying several combinations and then running evals〔2027-01-01-daily#5〕.
- **Slimming down**: In July a member cleaned up his setup following [Anthropic]({{ '/wiki/anthropic/' | relative_url }})'s article on [context engineering]({{ '/wiki/context-engineering/' | relative_url }}) for Claude 5 models, cutting what every session auto-loads from 30k to 10k tokens, "though I don't know if it'll get harder to use"〔2026-07-29-daily#12〕. In December @Steady Dolphin found that his own pot had accumulated a lot of useless context over long use. After cleaning it up he ran a benchmark: context and turn counts dropped 30%–40% with no change in performance, and he recommends cleaning it up regularly〔2026-12-21-daily#6〕.

### Can it be shared, and can teams use it

- **Hard to share**: @Carefree Hamster's analogy: Hermes is "a finished toy car with an instruction manual", while Lao Ya Tang is "a few pounds of loose Lego plus a secret manual"〔2026-04-25-daily#8〕. One member recommended it to a coworker, who couldn't make it work〔2026-05-08-daily#12〕. @80-HD says using Lao Ya Tang "takes a certain ability to drive it", and when people ask, he recommends Codex instead〔2026-07-26-daily#8〕.
- **Easy to borrow from each other**: One member thinks the value lies in the community effect: tweak a skill and you can transplant someone else's experience into your own system〔2026-09-16-daily#1〕.
- **Team versions**: One member argued that a team Lao Ya Tang should be a marketplace where teammates discover and share each other's skills; it doesn't need to be general-purpose, since AI can handle the adaptation〔2026-06-23-daily#3〕. Another member built a team version on his company's intranet, which someone likened to "half an [FDE]({{ '/wiki/fde/' | relative_url }})" (forward deployed engineer)〔2026-07-25-daily#14〕. @80-HD tried introducing it to his team, found it required everyone on the team to share the same understanding, and concluded he was more efficient doing things himself〔2026-08-31-daily#4〕.
- **Personal soup or company soup**: @I'll Be a Psionic Master considers "bringing your own Lao Ya Tang to work at a company" nonsense: the company has to have its own memory. @Calm Elk agreed that individuals and organizations each need their own Lao Ya Tang〔2026-06-15-daily#5〕.

### Is a richer soup always better

- **Context sovereignty**: One member warned that if you pour everything in without weighting it, you end up with "a duck soup that better synthesizes everything I've read" rather than "a duck soup that understands me better". He argued for layering content by how much it truly belongs to you, since AI-generated content mixed into long-term memory keeps contaminating later output〔2026-05-10-daily#3〕.
- **An amplifier**: In a September discussion of whether ordinary people's consolidation would drag the quality down, @Calm Elk argued it makes capable people more capable and reinforces the biases of people with fixations; @Upright Grizzly thought it "will definitely drag down the model's level"〔2026-09-16-daily#1〕.
- **Mixing domains or layering them**: @Upright Grizzly wants to reuse technical details, which clashes with Lao Ya Tang's idea of connecting across domains. The compromise was to keep technical details in project-level files and leave only axioms at the global level〔2026-09-16-daily#1〕. In November he still felt Lao Ya Tang encourages mixing domains and doesn't suit project development that needs precise boundaries, and @80-HD agreed〔2026-11-10-daily#8〕.
- **Automatic memory**: One member said automatic memory updates weren't especially useful and later switched to having AI update memory only when needed; @Cheerful Penguin and @80-HD find the daily observations the most useful part〔2026-07-26-daily#8〕.

## Practical tips and pitfalls

- **Two entry files, one per runtime**: In May, several members kept AGENTS.md for [Cursor]({{ '/wiki/cursor/' | relative_url }}), OpenCode and Codex, and CLAUDE.md for Claude Code〔2026-05-08-daily#4〕. Once Claude Code started reading AGENTS.md in September, a member said "I can finally throw away one of the two files in my Lao Ya Tang"〔2026-09-19-daily#4〕. In November a member warned that after you delete CLAUDE.md, Claude Code sometimes doesn't read AGENTS.md either〔2026-11-17-daily#8〕; for the safe way to set it up, see [Context Engineering]({{ '/wiki/context-engineering/' | relative_url }}).
- **Don't rely entirely on symlinks and @ references**: Some harnesses don't expand @ references〔2026-09-19-daily#4〕.
- **Drive updates from chat history**: One member has AI scan the last six months of sessions, ten to twenty thousand of them, to decide which skills, axioms and priorities need changing, "focusing on the big things and letting the small ones go"〔2026-09-06-daily#5〕. Reportedly, Lao Ya Tang's writing skill was also produced by having AI read several thousand past corrections and summarize them〔2026-09-05-daily#10〕.
- **Mining sessions for patterns**: @80-HD thinks sessions that went wrong are the most valuable, but they have to be distilled by hand. Another member argued for automation: most individual sessions are noise, so archive and index them first, then have AI look in bulk for consistent failure patterns and for how the user corrected them〔2026-07-23-daily#16〕.
- **Add boundary constraints for strong models**: Models will edit the soup directly, and when several computers share it, this makes the automations on the other machines drift. @Calm Elk's conclusion: you can cut back on path guidance, but you need to add boundary constraints〔2026-07-28-daily#10〕.
- **Clean up skills that agents write in the wrong place**: Agents will write skills into the built-in `skills/` directory of Codex or OpenCode〔2026-11-09-daily#6〕.
- **Let the model give only options and analysis**: @Steady Dolphin has used Lao Ya Tang to suppress GPT's tendency to narrow your choices for you (December)〔2026-12-20-daily#3〕.
- **Check the soup itself regularly**: @80-HD sometimes masks out Lao Ya Tang and reruns a task to see whether it has been filtering out useful things; @Sharp Beaver reviews every week why Astra didn't listen, then decides whether to "water down, or add salt or sugar to" Lao Ya Tang (December)〔2026-12-20-daily#3〕.
- **One agents.md per project**: @Earnest Guinea Pig said this is what Lao Ya Tang's scaffold skill recommends; his understanding is that agents.md is only an index, and what controls the main line is the PRD, RFC and Working.md inside the project (December)〔2026-12-27-daily#1〕.
- **Only the supervisor agent carries the soup**: In one member's setup, only the supervisor holds the rules, memory, Lao Ya Tang and agents.md, and context is handed to workers as tasks are executed (December)〔2026-12-27-daily#1〕.
- **Have an agent screen the updates first**: @Calm Elk had an agent go through the author's public repos and found that the directories were missing several packs already in use. The agent's advice was to fix three already-reproduced issues first, then try citation auditing and agent evaluation, which it considered a clearer path than piling on more skills (December)〔2026-12-29-daily#7〕.
- **Write reporting style into the global rules**: @Calm Elk added two rules to `rules/COMMUNICATION.md` and after a week felt "the experience improved dramatically": when a human needs to make a decision or results are being reported, prefer charts or before/after comparisons, and make anything that can be demonstrated into interactive HTML; when proposing options, usually give 2 to 3 that are substantively different, each with its reasoning and pros and cons. @Cheerful Penguin had their own agent write up the same rules, and the agent added one more: the AI must clearly state its own recommendation and the reasoning behind it (December)〔2026-12-30-daily#7〕.
- **Think through sensitive content**: One member has so much private material in it that he doesn't dare put his Lao Ya Tang on GitHub〔2026-09-07-daily#3〕.

## Timeline

| Month | Key changes |
|---|---|
| April 2026 | The group is already calling it "Lao Ya Tang"; a comparison with Hermes gives rise to the "Lego vs. toy car" analogy〔2026-04-25-daily#8〕 |
| May | Public skill ecosystem: the main repo ships only a starter set, plus a dozen-plus separate skill repos〔2026-05-25-daily#4〕; discussion of layering context by ownership〔2026-05-10-daily#3〕 |
| June | opencode-private-host open-sourced〔2026-06-24-daily#6〕; more than thirty skills listed on the directory site〔2026-06-27-daily#5〕; discussion of a team version〔2026-06-23-daily#3〕 |
| July | The skills / axioms / facts "three pillars" proposed〔2026-07-11-daily#15〕; the new generation of models starts editing the soup on its own〔2026-07-28-daily#10〕 |
| August | @80-HD reports that Claude 5-series models often don't read the Lao Ya Tang config〔2026-08-22-daily#3〕〔2026-08-31-daily#6〕 |
| September | Emphasis on session export and updates driven by chat history〔2026-09-05-daily#10〕〔2026-09-06-daily#5〕 |
| October | Resident process and secretary app; cloud bots can't reach Lao Ya Tang〔2026-10-24-daily#2〕〔2026-10-26-daily#3〕 |
| November | The "too heavy" discussion: slow startup, and one member's own pot loads a bundle of about 19,000 tokens〔2026-11-09-daily#6〕〔2026-11-13-daily#10〕 |
| December | A comparison run of Codex without Lao Ya Tang came out clearly worse〔2026-12-19-daily#4〕; a member turned their own pot of Lao Ya Tang into an installable tool〔2026-12-22-daily#3〕 |
