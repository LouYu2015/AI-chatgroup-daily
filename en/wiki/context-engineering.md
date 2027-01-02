---
layout: wiki
title: Context Engineering
wiki_id: context-engineering
kind: concept
updated: 2026-12-30
permalink: /wiki/context-engineering/
---

When the group talks about "context engineering," it means deciding what an agent gets to see within a session: what goes into the entry files (CLAUDE.md, AGENTS.md), how to compact or switch to a fresh window when the session fills up, whether files already read stay in context, and how to hand off when starting a new session. It keeps coming up because the same model performs very differently under different contexts: one member imported the code review rules accumulated in his own open-source project into a blank repo, and the C++ that [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) wrote improved noticeably〔2026-09-14-daily#9〕. For long-lived personal or team context systems, see [Context Infrastructure]({{ '/wiki/context-infrastructure/' | relative_url }}); the open-source implementation most used in the group is [Lao Ya Tang]({{ '/wiki/lao-ya-tang/' | relative_url }})〔2026-05-04-daily#2〕〔2026-10-24-daily#1〕. As of December 2026, the discussion mostly converges on "write less, write it right, and let the model fetch what it needs." After [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) published new context engineering guidance for the Claude 5 generation in July, one member had an AI draft a plan based on that article and cut the context auto-loaded into every session from 30k to 10k tokens, though he admitted much of what he removed was redundancy he hadn't cleaned up in a long time〔2026-07-29-daily#12〕. In September [OpenAI]({{ '/wiki/openai/' | relative_url }}) also released a guide to slimming down skills for Astra〔2026-09-12-daily#3〕. Meanwhile, members were still running into models not reading rules that had been written into files in October and November〔2026-10-18-daily#5〕〔2026-11-17-daily#8〕, and in late December members were also discussing GPT-6.3 Astra losing the main line in long sessions〔2026-12-27-daily#1〕.

| Item | Details |
|---|---|
| Entry files | Approach shared in the group in November: shared rules go in AGENTS.md, and the first line of CLAUDE.md is just `@AGENTS.md`〔2026-11-17-daily#8〕 |
| Common pitfall | Rules written but not read by the model: members have called out [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}), [GLM]({{ '/wiki/glm/' | relative_url }}) and Claude〔2026-08-07-daily#2〕〔2026-07-07-daily#20〕〔2026-08-31-daily#6〕 |
| Context budget | One member counted skills and memory each taking 70–80K tokens at startup; in May someone was already pruning skills on model upgrades, and in July someone cut the auto-loaded context from 30k to 10k〔2026-06-23-daily#3〕〔2026-05-28-daily#8〕〔2026-07-29-daily#12〕 |
| Long sessions | From May, several members considered hand-picking when to compact outdated; the cost of long sessions shifted to caching, network traffic, the model slacking off and losing the main line〔2026-05-31-daily#5〕〔2026-07-21-daily#14〕〔2026-06-25-daily#8〕〔2026-12-27-daily#1〕 |
| Main disagreements | Whether AGENTS.md is needed at all; one session compacted over and over vs. frequently starting new ones; whether to split sessions by topic when long conversations lose the main thread; recording the "why" on the spot vs. digging through records later |

## Core questions

### Entry file: AGENTS.md or CLAUDE.md

Bottom line: the approach shared in the group in November puts shared rules in AGENTS.md and makes CLAUDE.md a single import layer; symlinks and "delete CLAUDE.md and rely on the official fallback" were both pointed out as unreliable〔2026-09-19-daily#4〕〔2026-11-17-daily#8〕.

| Period | Approach or change | Source |
|---|---|---|
| April | One member symlinked CLAUDE.md to AGENTS.md and GEMINI.md, routing everything to `.rules/` | 〔2026-04-26-daily#16〕 |
| May | Several people maintained two entry files: AGENTS.md for [Cursor]({{ '/wiki/cursor/' | relative_url }})/OpenCode/Codex, CLAUDE.md for [Claude Code]({{ '/wiki/claude-code/' | relative_url }}), each tuned to the model's preferences | 〔2026-05-08-daily#4〕 |
| May | One member's CLAUDE.md held a single sentence: go read the AGENTS.md in the context repo | 〔2026-05-27-daily#5〕 |
| August | Shopify's CEO considered banning Claude Code at the company because it reads only CLAUDE.md, causing a split brain | 〔2026-08-26-daily#8〕 |
| September | Starting with Claude Code v2.1.277, it falls back to reading AGENTS.md when a directory has no CLAUDE.md; `.agents/skills` and `.claude/skills` remain two separate sets | 〔2026-09-18-daily#8〕〔2026-09-19-daily#4〕 |
| November | First line of CLAUDE.md is `@AGENTS.md`, with only Claude Code-specific content below it; subdirectories handled the same way | 〔2026-11-17-daily#8〕 |

The November write-up listed several pitfalls〔2026-11-17-daily#8〕:

- `@AGENTS.md` must appear verbatim in the body text. Wrapping it in quotes or backticks, or putting it in a code block, breaks the import.
- Symlinks are not recommended: in checkouts with `core.symlinks=false`, a symlink becomes a plain 9-byte file.
- If the launch directory or any parent directory contains CLAUDE.md, .claude/CLAUDE.md or CLAUDE.local.md, Claude Code skips the AGENTS.md fallback; the user-level global ~/.claude/CLAUDE.md does not trigger the skip.
- An import in the root directory doesn't cover subpackages. Each needs its own copy, and you should check what actually got loaded with `/context all`.

### Written down, but does the model read it?

Bottom line: when an entry file only references other file paths, whether those files get read depends entirely on the model and the [harness]({{ '/wiki/harness/' | relative_url }}). DeepSeek and GLM have been called out for not reading them, and some members say Claude doesn't either. Bold emphasis sometimes works (GLM) and sometimes doesn't (DeepSeek); the same August discussion also mentioned injecting rules directly at the start of the session, or checking compliance afterward with code〔2026-08-07-daily#2〕.

| Model/tool | Behavior | Source |
|---|---|---|
| DeepSeek | AGENTS.md says to read a certain file first, and it "absolutely refuses to read it"; even with "no exceptions whatsoever" in bold it still doesn't | 〔2026-05-08-daily#4〕〔2026-08-07-daily#2〕 |
| DeepSeek V4.1 Flash | Crammed five rule files into a single `cat`; the output was truncated, so effectively nothing was read | 〔2026-10-18-daily#5〕 |
| GLM-5.2 | Doesn't follow the paths referenced in AGENTS.md, while GPT does; adding emphasis fixes it | 〔2026-07-07-daily#20〕 |
| Claude | One member complained twice in August that it didn't read his custom config, not even user.md, and would apologize and go read it once scolded; he suspected this was linked to loading optimizations after the 5-series release | 〔2026-08-31-daily#6〕〔2026-08-22-daily#3〕 |
| [Codex]({{ '/wiki/codex/' | relative_url }})/GPT 5.5 | Doesn't like reading Claude-style instructions; you have to let Codex rewrite them itself | 〔2026-05-08-daily#4〕 |
| Astra | AGENTS.md said not to use browser use, and it opened the browser anyway | 〔2026-09-20-daily#1〕 |

There is a structural explanation for DeepSeek's behavior: after reading the paper, @Big Day in the Group concluded that its compressed attention only "roughly remembers" the early part of a prompt, so the most important instructions should go at the end. But in a multi-turn conversation, that instruction gradually gets pushed toward the front〔2026-10-29-daily#4〕.

### Is more context always better?

Bottom line: no. As early as June, members complained about a big chunk of context being eaten at startup; from July on, the official guides from Anthropic and OpenAI, plus several sets of secondhand data, all pointed toward cutting back. For how to write and slim down skills themselves, see [Skill]({{ '/wiki/skill/' | relative_url }}).

- **Skills and memory eat the budget**: one company's monorepo let everyone add skills freely, and Claude Code used up 70k tokens just on opening, so "Sonnet simply can't get any work done"〔2026-06-10-daily#11〕. Another count put the skills headers at nearly 80K and memory at 70–80K〔2026-06-23-daily#3〕.
- **Old rules backfire on new models**: in September, Astra kept adding extra work to small tasks; one member investigated and confirmed that broader requirements in old memory and a shared workflow were driving it〔2026-09-15-daily#1〕. @Do-Gooder Mao Yiren's take: if you switch to Astra but your context was still designed for Sonnet, it will improvise and over-engineer all the way〔2026-09-20-daily#1〕.
- **Memory stores need cleaning too**: in December one member cleared out the useless context that had built up in their Lao Ya Tang memory store; in a benchmark they ran themselves, context and turn counts dropped by 30%–40% with no change in performance. They recommend cleaning it up regularly〔2026-12-21-daily#6〕.
- **Official guides**: OpenAI's September guide for Astra says that when skill descriptions are too long or too numerous, Codex truncates them, and recommends that descriptions only state when to use the skill and that the root document be a minimal router〔2026-09-12-daily#3〕. The [Fable 5.1]({{ '/wiki/fable-5/' | relative_url }}) guide recommends deleting the previous generation's suppression-style rules〔2026-09-23-daily#9〕.
- **Comparative data**: when a skill library grew to 202 skills, the agent's pass rate dropped by up to 21%; in Vercel's controlled evaluation, the skill was never triggered in 56% of cases (relayed from an article)〔2026-07-28-daily#15〕. According to notes from the AIE Shanghai conference, Agoda replayed production MRs and found that removing all context and keeping only a carefully written AGENTS.md gave the same completion rate, while including the context actually cost 8% more〔2026-11-13-daily#11〕.

There is evidence in the other direction too: the open-source project's context mentioned above let Astra write its own custom XML and scripting language outright〔2026-09-14-daily#9〕. For the disagreement, see "Is AGENTS.md needed?" below.

### Compact, switch windows, or run long

Bottom line: as windows grew larger and auto-compaction more frequent, several members already considered hand-picking when to compact outdated in May〔2026-05-31-daily#5〕. The questions now are the side effects of long sessions (caching, traffic, slacking off, losing the main line) and new mechanisms beyond compaction.

| Period | Tool | What happened | Source |
|---|---|---|---|
| April | Codex | GPT-5.5 in Codex actually had only 400K, not the advertised 1M | 〔2026-04-27-daily#6〕 |
| May | General | One member: models advertised at 1M are really effective up to about 200K; another: Claude Code gets unstable past 85% | 〔2026-05-13-daily#7〕 |
| August | Codex | 1M can be configured manually; [Sol]({{ '/wiki/gpt-sol/' | relative_url }}) drops to 73.8% on MRCR in the 512K–1M range | 〔2026-08-17-daily#7〕 |
| September | Codex | Experimental "never compact" mode: the model keeps its own notes and retrieves across windows | 〔2026-09-08-daily#8〕 |
| October | Codex | GPT-6.1 Sol's default context raised from 272k to 500k, officially to reduce compaction | 〔2026-10-12-daily#1〕 |

Some side effects of long sessions:

- **Cache prefixes**: why don't agents unload files they've already read? @Breezy Cheetah's answer: as soon as the prefix changes, the cache is invalidated. Another member added that vendors differ: some save results to files and look them up later, while Codex relies on compaction〔2026-11-19-daily#7〕. An article also argued that compaction should delete from the tail first to preserve the prefix〔2026-05-16-daily#5〕.
- **Traffic and lag**: the Codex desktop app keeps screenshots and generated images as base64 in the session history; one person had a single session file of 2.1G〔2026-07-17-daily#15〕. Very long sessions upload a large amount of context on every resume; one member's upload traffic was at least 23GB in 24 hours〔2026-07-21-daily#14〕〔2026-08-01-daily#6〕.
- **Slacking off once it senses the length**: one member explained that Claude can sense how much context it has used and tends to wrap up before compaction triggers; another was told to narrow the scope when only 5% of a 1M window had been used〔2026-06-25-daily#8〕.
- **Losing the main line**: in late December one member said GPT-6.3 Astra puts too much weight on recent discussion: insert B, C and D partway through task A, then return to A, and it has forgotten the plan it started with; having it go back and re-read helps somewhat. Another member had also noticed it overweighting recent discussion. A third hadn't run into it on their own tasks, but in their experience you have to actively restate the main line over a multi-turn conversation on open-ended tasks, or it easily drifts off course〔2026-12-27-daily#1〕.

### Handoffs across sessions

Bottom line: the handoff methods below all write state into files or commits rather than relying on the tool's built-in memory. For how to build a long-term memory system, see [Context Infrastructure]({{ '/wiki/context-infrastructure/' | relative_url }}).

- **Extract before compacting**: whenever compaction is about to happen, one member first runs a context extraction pass, then opens a new session and loads the result into it; the extracted content is basically used only by the agent itself〔2026-10-18-daily#2〕.
- **Record failures too**: one member requires that when an approach doesn't work, the agent first writes a post-mortem and commits it. Astra sometimes goes back through these records on its own, which "lets it keep working for a dozen-plus hours straight"〔2026-10-13-daily#7〕.
- **Keep state outside the context**: LoopX, open-sourced by a ByteDance engineer, keeps goals, to-dos, permissions and evidence outside the model's context; the agent writes back at every step, so work can resume after switching sessions or even models〔2026-08-03-daily#10〕.
- **Auto memory turned off**: one member said Claude Code's memory "often records nonsense" and has turned it off〔2026-06-23-daily#3〕; another requires new memories to go into a specific project's design doc, not into Claude Code's own memory〔2026-07-19-daily#11〕. In December, when 6.3 Astra repeatedly bringing up a user's past in chat came up, two members said they had turned memory off; another suggested first checking Codex's memory summary to see whether old context was contaminating things〔2026-12-27-daily#1〕.
- **Isolate across projects**: one member thinks coding agents shouldn't have cross-project memory; when needed, point them to the other project manually〔2026-09-19-daily#9〕.

### Repo-level context files

Bottom line: when rules are shared across multiple repos and people, every approach seen in the group ends up as Git repos plus Markdown. For what to put at the team level and how to consolidate it, see [Context Infrastructure]({{ '/wiki/context-infrastructure/' | relative_url }}); shared-repo approaches like Tencent's TeamAI CLI are covered there too〔2026-09-11-daily#9〕.

| Approach | How it works | Source |
|---|---|---|
| A large product team | Each folder gets an `.ai` directory for prompts; each person maintains their own AGENTS.md at their root, with no project-level global file | 〔2026-06-10-daily#11〕 |
| Home repo | Matt Pocock: keep skills and a wiki in one home repo, with AGENTS.md listing the paths of the other repos | 〔2026-11-11-daily#10〕 |
| A pure-Markdown approach open-sourced by a member | One README acts as the router; decisions confirmed by a human may not be rewritten by the agent | 〔2026-11-29-daily#5〕 |

That author's own testing includes a cautionary example: v2 took a heavy-governance route, going through 36 versions in 4 months, the skills directory grew from 0.8 MB to 1.9 MB, and none of the 5 repos converged〔2026-11-29-daily#5〕.

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| 67 seconds | End-to-end time for one subagent creation plus round trip | August | 〔2026-08-31-daily#6〕 |
| 1.80 s vs 27.17 s | Window-switch time for Codex's note-taking mechanism vs. the old compaction (single test) | September | 〔2026-09-08-daily#8〕 |
| About 8 KB | Anchor context re-injected every turn by [Antigravity]({{ '/wiki/antigravity/' | relative_url }}) | November | 〔2026-11-11-daily#10〕 |
| 88% less, only 4.5% faster | Input volume and speed after deleting DeepSeek's past reasoning; accuracy dropped | November | 〔2026-11-14-daily#7〕 |
| 251 KB / 1,351 times | Size of one repo's entry file, and the number of truncations it triggered over 15 days | November | 〔2026-11-29-daily#5〕 |

## Debates and disagreements

### Is AGENTS.md needed?

- **Those who think it can go**: in September one member argued that new models only need a direction, so you can delete AGENTS.md and let the model explore on its own〔2026-09-23-daily#9〕; in October another dropped AGENTS.md and saw "no impact at all"〔2026-10-18-daily#5〕.
- **Those who think it must stay**: @Do-Gooder Mao Yiren treats AGENTS.md as a documentation index and "the text box for customizing Codex," and puts rules like automatic rebasing in it〔2026-09-23-daily#9〕. He also advocates installing no skills or [MCP]({{ '/wiki/mcp/' | relative_url }}) and delivering all instructions only through per-folder AGENTS.md files〔2026-09-09-daily#12〕, and holds that "anything typed into the chat box is unreliable; you can only reference files"〔2026-08-22-daily#3〕.
- **Side evidence**: in November, @Upright Grizzly felt that the web app, which has no AGENTS.md, gave advice that seemed smarter. @Elegant Guinea Pig's explanation: the web app has no project knowledge so its thinking is broader, while agents inside a project lean toward a narrow, craftsman-like style〔2026-11-10-daily#7〕. Neither of them argued for deleting AGENTS.md.

### One long-running session, or frequent new ones

- **Long-run camp**: one member cited ByteDance's edgebench paper as showing that continuous auto compact beats opening a new window〔2026-07-06-daily#14〕; another keeps the conversations that run workflows open forever: "one context window is one coworker"〔2026-08-01-daily#6〕; someone else said Astra rarely goes off track even after ten compactions〔2026-10-16-daily#5〕.
- **New-session camp**: in April one member suggested manually compacting and starting a new task once [Opus]({{ '/wiki/claude-opus/' | relative_url }}) 1M reaches 70%〔2026-04-22-daily#8〕; Codex users, because of the traffic problem, favored opening new project-level sessions first〔2026-07-21-daily#14〕; the same member who said Astra stays stable also thinks running `/new` each time is still necessary〔2026-10-16-daily#5〕; in December, @Big Fat Blue Fish's impression was that 6.3 Astra holds up for a whole day, then loses focus, and opening a new session brings it back; their conclusion is that automatic handoff is needed〔2026-12-23-daily#4〕.
- **Who compacts better, Codex or Claude**: @Sharp Beaver thinks Codex is worse than Claude; @Do-Gooder Mao Yiren compacts several times per task and has never had a problem from it〔2026-09-12-daily#2〕.

### Long conversations lose the main thread: split sessions by topic?

In late December, picking up the topic of 6.3 Astra losing the main thread, two members disagreed on two points: whether to split sessions by topic, and whether humans can get stronger〔2026-12-28-daily#4〕.

- **No need to split sessions**: @Steady Dolphin's solution is to have a super agent keep hold of task A the whole time and hand C and D, which get slipped in along the way, to two disposable subagents. In their view sessions aren't needed, a Google Doc or Feishu (ByteDance's workplace chat app) is enough, and "it's humans who can get infinitely stronger": you used to be able to manage only one employee, and now you can manage ten or twenty.
- **Split sessions by topic, and design the interface around human weaknesses**: @Steadfast Marten said that they themselves are the one who forgets A first. With a single main agent, they bring up something else before it has replied, miss the reply, then remember much later and go back to ask. Their conclusion is that AI can get arbitrarily strong but humans can't, so the interface should be designed around human weaknesses; what they have in mind is a chat tool that connects everyone, where two people can open multiple sessions by topic.

### Where the "why" behind decisions lives

- **Write it on the spot**: @Big Fat Blue Fish argues the why should go straight into comments or the PR description; Astra will follow the "diff → blame → PR" path on its own〔2026-11-29-daily#4〕.
- **Look it up afterward**: @Upright Grizzly thinks the why is hard to write down completely, so the agent should go search the sessions from when the code was developed. He had just been burned: "the most laborious thing that day" turned out to be working with the agent to figure out why a certain ADR had been written in the first place〔2026-11-29-daily#4〕.

## Practical tips

For how to write and slim down skills, see [Skill]({{ '/wiki/skill/' | relative_url }}); for how to divide context among multiple agents, see [Multi-agent]({{ '/wiki/multi-agent/' | relative_url }}). The table below notes the applicable tool and period, and marks tips proposed by only one member.

| Tip | How | Tool/period | Source |
|---|---|---|---|
| Manual compaction template | Output only the goal, what's done, files changed, blockers and next steps, within 15 lines, and use it to open a new session (one member) | Opus 1M, April | 〔2026-04-22-daily#8〕 |
| Put rules in the entry file | According to one member, the entry file is re-injected on compaction, so you can point to a checklist from it | Claude Code, May | 〔2026-05-13-daily#7〕 |
| Inject principles directly | Append principles to the system instruction at the start of the session instead of relying on dynamic discovery (one member) | herdr, August | 〔2026-08-07-daily#2〕 |
| Post-hoc lint injection | A deterministic scanner checks for violations, then feeds the rules back via stdout (one member) | Writing skill, August–October | 〔2026-08-07-daily#2〕〔2026-10-13-daily#7〕 |
| Put important instructions last | Place key requirements at the end of the prompt (one member's advice after reading the paper), or write them into a document for the model to read (another member) | DeepSeek, October | 〔2026-10-29-daily#4〕 |
| Canary | Put a conspicuous form-of-address requirement in CLAUDE.md; when the model stops following it, reset the context (a folk remedy circulating online) | Claude Code, July | 〔2026-07-16-daily#27〕 |
| Heavy work in subprocesses | Run expensive tasks with `claude -p` or a subagent; hand image generation and analysis to a subagent that returns only the path | Claude Code, May; Codex desktop app, July | 〔2026-05-12-daily#3〕〔2026-07-17-daily#15〕 |
| Separate planning and execution sessions | The planning session produces a plan and a verification checklist, and the execution session works through it (one member) | Codex (Sol), September | 〔2026-09-12-daily#2〕 |
| Zoning the 1M window | Treat the first 500K as the high-trust zone and 500K–900K as a buffer, and write key constraints into files (one member) | Codex/Sol, August | 〔2026-08-17-daily#7〕 |
| Write the main line into a file | One member argues for a dedicated agents.md that is loaded every turn; another thinks agents.md is only an index, and the main line depends on the PRD, RFC and Working.md inside the project | GPT-6.3 Astra, December | 〔2026-12-27-daily#1〕 |
| Delegate inserted subtasks | The top-level agent hands subtasks to lower-level agents and uses less context itself (two members, each with their own framework) | Multi-agent frameworks, December | 〔2026-12-27-daily#1〕 |
| Put communication style in the global rules | Two rules: when a human needs to make a decision or results are being reported, prefer charts, before/after comparisons or interactive HTML; when proposing options, usually give 2–3 that are substantively different, each with pros and cons. One member used them for a week and said "the experience improved dramatically"; two others added them to their own rules, and one of those members' agents added another: the AI must give its own recommendation and reasoning | Lao Ya Tang global rules, late December | 〔2026-12-30-daily#7〕 |
| Cut rules before switching models | Clear out old memory and suppression-style rules; write the points where the model tends to over-engineer as goal/non-goal/design/verification | Astra, Fable 5.1, September | 〔2026-09-15-daily#1〕〔2026-09-23-daily#9〕 |
| Delete rules incident by incident | When unhappy with a task's result, remove one or two skills and see what changes; a lower bar than writing evals for every skill (one member) | General, May | 〔2026-05-28-daily#8〕 |
| See actual usage | Use a visualization tool to see how much each tool call takes up; the tool's author found the bulk came from verbose skills and file reads (one member) | Claude Code, August | 〔2026-08-24-daily#9〕 |

## Timeline

| Month | Main changes |
|---|---|
| 2026-05 | Several people switched to maintaining two entry files, AGENTS.md and CLAUDE.md〔2026-05-08-daily#4〕; several members considered hand-picking compaction timing outdated〔2026-05-31-daily#5〕 |
| 2026-06 | One member counted the skills headers and memory each taking 70–80K, and turned off Claude Code's memory〔2026-06-23-daily#3〕 |
| 2026-07 | Anthropic published new context engineering guidance for the Claude 5 generation, and a member slimmed down his setup based on it〔2026-07-24-daily#7〕〔2026-07-29-daily#12〕; the cause of the traffic problem in long Codex sessions was pinned down〔2026-07-17-daily#15〕 |
| 2026-08 | On August 16, @Big Day in the Group canceled Claude Code because Codex could open a 1M context〔2026-08-17-daily#7〕; Shopify's CEO publicly complained about the split brain〔2026-08-26-daily#8〕 |
| 2026-09 | Claude Code added the fallback to reading AGENTS.md〔2026-09-18-daily#8〕; OpenAI released its slimming guide for Astra〔2026-09-12-daily#3〕; several members complained about Astra over-engineering, and some attributed it to old rules and old context〔2026-09-15-daily#1〕〔2026-09-20-daily#1〕 |
| 2026-10 | Meta published the CLM paper on letting models edit their own context〔2026-10-09-daily#3〕; the "put instructions last" explanation for DeepSeek emerged〔2026-10-29-daily#4〕 |
| 2026-11 | The full "CLAUDE.md contains only `@AGENTS.md`" approach was shared in the group〔2026-11-17-daily#8〕; a member open-sourced a pure-Markdown repo context system〔2026-11-29-daily#5〕 |
| 2026-12 | Several members discussed GPT-6.3 Astra losing the main line in long sessions; the fixes centered on writing the main line into files and delegating subtasks〔2026-12-27-daily#1〕 |
