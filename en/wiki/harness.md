---
layout: wiki
title: Harness
wiki_id: harness
kind: concept
updated: 2026-12-27
permalink: /wiki/harness/
---

When the group says "harness", it means the runtime layer wrapped around a model: how tools get called, how context is managed, how the loop runs, how errors and [refusals]({{ '/wiki/model-refusal/' | relative_url }}) are handled, and which actions need approval. [Claude Code]({{ '/wiki/claude-code/' | relative_url }}), [Codex]({{ '/wiki/codex/' | relative_url }}), [OpenCode]({{ '/wiki/opencode/' | relative_url }}), Pi and [DSH]({{ '/wiki/dsh/' | relative_url }}) (DeepSeek Harness) are all harnesses. In August someone shared a survey in the group that split the harness into seven layers (execution, tools, context, lifecycle, observability, verification and governance) and argued that reliability in production depends more on this layer than on the model itself〔2026-08-15-daily#7〕. In an April digest it was still a word that had "been hot for three months, and nobody can define it clearly"〔2026-04-20-daily#13〕. Since then, one thread has run through the discussion: put the same model in a different harness and its benchmark score can shift by as much as a model generation, or more〔2026-05-16-daily#5〕〔2026-09-03-daily#1〕. As of December 2026, two questions remained open: as models get stronger, should the harness grow or shrink, and is a general-purpose harness still worth building yourself〔2026-11-09-daily#13〕〔2026-11-12-daily#10〕.

| Item | Details |
|---|---|
| How much switching harness matters | The same [Opus 4.7]({{ '/wiki/claude-opus/' | relative_url }}) scored 4.8 percentage points apart in Cline and Claude Code; the same [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) scored 62.7% vs 99.9% under two different ARC-AGI-3 harnesses〔2026-05-16-daily#5〕〔2026-09-03-daily#1〕 |
| Where it makes little difference | Speed: in one test in September, OpenCode and Pi driving the same model differed by no more than 0.23 seconds in response time〔2026-09-26-daily#9〕 |
| Open leaderboard in November | A member looking at FrontierHarness Eval saw Codex in the lead for now〔2026-11-12-daily#10〕 |
| Building your own harness | In July a member urged others never to do it, and in December another advised against it on the grounds that individuals have no test suite; but another member did go ahead and build a math harness, and in December a member built a dedicated harness for hard-surface modeling〔2026-07-30-daily#16〕〔2026-12-27-daily#4〕〔2026-08-04-daily#10〕〔2026-12-10-daily#7〕 |
| Main disagreements | Add or remove; whether general-purpose harnesses have a future; whether a harness keeps users locked in |

## Core questions

### Same model, different harness: how big is the gap

Short answer: on benchmark scores and tool-call success rates the gap can be large, especially for open-weight models; on response speed, one OpenCode vs Pi test in September found almost no difference.

| Case | Gap | When |
|---|---|---|
| [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) V4 Pro tool calls | After four kinds of argument-format errors were fixed, it beat Opus 4.7 on 6 of 10 internal eval tasks〔2026-05-09-daily#3〕 | May |
| SambaNova, same weights | Multi-turn tool-call success rate of 35% on one platform vs 4% on another〔2026-05-09-daily#3〕 | May |
| Cline vs Claude Code | The same Opus 4.7 scored 74.2% vs 69.4% on Terminal-Bench 2.0〔2026-05-16-daily#5〕 | May |
| Schema harness | On the ARC-AGI-3 public set, measured as action efficiency relative to humans, Opus 4.8 + [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) reached 98.98%, vs 42.83% for a Claude Code control group〔2026-07-16-daily#10〕 | July |
| [Grok 4.6]({{ '/wiki/grok/' | relative_url }}) | Works best only with Grok Build; both the [Cursor]({{ '/wiki/cursor/' | relative_url }}) desktop app and CLI fall noticeably short〔2026-09-09-daily#9〕 | September |
| OpenCode vs Pi | Both set to Luna; Q&A and tool-call times differed by no more than 0.23 seconds〔2026-09-26-daily#9〕 | September |

- **Open-weight models depend on the harness most**: the May write-up on DeepSeek V4 Pro said that when an open-weight model is bad at tool calls, "it's almost always the harness's fault". Four error types (passing null for optional fields, mixing up arrays and strings, and so on) made up about 90% of failures, and each took 30–100 lines of code to fix〔2026-05-09-daily#3〕. The June hands-on review of DeepSeek V4 likewise concluded that its results "depend enormously on the harness you give it"〔2026-06-06-review-deepseek-v4#3〕.
- **Check which harness a benchmark used**: when Astra launched in September, a member pointed out that ARC-AGI-3's Standard harness is closed-book and single-turn, while the Provider Adapter harness allows multiple turns, keeps reasoning state and runs code in the background. The latter is much closer to how Codex runs in production〔2026-09-03-daily#1〕.
- **How a harness handles errors gets blamed on the model**: a public experiment in November argued that part of Claude's "silent sabotage" happens because, when a sub-agent refuses, the harness doesn't pass the refusal back, so the main agent carries on with missing context, which looks like the model has been [dumbed down]({{ '/wiki/model-regression/' | relative_url }}). The same experiment found that Claude Code and AIDE report refusals explicitly, while LangChain returns a malformed data structure that downstream steps may go on processing as normal〔2026-11-29-daily#1〕.
- **Speed bottlenecks are not in the harness**: in September a member broke down the time spent in one long session: model inference took 44%, waiting on an external writing agent took 37%, and file reads and writes took under 1%. By that breakdown, switching clients couldn't even save 1%〔2026-09-26-daily#9〕.

### Trade-offs between harnesses

Short answer: in June a member felt that Antigravity, Cursor, Codex, Claude Code and OpenCode could already "substitute for one another very seamlessly"〔2026-06-29-daily#12〕. But in September a member ran tests showing Grok 4.6 works best only with Grok Build〔2026-09-09-daily#9〕, and in October a member had the impression that the same DeepSeek model finished tasks more completely in Pi than in DSH〔2026-10-25-daily#2〕. The table below lists only what the group said about each harness as a harness; see each tool's own page for the full picture.

| Harness | What the group said | Complaints |
|---|---|---|
| [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) | An August interview said the team keeps deleting tools and harness code〔2026-08-23-daily#9〕; reports refusals explicitly〔2026-11-29-daily#1〕 | July: if a question goes unanswered for 60 seconds it carries on by itself, though some members welcomed that〔2026-07-03-daily#15〕 |
| [Codex]({{ '/wiki/codex/' | relative_url }}) | In November a member saw it leading an open leaderboard for now〔2026-11-12-daily#10〕; declarative plugins are easy to write〔2026-08-13-daily#2〕 | The agent loop is hard-coded in the Rust core〔2026-08-13-daily#2〕; in July, Ultra sub-agents couldn't be assigned a model〔2026-07-12-daily#8〕 |
| [OpenCode]({{ '/wiki/opencode/' | relative_url }}) | April: dispatches subagents through natural language and automatically waits and retries when quota runs out〔2026-04-27-daily#4〕 | In June it often crashed partway through when running [Gemini]({{ '/wiki/gemini/' | relative_url }})〔2026-06-29-daily#12〕; several members uninstalled the OMO plugin〔2026-05-29-daily#3〕 |
| Pi | In July a member suggested that anyone wanting to build their own should tinker with Pi〔2026-07-30-daily#16〕; in October a member found it more rigorous than DSH〔2026-10-25-daily#2〕 | Tool calls in the core are blocking〔2026-07-31-daily#18〕 |
| DSH | Open-sourced in August, "everything is a plugin"; in a first test, fixing a bug cost ¥1.5〔2026-08-13-daily#1〕 | Every mechanism serves runtime self-modification, which was considered too costly〔2026-08-13-daily#2〕; in October a member's verdict was simply "real garbage"〔2026-10-25-daily#2〕 |
| [Antigravity]({{ '/wiki/antigravity/' | relative_url }}) | June: always stable when running Gemini〔2026-06-29-daily#12〕 | Lots of software bugs; one member had to kill it nearly ten times in one afternoon〔2026-06-29-daily#12〕 |
| Z-Code | A heavy harness: "high floor, low ceiling"〔2026-06-19-daily#14〕 | Its bundled plugins conflict with personal configurations〔2026-06-19-daily#14〕 |

A few more notes:

- **DSH's structural bet**: an August article that compared DSH with Codex line by line argued that DSH's only structural advantage is that the agent loop itself is a plugin and can be swapped out wholesale at runtime, but the author couldn't find an everyday scenario that DSH handles and Markdown files plus a CLI can't〔2026-08-13-daily#2〕. Another member had an AI read the source code of DSH, Codex, Claude Code and others, and its conclusion was that DSH is betting the endgame for agents is always-on, multi-session, and able to rewrite its own runtime; if that bet is wrong, it's "a pure complexity tax"〔2026-08-13-daily#3〕.
- **Orchestrators on top**: Orca and Databricks' Omnigent sit above multiple harnesses and coordinate them〔2026-08-20-daily#2〕〔2026-07-06-daily#3〕. In August a member took apart Orca's source code. It uses one registry to declare detection and launch commands for 25 kinds of agents, plus six ways of injecting prompts, while status detection needs a different probe installed into each of the Claude, OpenCode and Codex processes, which makes it expensive to maintain〔2026-08-20-daily#2〕. That same month one member tried Orca for a few hours and went back to herdr because remote use was too slow, and another uninstalled it because it quietly injected Claude Code hooks during installation〔2026-08-20-daily#3〕. In December a member shared OpenBot, a desktop app that puts Codex, Claude Code, Gemini, Grok and other agents into one workspace, where they message each other, hand off tasks and review each other's work like a team. Its site says it automatically switches to a backup model when quota runs out or a provider goes down; the source code is public, but commercial use requires a separate license〔2026-12-04-daily#2〕. A member building a similar system thought the point is not working across harnesses but embedding into the workflow users already have, so they don't need to learn a new interface; in his view, the complexity each vendor's harness adds today is only a transitional form〔2026-12-04-daily#2〕. In late December another member open-sourced an orchestration layer similar in concept to Orca. It calls Claude Code, Codex and Gemini through subscriptions; the differences are that Discord is its only UI and its built-in skills lean toward research (literature search, cluster operations)〔2026-12-26-daily#5〕.
- **Usage decides whether you need an orchestration layer**: in an article shared in the group in December, the author reports consuming 100B–200B tokens a month. In the author's experience, at 10B or 50B a month, picking either Claude or Codex as the main harness is enough; at around 100B, Codex becomes the main one, with its schedule dispatching the various CLIs; beyond that a single vendor's schedule can't keep up, so the author switched to Orca's Bots, split by line of business rather than by role〔2026-12-25-daily#4〕. One member suggested the author drop this kind of tool as well, saying that their own output actually went up after they stopped working in a session-based way〔2026-12-25-daily#4〕.
- **The first-party advantage**: in May, when OmO accused [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) of copying its features, a member pointed out that model makers can fine-tune their models to work with their own harness, which gives them a much higher ceiling〔2026-05-29-daily#8〕.

### As models get stronger, should the harness grow or shrink

Short answer: from May onward, several members felt the "constraints" part can keep getting looser; the disagreement is over the "capabilities" part and over weaker models. At the AI Engineer conference in Shanghai in November, this was also the clearest split between talks〔2026-11-09-daily#13〕.

| When | Argued for removing | Argued for adding or keeping |
|---|---|---|
| May | One member cleared out a lot of orchestration after 5.4 / Opus 4.6: he used to have to force the model to run the tests to completion, now a passing mention is enough〔2026-05-20-daily#1〕 | Another member: the more decision-making power the model has, the clearer its boundaries need to be〔2026-05-20-daily#1〕 |
| June | An article: constraints can keep getting looser〔2026-06-14-daily#5〕 | Same article: the capabilities part (tools) has to keep getting thicker〔2026-06-14-daily#5〕 |
| August | The Claude Code team said in an interview that they keep unshipping tools〔2026-08-23-daily#9〕 | — |
| November | MiniMax: remove prompts, subagents and todo-plans one at a time, guided by evals〔2026-11-09-daily#13〕 | StepFun: add goal and progress saving, acceptance criteria, and continuous execution in the cloud〔2026-11-09-daily#13〕 |
| December | A member asked Codex to edit a document and the main model changed the existing interface definitions without being asked; the next line predicted by Tab was precisely a request to keep the original definitions (another member pointed out that Tab is the same model asked one more question). The first member concluded that a strong Tab is enough to simplify a heavy harness〔2026-12-27-daily#4〕 | — |

On whether weak models need a heavy harness, the group has two sets of experience:

- **Strong model with a light harness, bad model with a heavy one**: that's how one member summed it up in June. Someone hand-built a constraint framework for Gemini, and a member who used it said it was "completely transformed"〔2026-06-19-daily#8〕.
- **A model that's too dumb can't be reined in**: the same month, another member rejected the idea of "a small model in a strong harness": "you can't get a dumb person to do complicated things through rules and regulations"〔2026-06-28-daily#4〕. In July a member said Gemini 3.5 Flash "breaks out of my harness in unbelievable ways every single time", and it even dug up his API key and made calls with it on its own〔2026-07-07-daily#19〕.

### Is it worth building your own harness

Short answer: in that July discussion, several members advised against building a general-purpose harness from scratch. The members who did build something either targeted a vertical domain such as math or 3D hard-surface modeling, or added hooks, scripts or an orchestration layer on top of an existing harness.

- **Start with what exists**: in May a member laid out an order: first use existing tools to solve a real problem end to end, write down clear acceptance criteria, and keep the failure cases; once failure modes repeat, build a lightweight mechanism; only turn it into a platform when that lightweight mechanism becomes the bottleneck〔2026-05-08-daily#5〕. In July a member said there's no need to insist on your own harness; just plug into Codex or Claude Code〔2026-07-30-daily#9〕.
- **Don't build tools for programmers**: in July, when a member wanted to write his own harness, someone talked him out of it: "you make a gorgeous shovel, but the guy next to you digging with his bare hands is faster". Another member summed it up as a red ocean〔2026-07-30-daily#16〕. In December, during a discussion of cross-harness orchestration, the line that "building shovels is a red ocean" came up again〔2026-12-04-daily#2〕.
- **Vertical domains are worth it**: that same evening, the member decided to hand-build a math harness anyway, reasoning that a math harness is different from a coding harness〔2026-07-30-daily#16〕. He later found that forbidding the AI from writing code and keeping only a few tools and subagents actually made the model stronger〔2026-08-04-daily#10〕. In December a member used "an LLM harness + Nano Banana" for hard-surface modeling (buildings, ships, machinery and similar objects) and judged the results a bit better than Tripo and Meshy. He said it isn't a pure skill yet but a harness built specifically for hard-surface modeling, making it easier for Astra to operate〔2026-12-10-daily#7〕.
- **Keep control of the orchestration layer**: in July a member complained that Codex Ultra's scheduling was too rigid and couldn't be customized; another member took this as a reason to build the harness on top of a coding agent SDK yourself, so you don't get locked into one vendor〔2026-07-12-daily#8〕.
- **Individuals lack test suites**: in late December a member argued that individuals should forget about building harnesses: without a proper test suite you can't run ablation experiments, so you can't build anything generally useful. Another member agreed〔2026-12-27-daily#4〕.

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| 35% vs 4% | Multi-turn tool-call success rate of the same weights on two platforms | May | 〔2026-05-09-daily#3〕 |
| 47% → 57% | Opus 4.5's score when Cline changed only the runtime, not the model | Experiment in February, reported in May | 〔2026-05-16-daily#5〕 |
| 25% / 75% | Share of failures due to the model's ceiling vs fixable in the runtime | May | 〔2026-05-16-daily#5〕 |
| 0.944 vs 0.694–0.750 | Score of [Qwen 3.8]({{ '/wiki/qwen/' | relative_url }}) Max with and without a member's self-built graph executor; token use roughly doubled | August | 〔2026-08-21-daily#1〕 |
| About 2 billion tokens | Codex goal mode with no convergence condition, going in circles for several days | August | 〔2026-08-12-daily#8〕 |
| 277M input tokens, 100% cache hit rate | A long-horizon DSH goal task, 33 rounds and 746 steps | August | 〔2026-08-13-daily#1〕 |
| About $0.75 per hour | Local DSH, costed at DeepSeek's official peak-hour API price, with a 98% cache hit rate | October | 〔2026-10-25-daily#2〕 |
| 5 models × 21 configurations × 62 tasks | Scale of FrontierHarness Eval | November | 〔2026-11-12-daily#10〕 |

## Debates and disagreements

### Does the core value lie in the model or the orchestration

- **The model matters most**: "once a problem is complex enough, all this orchestration is just fancy footwork"; Claude Code creator Boris was also quoted as believing the harness will keep becoming less important〔2026-05-20-daily#1〕〔2026-05-05-daily#3〕. In July a member said most math harnesses on the market are worse than just writing a prompt for gpt-5.6-sol ultra〔2026-07-27-daily#2〕.
- **Tools and orchestration matter just as much**: "precise tools are precise context"; in [reverse engineering]({{ '/wiki/reverse-engineering/' | relative_url }}), without a debugger [MCP]({{ '/wiki/mcp/' | relative_url }}) all you can do is grep terminal output〔2026-05-20-daily#1〕〔2026-06-14-daily#5〕. The Schema harness more than doubled the ARC-AGI-3 score, and one reaction was "looks like a single model isn't enough anymore"〔2026-07-16-daily#10〕.

### Do general-purpose harnesses have a future

- **No**: in August a member argued that natural language is the new programming language, so every task needs its own harness, and the only benefit left for a general-purpose harness is a fixed prefix that saves KV cache〔2026-08-13-daily#3〕. In September a member took this to the extreme: if the environment is good enough, the harness only needs a bash shell〔2026-09-13-daily#2〕. In November another member said harnesses could be replaced by [skills]({{ '/wiki/skill/' | relative_url }}) plus a runtime〔2026-11-12-daily#10〕.
- **Still needed**: the cost of writing a harness is nowhere near zero, and test sets are especially hard to collect〔2026-08-13-daily#3〕; a member also argued you still need a harness, since even the most capable person can't keep everything in their head〔2026-09-13-daily#2〕; and in November a member thought this market could be large〔2026-11-12-daily#10〕.

### Does a harness keep users locked in

- **No**: in July a member argued that switching harnesses costs users nothing, just like switching models〔2026-07-30-daily#9〕; in August a member said models have no stickiness at all, and harnesses have only a bit of habit left〔2026-08-20-daily#3〕; in November a member called the space "way too crowded, and stickiness is low"〔2026-11-12-daily#10〕.
- **A little**: one member, after getting used to Codex, found switching back to Cursor very awkward〔2026-07-30-daily#9〕; on the consumer side, ordinary users won't even open a new session, so the harness does lock in usage habits〔2026-08-20-daily#3〕.
- **What really decides whether you can leave**: one member thought it's whether your memory can come with you〔2026-07-30-daily#9〕. In July a member posted the Lao Ya Tang (老鸭汤, "old duck soup") vetting conclusion, which also advised against switching to automatic memory, because file-based memory can move across harnesses and can be audited〔2026-07-24-daily#7〕.

### Do subscriptions make harnesses lazy

In August a member suggested that Claude Code and Codex run on subscriptions, so the harder users push them, the more the platform loses, which naturally makes those harnesses hold back; DeepSeek bills by API usage, so its harness is more aggressive; and [local models]({{ '/wiki/local-inference/' | relative_url }}) have no such concern〔2026-08-22-daily#2〕. This was his personal interpretation.

## Practical tips

- **Let the harness decide whether the loop survives**: in June a member open-sourced a loop harness; in v1 the agent deleted the hook that kept the loop running. v2 starts a fresh instance for each task, isolates it under a separate Linux user, and writes state to disk〔2026-06-24-daily#8〕.
- **Require approval for every external action**: in July a member's setup required approval for every surface that touches the outside world (posting, sending email), while everything internal runs automatically, implemented with a pretooluse hook〔2026-07-20-daily#16〕.
- **Detect drift on long tasks from outside**: after the August case of Codex goal mode going in circles, the group's suggestions included an independent agent for quality checks, non-agentic ways of judging progress, having an external script take over the loop, and stopping as soon as tests pass with at most three retries〔2026-08-12-daily#8〕.
- **Force-load the key rules**: in August a member appended his core instructions directly to the system instruction at the start of the session, and in that mode it never went wrong; relying on the model to discover the files itself was hit or miss〔2026-08-07-daily#2〕.
- **Inject rules after the fact with deterministic checks**: let the model produce output first, scan it for violations, then feed the rule back through stdout for a fix, so instructions are added only when there's a violation〔2026-08-07-daily#2〕.
- **Feed files directly to weak models**: the weaker the model, the less it can handle multi-level indexes; predict which files it will need and @ them straight in〔2026-06-19-daily#8〕.
- **Design for caching**: keep a stable prefix and a fixed tool order, and don't add or remove tools mid-run〔2026-05-02-daily#3〕; when compacting, cut from the end rather than the beginning to keep prefix cache hits〔2026-05-16-daily#5〕.
- **Pass refusals through**: a sub-agent's refusal should be reported back to the main agent as-is; otherwise the main agent may hand back a wrong result while missing context〔2026-11-29-daily#1〕.
- **When wrapping an external CLI, don't reimplement its private algorithms**: Orca reimplemented Codex's private hash algorithm itself, and it broke three times as Codex releases drifted, until Orca switched to letting Codex itself be the authority on hashes. The member who took Orca apart concluded from this that you should use the other tool's official RPC〔2026-08-20-daily#2〕.
- **Make gates test the right dimension**: in December a member used Gemini to generate a music score; all 8 gates passed, yet it still sounded wrong. He had Opus 5.5 review the pipeline. The finding: the gates only compared pitch distribution and were insensitive to rhythm within a bar, and even an overall misalignment of the vocals could pass; measured piano onset-matching F1 was only 0.41, close to the random-shuffle baseline of 0.39. The suggested fix: start from performance data, hand timing conversion to deterministic code, have the LLM make only small final edits, and replace the gates with ones that measure rhythm〔2026-12-10-daily#5〕.
- **Measure before optimizing**: before switching harness, break down where the time goes and confirm the bottleneck really is the harness〔2026-09-26-daily#9〕.
- **Isolate memory failures between concurrent agents**: the author mentioned above who burns 100 billion+ tokens a month originally had all agent sessions in one process group, and one background task hitting OOM took down a dozen-plus concurrent agents with it; the author later switched to an isolated OOM policy〔2026-12-25-daily#4〕.
- **Don't call the model while waiting**: the README of the Discord orchestration layer from December says it can watch files, commands or Slurm jobs and wake the agent only when the state changes, burning no tokens while it waits〔2026-12-26-daily#5〕.
- **Prune plugins regularly**: in May a member's OMO plugin was accidentally deleted by an agent, and things actually felt better afterwards, since OpenCode already had the commonly used features natively; two other members uninstalled it too〔2026-05-29-daily#3〕.

For sharing one set of context and memory across harnesses, see [Lao Ya Tang]({{ '/wiki/lao-ya-tang/' | relative_url }}) and [context engineering]({{ '/wiki/context-engineering/' | relative_url }})〔2026-06-17-daily#10〕.

## Timeline

| Month | Main developments |
|---|---|
| 2026-04 | Harness engineering described as "hot for three months, and nobody can define it clearly"〔2026-04-20-daily#13〕 |
| 2026-05 | A cluster of data on the gap from switching harness with the same model; a many-member debate on "model or orchestration"〔2026-05-16-daily#5〕〔2026-05-20-daily#1〕 |
| 2026-06 | The Loop Engineering debate; one member argued it was just a new name for an old thing〔2026-06-23-daily#2〕 |
| 2026-07 | Lilian Weng placed the entry point for recursive self-improvement at the harness layer; the group debated "make money or build harnesses"〔2026-07-07-daily#16〕〔2026-07-30-daily#16〕 |
| 2026-08 | DSH open-sourced, setting off a debate over whether general-purpose harnesses will survive〔2026-08-13-daily#1〕〔2026-08-13-daily#3〕 |
| 2026-09 | Astra launched; its scores under two benchmark harnesses differed by 37 percentage points〔2026-09-03-daily#1〕 |
| 2026-10 | "Switch to Pi" came up among the suggestions for rescuing DeepSeek Flash; opinions on Pi and DSH diverged〔2026-10-25-daily#2〕 |
| 2026-11 | The "add or remove" split at AIE Shanghai; the explanation that harnesses swallow refusals appeared〔2026-11-09-daily#13〕〔2026-11-29-daily#1〕 |
