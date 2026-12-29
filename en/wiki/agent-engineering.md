---
layout: wiki
title: Agent Engineering
wiki_id: agent-engineering
kind: hub
updated: 2026-12-27
permalink: /wiki/agent-engineering/
---

This page lays out, side by side, the agent engineering approaches discussed in the group: [context engineering]({{ '/wiki/context-engineering/' | relative_url }}), which governs a single session; [Context Infrastructure]({{ '/wiki/context-infrastructure/' | relative_url }}), which governs what builds up over the long run, together with [Lao Ya Tang]({{ '/wiki/lao-ya-tang/' | relative_url }}) (老鸭汤, "old duck soup"), an open-source implementation of it that many members use〔2026-10-24-daily#1〕; [agent memory]({{ '/wiki/agent-memory/' | relative_url }}); reusable [Skills]({{ '/wiki/skill/' | relative_url }}); [MCP]({{ '/wiki/mcp/' | relative_url }}), which connects external tools and data to an agent; the [harness]({{ '/wiki/harness/' | relative_url }}), the layer wrapped around the model; and [multi-agent setups and orchestration]({{ '/wiki/multi-agent/' | relative_url }}). In practice these get stacked together, as two examples show. In April, one member said the ideal harness is "Agent + Skill + Cron, three in one"〔2026-04-15-daily#5〕. In November, a member had an always-on bot do nothing but hand out work, while sub-agents running on his own machine loaded his context system and did the actual tasks〔2026-11-03-daily#1〕〔2026-11-09-daily#5〕. As of December 2026, the discussions at every layer had run into the same question: now that models are stronger, how many of the old rules, special-purpose tools and sub-agents should be removed〔2026-11-09-daily#13〕〔2026-11-28-daily#4〕〔2026-12-15-daily#8〕.

## Comparison

| Approach | What problem it solves | What members actually do | Main pitfalls / disputes | Current state |
|---|---|---|---|---|
| [Context engineering]({{ '/wiki/context-engineering/' | relative_url }}) | What the agent sees within one session: entry files, compaction, handoffs | Shared in the group in November: put the shared rules in AGENTS.md and have CLAUDE.md contain only `@AGENTS.md`〔2026-11-17-daily#8〕 | Instructions get written in but the model doesn't read them; [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}), [GLM]({{ '/wiki/glm/' | relative_url }}) and Claude were all called out for this〔2026-08-07-daily#2〕〔2026-07-07-daily#20〕〔2026-08-31-daily#6〕 | In July one member cut his auto-loaded context from 30k to 10k tokens〔2026-07-29-daily#12〕; in November the group was arguing over how much to cut now that models are stronger〔2026-11-28-daily#4〕 |
| [Context Infrastructure]({{ '/wiki/context-infrastructure/' | relative_url }}) | Builds up principles, rules, skills and memory over time, so you don't have to explain everything from scratch each session | A single repo: entry file + axioms/rules + skills + memory, with scheduled consolidation〔2026-08-31-daily#6〕〔2026-10-24-daily#1〕 | Takes up context; rules pile up into a mess; after switching models, old rules backfire〔2026-06-23-daily#3〕〔2026-09-15-daily#1〕 | In November the talk was about lightening the load: one member found it too heavy and now uses it only to dispatch work〔2026-11-09-daily#6〕 |
| [Lao Ya Tang]({{ '/wiki/lao-ya-tang/' | relative_url }}) | An open-source implementation of the idea in the row above, not tied to any particular model or harness〔2026-06-17-daily#10〕 | Give the repo URL to an agent and let it set things up locally〔2026-06-08-daily#1〕; copying it as-is doesn't work, you have to distill your own version〔2026-05-08-daily#12〕 | Burns tokens〔2026-05-04-daily#8〕〔2026-09-14-daily#17〕; slow to start up〔2026-11-09-daily#6〕 | In November one member found the bundle their setup loads too big; after a cleanup in December, their own tests showed context and turn counts down〔2026-11-13-daily#10〕〔2026-12-21-daily#6〕 |
| [Agent memory]({{ '/wiki/agent-memory/' | relative_url }}) | What carries over between sessions, and where it is kept | Several members use Markdown files plus grep or semantic search〔2026-08-21-daily#2〕〔2026-09-16-daily#1〕 | Built-in memory features record the wrong things; in June and July at least four members turned theirs off, and in late December two more said they had done so〔2026-06-15-daily#17〕〔2026-07-17-daily#20〕〔2026-12-27-daily#1〕 | The dispute is whether the agent decides what to write down, or a human signs off on it〔2026-11-18-daily#6〕 |
| [Skill]({{ '/wiki/skill/' | relative_url }}) | Packages experience and tools into units the agent calls on when needed | `SKILL.md` + scripts, with the description saying when to use it〔2026-07-01-daily#12〕〔2026-09-12-daily#3〕; several members argue for writing the goal, not the steps〔2026-04-15-daily#4〕〔2026-07-28-daily#15〕 | Install too many and they eat context and grab tasks that aren't theirs〔2026-06-23-daily#3〕〔2026-07-21-daily#13〕 | In November one member noticed he was extracting fewer and fewer new skills, and the ones he used most were tool-type skills〔2026-11-03-daily#6〕 |
| [Harness]({{ '/wiki/harness/' | relative_url }}) | The runtime framework outside the model: tools, the loop, context, approvals | In July several members advised against building a general-purpose harness from scratch and recommended using an existing one〔2026-07-30-daily#16〕〔2026-07-30-daily#9〕; in December members advised against it again〔2026-12-27-daily#4〕; those who did build one include vertical uses such as math and hard-surface modeling〔2026-08-04-daily#10〕〔2026-12-10-daily#7〕 | The same model can score very differently under different harnesses〔2026-05-16-daily#5〕〔2026-09-03-daily#1〕; whether to add to the harness or strip it down〔2026-11-09-daily#13〕 | In November a member looked at public leaderboards and found [Codex]({{ '/wiki/codex/' | relative_url }}) ahead for now〔2026-11-12-daily#10〕 |
| [Multi-agent and orchestration]({{ '/wiki/multi-agent/' | relative_url }}) | Parallelism, context isolation, independent verification〔2026-10-18-daily#1〕 | One controller plus isolated executors; a strong model plans and cheap models execute〔2026-09-16-daily#3〕 | Running agents concurrently burns through quota and triggers rate limiting; sub-tasks inherit the expensive model by default〔2026-06-03-daily#7〕〔2026-07-08-daily#8〕 | In November one member thought orchestration was now pointless for [vibe coding]({{ '/wiki/vibe-coding/' | relative_url }})〔2026-11-28-daily#4〕, while two others were still building it〔2026-11-27-daily#6〕; in late December members were still sharing ways to have an orchestrator delegate work〔2026-12-24-daily#7〕〔2026-12-27-daily#1〕 |
| [MCP]({{ '/wiki/mcp/' | relative_url }}) | A protocol for connecting external tools and data to an agent | In September, the Pro web app was connected to production data in two cases shared in the group, both through read-only MCP〔2026-09-16-daily#2〕 | Tool definitions take up context〔2026-05-17-daily#8〕〔2026-04-22-daily#15〕; in April an article exposed security flaws in the protocol〔2026-04-20-daily#2〕 | Since July some members have switched entirely to Skills〔2026-07-31-daily#13〕, though new tools still ship as MCP servers〔2026-10-22-daily#6〕 |

Details, cases and numbers for each approach are on the individual pages; this page only covers how they relate to each other.

## How these approaches fit together

What follows is a layering this page uses to make things easier to follow; it is not something the group itself said. Think of the harness as the runtime; context engineering covers a single session; context infrastructure and memory cover what accumulates across sessions; skills are the reusable units within that accumulation; and multi-agent setups are about how work is split across several sessions. Using this layering, the table below lists the points where layers meet that came up in the group. Most of those meeting points turn out to be files.

### How the layers connect (compiled for this page)

| The two layers | What was said in the group |
|---|---|
| Harness ↔ context system | One member thinks whether you can switch harnesses depends on whether your memory can come with you〔2026-07-30-daily#9〕; in July another posted the conclusion of a comparison he had run: file-based memory can be carried across harnesses and audited〔2026-07-24-daily#7〕 |
| Context system ↔ specific tools | Lao Ya Tang is "basically a blob of MD files and CLIs"; you just point your working directory at it〔2026-06-17-daily#10〕 |
| Context system ↔ Skills | One member said the system is more than a pile of skills: it can absorb other people's skills〔2026-09-11-daily#12〕 |
| Skills ↔ context budget | Skill descriptions enter the context every time, so installing too many uses up a chunk of the budget before you start〔2026-06-23-daily#3〕 |
| Skills ↔ multi-agent | The rules for when to spin up parallel subagents were themselves written as a skill〔2026-06-08-daily#1〕; calls to other vendors' CLIs were wrapped as skills and used as subagents〔2026-11-18-daily#8〕 |
| Multi-agent ↔ context system | A cloud-hosted bot couldn't reach the local context system, which made two members abandon it or get stuck〔2026-10-24-daily#1〕; the later fix was to keep dispatch in the cloud and execution on the local machine〔2026-11-03-daily#1〕 |
| Memory ↔ multi-agent | Memory research from [Anthropic]({{ '/wiki/anthropic/' | relative_url }}), shared in the group in November: multiple agents writing to the same memory at once overwrite each other, so it was changed to a single writer agent〔2026-11-08-daily#7〕 |

### Combinations seen in the group

| Combination | How it is put together | Source |
|---|---|---|
| Context system + skills + multi-model subagents | With Lao Ya Tang as the working directory, open subagents in [OpenCode]({{ '/wiki/opencode/' | relative_url }}) running DeepSeek, GLM, [Gemini]({{ '/wiki/gemini/' | relative_url }}) and GPT, and have them argue it out in a brainstorm | One member, June〔2026-06-08-daily#1〕 |
| Always-on dispatcher + local context | A [Grok]({{ '/wiki/grok/' | relative_url }}) Bot only takes in and hands out work; sub-agents are bound to CLIs on the local machine and load Lao Ya Tang to do the work | One member, November〔2026-11-03-daily#1〕〔2026-11-09-daily#5〕 |
| Memory filed into expert docs | routing.md plus more than 100 expert design docs; new memories go into the matching doc, and Lao Ya Tang holds only the overall management philosophy. Another member, hearing this, concluded that each long-running agent gets its own pot of soup, "so it's a Duck Flock (群鸭)" | Two members, July〔2026-07-19-daily#11〕 |
| Harness + state on disk | The harness, not the agent, decides whether the loop keeps running; isolation comes from a separate Linux user; state is persisted to disk; each task can run on Claude Code or Codex | Open-sourced by one member, June〔2026-06-24-daily#8〕 |
| Orchestration + knowledge base + skills | KDA (Kernel Design Agents): a plan-execute-verify-review loop, a searchable KernelWiki, and a skill that turns profiler output into analysis | An article shared in May〔2026-05-23-daily#5〕 |
| Planner + parallel workers + judge | A math-proof system: Claude Code does the overall planning, a swarm of Codex workers search for proofs in parallel, and a cold-start verifier is the sole judge | Introduced in the group in July〔2026-07-19-daily#2〕 |
| Rules + agents + checker | A CEO weekly report: a rule-based pipeline pulls the data, two agents handle the quantitative and qualitative parts, and an independent checker looks for problems | An article shared in June〔2026-06-26-daily#11〕 |
| SOP + script safety net + cron | The model works through school emails one by one following an SOP; a script only guarantees that every email gets processed; TickTick (a to-do list app) serves as the backend | One member in October; another said his approach is the same〔2026-10-14-daily#5〕 |

### Three practices that keep coming up

- **Scripts handle what's deterministic, the model handles judgment**: an open-source music-sourcing skill leaves downloading and speech recognition (ASR) to CLI tools and leaves searching and verification to the agent〔2026-05-25-daily#3〕; an article on LangGraph argues that anything code can compute exactly shouldn't be handed to a model to work through over and over〔2026-07-17-daily#23〕.
- **Keep the producer and the reviewer separate**: KDA recorded a coding agent simply asking the acceptance-testing agent to implement the feature itself, breaking the separation of roles〔2026-05-23-daily#5〕; a November article said that when the same model both generates and judges, what it missed the first time it will miss again the second time〔2026-11-16-daily#13〕. One member went further and insisted there must be some trustworthy non-agentic way to check results〔2026-08-25-daily#8〕, and another thinks corrections should ultimately end in rule-based checks rather than a reviewer agent〔2026-06-20-daily#8〕.
- **Write state to files**: as early as April, members had the AI keep documentation as it worked, so the session could be reset at any time and the work picked up again〔2026-04-26-daily#17〕〔2026-04-26-daily#19〕; in August one member moved his task board into TickTick, and another used a handoff skill plus git to sync across machines〔2026-08-26-daily#14〕.

### Workflow or agent

In October the group discussed a framework for choosing based on where the certainty comes from〔2026-10-11-daily#3〕:

| Task | What to use |
|---|---|
| Following the steps guarantees the result (e.g. a pathfinding algorithm) | workflow |
| The process is hard to write as an SOP and relies on exploration | agent, with checks on the result as the safety net |
| You don't know whether it can be done at all (e.g. a math proof) | Get the acceptance checks right, then give the agent an environment to run in for a long time |

In the same discussion, one member added that complex systems are often a mix: in trading, research and signals come from agents while trade execution runs as a workflow. Another member argued that with Lean (the proof assistant), the outcome of a math proof also counts as deterministic〔2026-10-11-daily#3〕. In May, [Claude Code]({{ '/wiki/claude-code/' | relative_url }})'s Dynamic Workflows turned out to be exactly such a mix: a script locks down the control flow while subagents execute on their own. One member's take: "if you want certainty you write a script, if you want intelligence you let the AI do the whole thing, and this feels like half of each"〔2026-05-29-daily#1〕.

## Disputes and disagreements

### As models get stronger, add more or take things away

- **The subtract camp**: a write-up from AIE Shanghai (the AI Engineer conference), shared in November, said thick prompts, many sub-agents and special-purpose tools have become a drag; Vercel deleted about 80% of its custom tools, kept only bash, and accuracy reached 100%〔2026-11-28-daily#4〕. In October a member said AI is very good at adding things, and the real key is being able to resist the pressure and take things away〔2026-10-14-daily#4〕. One member, after switching to [Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}), felt the heavy rules he had written for Gemini were no longer useful〔2026-11-04-daily#1〕.
- **The no-rush camp**: under the same article, one member who ran a comparison on side repos where he writes almost no instructions said he couldn't yet see [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) doing any better there〔2026-11-28-daily#4〕. In July a member argued that guidance on how to do things can be reduced but boundary constraints need to be added, because new models will go ahead and modify his skills and scripts〔2026-07-28-daily#10〕.
- **Test first, then delete**: one member's first reaction was "did you run a benchmark?"〔2026-11-04-daily#1〕; the conference write-up itself also advises not deleting anything until you have an evaluation set, and suggests ablation tests on 20 real past tasks〔2026-11-28-daily#4〕.

### Raise the ceiling or raise the floor

In October a member put it this way: a lean system frees up the AI's ability but only works well in experienced hands, so it raises the ceiling; a highly deterministic workflow lets people of uneven skill use it too, so it raises the floor〔2026-10-14-daily#4〕. The responses fell into three kinds: raising the floor should be the base model's job; big companies just like trading flexibility for fixed entry points, and tools like n8n haven't caught on because models are smart enough; and if people only click buttons within a narrow space, "then what do you need these people for"〔2026-10-14-daily#4〕. In the same discussion, a member who was moving n8n-style flows onto an agent product said "I still miss the deterministic era, and that was only a year ago"〔2026-10-14-daily#4〕.

### Build the whole stack yourself, or use whatever is available

- **Use what exists**: in July one member listed two paths, one of which was "give up tinkering with all this entirely, use whatever Claude and Codex offer, and just focus on the problem"〔2026-07-08-daily#6〕. In September a member whose colleague wanted to learn LangGraph thought a single md file dropped into the existing Claude Code cloud runtime would be enough〔2026-09-18-daily#9〕.
- **Build it yourself**: in the same discussion, one member felt the tinkering itself deepens your understanding of agent systems〔2026-07-08-daily#6〕; for those who do build, one member's advice was to first ask the AI what existing software and workflow engines you could copy from〔2026-08-02-daily#12〕.

### Can a team share one setup

Skill sharing already wasn't getting anywhere in April〔2026-04-28-daily#9〕; in June one member redefined the team layer as a marketplace for discovering individuals' skills〔2026-06-23-daily#3〕. The November discussion split into two camps〔2026-11-06-daily#1〕:

- **The decoupling camp**: split work along specs and types, so one person owns a feature end to end.
- **The transparency camp**: centralize sessions and share agents, or give each agent a mailbox so others can come and ask it questions. The member who proposed these two ideas had tried a shared context library himself without success: as soon as some people weren't aligned, they polluted the shared content.

## How things shifted

| Month | Main changes |
|---|---|
| 2026-05 | Opus 4.8 brought Dynamic Workflows〔2026-05-28-daily#2〕; data on how much the same model's results differ across harnesses came out in a cluster〔2026-05-16-daily#5〕 |
| 2026-06 | One member found that as soon as Claude Code opened, skills and memory each took up 70–80K tokens, and turned off the built-in memory〔2026-06-23-daily#3〕 |
| 2026-07 | One member found that most of GPT-5.6 Ultra's quota burn came from its habit of spinning up 4 subagents at the same tier as itself, and several members argued for a high-end model doing the dispatching and low-end models doing the work〔2026-07-10-daily#2〕; new models started modifying skills on their own, which led to boundary constraints〔2026-07-28-daily#10〕 |
| 2026-08 | Several members retreated from full automation to "old-school agents", with a human watching and working step by step〔2026-08-20-daily#15〕; the open-sourcing of [DSH]({{ '/wiki/dsh/' | relative_url }}) set off a debate over general-purpose harnesses〔2026-08-13-daily#3〕; [OpenAI]({{ '/wiki/openai/' | relative_url }}) acquired Ona, moving Codex toward long-running cloud agents〔2026-08-04-daily#2〕 |
| 2026-09 | After launch, GPT-6 Astra often added extra work on its own; a member traced it to old memory and shared workflows driving the model; OpenAI published a guide to slimming down skills〔2026-09-15-daily#1〕〔2026-09-12-daily#3〕 |
| 2026-10 | The debate over choosing between "process determinism and outcome determinism"〔2026-10-11-daily#3〕; cloud bots couldn't reach local context systems〔2026-10-24-daily#1〕 |
| 2026-11 | An always-on "board secretary" doing the dispatching〔2026-11-03-daily#1〕; Lao Ya Tang criticized as too heavy〔2026-11-09-daily#6〕; AIE Shanghai's "add or subtract" debate〔2026-11-09-daily#13〕〔2026-11-28-daily#4〕 |
| 2026-12 | An internal Anthropic report says adding agents buys time, not a higher ceiling, and that switching to a stronger model helps more than adding agents〔2026-12-15-daily#8〕; because a single model is now strong enough, Orca's CEO cut the number of AIs running at once from about 400 to about 100〔2026-12-19-daily#2〕 |
