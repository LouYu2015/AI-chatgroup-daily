---
layout: wiki
title: Context Infrastructure
wiki_id: context-infrastructure
kind: concept
updated: 2026-11-29
permalink: /wiki/context-infrastructure/
---

In the group, Context Infrastructure (often shortened to "context infra") means taking the principles, rules, skills, facts and memories that a person or team builds up over time, organizing them into a system of files an agent can read, and building and iterating on that system as infrastructure, instead of briefing the agent from scratch in every session. The digest archive shows it being discussed from mid-April 2026 onward, and the implementation mentioned most often is [Lao Ya Tang]({{ '/wiki/lao-ya-tang/' | relative_url }}) (老鸭汤, "old duck soup"), open-sourced by group member Ya Ge〔2026-05-08-daily#12〕〔2026-05-25-daily#4〕〔2026-10-24-daily#1〕. It keeps coming up because it decides how much work the same model can do in your hands, and because it brings a new maintenance burden: whether the model actually reads the entry file, rules piling up, and whether someone else's system can be used as-is. As of November 2026, one thread of the discussion is about lightening the load: some members find a full system too heavy and slow to start, and use it only for dispatching tasks〔2026-11-09-daily#6〕; someone else open-sourced a pure-Markdown setup with budget caps and read-only validation, treating "maintaining context" as real work in its own right〔2026-11-29-daily#5〕. For managing context within a session (compaction, switching windows, how to write entry files), see [Context Engineering]({{ '/wiki/context-engineering/' | relative_url }}); for how to write a single skill, see [Skill]({{ '/wiki/skill/' | relative_url }}).

| Item | Details |
|---|---|
| In one line | "Everything is a file: search files to get knowledge, iterate on files to help future AI" (one member's summary)〔2026-09-16-daily#1〕 |
| Typical shape | A repo or large folder: entry file + axioms/rules + skill directory + memory, with scheduled jobs that consolidate new material〔2026-08-31-daily#6〕〔2026-10-24-daily#1〕 |
| Why build it | Experience compounds; on a team it can act as "half an [FDE]({{ '/wiki/fde/' | relative_url }})" (forward deployed engineer)〔2026-09-05-daily#10〕〔2026-07-25-daily#14〕 |
| Main costs | Eats context and slows startup; rules get messier as they pile up, and old rules backfire after switching models〔2026-06-23-daily#3〕〔2026-11-09-daily#6〕〔2026-08-11-daily#7〕〔2026-09-15-daily#1〕 |
| Main disagreements | Can you use someone else's system directly; do you still need an entry file; who should hold the data |

## Core Questions

### What it actually is

Bottom line: as the group uses it, it is "files + a repo" and does not depend on any vendor's memory feature; it is a whole system, not just a pile of skills.

- **It started with cross-platform memory**: in April a member wanted the various AIs on web and CLI to share memory, and another member said that is exactly the core idea of context infra: rather than waiting for vendors to tear down their moats, turn every AI capability into a skill and run everything locally〔2026-04-16-daily#7〕.
- **A system, not a skill collection**: in September a member comparing it with Matt Pocock's approach said Matt offers a set of skills, while Lao Ya Tang is a whole system that can absorb other people's skills〔2026-09-11-daily#12〕. In November Matt Pocock shared his "home repo" approach (skills, steering files and a wiki in one repo, with agents launched from there), and the same member said he had "finally caught up with" where Lao Ya Tang was a year earlier〔2026-11-11-daily#10〕.
- **Minimum viable version**: one member said that even if you do nothing else, just setting up two skills, session export and semantic search, lets you pull up past sessions; another member did this, exported half a year of sessions, and now searches them before tackling a problem, and "it usually finds how I did it before"〔2026-09-16-daily#1〕.
- **Data counts as context too**: in April an open-source health-quantification project ran regressions over data from multiple sources and found that insomnia correlated with doing AI work in the evening (a single-signal correlation above 0.5). The person sharing it said the key was the context infrastructure underneath: "without these signals, even the strongest AI couldn't work this out"〔2026-04-18-daily#3〕.

### Why it's worth building

Bottom line: members gave six kinds of reasons, each with a concrete case; most are personal impressions or personal opinions.

| Reason | Case |
|---|---|
| Compounding experience | One member consolidates at the session level every day and reflects and distills every week; he feels the output is "getting more and more on point", and it in turn pushes him to go one step further each time〔2026-05-04-daily#2〕 |
| Learnable preferences | A member argued that preferences and values are hidden in the corrections you make to AI, so chat history is worth exporting for the AI to learn from〔2026-09-05-daily#10〕 |
| Team Q&A | One member set up a team version on the company intranet, and before going on leave told colleagues to look things up in the consolidated context themselves; someone asked whether that amounts to "half an FDE", and the answer was: pretty much〔2026-07-25-daily#14〕 |
| Offline compilation | A long article broke down [OpenAI]({{ '/wiki/openai/' | relative_url }})'s internal Data Agent: online it has only about 13 tools, and all the complexity lives offline, where [Codex]({{ '/wiki/codex/' | relative_url }}) distills business semantics into documents〔2026-08-19-daily#9〕 |
| Decision memory | A forwarded article based on a talk argued that decision memory, the record of "why we did it this way", is gaining value, and proposed a Project Brain〔2026-06-28-daily#6〕 |
| Aligning in advance | One member thinks the biggest use is for judgment calls with no right answer: aligning positions with the AI ahead of time〔2026-09-16-daily#1〕 |

There are unexpected payoffs too: after one member put all his memories and insights into a GitHub monorepo, he connected [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) Deep Research directly to that repo, and the results were "surprisingly good"〔2026-05-12-daily#4〕.

### How memory gets consolidated and promoted

Bottom line: the approaches seen so far follow two ideas: make recording cheap and promotion hard; and let AI read chat history to update the rules.

- **Three times before it becomes an axiom**: one member posted a trigger log showing that a new lesson is only appended as an observation, and is not promoted to an axiom until it clears the bar of "appearing across three situations"〔2026-08-09-daily#5〕.
- **Bias writes toward precision**: a forwarded piece of memory research argued that storing one wrong memory costs more than missing one, because it keeps resurfacing in many later sessions〔2026-09-16-daily#1〕.
- **Clearing drift with chat history**: one member's personal planning files contradicted each other. Another member's fix is to have the AI scan the last six months of sessions and ask separately how the skills/context and the axioms/priorities should change; he scanned ten to twenty thousand sessions, "focusing on the big things and letting the small ones go"〔2026-09-06-daily#5〕.
- **Memory lands in expert documents**: one member organizes his agents with a routing.md plus more than 100 design docs. New memories go straight into the relevant project's design doc instead of [Claude Code]({{ '/wiki/claude-code/' | relative_url }})'s built-in memory, and the overall system only holds the management philosophy. The member who asked then started calling it "Duck Flock (群鸭)": each long-running agent gets its own pot of duck soup〔2026-07-19-daily#11〕.
- **Keep objective and subjective apart**: one member thinks retrieval is enough for technical experience, while subjective preferences such as writing style are noisy and need careful hand-tuning〔2026-09-16-daily#1〕.

### Personal systems and team systems

Bottom line: one member found that personal skills turn generic and stop working well as soon as they are published to the team; one solution proposed in the group in June is to have the team layer handle "discovery and sharing" and leave adaptation to the AI.

| Approach | Key points | Source |
|---|---|---|
| Shared team repo | One repo holds the whole team's context and skills; the skills a company can distribute are mostly SOPs | 〔2026-04-17-daily#9〕 |
| Knowledge consolidated alongside code | A game codebase over 10 years old: for each feature the AI writes up a knowledge md, and humans verify it during code review | 〔2026-04-23-daily#11〕 |
| A large product team | Each folder has a `.ai` directory for prompts, each person maintains their own AGENTS.md, and there is no global file | 〔2026-06-10-daily#11〕 |
| Skill marketplace | The team layer stores no information; it lets team members discover each other's skills, personal quirks included | 〔2026-06-23-daily#3〕 |
| Tencent TeamAI CLI | A shared Git repo that is pulled automatically at the start of each session; personal changes go through merge requests | 〔2026-09-11-daily#9〕 |
| Pod + `.dev` | Teams of 3–4 people; each project's `.dev` holds its own skills, SOPs and architecture docs | 〔2026-09-12-daily#4〕 |
| Pure-Markdown single source of truth | One pure-Markdown setup per repo; agents may not change decisions a human has confirmed | 〔2026-11-29-daily#5〕 |

The shift to "the team layer is a marketplace" came in June. One member's team version stored only knowledge and SOPs, so what he built up in daily use couldn't be distilled back into it. Another member replied that team context infra "is not the place to store the information the team needs", and that adapting things to each person's own system is the AI's job〔2026-06-23-daily#3〕. When TeamAI CLI came out, one member worried that shared skills would interfere with each other, and another confirmed that could happen〔2026-09-11-daily#9〕.

### Across tools: does the model read your files?

Bottom line: the same set of files behaves differently across agents and models, and "it's written down" does not mean "it was read". Members ran into this from May through November. For how to write entry files, see [Context Engineering]({{ '/wiki/context-engineering/' | relative_url }}).

- **Different models**: in May a member said the same system switched fine between [OpenCode]({{ '/wiki/opencode/' | relative_url }}) and Claude Code, but on [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}), when agents.md said to read a certain file first, the model "flat-out refused to read it"〔2026-05-08-daily#4〕; in July [GLM-5.2]({{ '/wiki/glm/' | relative_url }}) didn't follow the file-path references in agents.md〔2026-07-07-daily#20〕; in October DeepSeek crammed five rule files into a single `cat`, and the output got truncated, so it effectively read none of them〔2026-10-18-daily#5〕.
- **Claude misses things too**: in August a member said that whenever he scolds Claude, "it's always 'sorry, I forgot to read it'"〔2026-08-31-daily#6〕; in November another said that after he deleted CLAUDE.md, Claude Code "sometimes doesn't read" AGENTS.md either〔2026-11-17-daily#8〕.
- **Dynamic discovery is a gacha pull**: one member found that relying only on file routing to let the agent find files itself gave hit-or-miss behavior; after he appended his principles directly to the system instruction at the start of the session, he said this mode had never gone wrong〔2026-08-07-daily#2〕.
- **The pain of two entry files**: Shopify's CEO once considered banning Claude Code at the company because it didn't read AGENTS.md〔2026-08-26-daily#8〕; in September, after Claude Code added a fallback to reading AGENTS.md, a member said "I can finally throw away one of the two files in Lao Ya Tang"〔2026-09-19-daily#4〕.

### Bloat and maintenance

Bottom line: the system grows into a new kind of legacy mess, and old rules backfire when you switch models. The responses go two ways: delete old rules as models improve, or write extra constraints targeting the new model's bad habits.

- **Eating context**: one member said that with skills dumped freely into his company monorepo, Claude Code burned 70k of context the moment it opened, and "Sonnet simply couldn't get any work done"; the same month he said skills headers took nearly 80K and memory 70–80K, and he had turned off Claude Code's memory〔2026-06-10-daily#11〕〔2026-06-23-daily#3〕.
- **The mess just changed shape**: in August a member said there are now prompt spaghetti-code mountains, skill ones, rules ones and claude.md ones; with models iterating fast and evals not keeping up, nobody dares delete old rules〔2026-08-11-daily#7〕.
- **Old rules backfiring on new models**: in September a member complained that [GPT-6 Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) kept adding work on its own. One member diagnosed it as the skills, instructions and memory accumulated in the project quietly adding work, and another checked and confirmed that old memory and shared workflows still contained broader requirements. The member who made the diagnosis also said that context designed for older models (such as Sonnet) amplifies over-engineering when used with Astra, and suggested listing the places where Astra tends to over-design and writing them into the coding guidelines〔2026-09-15-daily#1〕〔2026-09-20-daily#1〕.
- **Slimming down as models improve**: in May a member relayed that inside [Anthropic]({{ '/wiki/anthropic/' | relative_url }}), every new model prompts a full read-through of the system prompt to delete what the model can already do. He cleared out a fair number of skills himself, and also found [Cursor]({{ '/wiki/cursor/' | relative_url }}) syntax left in his CLAUDE.md that never triggers in Claude Code at all〔2026-05-28-daily#8〕.

## Different Implementations

Bottom line: implementations seen in the group range from "a single file" to "hundreds of documents", and the trade-off is mainly between loading cost and coverage. Each row below is one member's or one project's approach.

| Implementation | Shape | Trade-off |
|---|---|---|
| [Lao Ya Tang]({{ '/wiki/lao-ya-tang/' | relative_url }}) | A large folder: must-read files, skills and tools, with scheduled jobs that update memory | Comprehensive, but criticized as heavy and slow to start〔2026-10-24-daily#1〕〔2026-11-09-daily#6〕 |
| One-line pointer | claude.md contains a single sentence: go read the context repo's agents.md | Lightest of all, but depends on the model being willing to go read it〔2026-05-27-daily#5〕 |
| agents.md only | No skills and no [MCP]({{ '/wiki/mcp/' | relative_url }}); an agents.md in each folder controls which tools are in scope | Fine-grained, but has to be written directory by directory〔2026-09-09-daily#12〕 |
| core + INDEX | SOUL.md, USER.md, COMMUNICATION.md, with rules and axioms each having an index | Another member questioned whether Claude reads them at all〔2026-08-31-daily#6〕 |
| Duck Flock | routing.md + more than 100 expert design docs | Each agent gets its own pot; the overall system only holds the philosophy〔2026-07-19-daily#11〕 |
| Project Brain | 6 root pages in Git, split into a rewritable consensus layer and an append-only timeline | A member pushed back: "AI writing code may cost zero, but cleaning up after AI doesn't"〔2026-06-28-daily#6〕 |
| Pure-Markdown single source of truth | Each fact has exactly one owner document, with hot/warm/cold tiers and read-only validation scripts | The author admitted most of the cost-saving numbers come from a single-model sandbox〔2026-11-29-daily#5〕 |
| Tencent TeamAI CLI | A shared Git repo; for experimental features, friction signals decide whether something gets consolidated into the team knowledge base | A member worried that skills would interfere with each other〔2026-09-11-daily#9〕 |

Products are moving in this direction too: when OpenAI Presence launched in July, one analysis argued that it builds failure logs, reproduction, patching and regression into the product, which has a bit of a context infrastructure flavor; another member said it is "basically just storing the jsonl"〔2026-07-22-daily#1〕.

## Key Numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| 10 minutes | How long one task took a member running context infra on OpenCode; the cause was thought to be overly heavy context | April | 〔2026-04-16-daily#13〕 |
| 70k / nearly 80K | Tokens of context eaten by skills when one member opened Claude Code | June | 〔2026-06-10-daily#11〕〔2026-06-23-daily#3〕 |
| 10–20% | Share of skills that hit odd problems when one company adapted them across tools | June | 〔2026-06-23-daily#3〕 |
| Ten to twenty thousand | Number of sessions (half a year's worth) one member had the AI scan to update his rules | September | 〔2026-09-06-daily#5〕 |
| Same / 8% more | Agoda replayed production MRs: removing all context and keeping a carefully written AGENTS.md gave the same completion rate, and the run with context spent 8% more | November | 〔2026-11-13-daily#11〕 |
| 0.8→1.9 MB | In the pure-Markdown setup above, the v2 heavy-governance route went through 36 versions in 4 months, the skills directory ballooned, and none of the 5 repos converged | November | 〔2026-11-29-daily#5〕 |
| 20 times | Number of times the same project's checker blocked unauthorized changes to confirmed rules in production sessions | November | 〔2026-11-29-daily#5〕 |

## Debates and Disagreements

### Burns tokens and too heavy: is it worth it?

- **Those who find it too heavy**: as early as April a member found it slow on OpenCode〔2026-04-16-daily#13〕; in November two members both felt that loading Lao Ya Tang made startup slower. A third said it suits tasks rather than ordinary questions, and one of the first two added that it suits dispatching asynchronous work, while for quick answers he just uses ChatGPT Instant〔2026-11-09-daily#6〕.
- **Those who think it can be trimmed**: one member suggested having Codex make progressive disclosure more aggressive so simple tasks take a fast-start path〔2026-11-09-daily#6〕; the author of the pure-Markdown setup set 11 hard budget caps on skills in CI〔2026-11-29-daily#5〕.
- **A different kind of cost**: one member found that the web app, which has no AGENTS.md, gave advice that looked much smarter; another explained that the web app has no project knowledge so its thinking is broader, while agents inside a project tend to be more "craftsman-like" and narrow〔2026-11-10-daily#7〕.

### Do you still need entry files and rules?

- **Those who would delete them**: in September a member, going by his experience with [Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}), said new models need direction rather than specific instructions, so you can delete AGENTS.md and let the model explore on its own〔2026-09-23-daily#9〕; in October another said dropping AGENTS.md had no effect whatsoever〔2026-10-18-daily#5〕.
- **Those who would keep them**: one member disagreed, saying AGENTS.md is still useful as a directory of the docs; the rule that makes his Codex tasks rebase automatically lives there〔2026-09-23-daily#9〕.

### Can you just use someone else's system?

- **You can't copy it wholesale**: in May a member recommended Lao Ya Tang to a colleague, who couldn't use it because much of it is the author's personal stuff; he compared it to "weighing out two pounds of Lego for you and then snapping a photo of his finished build"〔2026-05-08-daily#12〕. Another member, after using someone else's skills, said he "started to understand why you should distill yourself"〔2026-05-13-daily#7〕; in September a member said your own soup is best simmered yourself〔2026-09-11-daily#12〕.
- **You can borrow from each other**: one member thinks the value is in the community effect: learning a mindset used to take lots of practice, and now tweaking a skill is enough to plant someone else's experience into your own system〔2026-09-16-daily#1〕.
- **Systems get tied to models too**: one member said context tuned for older models amplifies over-engineering when handed straight to Astra, "so now I only use Astra and not other models; they can't use this pot of soup"〔2026-09-15-daily#1〕.

### Does more consolidation make you better, or narrower?

- **An amplifier**: a member asked whether ordinary people who keep consolidating might drag their own level down. One member sees it as a neutral amplifier: capable people get more capable, and people with fixations get their biases reinforced; another flatly said "it'll definitely drag you down"〔2026-09-16-daily#1〕.
- **Filter bubble**: in July a member worried that the system would be shaped by him, becoming more and more like him and less and less flexible〔2026-07-18-daily#16〕.

### Who owns the context?

- **Data has to be portable**: an analysis of OpenAI Presence warned that if failure logs and regression sets can't be exported, companies can't take with them the lessons they paid for〔2026-07-22-daily#1〕; in November a forwarded long article argued that the next bottleneck for agents is "who owns your stuff, where it lives, and who can read and write it", and suggested asking where the data ends up before choosing a tool〔2026-11-09-daily#14〕.
- **Cloud products don't connect to local systems**: in October a member dropped [Grok]({{ '/wiki/grok/' | relative_url }}) Bot because its memory and skills couldn't connect to Lao Ya Tang, leaving his workflow split into two tracks; another member got stuck at the same point: each bot has its own memory, and he can't distribute a copy to every one of them, so he switched to having a Chief of Staff bot recruit the others itself〔2026-10-24-daily#1〕.
- **Security concerns**: in the team version, a Claude Tag–style setup was shut down over security risk〔2026-07-25-daily#14〕; the author of the pure-Markdown setup extended it to non-code directories, and a member replied that he was "afraid of sensitive information leaking"〔2026-11-29-daily#5〕.

### Where does the "why" behind decisions live?

In November one member argued for recording the why on the spot in comments, PRs or commit messages, using "diff → blame → PR" as a cheap index that doesn't depend on chat history. Another member thinks the why is hard to write down fully and that the agent should go look up the session from back then; he had just been burned: tracking down the origin of an ADR together with an agent turned into "the hardest thing I did all day"〔2026-11-29-daily#4〕.

## Practical Tips

- **Export your sessions first and make them searchable**: set up session export and semantic search, and before solving a problem, check how you solved it before〔2026-09-16-daily#1〕.
- **When turning experience into a skill, write three things**: success criteria, mistakes the AI has actually made, and deterministic tools; add an index.md to the Skills folder and reference it in AGENTS.md〔2026-05-26-daily#1〕.
- **Only write what the model can't figure out**: the model reads CI scripts and workflows on its own, so instructions should cover "when to use this" and non-obvious constraints〔2026-06-12-daily#9〕.
- **Record a one-off lesson as an observation first**: promote it to a rule only once it recurs, to avoid over-generalizing〔2026-08-09-daily#5〕.
- **Axioms only at the global level, details in projects**: store technical details in project-level files and keep project details out of the global layer, or it easily bloats〔2026-09-16-daily#1〕〔2026-07-19-daily#11〕.
- **Trigger consolidation with natural language**: just say "consolidate the current session", or hand it to a scheduled job; slash commands aren't supported by every [harness]({{ '/wiki/harness/' | relative_url }})〔2026-09-11-daily#12〕.
- **Force-load key principles**: when dynamic discovery is unreliable, append the principles to the start of the session; or use a deterministic scanner to check for violations afterward and inject the rules via stdout so the AI fixes them, at the cost of running one full round of reasoning first〔2026-08-07-daily#2〕.
- **Delete rules first when you switch models**: ask of each rule "what problem is this still solving now?"; when writing evals is too hard, remove one or two skills whenever a task result disappoints you and see what changes〔2026-05-28-daily#8〕〔2026-09-23-daily#9〕.
- **Have the AI give it a checkup from chat history**: periodically have the AI propose changes to skills and axioms based on the last few months of sessions〔2026-09-06-daily#5〕.
- **Organize it as a directed acyclic graph**: when things get messy, have the AI re-layer them into entry routing, skills and miscellany, and look over the top two layers yourself〔2026-11-09-daily#6〕.

## Timeline

| Month | Main changes |
|---|---|
| 2026-04 | Start of the digest archive; a member said the group had already been discussing the idea for several months. Approaches such as cross-platform memory, a shared team repo, and consolidating knowledge alongside code were proposed〔2026-04-16-daily#7〕〔2026-04-17-daily#10〕〔2026-04-17-daily#9〕〔2026-04-23-daily#11〕 |
| 2026-05 | Cross-tool "differences in taste": different models read the same files differently〔2026-05-08-daily#4〕; Lao Ya Tang opened up its skill ecosystem, and the idea of "write the skill first, then execute" was put forward〔2026-05-25-daily#4〕〔2026-05-26-daily#1〕; slimming down skills was proposed〔2026-05-28-daily#8〕 |
| 2026-06 | A member complained that skills were eating large amounts of context; the team layer shifted toward a "skill marketplace"〔2026-06-10-daily#11〕〔2026-06-23-daily#3〕 |
| 2026-07 | "Duck Flock": memory lands in each expert document〔2026-07-19-daily#11〕; OpenAI Presence was seen as productized context infra〔2026-07-22-daily#1〕 |
| 2026-08 | Three ways to inject instructions (forced at the start, heartbeat, after-the-fact checks)〔2026-08-07-daily#2〕; the phrase "prompt spaghetti-code mountain" appeared〔2026-08-11-daily#7〕 |
| 2026-09 | Using chat history for compounding and for clearing drift〔2026-09-05-daily#10〕〔2026-09-06-daily#5〕; Tencent TeamAI CLI; Claude Code falls back to reading AGENTS.md; old rules backfire on Astra〔2026-09-11-daily#9〕〔2026-09-19-daily#4〕〔2026-09-15-daily#1〕 |
| 2026-10 | A member extracted a personal benchmark from his system to see whether the boundaries of his work shift after model updates〔2026-10-18-daily#3〕; Grok Bot can't connect to local systems〔2026-10-24-daily#1〕 |
| 2026-11 | Complaints that it's "too heavy", and using it only to dispatch work〔2026-11-09-daily#6〕; Matt Pocock's home repo〔2026-11-11-daily#10〕; the pure-Markdown single-source-of-truth setup was open-sourced〔2026-11-29-daily#5〕 |
