---
layout: wiki
title: Skill
wiki_id: skill
kind: concept
updated: 2026-11-29
permalink: /wiki/skill/
---

A skill is how coding agents such as [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) and [Codex]({{ '/wiki/codex/' | relative_url }}) get extended: a Markdown instruction file (usually named `SKILL.md`), optionally bundled with scripts and reference documents〔2026-06-07-daily#3〕〔2026-10-31-daily#3〕. Its description says when to use it, and the agent decides from that whether to invoke it〔2026-07-01-daily#12〕〔2026-09-12-daily#3〕. One article framed skills as a way to consolidate experience: AI has no memory, so if you write the pitfalls you have hit into a skill, the next run doesn't start from zero〔2026-05-26-daily#1〕. From April on, people began open-sourcing skills〔2026-04-23-daily#17〕〔2026-04-24-daily#9〕, and the group kept coming back to how to write them, how many to install, and whether they can be shared or sold〔2026-04-24-daily#13〕. As of November 2026, the problems several members raised were these: installing too many eats context and makes skills compete for the same jobs, and rules written for older models drag newer ones down〔2026-06-23-daily#3〕〔2026-09-15-daily#1〕. One member found that AI now rarely suggests he extract a new skill, and the ones he uses most are tool-type skills〔2026-11-03-daily#6〕.

| Item | Details |
|---|---|
| What it is | A manual plus tools for the agent to read: the description says when to use it〔2026-07-01-daily#12〕〔2026-09-12-daily#3〕, the body gives goals and pitfalls, and scripts lock down the deterministic steps〔2026-05-26-daily#1〕〔2026-05-08-daily#11〕 |
| What the group uses it for | Search, transcription, video editing, removing the AI flavor from writing, filling in forms, [multi-agent]({{ '/wiki/multi-agent/' | relative_url }}) orchestration and more; see the case tables below |
| Main pitfalls | Too many skills eat context and compete for jobs; old rules make new models do extra work; skills get written but not read, or read but not followed〔2026-06-23-daily#3〕〔2026-07-21-daily#13〕〔2026-10-09-daily#5〕 |
| Main disagreements | Write steps or goals; use the skill format or a single AGENTS.md; whether team sharing works; whether skills can be sold |
| Current state | In November one member observed that the model picks skills on its own, he extracts fewer and fewer new ones, and the most-used are tool-type skills〔2026-11-03-daily#6〕 |

## Core questions

### How do skills relate to CLAUDE.md, AGENTS.md and MCP

Short answer: the group has no shared definition. Usage ranges from "strictly the Claude skill format" to "a folder plus an index file". A July article argued that the file format has been unified but each vendor's [harness]({{ '/wiki/harness/' | relative_url }}) still does its own thing〔2026-07-31-daily#13〕.

- **Standard format**: one `SKILL.md`, with extra knowledge in a references folder loaded on demand. A teardown of the Design plugin open-sourced by [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) found the design work split into six separate `SKILL.md` files of 1,500–2,000 words each〔2026-06-07-daily#3〕. For one open-source lesson-prep skill, installing means dropping the folder into `~/.claude/skills/` or `~/.codex/skills/`〔2026-10-31-daily#3〕.
- **Looser setups**: one approach is to create a Skills folder and reference its index.md from AGENTS.md so the agent loads it at startup〔2026-05-26-daily#1〕. One open-source skill integrates by adding a single pointer line to AGENTS.md〔2026-06-06-daily#10〕, and another installs by handing the agent the repo URL〔2026-05-25-daily#4〕. One member said the skills in [Lao Ya Tang]({{ '/wiki/lao-ya-tang/' | relative_url }}) (老鸭汤, "old duck soup") never fit Claude's definition of a skill in the first place, and the scripts don't even live alongside the skills〔2026-06-10-daily#11〕.
- **Division of labor with Rules**: a write-up of AI development practice at Feishu (ByteDance's workplace chat app) recommended keeping only hard constraints in Rules and consolidating process experience into Skills〔2026-04-26-daily#19〕.
- **Versus [MCP]({{ '/wiki/mcp/' | relative_url }})**: in April a member suggested converting MCP instructions straight into skills〔2026-04-26-daily#20〕; in July one member had his agent delete all his MCP servers and replace them with skills〔2026-07-31-daily#13〕.
- **Across harnesses**: on July 31 a member said in the group that Claude Code is pushing the openskill standard yet is the first to ignore it, and posted a July 20 article arguing that the file format is unified while each harness still does its own thing〔2026-07-31-daily#13〕.

### How to write a skill that works

Short answer: many in the group argue for writing goals and acceptance criteria rather than hard-coding steps, and a July article said the stronger the model, the more this holds. The counterexample is a skill that piles on constraints and never teaches the actual usage.

| Principle | What it means | Source |
|---|---|---|
| Three elements | Success criteria, known pitfalls (only mistakes the AI has actually made), deterministic tools | 〔2026-05-26-daily#1〕 |
| Goals, not SOPs | A "meta skill": goal-driven, without a tightly controlled SOP | 〔2026-04-15-daily#4〕〔2026-04-15-daily#5〕 |
| Give strong models responsibilities | The weaker the model, the more you spell out steps; the stronger, the more you should hand it responsibilities | 〔2026-07-28-daily#15〕 |
| Description says when to trigger | List negative trigger conditions and back them with routing evals | 〔2026-07-01-daily#12〕 |
| Only write what the model can't see | The model will read the CI scripts; the instruction should say when to use it | 〔2026-06-12-daily#9〕 |
| Pair every prohibition with an alternative action | State each constraint in one place only (WeChat's official guidelines) | 〔2026-06-08-daily#3〕 |
| Write standards, not coordinates | Hard-coded subtitle coordinates covered the speaker's face in one vertical video | 〔2026-10-31-daily#2〕 |

The counterexample comes from October. A member cursed at [Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}) for "writing skills it doesn't read, and reading them without doing what they say". On inspection, the skill had been written earlier by [GPT-5.6 Sol]({{ '/wiki/gpt-sol/' | relative_url }}) and spent its effort on governance, prohibitions and detection scripts, while the real calling logic was buried in the scripts. The agent never learned how to use Firecrawl, and nobody noticed that the script was silently running without an API key. His takeaway: "my fault for not looking closely at the skill contents for so long"〔2026-10-09-daily#5〕. The author of one repository recorded a similar lesson: v2 took a heavy-governance route, shipped 36 versions in 4 months, grew the skills directory from 0.8 MB to 1.9 MB, and none of the 5 real repositories it was used on converged〔2026-11-29-daily#5〕.

### Why installing more makes things worse

Short answer: skill descriptions go into the context, so as the count grows they crowd the window, lower trigger accuracy, and pull irrelevant content into every turn. One member complained about this repeatedly from June on, and July and September brought examples of skills competing for jobs and of accidentally tripping safety filters.

- **Eating context**: one member said his company's monorepo had skills dumped in freely, so opening Claude Code used up 70k of context and "Sonnet can't get any work done"〔2026-06-10-daily#11〕. He later said nearly 80K was taken by skill headers when he opened Claude Code; by his estimate a skill costs about 100 tokens, "but it can't survive all the junk skills sitting there"〔2026-06-23-daily#3〕.
- **Competing for jobs**: one member installed the Feishu CLI globally, and the official setup wizard wrote 26 lark-* skills with one command. Whenever he built a web page or converted to PDF, they jumped in and took over work meant for his own skills. Tracing it back, he found he had issued the install command himself in June, and the suggestion to install everything was quite likely planted in the agent by the docs〔2026-07-21-daily#13〕.
- **Priority**: in April a member driving team skills with Claude Code found that system skills were triggered ahead of personal ones, so he deleted the conflicting system skill〔2026-04-30-daily#2〕.
- **Polluted context trips safety filters**: an offensive-security skill pack had 40 sub-skills whose descriptions were injected every turn. "exploit" appeared 845 times in the session, which pushed a clean 3DGS (3D Gaussian Splatting) experiment repo into cybersecurity review〔2026-09-07-daily#10〕.
- **Outside data**: a secondhand account of an article said that when a skill library grew to 202 skills, agent pass rates dropped by up to 21%, and in Vercel's controlled evaluation the skill was never triggered in 56% of cases〔2026-07-28-daily#15〕. A September [OpenAI]({{ '/wiki/openai/' | relative_url }}) blog post said that when skill descriptions are too long or too many, Codex truncates them, making it harder for the model to judge when to invoke a skill〔2026-09-12-daily#3〕.

### Skills written for old models drag down new ones

Short answer: skills have a shelf life. After a model upgrade, reminder-style rules turn into unnecessary constraints and can even push the model to do extra work. One member was already trimming skills regularly in May. After [GPT-6 Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) launched in September, an OpenAI blog post, one member's run-in with the model doing extra work, and a migration article all pointed at this problem.

- **May, trimming**: one member relayed a Cat Wu podcast saying that with every new model release Anthropic reads through the system prompt and deletes the paragraphs the model can already handle. He had also cleared out a fair number of skills himself at model upgrades〔2026-05-28-daily#8〕.
- **September, Astra doing extra work**: a member asked Astra to re-check three issues, and it launched a full PR review on its own and then added a pile of tests. Another member diagnosed the root cause as most likely the skills, instructions and memory accumulated in the project; a third checked and confirmed that old memory and shared workflows still carried broader requirements〔2026-09-15-daily#1〕. An OpenAI blog post from the same time warned that guidance written for Sol or Luna may over-constrain Astra, and that "remember to run tests" will produce unnecessary tests〔2026-09-12-daily#3〕.
- **Migrating across models**: an article on the pitfalls of moving from Claude to GPT-6 + Codex said that rules written for Claude, carried over unchanged to GPT-6, over-constrain the model, and that AGENTS.md should be a router, not an encyclopedia. One member sighed that "prompts are basically not portable"〔2026-09-22-daily#9〕.
- **Absorbed by the model**: in August a member argued that process skills like grillme and Superpowers were fading because models had internalized those steps themselves〔2026-08-08-daily#7〕; another said the token-saving Caveman skill had been internalized by the latest models〔2026-08-22-daily#6〕.

### Can a team share skills

Short answer: several people have tried since April, and adoption went badly every time. The disagreement is over whether what gets shared is general conventions or personal skills.

- **No uptake**: one member built team skills but couldn't get anyone to use them; another said flatly he had given up and a shared directory was enough; a third argued that maintaining skills is too far from anyone's performance metrics, so nobody is motivated〔2026-04-28-daily#9〕.
- **Breaks once published**: one member said a personal skill turns generic the moment it is published. The same discussion mentioned a company that set up a dedicated team for adaptation, yet cross-tool compatibility still caused odd problems in about 10–20% of skills〔2026-06-23-daily#3〕.
- **Reframing it**: another member argued that team context infrastructure should be a place to discover and share personal skills, with no need to stress generality; let AI handle the adaptation〔2026-06-23-daily#3〕.
- **Tooling**: in September Tencent open-sourced TeamAI CLI, which manages Skills, Rules and the like through a shared Git repository, syncs automatically when a session starts, and routes personal changes through merge requests. A member asked whether skills could interfere with each other, and another confirmed they could〔2026-09-11-daily#9〕.

### What is left for skills as models get stronger

Short answer: in November several members each had their own view, pointing to tools, concrete business experience, and ease of distribution. There is no consensus.

- **Used less and less**: @Calm Elk said that over the past month or two the AI has almost stopped suggesting he extract new skills; the model picks skills on its own, and he hasn't seen it pick wrong. Ranked by how often sessions loaded them, his top five were `tavily_search` first, then video soundtracks, Markdown to audio, handoff, and TDD. He also noted that he runs a lot of scheduled tasks, which pushes tool-type skills up the list〔2026-11-03-daily#6〕.
- **From giving standards to giving eval tools**: the same member observed that over six months another member's skills shifted from supplying standards and good examples to handing the AI the evaluation tools as well, so it can check results quantitatively〔2026-10-30-daily#4〕.

## Skill cases

The group has open-sourced or recommended a lot of skills. Below are the ones with concrete numbers or design details, grouped by purpose.

### Engineering and agents

| Skill | What it does | Highlights |
|---|---|---|
| UFO files skill | Turns 2.5GB of declassified files into a report you can read in ten minutes | 4 idempotent scripts + 3 reference files; eval score 97% with the skill vs. 74% without〔2026-05-08-daily#11〕 |
| intake-skill | Transcribes Voice Memos locally into daily logs and meeting notes | MLX [Qwen3]({{ '/wiki/qwen/' | relative_url }}) ASR + Codex CLI; designed for the agent to install itself〔2026-05-25-daily#4〕〔2026-05-30-daily#6〕 |
| firewalla-local-skill | SSHes into a home router to audit logs | Strictly read-only; reports can anonymize IPs/MACs〔2026-06-24-daily#7〕 |
| logto-management-skill | User and role management | Credentials go through 1Password; deletion needs two-step confirmation〔2026-06-26-daily#4〕 |
| Code-change visualization skill | Shows code changes as hand-drawn-style SVG pages | Goal is to review PRs by looking at pictures〔2026-06-13-daily#3〕 |
| Codex subtask dispatch skill | Sends subtasks to independent Codex workers | Model and sandbox settable per task; write paths must be declared; alpha〔2026-07-19-daily#9〕 |
| workflow_astra_coordinator | Makes Astra the coordinator of multiple agents | Activates only when two conditions both hold; routes by cost〔2026-11-03-daily#2〕 |
| reverse-skill | Orchestrates jadx, Frida and Ghidra for reverse engineering | 10.8k stars; one member used it to reverse-engineer a blood glucose meter's APK〔2026-08-03-daily#9〕 |
| DINOv3 Classifier | Vision classification from labeling and training through to microcontroller deployment | Distilled to 0.9M parameters; 4.2fps on a ¥20 microcontroller〔2026-08-05-daily#5〕 |
| Caveman | Makes the agent reply in bare-bones language to save tokens | Its companion input proxy compresses context, saving 33.2% of input tokens over a 54-run benchmark〔2026-08-22-daily#6〕 |
| Repository context skill | Manages a repo's long-term context in plain Markdown | The agent may not rewrite confirmed human decisions〔2026-11-29-daily#5〕 |

### Content and daily life

| Skill | What it does | Highlights |
|---|---|---|
| Programmatic video + TTS voice cloning | Renders visuals frame by frame, MIDI soundtrack, cloned narration | One member used the two skills to make a 57-second, 1,717-frame video〔2026-09-26-daily#7〕〔2026-09-27-daily#5〕 |
| kdb-talking-head-short-production | Editing, subtitles, covers and copy for talking-head short videos | Edited 105 videos in two and a half months; uploading is still unreliable〔2026-10-31-daily#2〕 |
| vlog-skill | Hands Opus all the editing, music and subtitles beyond talking-head footage | Final compositing not yet in the CLI; quality checks never actually run〔2026-11-05-daily#6〕 |
| voice-lora / human-writing | Remove the AI flavor from writing | The first rewrites with a Qwen LoRA; the second relies on rules, and version 1.1 switched to banning "moves" rather than literal sentence patterns〔2026-09-29-daily#7〕 |
| Sun Ge writing / Tong Jincheng skills | Distill one person's writing style or way of thinking | The article (on Sun Ge, 孙割, a mocking nickname for Justin Sun) admits it captures the surface but not the soul; the second (on Tong Jincheng, a Chinese dating-advice streamer) was generated by a skill that makes skills〔2026-08-27-daily#2〕〔2026-10-05-daily#9〕 |
| Web-novel writing skill | Six modes, from choosing a premise to publishing | Turns on RAG after chapter 10 to stop the setting from drifting〔2026-05-07-daily#4〕 |
| Lesson-prep skill | Drafts a course outline first, then generates Google Slides | Two skills run in sequence; MIT license〔2026-10-31-daily#3〕 |
| Game and book recommendation skill | Recommends based on Steam and Goodreads | The answer can be "you don't need to buy anything"〔2026-11-27-daily#7〕 |
| Form-filling combo | Search + Outlook + docx skills fill in a registration form | A form that took 15–20 minutes is explained in half a minute〔2026-06-05-daily#7〕 |

### Skill collections and distribution

| Collection | Size | Notes |
|---|---|---|
| Claude for Small Business | 31 prebuilt skills | Six categories including finance, sales and hiring〔2026-05-25-daily#2〕 |
| Lao Ya Tang skill directory | Thirty-plus, open source | Organized as input → analysis → output〔2026-06-27-daily#5〕 |
| An open-source skill collection | 560+ stars in July | Six quality criteria, 113 routing evals〔2026-07-01-daily#12〕〔2026-07-15-daily#13〕 |
| Superlinear Skill Registry | 67 skills | Members only; pitched as a seed library for AI to grow from, not an app store for people〔2026-08-06-daily#5〕 |
| mattpocock/skills | 190,000 stars (cited in an article) | One member had AI evaluate the whole set; the verdict was that only grillme is worth trying〔2026-07-28-daily#15〕〔2026-08-08-daily#7〕 |

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| About 100 tokens each | One member's estimate of the cost of each skill header in Claude Code | June | 〔2026-06-23-daily#3〕 |
| 70K–80K | Context taken up by skills when one member opened Claude Code | June | 〔2026-06-10-daily#11〕〔2026-06-23-daily#3〕 |
| 21% → 95% → 65% | Anthropic's internal data analysis: without the skill, with the skill, and after a month without maintenance (as relayed by an article) | June–July | 〔2026-06-07-daily#8〕〔2026-07-16-daily#14〕 |
| 202 skills / down 21% | Skill library size and pass-rate drop (cited in an article) | July | 〔2026-07-28-daily#15〕 |
| 56% | Share of cases in Vercel's evaluation where the skill was never triggered (cited in an article) | July | 〔2026-07-28-daily#15〕 |
| 26 skills / 6.5MB | Skills installed by one Feishu CLI command | July | 〔2026-07-21-daily#13〕 |
| 845 times | How often "exploit" appeared in a session because of the security skill pack | September | 〔2026-09-07-daily#10〕 |
| 1,351 times | Truncations triggered in 15 days by one 251 KB entry file | November | 〔2026-11-29-daily#5〕 |

On the Anthropic figures, a second article explained that the business data model kept changing while the skill documentation didn't keep up; the numbers recovered only after both were put in the same repository and forced to stay in sync〔2026-07-16-daily#14〕.

## Debates and disagreements

### Write a skill, or is one AGENTS.md enough

- **Against the skill format**: in July one member said he no longer even uses skills; he writes a three-level directory in Markdown and lets the AI discover things itself〔2026-07-31-daily#13〕. A September digest said he has long installed no skills or MCP servers and delivers instructions only through agents.md〔2026-09-12-daily#3〕. Another said his setup "has already degenerated into an ordinary prompt file"〔2026-06-10-daily#11〕.
- **For skills**: one member replaced all his MCP servers with skills〔2026-07-31-daily#13〕; another forces every skill to work across agents and keeps multiple versions, "because I'm afraid some tool will stop working one day"〔2026-06-10-daily#11〕.
- **Slash command or a plain sentence**: in September a member wanted a `/deposit` command to consolidate content. Another relayed someone else's view that slash commands are "too engineering", and suggested just saying "consolidate the current session", which works everywhere〔2026-09-11-daily#12〕.

### Write steps or write goals

- **Goals**: see "How to write a skill that works" above. In July a member observed that without constraints, both Codex and Claude tend to jump straight into writing code and hard-code decisions〔2026-07-28-daily#15〕.
- **Steps have their place**: in April a member said the only skills that can be distributed inside a company are SOPs or ones for operating a specific tool〔2026-04-17-daily#9〕. In October a member said weaker models like [Gemini]({{ '/wiki/gemini/' | relative_url }}) need more detailed instructions so the agent can execute mechanically〔2026-10-09-daily#5〕.
- **Even with steps, the model may not follow them**: in July a member wanted a skill to steer the model to look at high-level design before details; another said the model's thinking won't really follow the written steps. The question was left open〔2026-07-25-daily#13〕.

### Are popular skills worth installing

- **For**: in July a member recommended grillme, saying it grills you until you've clarified everything you left vague〔2026-07-22-daily#12〕.
- **Against**: in August another member tried it for a week and often faced ten questions he couldn't get through, ending up picking the defaults. Another uninstalled Superpowers outright: "I hand off something simple, and the next day I find it asking me questions"〔2026-08-08-daily#7〕. A relayed article claimed that even grill-me's author has scaled it back and stopped using it〔2026-07-28-daily#15〕.

### Can skills be sold

A long April discussion started from this: paid downloads can be forwarded, selling hosting amounts to reselling cloud, and selling an API requires having an API that makes money in the first place. All three routes are hard〔2026-04-24-daily#13〕.

| Position | Reasoning | Source |
|---|---|---|
| Sell outcomes (AI agent BPO) | A tool alone is hard to judge | 〔2026-04-25-daily#7〕 |
| Subscription + personal brand | Selling skills is essentially the same as selling articles | 〔2026-04-25-daily#7〕 |
| Skills + MCP | Put the key selling point in MCP, where it's harder to copy | 〔2026-04-25-daily#7〕 |
| Shouldn't sell | Why sell a recipe that gets you alpha | 〔2026-04-25-daily#7〕 |
| Platform revenue sharing is unreliable | Platforms easily absorb the capability themselves | 〔2026-04-25-daily#7〕 |

The Superlinear Skill Registry in August went with a membership model〔2026-08-06-daily#5〕. In November the group discussed whether taste can be packaged and sold; one member argued that packaging it means packaging your entire personal context, not a single skill〔2026-11-29-daily#6〕.

## Practical tips

- **To install, just give the agent the repo link**: several open-source skills install by telling the agent the GitHub URL or skill name〔2026-05-25-daily#4〕〔2026-06-29-daily#15〕.
- **Put up defenses before installing someone else's skill** (July, one member each): install only a single router skill and first ask whether it has vulnerabilities; or have AI rewrite the other person's skill before using it; or switch it to progressive loading. One member warned that if an entry is quietly slipped into the global skills directory, users will hardly notice〔2026-07-21-daily#13〕.
- **Make the root doc a router**: the description says only when to use the skill; for multi-workflow skills, the root doc is a minimal router and details load on demand〔2026-09-12-daily#3〕.
- **Clean up at every model upgrade**: when unhappy with results, try removing a skill or two first; that's a lower bar than giving every skill an eval〔2026-05-28-daily#8〕. One member open-sourced tare, which has the model judge what problem each piece of scaffolding is still solving〔2026-05-28-daily#8〕.
- **Update skills from session logs**: one member had AI scan the 10,000–20,000 sessions from the past six months to find where skills needed changes〔2026-09-06-daily#5〕. He said what you're looking for is a consistent failure pattern; a single session is mostly noise〔2026-07-23-daily#16〕.
- **Read your skills yourself regularly**: especially ones the model wrote for you; see the governance counterexample above〔2026-10-09-daily#5〕.
- **Run expensive skills in a subprocess**: wrap them in a script and launch a separate `claude -p` so they don't pollute the main agent's context〔2026-05-12-daily#3〕.
- **Build evals before writing skills**: one member's order is evals first, then skills〔2026-07-04-daily#3〕; hand the evaluation tools to the AI too〔2026-10-30-daily#4〕.
- **Pitfall: the model reads only the summary**: in October Opus read only the `SKILL.md` summary, wrote a 21-page outline and passed it to the builder, and only read the sub-files after being scolded. When the main agent's instructions conflicted with the skill, the builder followed the main agent〔2026-10-30-daily#6〕.
- **Pitfall: the agent writes skills to the wrong directory**: one member often finds the agent writing skills into Codex's or opencode's own `skills/` directory, which he then has to clean up〔2026-11-09-daily#6〕.
- **Pitfall: skipped steps**: in June Codex skipped the second step while running a four-step skill, and admitted afterward that it hadn't followed the skill〔2026-06-27-daily#8〕.

## Timeline

| Month | Main developments |
|---|---|
| April 2026 | The group starts discussing the "meta skill" style of writing; two long discussions, on monetizing skills and on team sharing, both fail to find a good path〔2026-04-15-daily#4〕〔2026-04-25-daily#7〕〔2026-04-28-daily#9〕 |
| May | Blog post "Write the Skill First, Then Execute"; members start talking about slimming skills down at model upgrades〔2026-05-26-daily#1〕〔2026-05-28-daily#8〕 |
| June | One member complains about too many skills, with 70–80K of context taken up when he opens Claude Code; Lao Ya Tang open-sources thirty-plus skills〔2026-06-23-daily#3〕〔2026-06-27-daily#5〕 |
| July | 26 Feishu CLI skills compete for jobs; the idea that "strong models should be given responsibilities, not steps" appears〔2026-07-21-daily#13〕〔2026-07-28-daily#15〕 |
| August | One member drops grillme and another uninstalls Superpowers; a third argues that models have internalized these steps〔2026-08-08-daily#7〕 |
| September | OpenAI publishes a guide to slimming down skills for Astra; old instructions make Astra do extra work〔2026-09-12-daily#3〕〔2026-09-15-daily#1〕 |
| October | A governance-heavy skill that one member had the model write for him silently fails〔2026-10-09-daily#5〕 |
| November | A member finds he extracts fewer and fewer new skills, and the most-used are tool-type〔2026-11-03-daily#6〕 |
