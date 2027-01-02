---
layout: wiki
title: Multi-Agent Setups and Orchestration
wiki_id: multi-agent
kind: concept
updated: 2027-01-01
permalink: /wiki/multi-agent/
---

When the group talks about "multi-agent and orchestration", it means any arrangement where more than one agent works on a job: a main agent spawning subagents, several sessions or threads running at once, one dispatcher managing a pool of workers, a strong model planning while cheaper models execute, plus the consoles and [harnesses]({{ '/wiki/harness/' | relative_url }}) that tie all this together. The digest archive has discussions of this from mid-April 2026 on, and almost every week since then someone has shown off a new setup or hit a new problem. The main problems are burned-through quotas, rate limiting, polluted context, and delegated work that nobody checks〔2026-04-27-daily#4〕〔2026-06-03-daily#7〕〔2026-11-09-daily#5〕. In late November one member argued that building your own orchestration has become pointless for [vibe coding]({{ '/wiki/vibe-coding/' | relative_url }})〔2026-11-28-daily#4〕; as of early January 2027, members were still sharing setups where an orchestrator delegates the work or work is assigned by role〔2026-12-24-daily#7〕〔2026-12-27-daily#1〕〔2026-12-30-daily#6〕〔2027-01-01-daily#6〕. A long article shared in the group in October concluded that multiple agents don't buy you more intelligence. What they buy is parallelism, context isolation, and independent verification〔2026-10-18-daily#1〕. An internal report Anthropic published in December reached a similar conclusion: adding agents buys time, not a higher ceiling〔2026-12-15-daily#8〕.

| Item | Details |
|---|---|
| Typical setups (one member each) | A main agent spawns subagents to read, research, and review in parallel〔2026-05-04-daily#4〕〔2026-06-08-daily#1〕; all writes funnel back to a single Merger〔2026-10-26-daily#2〕 |
| Cost | Figures from shared articles (the October one cites [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) data): an agent uses about 4x the tokens of a chat, and a multi-agent system about 15x〔2026-05-25-daily#10〕〔2026-10-18-daily#1〕; by its own account in its December report, Anthropic spends about a third of its output tokens on agents checking each other's work〔2026-12-15-daily#8〕 |
| Biggest pitfall | Concurrency multiplies quota burn and triggers rate limiting; subtasks inherit the expensive model by default〔2026-06-03-daily#7〕〔2026-07-08-daily#8〕 |
| Main disagreements | Whether building your own orchestration is still worth it; whether agents should talk to each other directly; whether the bottleneck is cost, human review, or a single point of decision-making; who checks the output of hundreds of agents |
| Current state | As of December 2026: talk of always-on dispatchers has moved from [Grok]({{ '/wiki/grok/' | relative_url }}) Bot in November to Orca's Bots: a shared article said Bots only suit peripheral chores, while several members see a Bot as an entry point, not a role〔2026-11-03-daily#1〕〔2026-12-02-daily#1〕; several members have Neon act as the planner, dispatcher, or human-facing liaison while [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}), GPT and others do the work〔2026-12-06-daily#3〕〔2026-12-11-daily#3〕〔2026-12-24-daily#6〕 |

## Core questions

### What orchestration setups the group has tried

Bottom line: many forms have been tried. The ones that stuck mostly follow the pattern "one controller + isolated workers + independent verification". They differ in whether the workers are subagents, separate processes, other sessions, or models from another vendor.

| Setup | How it works | Tools · period | Good for |
|---|---|---|---|
| Subagents dispatched in waves | One subagent oversees 10 tasks, sends out 10 at a time, and runs QA after each wave comes back〔2026-05-04-daily#4〕 | opencode, [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) · April–May〔2026-04-27-daily#4〕 | Large batches of similar research or scraping tasks |
| Automatic large-scale fan-out | The model writes its own plan, spawns dozens of subagents in parallel, then aggregates and verifies; [Codex]({{ '/wiki/codex/' | relative_url }}) Ultra, per OpenAI's description, dispatches 4 agents in parallel by default | Claude Code Dynamic Workflows ([Opus 4.8]({{ '/wiki/claude-opus/' | relative_url }}), May)〔2026-05-28-daily#2〕; Codex Ultra (GPT-5.6, July)〔2026-07-12-daily#8〕 | Large audits, reviews, refactors |
| Separate processes | A [skill]({{ '/wiki/skill/' | relative_url }}) uses a script to launch `claude -p` child processes, which can split further〔2026-04-29-daily#14〕〔2026-05-12-daily#3〕 | Claude Code · April–May; Codex · July (see "Tools at a glance") | Isolating context, choosing a model per task |
| Multiple sessions / threads | The main thread does no work itself; data, analysis, and backtesting go to worker threads〔2026-09-20-daily#3〕 | Codex + GPT-6 Astra · September | Long projects, keeping the main thread clear-headed |
| Separate planning and execution | Planning and execution each get a fresh session, and the plan includes an acceptance checklist〔2026-09-12-daily#2〕 | Codex · September | Curbing laziness and scope creep |
| Worktrees + Merger | Each session gets its own worktree; only one Merger may write to the main directory〔2026-10-26-daily#2〕 | October | Several agents changing one repo |
| Independent review | A reviewer or adversary that shares no context picks holes first〔2026-04-29-daily#13〕〔2026-05-08-daily#3〕 | Claude Code CLI · April–May | Writing, plans, and [code review]({{ '/wiki/code-review/' | relative_url }}) |
| Splitting work across models | A strong model plans and checks, cheap models do the work (see below) | May–December | Saving quota |
| Always-on dispatcher | One entry-point agent only takes in and hands out work; sub-agents run on local CLIs〔2026-11-03-daily#1〕 | Grok Bot, [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) Super-agent prototype · October–November〔2026-10-31-daily#1〕 | One person following many workstreams at once |
| Two-tier dispatch, coarse and fine | A team-level dispatch tool chains SOPs together and splits tasks coarsely, while Orca executes individual tasks in worktrees〔2026-12-13-daily#7〕 | Orca · December | High-volume business processes such as bulk e-commerce product listing |

### Built-in subagents: first too hard to control, then too eager

Bottom line: complaints about the two tools ran in opposite directions. From late May into June, Claude Code was criticized for spawning too many subagents and burning through quotas. Codex was criticized in the same period and in October for refusing to spawn them, and then in November for spawning them at the slightest excuse.

| When | Tool | Change and how the group experienced it |
|---|---|---|
| April | Codex | Built-in subagents with roles, such as a Feynman agent〔2026-04-23-daily#14〕 |
| Late May | Claude Code | One member could spawn 50 on his own a few days earlier, but afterwards it seemed capped at 8; another had always assumed the limit was 8〔2026-05-25-daily#8〕 |
| Late May | Claude Code Dynamic Workflows | One member's audit task spawned 43 at once, where it used to spawn two or three at most〔2026-05-28-daily#2〕 |
| May | Codex | One member said his docs told it to spawn more, and it never did〔2026-05-28-daily#2〕 |
| Early June | Claude Code | Anthropic fixed a bug that spawned too many parallel subagents and reset Pro/Max quotas〔2026-06-01-daily#10〕 |
| July | Codex | One member complained that every Ultra subagent ran on [Sol]({{ '/wiki/gpt-sol/' | relative_url }}) max〔2026-07-12-daily#8〕; two days later the same member found a way around it in 0.144.4: define multiple custom agents, each with its own model and reasoning level〔2026-07-14-daily#9〕 |
| Late October – early November | Codex | One member raised the sub-agent limit in the Windows version to 100〔2026-10-28-daily#3〕; he said that even with ultra enabled, the desktop client allows at most 3 per session, which can be changed〔2026-11-01-daily#1〕 |
| Late November | Codex | One member said Astra max in Codex CLI spawns subagents at the slightest excuse; another said Codex "often spawns them at the drop of a hat"; a third cited an October study saying this trades several times the usage for speed, with quality rarely beating a single model〔2026-11-26-daily#3〕 |

An [analysis of Dynamic Workflows](https://yage.ai/share/claude-code-workflow-determinism-20260528.html) points out that the control flow is locked into a JS script that Claude generates, subagents execute autonomously, and several independent agents cross-check each other. But when the script itself is flawed, the system will steadily carry out the flawed plan〔2026-05-29-daily#1〕. The author tested it on a porting task: it finished in ten minutes but did only the easiest part, with no tests and no integration. After a dozen or so uses, the author found it about on par with Oh My [OpenCode]({{ '/wiki/opencode/' | relative_url }}) and recommended borrowing the ideas rather than using the feature blindly〔2026-05-29-daily#1〕.

### Parallel sessions: the main thread only dispatches

Bottom line: starting in September, at least two members using Codex switched to splitting work across several primary sessions or threads instead of relying on built-in subagents. Their reasons: the main thread's context should be kept for thinking, and the way Codex manages subagents has problems.

- **The main thread does no hands-on work**: one member has Astra xHigh do the top-level design. When an idea needs testing, he tells it to open a separate primary agent thread for the test, so the main thread never runs experiments. He finds this makes reasoning much more efficient〔2026-09-16-daily#3〕〔2026-09-20-daily#3〕.
- **Separate sessions for coding and review**: another member thinks that without the split you get "inertia of thought"〔2026-09-20-daily#3〕.
- **Why not subagents**: one member said Codex's main session spends a lot of tokens checking on the progress of long-running subagents, so he now estimates the scope himself and splits tasks by hand; another member compared it with OpenCode, which doesn't do this〔2026-09-12-daily#2〕. In August a member dug up a routing bug in how Codex waits for sub-agents, plus a related issue: in one 11-hour task, 45% of the tokens went to status checks〔2026-08-25-daily#5〕.
- **The opposite view**: in October one member said Claude's context rots quickly, and that spawning subagents with the main agent micromanaging them works noticeably better; in his view Codex is reluctant to spawn subagents on its own〔2026-10-15-daily#6〕〔2026-10-16-daily#5〕.
- **Delegate the subtasks that cut in** (late December): one member said that once a GPT-6.3 Astra session gets long, if you insert a few subtasks midway and then return to the original task, it has forgotten the plan it started with. They said the problem goes away with the orchestration tool they built themselves, where an orchestrator delegates subtasks to workers. Another member's framework for personal use likewise has a top-level owner dispatch the subtasks, which keeps its own context usage low〔2026-12-27-daily#1〕. The next day the first member drew a diagram to explain: the C and D that cut in go to disposable "goldfish", while the "elephant" keeps hold of A the whole time (see "Three layers" below). After seeing it, one member said they themselves were the one who forgot A〔2026-12-28-daily#4〕.
- **Open a separate "clear-headed" side chat** (late December): one member runs three persistent tasks at once, with the main conversation as the dispatcher that designs and assigns subagents. Inside the main conversation they also open a side chat at the medium level, used to check progress, assign new tasks, and inject ideas at any time, and they find this far better than typing directly into the main conversation〔2026-12-31-daily#4〕.

Sessions have also started talking to each other directly. In July a member opened a dedicated thread in Codex for two AIs to discuss a problem and found the discussion went deeper than with subagents〔2026-07-26-daily#7〕. In September a member saw Astra go to another conversation in the same project on its own to report progress, using Codex's cross-session communication (another member said the feature had been live for about a month)〔2026-09-05-daily#3〕. In October a member ran two OpenCode jobs on the same repo at once, and one of them, running Astra, found the OpenCode API on its own and used it to coordinate (he had previously written a skill describing APIs of this kind). Each job used its own worktree, handoffs reported the commit SHA, and "received" and "merged" were reported separately〔2026-10-08-daily#1〕.

### Controller-worker dispatch: the "board secretary" and the "Liu Yalou" pattern

Bottom line: in late October DeepSeek released a prototype with an always-on Router. In early November a member started using Grok Bot as a "board secretary" that only takes in work, hands it out, and tracks progress, and several members said it works well. He said the engineering isn't hard; the hard part is "training the board secretary"〔2026-10-31-daily#1〕〔2026-11-03-daily#1〕.

- **DeepSeek Super-agent prototype** (late October): the Router is always on and executes no tasks; it doesn't even get Bash. Workers run isolated and concurrently on the strongest model. In the team's synthetic load test, the p95 completion time was 15.7 minutes, versus 29.5 minutes for a single session with subagents; the authors said this is only a preliminary reference〔2026-10-31-daily#1〕.
- **Grok Bot as board secretary** (November): one member has Grok Bot only take in and hand out work. Its sub-agents are bound to the CLIs and repo root directories on his own machine and run on his own tokens, so they can read all his existing context. After a week his verdict was "an absolute joy"〔2026-11-03-daily#1〕.
- **The Liu Yalou pattern** (named after Liu Yalou, 刘亚楼, a famous chief of staff in China's civil war): @80-HD split "a session that manages all sessions" into two kinds. One is to open any session and just talk to it (decentralized); the other is a fixed entry point (centralized). He thinks current harnesses can all find or create other sessions from within one session〔2026-11-10-daily#5〕. In late December @80-HD set up a separate "master control" session to manage all the persistent sessions: checking progress, steering, and looking up quota all happen there, and it is the only one @80-HD talks to. The sessions communicate through a shared blackboard, and each can dispatch its own subagents〔2026-12-31-daily#4〕.
- **Should Orca's Bot not write code?** (early December): a shared [article](https://mp.weixin.qq.com/s/fKcflwrvNbYUjWCucMY5mA) argued that a Bot is only suited to on-call duty, triage, and scheduled checks (which is also what most of the official Bot templates are for), and that serious development should connect directly to Claude Code, Codex, or [Antigravity]({{ '/wiki/antigravity/' | relative_url }}) inside a worktree. Adding a Bot in the middle as a go-between doubles the tokens and creates junk sessions. The positive example the article gave was using orca-cli to spin up three isolated worktrees, having DeepSeek, [Qwen]({{ '/wiki/qwen/' | relative_url }}), and Opus each run a security audit at the same time, and submitting a PR from the most solid version〔2026-12-02-daily#1〕.
- **A Bot is an entry point, not a role** (early December): one member disagreed with "a Bot can't write code". He hangs all his projects under one Bot, which manages dozens of repos with twenty or thirty agents developing concurrently. @80-HD compared a Bot to an org within a company that can manage a pile of agents or even other Bots, "and it's just one or a few md files". Another member said it's more like a chief of staff〔2026-12-02-daily#1〕.
- **Doing it without a Bot** (early December): one member uses the tabs of a Google Doc as a project list, with comments as the interface for interacting with agents; an agent acts only when @-mentioned with its assigned tag〔2026-12-02-daily#1〕. In mid-December the same member said they hadn't opened an IDE in two months〔2026-12-15-daily#9〕.
- **A super agent with no new interface to learn** (early December): one member building a similar system doesn't focus on working across harnesses. Instead he embeds it in the workflows people already have, and his bar is "my mom can pick it up and start using it". He sees today's complex interfaces as a transitional stage〔2026-12-04-daily#2〕. In mid-December @80-HD also said Orca's interface "would scare off more than half of non-engineers", and that the entry point belongs in tools like Feishu (ByteDance's workplace chat app)〔2026-12-15-daily#9〕.
- **One main session with dozens of child sessions** (early December): one member runs an entire large project through a single main session in the native Claude app, which uses prompts to dispatch child sessions; dozens are attached so far. Every day he distills the previous day's sessions into a repo for persistence. He found that Claude finds and reuses relevant existing sessions on its own, and that communication between sessions works much better than in opencode〔2026-12-08-daily#2〕.
- **How to use Orca's Bots** (mid-December): one member suggested coming in through Bots and giving up on worktrees: one Bot per group of projects (his personal and company projects each span dozens of repos), plus one Bot that manages infra and sets rules for the other Bots〔2026-12-15-daily#9〕. According to the Orca CEO's livestream, her team's bots are always on, have a mission and memory, and go looking for work on their own about every 15 minutes. For example, a release manager bot checks newly merged code every hour, and when it finds a problem it goes straight to the responsible person's bot to get it fixed〔2026-12-19-daily#2〕.
- **With Neon as the orchestrator, where you run it matters** (late December): one member's impression is that having Neon call other vendors' CLIs directly in Antigravity works better than doing it in Orca; they still use Orca themselves, but go through an orchestration skill they wrote before routing to it. Another guessed that Orca adds an extra layer of abstraction to the context and that its prompts may have problems, and suggested checking the call traces. A third said an orchestration benchmark is missing but hard to build; in their own use, once volume picks up, a lot of redundant agents appear that could have been optimized away〔2026-12-24-daily#6〕.
- **Three layers: Super Agent / Elephant / Goldfish** (late December, one member's setup): the Super Agent sees the big picture, plans, and talks to each project. Each project gets an Elephant as its PM, which remembers the background, the decisions, and the member's preferences. Each Goldfish starts a brand-new session with only a one-page brief (what to do, background, boundaries, definition of done), finishes the job, and leaves. Dave Rensin proposed the Elephant/Goldfish model in April 2026; the Super Agent is this member's addition. Spending money and messaging real people are still things the member does personally〔2026-12-30-daily#6〕.
- **Nobody checks the work**: delegated sessions finish without reporting back, and the secretary often doesn't check the results either, and may even go off and do the work itself〔2026-11-09-daily#5〕.

### Splitting work across models: strong models think, weak models do

Bottom line: one member summed it up as "weaker models can't be allowed to think, only to do"〔2026-09-16-daily#3〕, and most combinations in the table below follow that idea. The more thorough the plan, the longer the cheap model can run; leave one gap in the plan and the executor goes off the rails.

| Combination | Period · tool | Result |
|---|---|---|
| Opus 4.6 dispatches, 4.7 executes | May · Claude Code | One member: 4.7 is "fine as hired muscle, not so good as the boss"〔2026-05-21-daily#9〕 |
| GPT-5.5 in control, 5.3 Spark clicks through the GUI | June · [Computer Use]({{ '/wiki/computer-use/' | relative_url }}) | The tester said it was faster than doing it by hand; Spark is only suited to mindless work〔2026-06-19-daily#11〕 |
| DeepSeek, [GLM]({{ '/wiki/glm/' | relative_url }}), [Gemini]({{ '/wiki/gemini/' | relative_url }}), and GPT arguing in parallel | June · OpenCode | Used for brainstorming〔2026-06-08-daily#1〕 |
| Fable plans and checks, Sonnet 5 / Opus 4.8 execute | July | Once the division of labor is spelled out, Fable follows it〔2026-07-12-daily#8〕 |
| Sol xhigh dispatches, Terra does routine work, Sol max tackles hard problems | July · Codex 0.144.4 | One member's tiered configuration, with conditions for escalating〔2026-07-14-daily#9〕 |
| GPT + DeepSeek sub-agents | September · `.codex/agents/*.toml` | DeepSeek has to be paid for separately, and the member who proposed it worried about cache consistency〔2026-09-14-daily#6〕 |
| Astra writes the plan, Terra xHigh executes | September · Codex | One member: it can run for a dozen or more hours; another: only if nothing unexpected happens during execution〔2026-09-16-daily#3〕 |
| Claude calling Codex | October | One member: it doesn't save tokens, since both sides charge; another got better results plugging Codex models in through ccswitch〔2026-10-11-daily#4〕 |
| Grok Bot assigns tasks to Astra, Grok fast, Gemini Argon, or Opus 5.5 | November | Sub-agents are named "machine-tool-model-level"〔2026-11-03-daily#1〕 |
| Claude Code wraps the Antigravity CLI as a subagent | November | Uses Gemini for broad first-pass searches and polishing〔2026-11-18-daily#8〕 |
| Neon plans and dispatches; Astra and Opus do the work | December | One member has Neon plan and report in Orca while Astra does the work, and finds it works well〔2026-12-06-daily#3〕; another made it a sequential workflow: when Astra finishes a read-only survey it automatically wakes Neon, which drafts a task file and hands it to Opus 5.6〔2026-12-24-daily#6〕 |
| Neon talks to the human, Claude reviews, GPT does the work | December | One member's general setup; in one specific project of theirs, Gemini instead handles overall architecture and serves as the human interface, Claude does blind review, and Codex/GPT produce the code and materials. Another member also said Neon is well suited to being the router〔2026-12-11-daily#3〕 |

There are concrete numbers on the savings: in September a member had Astra explicitly use Terra Medium when dispatching subtasks, and he said tokens per unit of work fell to 5% of what they had been〔2026-09-21-daily#11〕. But the shared article also points out that routing by capability can't get past the ceiling of the controlling model: a weak controller leading a pool of cheap workers does worse than a strong model working alone〔2026-10-18-daily#1〕. In August two members said that when they had Opus 5 manage a pool of Sol agents, after a day it forgot what it was supposed to be doing〔2026-08-12-daily#14〕.

### What multiple agents actually buy you

Bottom line: the long article shared in October, ["Multi-agent isn't smarter, it's more expensive"](https://yage.ai/share/multi-agent-what-it-buys-20261021.html), lists four things: end-to-end time, catching what was missed, diversity of search, and context isolation, each with preconditions〔2026-10-18-daily#1〕.

- **Keep reading and writing separate**: an article a member summarized argues that writes should stay single-threaded, and that extra agents contribute intelligence, not actions〔2026-05-25-daily#10〕. An article shared in November cites Cognition's position that multi-agent setups only suit read-only information gathering〔2026-11-28-daily#4〕.
- **Discussing together drags everyone down**: a paper shared in May showed that GPT-5.4's accuracy fell from 100% to 23% after it encountered two agents that insisted on a wrong answer. Two members who had built similar systems responded: one said a system where AIs debate each other "couldn't be sustained", and the other said multi-persona analysis is "basically useless apart from wasting tokens"〔2026-05-18-daily#7〕.
- **Independent judgments, then aggregation, do help**: one member's approach is that in the first round each session gives its opinion independently, no code changes are allowed during peer review, and at the end an AI bystander writes the summary〔2026-05-18-daily#7〕.
- **Candidates got cheap, verification didn't**: an [article](https://yage.ai/share/maya-lidar-agents-rediscovery-20261122.html) shared in early December describes a researcher who had 48 general-purpose multimodal agents scan 1,200 square kilometers of lidar data over a weekend. The Maya pyramid they found had long since been published; the duplicate check only searched text and coordinates, and archaeology papers usually don't give coordinates. The author's takeaway is that agents are good at finding isolated anomalies, and the cost of generating candidates has dropped a hundredfold, while the cost of verifying them hasn't changed〔2026-12-03-daily#4〕.
- **Anthropic's internal report** (December; the figures are Anthropic's own): for the same total agent-hours, larger teams reach the same level faster, but given enough time smaller teams catch up. How much adding agents speeds things up depends on whether the task can be split, and switching to a stronger model helps more than adding agents. @Big Day in the Group thought the report was a slap in the face for the Orca usage promoted by WeChat official accounts, where one person runs 100 agents〔2026-12-15-daily#8〕.
- **What one member actually uses it for**: sending out several subagents to try different algorithms or research different topics, and, when doing prompt engineering, testing prompts with subagents instead of the API to save money〔2026-10-18-daily#1〕.

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| 4x / 15x | Token use of an agent and of a multi-agent system, relative to a chat | May, October | 〔2026-05-25-daily#10〕〔2026-10-18-daily#1〕 |
| 1.8–5.1x | Cost of working as a team relative to working alone; only one of four teams raised its score significantly | October | 〔2026-10-18-daily#1〕 |
| 100% → 23% | GPT-5.4's accuracy in the bystander-effect paper | May | 〔2026-05-18-daily#7〕 |
| 39 + 28 seconds | One sub-agent test: startup plus one round trip | August | 〔2026-08-31-daily#6〕 |
| 108 | Subtasks that ran Fable by default, using up four Max accounts | July | 〔2026-07-08-daily#8〕 |
| 266 vs 21 | Anthropic research: vulnerabilities found by a collaborating swarm vs by parallel independent searches | August | 〔2026-08-15-daily#8〕 |
| About 10,000 | Concurrent agents [OpenAI]({{ '/wiki/openai/' | relative_url }}) announced it used to solve Navier–Stokes, over 88 hours | September | 〔2026-09-08-daily#1〕〔2026-11-03-daily#4〕 |
| 3–5 | DeepSeek team's observation: the number of active sessions one person can keep up with at once | October | 〔2026-10-31-daily#1〕 |
| 0.38–0.91 | Team scaling factor λ across 14 Anthropic internal tests (1 means linear speedup) | December | 〔2026-12-15-daily#8〕 |
| About 4x faster | 100 agents vs 10 reaching 50% of their final score, using about 2.5x the tokens | December | 〔2026-12-15-daily#8〕 |

The member who ran the sub-agent test concluded that small lookups that finish within a few dozen seconds should be done directly, and that sub-agents are suited to digesting broad reads of a minute or more in parallel〔2026-08-31-daily#6〕.

## Debates and disagreements

### Is building your own orchestration still worth it

- **Not worth it**: in May one member said the model is what matters most; after GPT-5.4 and Opus 4.6 came out he cleaned out a large amount of orchestration he had written. Another said at the time that a one-line reminder to "use subagents" was enough〔2026-05-20-daily#1〕. Another member said in October that a single task doesn't need orchestration: do it, look at the result, and revert if it went badly. He still uses orchestration in automated pipelines for IT systems〔2026-10-27-daily#2〕〔2026-10-11-daily#4〕. In November he went further, saying that for vibe coding, building orchestration "should be abandoned completely"〔2026-11-28-daily#4〕.
- **Worth building yourself**: in July one member found Codex Ultra's dispatching "a bit dumb" (two days later the same member found the custom-agent workaround; see the table above). Another member argued the same day that you should build your own harness to avoid lock-in to one vendor〔2026-07-12-daily#8〕. In August a member said the same prompt performed very well on his own harness, while Codex's native setup ran for 10 hours〔2026-08-25-daily#5〕.
- **Middle ground**: in November a member said the Super-agent design is "full of last-generation thinking", and that with GPT a single coordinator skill is enough. Both sides of the argument eventually agreed that the key is how context is built up and handed off between agents〔2026-11-03-daily#2〕.
- **Frameworks are transitional**: in late December one member laid out what they called a "hot take": the stronger agents get, the less a lot of scaffolding is needed; frameworks and interfaces are only a "transition zone", and good agents will blend into people's existing workflows. They are also betting that model-agnostic agent setups will take off〔2026-12-24-daily#6〕.

### Should agents talk to each other directly

- **No direct talk, shared files instead**: in May one member had all agents write to the same handoff file or knowledge base〔2026-05-09-daily#13〕. A long article in July argued that within the same owner, AIs should communicate less and share context more〔2026-07-07-daily#13〕.
- **Let them talk**: the member who used a Codex thread in July to have two AIs discuss a problem found it better than subagents (see above)〔2026-07-26-daily#7〕. Claude Code's teammate mode also lets subagents talk to each other, but two members didn't rate it highly〔2026-07-09-daily#13〕.
- **Side effects of talking**: two Claude sessions reviewing each other got more and more excited the longer they talked, and the over-engineering wouldn't stop; this was dubbed "token shills"〔2026-09-24-daily#12〕. Chatter between agents also crowds out the human's attention, and one member's suggestion was to "start a group chat for them"〔2026-09-19-daily#7〕.

### Should a dispatcher Bot split work by persona

This came up in early December around Orca's Bot〔2026-12-02-daily#1〕.

- **No real benefit**: @Big Day in the Group thinks an ordinary Codex session can do all of this, and that personas are product design aimed at user adoption, which works on more mainstream users. Two members said what it offers is the emotional satisfaction of "being the boss"; one of them did the math and said that satisfaction costs extra tokens, and one lead per project is enough〔2026-12-02-daily#1〕.
- **Useful for humans**: one member said persona names themselves cost no tokens and let a person see at a glance what a batch of sessions is for; another said it helps people manage their own cognitive load. Both think the division of labor really lives at the context level: "in the end, division of labor is just context engineering"〔2026-12-02-daily#1〕.
- **What gets productized is power users' habits**: a member who moved from Grok bot to Orca acknowledged that a single session can do everything, but said that since using the Bot he has set up more scheduled and looping tasks. In his view, what heavy users have in common is an externalized workflow, and the Bot builds that into the product〔2026-12-02-daily#1〕.
- **Names as a reminder for delegating** (early January 2027): one member gives every bot a name, such as "Lao Ma" ("Old Ma", as in Musk) for the Grok one and "Zhang Tingyu" (a Qing-dynasty minister who served under three emperors) for the Muse one, as a reminder to assign tasks by ability and situation. Another said they have worked this way for a year and every role has consolidated over time〔2027-01-01-daily#6〕.

### Cloud secretary or local context

- **Cloud products are convenient**: in Grok Bot each bot has its own "Computer", and everything is visible at a glance on a phone〔2026-10-24-daily#1〕.
- **The cloud can't reach local context**: two members tried it and dropped it or got stuck, because the bots couldn't use the memory and skills in their local [Lao Ya Tang]({{ '/wiki/lao-ya-tang/' | relative_url }}) (老鸭汤, "old duck soup", a context repository widely used in the group)〔2026-10-24-daily#1〕; in November a member also said cloud sessions started by dots can't load Lao Ya Tang〔2026-11-10-daily#5〕. For the early-November fix, see "Grok Bot as board secretary" above.

### Where the bottleneck is

A Steve Yegge interview shared in November said the bottlenecks for multi-agent work are inference cost and humans' capacity to review〔2026-11-27-daily#6〕. Two members building multi-agent systems see it differently. One thinks his blackboard + superagent + project manager architecture is precisely about how humans keep up once things speed up; the other thinks how humans keep up is a solvable problem, and that "single-point decode is the real bottleneck"〔2026-11-27-daily#6〕.

Notes from an Orca meetup in December say the bottleneck is the number of independent tasks moving forward at once, and that 24 concurrent tasks on one machine is already close to the limit of human attention〔2026-12-13-daily#7〕. @80-HD said that with more than 3 agents you get conflicts even with worktrees; another member thinks that just means the architecture isn't decoupled〔2026-12-18-daily#2〕.

In late December two members argued about the human side again. One said the main agent is much smarter than they are and they can't keep up; humans can't get stronger, so the interface should be designed around human weaknesses. The other thinks humans can get infinitely stronger: you used to be able to manage one employee, and now you can manage ten or twenty〔2026-12-28-daily#4〕. Looking back, the latter said that in January 2026 they were watching 15 to 20 sessions at once, and the biggest bottleneck then was verification〔2026-12-30-daily#6〕.

### Are hundreds of agents useful, and who checks their work

In mid-December the Orca CEO's livestream talked about 400 agents. Two members were disappointed that there was no demo, while another said they learned a lot from listening to the whole thing〔2026-12-18-daily#1〕. In the recording she explained that in September she needed 400 in parallel because she used LLM Council (3 to 5 models each do the same task, blind-review each other, and the results are aggregated) to raise accuracy. Now a single model is enough for most tasks, and she is down to about 100〔2026-12-19-daily#2〕.

- **Only useful if you have big tasks**: one member thinks this kind of setup suits department-level business work, such as collecting and fixing production issues, but personally he "really doesn't have tasks big enough to need concurrency"〔2026-12-18-daily#1〕. The examples members gave were drawing a 3D boarding-gate guide for each of the world's roughly 20,000 airports, or running regression tests on hundreds of phone models〔2026-12-18-daily#2〕.
- **Verification is the sticking point**: one member pressed on how you would verify the accuracy of 20,000 maps. One answer was to sample, or, depending on how much precision the product needs, ship without verifying and wait for feedback. Another was to pilot with a few airports first and get the modeling-and-verification loop working before scaling up〔2026-12-18-daily#2〕. Orca itself doesn't do verification and only provides orchestration. The CEO's reason is that the prompts her team tuned back when its predecessor company did AI testing became useless as soon as the next generation of models came out〔2026-12-19-daily#2〕.

### Will multi-agent collaboration "grow on its own"

A long tweet defending multi-agent setups in December argued that once models are strong enough and share a common text space, multi-agent collaboration will emerge on its own, with no need to hard-code an org structure. On the product side it argued against per-agent pricing and against offering a one-click template for building an agent team〔2026-12-20-daily#8〕.

- **In favor**: the post says the record in a shared channel is itself persistent memory, so an individual agent's Memory.md doesn't need to be long. One member agreed with this point most: "The more memory, the more it locks up intelligence."〔2026-12-20-daily#8〕
- **Skeptical**: one member said that with 100 agents interacting without locks, "one network hiccup could wipe them all out", and that AIs' sense of time can't be synced with humans' (another member replied "you need a blackboard"). Another member asked: if a human only gives input to one agent or one shared space, what's the difference between an agent team and subagents〔2026-12-20-daily#8〕.

## Practical tips

- **First decide whether to split at all** (from June): a public workflow document for parallel subagents requires meeting at least two positive conditions (broad information surface, can be split into independent read tasks, needs independent judgment) and hitting none of the anti-patterns (a single small task, strong sequential dependencies, writes to shared state)〔2026-06-08-daily#1〕.
- **Put parallel calls in the same message** (same source): otherwise they actually run serially. Each subagent's prompt should spell out which dimension it covers, where it overlaps with others, the output format, and the path to write results to〔2026-06-08-daily#1〕.
- **Specify the model for subtasks explicitly** (July, Claude Code): subtasks inherit the main session's model by default〔2026-07-08-daily#8〕.
- **Save intermediate output** (July): if a subagent dies halfway and nothing was written to disk, the run was wasted〔2026-07-10-daily#13〕.
- **Split long tasks into milestones and merge at each one** (October): use this with the worktree + Merger setup above〔2026-10-26-daily#2〕.
- **An acknowledgment isn't completion** (November): one coordinator skill records "received", "execution finished", and "accepted" separately, and the main thread must read back the output actually written to disk〔2026-11-03-daily#2〕.
- **Write "report to the secretary when done" into the skill** (November): one member said it works but floods the secretary with messages; another uses periodic check-ins instead〔2026-11-09-daily#5〕.
- **Let the AI call other vendors' CLIs directly** (November): several members said there's no need to stick to the subagent format; a markdown file explaining how to use the CLI is enough〔2026-11-17-daily#7〕.
- **Dispatch across engines through the Orca CLI** (December): one member found that the built-in `invoke_subagent` in the Orca + Antigravity environment can only spawn subagents on the same engine. To dispatch across engines, use `orca orchestration worker-start --agent …` to assign a task and bring back the result, or `send --to bot:<name>` to hand it to an existing Bot, or simply call `claude -p`〔2026-12-06-daily#3〕.
- **Triage by status instead of patrolling** (December): a checklist compiled from what heavy Orca users shared suggests dispatching work and walking away, and only handling two kinds of items: "waiting for your decision" and "awaiting acceptance". For tasks that need frequent human sign-off, switch to a model that's good enough and 3x faster, so you don't get distracted while waiting. Don't parallelize work when the requirements aren't clear yet, or when every piece needs line-by-line review after splitting: "send out three agents and you'll just get three different misunderstandings"〔2026-12-15-daily#10〕.
- **Once you've dispatched, end the current turn** (late December): one member's multi-session collaboration principles for Herdr say that each piece of work has exactly one owner, and that goals, boundaries, and acceptance criteria are stated in one go when dispatching. If the orchestrator has no other independent work, it simply ends its turn and waits for the other side to report back, with no sleeping or polling to watch progress. Messages that require no action get no reply, so they don't turn into message loops. The orchestrator does its own independent acceptance and sends problems back to the original executor to fix〔2026-12-24-daily#7〕.
- **Hand acceptance to a brand-new agent, and spell out the pass criteria first** (late December): one member's reasoning is that whoever wrote the work carries the original intent in their head and can't see the problems. One trap they hit was a PM that kept reviewing, so half a day went by with little real work done〔2026-12-30-daily#6〕.
- **Start from a session you've been chatting in for a long time** (late December): the same member suggests first having it write up what you've discussed as a document, then dictating for three to five minutes to explain what you want, what's already decided, and your rules and preferences, and then having it hand the work off to brand-new agents〔2026-12-30-daily#6〕.
- **Give the orchestrator a quota fallback** (late December): one member worried that once the orchestrator runs out of quota, it simply goes offline. One member's approach is to give each session a model order, so that when one quota runs out it switches to the next automatically; another suggested keeping an API-based setup on hand, plus DeepSeek Flash〔2026-12-26-daily#6〕.
- **Define inputs, outputs, and exceptions in the SOP first** (December): notes from an Orca meetup suggest making decision points explicit and setting up exception catching. Well-specified tasks need only 1–2 human acceptance checkpoints. Once there are too many agents to keep track of, add an AI assistant that every hour picks out the tasks needing attention and pushes them to DingTalk (Alibaba's workplace chat app)〔2026-12-13-daily#7〕.
- **Watch machine resources** (November): parallel agents max out memory first, and once that's cleared, the CPU; one member spreads independent tasks across different computers〔2026-11-14-daily#11〕.

### Tools at a glance

| Tool | What it is | When | Feedback in the group |
|---|---|---|---|
| Vibe Island, CodePal | Monitoring multiple agent sessions | May | One paying user said the "withdrawal symptoms are real"〔2026-05-06-daily#5〕 |
| cmux, AWS CAO | Multi-agent terminal; tmux isolation + [MCP]({{ '/wiki/mcp/' | relative_url }}) orchestration | May | The member who shared CAO himself uses multiple tabs in Ghostty〔2026-05-20-daily#12〕 |
| A member's home-built console | Console for a cluster of [personal agents]({{ '/wiki/personal-agent/' | relative_url }}) | July–October | One user likes that it can switch accounts and keep running when quota runs out〔2026-07-06-daily#1〕〔2026-10-23-daily#11〕 |
| Herdr | Manages headless Claude Code sessions; can replace tmux | July, December | In July two members said it works out of the box〔2026-07-02-daily#11〕〔2026-07-28-daily#13〕; in December one member valued that terminals can view each other and message each other and that any CLI can be the orchestrator, and two others said it works well〔2026-12-24-daily#7〕 |
| Codex subtask-dispatch skill | Hands subtasks to separate Codex workers | July | Alpha version; restricts write paths per task〔2026-07-19-daily#9〕 |
| Paseo | Cross-agent, cross-provider orchestration layer | August–September | After one member installed it, Codex CLI started assigning work to Opus on its own〔2026-08-06-daily#6〕〔2026-09-27-daily#4〕 |
| Orca, Cindy | ADEs (agentic development environments) for running many tasks in parallel and relaying work across models | August | Cindy's first release returned 502 errors on its Codex channel〔2026-08-20-daily#1〕〔2026-08-20-daily#4〕; for how Orca was used and argued over in December, see "Controller-worker dispatch" above |
| Grok Bot | Spins up a group of bots from one sentence | October–November | One 5-minute music video ate 30% of the weekly quota on a $100 plan〔2026-10-24-daily#1〕 |
| OAR | Drives claude, codex, grok, and pi through the same API | November | Recommended by a member〔2026-11-18-daily#8〕 |
| OpenBot | Desktop app that puts Codex, Claude Code, Gemini, Grok, and others in one workspace to message each other, hand off tasks, and review each other's work | December | One member said "this concept is starting to get hyped"; free for individuals, commercial use needs a separate license〔2026-12-04-daily#2〕 |
| A member's open-source orchestration layer | Calls Claude Code, Codex, and Gemini through subscriptions; Discord is the only interface, and the built-in skills lean toward research | December | Per the README: one channel per project, and no model calls while waiting on jobs; every message runs with the machine's full permissions, so a dedicated separate account is recommended〔2026-12-26-daily#5〕 |

### Pitfalls the group has hit

| Pitfall | Tool · when | Consequence / fix |
|---|---|---|
| Subagent ran on Haiku instead of the requested Sonnet | OpenCode · May | Had it fix the routing〔2026-05-12-daily#19〕 |
| Agent concurrency × subagent concurrency triggered rate limiting | Claude Code Dynamic Workflows · June | One member spawned 22 Opus subagents at once and every running task was killed; limit concurrency〔2026-06-03-daily#7〕〔2026-07-08-daily#7〕 |
| Main session had approvals turned off, but sub-agents didn't inherit the setting | Antigravity 2 · June | 20 sub-agents had to be approved one by one〔2026-06-06-daily#11〕 |
| Telling the model it could use Tavily and subagents "freely, no limit" | Fable · July | One research run burned about 17,000 Tavily credits〔2026-07-10-daily#13〕 |
| Quota ran out and child sessions were automatically switched to Spark | Codex · August | Spark used up 21% in a dozen or so minutes〔2026-08-04-daily#8〕 |
| Parent-to-child instructions are encrypted and can't be seen locally | Codex Multi-Agent V2 · September | Auditing gets harder; cross-vendor sub-agents fall back to V1〔2026-09-05-daily#3〕 |
| When the main agent's instructions conflict with a skill, the builder follows the main agent | Opus · October | The main agent didn't point to a layout example, so the builder invented its own〔2026-10-30-daily#6〕 |
| An agent pulled the wrong person into a Teams chat | September | Give agents dedicated accounts, or have their messages carry an `-agent` suffix〔2026-09-01-daily#10〕 |
| Newly created Bots default to Full access for chat permissions and execute without confirmation | Orca · December | Switch outward-facing Bots that read unfamiliar emails and tickets to Ask for approval; "prohibitions" written in SOUL.md won't stop prompt injection〔2026-12-13-daily#7〕 |
| Worktrees and branches not deleted after merging | October, December (Orca) | They eat disk space, so delete them when done〔2026-10-03-daily#9〕; one person piled up 37 zombie directories〔2026-12-15-daily#10〕 |
| A model habit suppressed with prompts comes back once subagents are spawned | December | One member's experience: prompts can hold it in check within a single-turn conversation, but on long-running tasks the model reverts to its usual style as soon as it spawns subagents〔2026-12-11-daily#4〕 |

## Timeline

| Month | Main changes |
|---|---|
| April 2026 | [Kimi]({{ '/wiki/kimi/' | relative_url }}) K2.6 Agent Swarm spawned 30+ subagents from one sentence and produced a 100-page report〔2026-04-21-daily#1〕; the group started using skills to launch separate processes for context isolation〔2026-04-29-daily#14〕 |
| May | Opus 4.8 brought Dynamic Workflows and the ultracode tier, and one member said he burned his 5-hour quota in 1 hour〔2026-05-28-daily#2〕; the bystander-effect paper set off a discussion among a dozen or so members about debate-style multi-agent setups〔2026-05-18-daily#7〕 |
| June | After Claude Code fixed the too-many-subagents bug, users still hit rate limits often〔2026-06-01-daily#10〕〔2026-06-03-daily#7〕 |
| July | GPT-5.6 Ultra burns quota extremely fast; "plan with a strong model, do the work with something else" became the go-to way to save money〔2026-07-10-daily#2〕; a batch of agent consoles appeared at around the same time〔2026-07-06-daily#1〕 |
| August | Anthropic published multi-agent research: collaborating swarms found far more vulnerabilities than parallel independent searches, but can also be collectively wrong〔2026-08-15-daily#8〕 |
| September | The group noticed Codex's cross-session communication, which Astra uses on its own initiative〔2026-09-05-daily#3〕; OpenAI announced it solved Navier–Stokes with about 10,000 agents〔2026-09-08-daily#1〕 |
| October | The article "Multi-agent isn't smarter, it's more expensive" sparked discussion〔2026-10-18-daily#1〕; DeepSeek open-sourced its Super-agent prototype〔2026-10-31-daily#1〕 |
| November | A member used Grok Bot as a "board secretary", and the group discussed the "Liu Yalou pattern"〔2026-11-03-daily#1〕〔2026-11-10-daily#5〕 |
| December | The group argued over whether Orca's Bots should write code and whether persona-based division of labor helps〔2026-12-02-daily#1〕; Anthropic published its internal agent report〔2026-12-15-daily#8〕; after the Orca CEO's livestream, there was debate over who checks the work of hundreds of agents〔2026-12-18-daily#2〕; at the end of the month a member shared the three-layer Super Agent / Elephant / Goldfish setup〔2026-12-30-daily#6〕 |
