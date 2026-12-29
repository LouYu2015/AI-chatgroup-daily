---
layout: wiki
title: Coding Practice
wiki_id: coding-practice
kind: hub
updated: 2026-12-16
permalink: /wiki/coding-practice/
---

This page breaks "writing code with AI" into its stages and compares them side by side: how to state requirements and write prompts, how to test, how to review, plus a few specific scenarios: vibe coding, reverse engineering and game development. The details of each stage live on their own pages; this page only covers how the stages connect and where the group disagrees. As of December 2026, members' small tools and prototypes can go live in a few hours when things go fast〔2026-08-22-daily#4〕, and in August a member said the hard part isn't getting a prototype out but the polishing that comes after〔2026-08-30-daily#12〕. From August on, the discussion centered on acceptance and review (can you trust what an agent produced, and how much code does a human still need to read)〔2026-08-25-daily#8〕; in November, app store publishing〔2026-11-11-daily#8〕 and code comprehension debt〔2026-11-21-daily#2〕 joined the list. For choosing tools, see [Coding Agents]({{ '/wiki/coding-agents/' | relative_url }}); for agent engineering methods and ways of connecting tools such as [MCP]({{ '/wiki/mcp/' | relative_url }}), see [Agent Engineering]({{ '/wiki/agent-engineering/' | relative_url }}).

## Comparison

| Topic | The group's core question | Main conclusions / practices | Current state |
|---|---|---|---|
| [Vibe Coding]({{ '/wiki/vibe-coding/' | relative_url }}) | How far can you get by only describing what you want, without reading the code | The engineering camp sets up tests and architecture first, then lets go〔2026-05-07-daily#6〕 | In November the focus moved to app store publishing, comprehension debt, and whether the results are worth any money〔2026-11-11-daily#8〕〔2026-11-21-daily#2〕 |
| [Code Review]({{ '/wiki/code-review/' | relative_url }}) | Code volume has exploded; who reviews it, and how | Cross-model review needs severity levels and triage〔2026-08-31-daily#5〕 | [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) made its AI review pipeline public, then released Claude Ship (beta)〔2026-10-23-daily#4〕〔2026-11-24-daily#2〕 |
| [Testing]({{ '/wiki/testing/' | relative_url }}) | How to use tests to constrain an agent and stop it from faking results | Tests let the agent run and fix things on its own; one member said the main point is to help the AI iterate autonomously〔2026-05-07-daily#6〕〔2026-06-07-daily#4〕 | In October and November, one member complained that [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) wrote too many tests that ran too slowly〔2026-10-23-daily#4〕〔2026-11-05-daily#2〕 |
| [Prompt Engineering]({{ '/wiki/prompt-engineering/' | relative_url }}) | How detailed instructions should be, and how to change them when switching models | Spell out the goal, the scope and the acceptance criteria〔2026-09-23-daily#9〕〔2026-11-05-daily#1〕 | From July, debate over whether strong models still need step-by-step instructions; in September, debate over whether to delete AGENTS.md〔2026-07-12-daily#13〕〔2026-09-23-daily#9〕 |
| [Reverse Engineering]({{ '/wiki/reverse-engineering/' | relative_url }}) | How far AI can go in taking apart binaries, apps and games | An October discussion put success or failure down to whether there is reliable feedback〔2026-10-17-daily#6〕 | In November, Astra rewrote the first chapter of an old game in half an hour, playable to the end, though animation and audio were out of sync; two or three days later the member doing the remake said the entire game had been remade〔2026-11-15-daily#4〕〔2026-11-17-daily#11〕 |
| [AI Game Development]({{ '/wiki/game-dev/' | relative_url }}) | Can an agent make a game that is fun to play | It can write the code, but a human has to judge whether it's fun〔2026-05-05-daily#1〕 | In December Astra 6.3 ran for 12–24 hours straight to build 3D scenes and faces〔2026-12-15-daily#5〕〔2026-12-16-daily#3〕; rigging and animation are still the main pitfalls〔2026-11-05-daily#3〕〔2026-12-15-daily#5〕 |

## How the stages connect into one workflow

The group often talks about several stages together. For example, one member argues for first building tests that fail, so the AI has to prove the test fails before the fix and passes after it, which saves the time spent reading its reports〔2026-11-20-daily#6〕. Another member said that when the tests are thorough and haven't been tampered with, the only thing left to check at acceptance is over-engineering〔2026-08-25-daily#8〕. In May, one member relayed how his company splits the work: humans own the requirements and the final verification, the model handles architectural exploration and execution, and "in the stuff in between, a human getting involved only gets in the way"〔2026-05-05-daily#3〕. The table below lists common practices and disagreements in the group by stage, with the number of members and the time period noted in each cell.

| Stage | What members do | Disagreements or pitfalls |
|---|---|---|
| Requirements and planning | Have the model write a plan first, then execute (August, one member)〔2026-08-24-daily#2〕; plan in the Pro web app through a read-only MCP, execute in [Codex]({{ '/wiki/codex/' | relative_url }}) (September, one article and two members)〔2026-09-16-daily#2〕 | AI tends to overcomplicate simple problems: in June, one member's AI-driven debugging ran for several hours and spent over $100 without solving the issue, while he fixed it himself by hand in two rounds〔2026-06-16-daily#1〕 |
| Prompting | Spell out the goal, scope and acceptance criteria; when a new model generation arrives, first delete the rules written for the old model (a September migration article and Anthropic's prompting guide; the article's author repeated the point in November)〔2026-09-22-daily#9〕〔2026-09-23-daily#9〕〔2026-11-05-daily#1〕 | Whether AGENTS.md should be deleted or kept (September)〔2026-09-23-daily#9〕 |
| Writing code | Send long tasks to run in the cloud or on a server, with several members each describing their own setup in May〔2026-05-17-daily#13〕; one member drives asynchronous agents remotely from his phone〔2026-05-09-daily#16〕; one hasn't opened an IDE in a long time〔2026-06-19-daily#16〕 | AI likes to write hotfixes and leave the root cause alone (May, raised twice by one member)〔2026-05-04-daily#1〕〔2026-05-11-daily#10〕 |
| Testing | Write tests that fail first, then implement (one member in April, one in November)〔2026-04-19-daily#7〕〔2026-11-20-daily#6〕; use orthogonal design to cut down the number of test cases (August, one member)〔2026-08-30-daily#10〕 | Whether TDD still counts as the main means of verification (from May)〔2026-05-08-daily#1〕 |
| Review | Keep skimming diffs as they come (September, one member)〔2026-09-02-daily#6〕; have a different model do the review (late August)〔2026-08-31-daily#5〕 | Two AIs reviewing each other keep creating more work for each other and never stop (September)〔2026-09-24-daily#12〕 |
| Shipping and distribution | Have an agent in the browser handle publishing to TestFlight, with the human only logging in (November, one member)〔2026-11-11-daily#8〕 | One member said getting an app onto the store took more time than writing it〔2026-11-11-daily#8〕; registering a WeChat mini program got stuck on verification codes and the requirement for an admin with a real-name-verified account (October, two members)〔2026-10-29-daily#8〕 |

A few observations that cut across stages:

- **Hand acceptance to deterministic rules wherever possible**: a June article argued for filtering with script-based rules first, letting AI handle the fuzzy cases, and passing whatever is still uncertain to a human〔2026-06-19-daily#7〕. The next day one member summed it up: relying on a reviewer agent for correction is "using uncertainty to correct uncertainty", and in the end you need rule-based, deterministic methods〔2026-06-20-daily#8〕. In August another member also said there "must be" trustworthy, non-agentic means of acceptance〔2026-08-25-daily#8〕.
- **Toolchains are changing for agents too**: in July the group shared an article about a company that moved from Haskell to Python after seven years, because an agent would generate a change in minutes and then wait 15 minutes for a cold build〔2026-07-18-daily#12〕. In April, on the other hand, one member found that long-running tasks take far longer than compiling, so a development machine doesn't actually need high-end specs〔2026-04-24-daily#15〕.
- **The gap between prototype and product hasn't shrunk**: a July article said a demo only needs to be right while it's being shown, while a product has to be right all the time; one member followed up that his boss saw a prototype and wanted it live the next day〔2026-07-29-daily#14〕. This matches the point in the introduction that the hard part is the polishing that comes after〔2026-08-30-daily#12〕.
- **Modding agent clients yourself**: in August two members described their approach: take someone else's open-source client, change small things, and wait for upstream for big features〔2026-08-02-daily#13〕.

## Debates and disagreements

### How much should humans stay in the loop

- **The side that says humans only handle the two ends**: this is the split from May described above, where requirements and verification belong to humans and everything in between goes to the model〔2026-05-05-daily#3〕.
- **The side that says humans can't step out**: in June one member added that attributing bad cases and refining rules mostly needs a human in the loop〔2026-06-21-daily#1〕; in August another member said that if you keep humans out of the loop entirely, "it will never end up the way you want it"〔2026-08-26-daily#12〕.
- **Anthropic's standard**: look at whether rollback and incident rates go up, not at whether a human has read the code〔2026-10-23-daily#4〕. For the details of whether humans need to read code, see [Code Review]({{ '/wiki/code-review/' | relative_url }}).

### Are methods and configuration worth the effort

There are no two opposing camps here; most views in the group are layered. Scaffolding-type configuration gets wiped out as models improve, while accumulated work on breaking down problems and on evaluation stays.

- **A May article**: from prompt engineering to [harness]({{ '/wiki/harness/' | relative_url }}) engineering, each generation of technical frameworks gets torn down as models get stronger, and what sets people apart is context, skills, evals and mental frameworks. In the same discussion a member posted Boris Cherny's view that the importance of the harness will keep declining〔2026-05-05-daily#3〕.
- **The same member in October and November**: in October he shared a tweet by dax, roughly saying that models improve faster than the people tinkering with them, so custom workflows often solve problems that no longer exist, and summed it up as "if you learn slowly enough, you never have to learn it"〔2026-10-07-daily#11〕. In November he argued instead that clarifying a problem, breaking it down and attaching quantitative metrics is an accumulation others find hard to copy; another member called this "externalization"〔2026-11-04-daily#1〕.
- **Another criticism is old ideas under new names**: in July, several members dismissed the buzz around Loop/Graph Engineering as "reinventing the wheel"〔2026-07-22-daily#9〕.

### How much faster is it really

- **Much faster**: in July one member said that using Codex to build a mini program was "the difference between zero and one"〔2026-07-10-daily#16〕.
- **Not necessarily faster**: in the same discussion another member saw no difference from old-school coding〔2026-07-10-daily#16〕; in April one member said long-running tasks take several times as long as doing it the old-school way, the only gain being that nobody has to watch〔2026-04-24-daily#15〕. A METR experiment cited in one article found that experienced developers using AI on real issues were 19% slower, yet afterward believed they had been 20% faster〔2026-07-21-daily#16〕.

### Does building it mean you learned it

In September one member split AI use into a delivery mode and a learning mode: the same task can succeed as delivery and fail as learning〔2026-09-09-daily#13〕. A university lecture in October cited an experiment in which students who could use GPT-4 at any time during practice scored 48% higher on practice but 17% lower on an exam without AI〔2026-10-03-daily#8〕. For members' own worries, see the vibe coding page's section on whether to keep up your programming skills〔2026-04-27-daily#9〕 and [Cognitive Offloading]({{ '/wiki/cognitive-offloading/' | relative_url }}).

## How things shifted

| Month | Main changes |
|---|---|
| 2026-05 | A member shared unattended development once the tests were in place〔2026-05-07-daily#6〕; an article titled "TDD Is Not the Answer for the AI Era" set off a long discussion〔2026-05-08-daily#1〕 |
| 2026-06 | The "rules → AI → human" layering and the idea of deterministic correction appeared〔2026-06-19-daily#7〕〔2026-06-20-daily#8〕 |
| 2026-07 | With [Opus 5]({{ '/wiki/claude-opus/' | relative_url }}), the [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) system prompt was cut by about 80%〔2026-07-25-daily#1〕; a member replaced all his MCPs with [Skills]({{ '/wiki/skill/' | relative_url }})〔2026-07-31-daily#13〕 |
| 2026-08 | A long-running agent produced "987 tests all green, and it still won't run"; discussion turned to non-agentic acceptance and cross-model review〔2026-08-24-daily#11〕〔2026-08-25-daily#8〕〔2026-08-31-daily#5〕 |
| 2026-09 | An article on migrating to GPT-6 and the [Fable 5.1]({{ '/wiki/fable-5/' | relative_url }}) guide both advised deleting rules when switching model generations〔2026-09-22-daily#9〕〔2026-09-23-daily#9〕; "the engineering debt of not reading code" became a topic〔2026-09-22-daily#10〕 |
| 2026-10 | Anthropic disclosed an internal pipeline that hands most review to AI; one member cut Astra's tests from 2,800 to 300〔2026-10-23-daily#4〕 |
| 2026-11 | Claude Ship (beta) was released〔2026-11-24-daily#2〕; discussion turned to app store publishing and "if you can vibe it, why buy it"〔2026-11-11-daily#8〕; one company banned AI from generating code directly, across the board〔2026-11-19-daily#9〕 |
