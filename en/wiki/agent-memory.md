---
layout: wiki
title: Agent Memory
wiki_id: agent-memory
kind: concept
updated: 2026-12-20
permalink: /wiki/agent-memory/
---

When the group talks about agent memory, it means whatever an agent keeps across sessions: the memory features built into tools ([Claude Code]({{ '/wiki/claude-code/' | relative_url }}) auto memory, [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) memory, [Codex]({{ '/wiki/codex/' | relative_url }}) Chronicle), Markdown files and repos that people maintain themselves, and memory layers built on databases or vector search. It keeps coming up because built-in memory often records the wrong things or drifts off course, while maintaining your own takes effort to organize, layer and keep from bloating. As of December 2026, the digests show several parallel threads. In June and July at least four members turned off their tools' built-in memory, while one member kept it on and cleaned it up regularly. In a December discussion about moving off Claude Code, one member argued for keeping memory outside any vendor's harness. Several members manage memory with Markdown files plus grep or semantic search. People have their own rules on whether writes should be strict (record only corrections, promote something to a rule only after it recurs). The main dispute is how far to let the agent decide for itself what to remember. For the whole file system that sits behind memory, see [Context Infrastructure]({{ '/wiki/context-infrastructure/' | relative_url }}) and [Lao Ya Tang]({{ '/wiki/lao-ya-tang/' | relative_url }}); for compaction and switching windows within a session, see [Context Engineering]({{ '/wiki/context-engineering/' | relative_url }}).

| Item | Details |
|---|---|
| Core questions | What to write, where to put it, how to organize it, whether you can take it with you; one article argued that remembering wrongly hurts more than forgetting〔2026-07-17-daily#20〕 |
| What several members do | Markdown files + grep/semantic search, with exported sessions archived〔2026-08-21-daily#2〕〔2026-09-16-daily#1〕 |
| Where built-in memory stands | At least four members turned it off in June and July; one keeps it on and has to check it by hand regularly〔2026-06-15-daily#17〕〔2026-07-17-daily#20〕 |
| Main disagreement | Let the agent judge what to write (including private information), or have a human gatekeep〔2026-11-18-daily#6〕 |
| Reference research | [Anthropic]({{ '/wiki/anthropic/' | relative_url }})'s agent memory research, shared in the group in November: tell the model what memory is for, don't prescribe how to record it〔2026-11-08-daily#7〕 |

## Core questions

### Is the tools' built-in memory any good

Bottom line: in the digests, opinions of Claude Code's built-in memory are mostly negative and several members turned it off, while vendors keep pushing automatic memory harder.

- **Writes junk, drifts off course**: In June a member said Claude's built-in `.claude/projects/*/memory/*` wrote all kinds of junk and caused frequent errors〔2026-06-15-daily#17〕. Another had never managed Claude Code's memory and said it "now often makes weird decisions for me out of nowhere"〔2026-06-17-daily#10〕.
- **Several people turned it off**: One member said the first thing he does on a new computer is turn memory off, because "it only gets in the way"〔2026-06-15-daily#17〕. In mid-July, one member said things were "much better" after he turned off Claude Code's memory, complaining that it "drifts easily and then quietly hides it in your context". Another member turned off memory in Codex and ChatGPT, and one more turned off all of it. The one member who kept it on has to check it by hand regularly and always finds unexplained leftovers〔2026-07-17-daily#20〕.
- **Injection has a cap**: Claude Code auto memory injects only the first 200 lines or first 25 KB of `MEMORY.md` into each session〔2026-11-08-daily#7〕. One member compared that with his own L2 + L3 memory at 39.1 KB and concluded it was "way too big"〔2026-11-13-daily#10〕.
- **Vendors are doubling down**: In May Anthropic Managed Agents launched Dreaming, which periodically reviews past sessions in the background and updates a memory store〔2026-05-06-daily#2〕. In June [OpenAI]({{ '/wiki/openai/' | relative_url }}) released Dreaming V3 for ChatGPT, which consolidates user information automatically and replaces the old memory that relied on manual saves〔2026-06-06-daily#6〕. In October Tencent's Hunyuan team open-sourced a memory model, a framework and MemHub〔2026-10-16-daily#15〕.
- **Why vendors push it**: One member thinks auto memory matters enormously for user stickiness, which is why every company is emphasizing it〔2026-07-24-daily#7〕.

### Files, databases or vector search

Bottom line: in the digests, several members think Markdown plus grep is enough and fancy retrieval systems aren't worth the cost. Vector and RAG setups have their advocates, but the discussion never turned into a head-to-head test.

| Approach | What the group said |
|---|---|
| Export sessions daily + grep | "Instead of some fancy daily memory archive, just export your chat logs every day. grep alone is already really valuable"〔2026-08-21-daily#2〕 |
| Session export + semantic search | One member exported half a year of sessions and searches them before tackling a problem; "it usually digs up how I did it before"〔2026-09-16-daily#1〕 |
| Company RAG knowledge base | One member said the system is extremely complex, works about as well as plain markdown, and adds full-text search on top, so you pay for two systems〔2026-08-21-daily#2〕 |
| SAG2 (BM25 + LLM judgment) | Two members think it is still RAG at heart; the member recommending it said it targets messy material like meetings and group messages〔2026-11-10-daily#8〕 |
| Stash (Postgres + pgvector + [MCP]({{ '/wiki/mcp/' | relative_url }})) | A 9-stage consolidation pipeline; someone asked how it differs from Mem0, which went unanswered〔2026-08-29-daily#9〕 |
| SQLite FTS5 + a human-curated backbone | One member had [Gemini]({{ '/wiki/gemini/' | relative_url }}) rebuild his literature library, replacing overlapping directory files〔2026-11-14-daily#12〕 |

Another argument for files is portability. In July a member fed an Anthropic employee's article on context engineering to his own Lao Ya Tang and posted its assessment: don't swap file-based memory for automatic memory, because file memory is portable across [harnesses]({{ '/wiki/harness/' | relative_url }}), auditable and correctable. The only thing worth changing is to stop auto-loading everything and instead pull memory on demand based on an index and task signals〔2026-07-24-daily#7〕.

In December a member ran a reverse comparison: he deliberately left his local Codex unconnected to his memory store and asked it to get a project ready for release. Asked to write a CLI, it handed over a pyz package, and when updating the docs it didn't read the rules he had already written. His conclusion was that what makes his system work is the memory store, not the architecture〔2026-12-19-daily#4〕.

### What to record, and when to promote it

Bottom line: being strict on writes is what one article argues for, and a few members have their own practices along similar lines (store only corrections, promote to a rule only after repetition). Others think automatic updating itself isn't very useful.

- **Precision matters more than recall**: One article argued that memory benchmarks and vendor marketing all measure recall, while for users a wrong memory is more trouble than a missing one. It cited figures: 96% of ChatGPT users' memory entries were created by the system on its own initiative, and 52% contain inferences about the user's mental state; in one Mem0 case, more than 10,000 entries piled up in 32 days and only 224 were kept after manual cleanup〔2026-07-17-daily#20〕. In September a member restated the same point: one wrongly stored entry keeps resurfacing in many later sessions〔2026-09-16-daily#1〕.
- **Store only corrections**: One member's rule: "If it's something it can handle on its own, rather than something it could only do because I corrected it, there's no need to save it"〔2026-06-15-daily#17〕.
- **Promote to a rule only after repetition**: Lao Ya Tang's context-infra module appends a one-off lesson only as an observation, and promotes it to an axiom only after it shows up in three different situations〔2026-08-09-daily#5〕.
- **Record anti-patterns**: One member has the AI log as it works and automatically summarize what he was unhappy with. He said that after enough had built up, the code GPT 5.5 writes is "about as good as mine was in college". Another member has it summarize anti-patterns every time and then distills them once a week〔2026-06-07-daily#7〕.
- **Limited payoff from automatic updates**: In July a member said Lao Ya Tang's automatic memory updates weren't especially useful, and he later had the AI update memory only when needed; two other members found the daily observations the most useful part〔2026-07-26-daily#8〕.
- **Taste is hard to automate**: After surveying a range of memory systems, one member found they all share roughly the same idea (extract the essentials + tidy up periodically in the background). The hard part is deciding what is worth storing and which rule wins when rules conflict, and "you just have to keep an eye on it regularly"〔2026-10-18-daily#2〕.

### Where memory lives and how to layer it

Bottom line: the common approach is to store memory in layers, keeping project details separate from global principles. On whether a coding agent should have memory across projects, the answers lean toward "no".

- **Into design docs, not tool memory**: One member requires Claude Code to write memory into design docs and [skills]({{ '/wiki/skill/' | relative_url }}), and "it's not allowed to stay in memory"〔2026-06-17-daily#10〕. In July he showed his structure: routing.md + index_tool.md on top of 100-plus expert design docs, with new memories going straight into the relevant doc〔2026-07-19-daily#11〕. Another member revised his understanding as a result: it isn't one pot of duck soup for the whole system, each long-running agent has its own pot, "so it's a Duck Flock (群鸭)"〔2026-07-19-daily#11〕.
- **Three layers by shelf life**: Short-lived context is sent along with the task, medium-term context is synced with two-way rsync by a scheduled job, and long-term memory goes in git〔2026-05-18-daily#10〕.
- **Keep details and axioms apart**: In September a member doing technical research said what he wants to reuse is the details, which clashes with the idea of connecting across domains. His compromise: technical details go in project-level files and only axioms stay global, otherwise things bloat easily〔2026-09-16-daily#1〕.
- **Isolate projects from each other**: Would two camera projects on similar tech stacks bleed memory into each other? One member thinks a coding agent shouldn't have cross-project memory (a personal assistant is the exception) and you should point it at the other project by hand when needed. Another said that until context capabilities make a breakthrough, long-term memory is more of a harmful side effect. A third suggested one platform with two sub-projects, kept apart by design docs and skill routing〔2026-09-19-daily#9〕.
- **Pooling memory from several tools**: One member's harness runs Codex, [OpenCode]({{ '/wiki/opencode/' | relative_url }}) and Claude Code underneath, and all three scribble into their own memory. He uses reverse symlinks to pull all of it into a monorepo and cleans it up periodically〔2026-06-17-daily#10〕.

### Who owns memory, and can you take it with you

Bottom line: some members are firmly against vendor lock-in and care about whether memory is portable; others think being able to export is enough, or are happy to just use the vendor's memory.

- When ChatGPT Dreaming V3 came out, one member said his session management skill "can retire now". Two others pushed back: "the last thing you want these days is to get locked into a vendor". Someone else thought being able to export was enough〔2026-06-06-daily#6〕.
- In a discussion of whether harnesses have a moat, one member's anchor point was "the most important thing is that memory has to be portable"〔2026-07-30-daily#9〕.
- A long article forwarded to the group in November argued that general-purpose agents are stuck on "who owns your stuff, where it lives, and who can read and write it", and recommended storing your context as files, as an asset, starting now〔2026-11-09-daily#14〕.
- In December one member said so much of their stuff lives inside Claude Code that moving away is hard. Another member thought local memory and context should have been built outside every vendor's harness from the start, so models can be hot-swapped. A third said Lao Ya Tang already does this and "barely needs migrating", though some of its skills are slower than the native ones and load slowly too. Yet another said memory is just local files: copy them out and distill them〔2026-12-20-daily#6〕.
- The other route is to keep no memory at all: one member turned memory off, develops on three computers at once with each request going to a randomly chosen one, and requires the agent to git commit everything, so a different coding agent can be installed and work right away〔2026-12-20-daily#6〕.
- One unexpected bonus: after a member put all his memory of various kinds into a GitHub monorepo, ChatGPT Deep Research could connect to that repo directly, and the results were "surprisingly good"〔2026-05-12-daily#4〕.

### Screen-recording memory and privacy

Bottom line: products that use screenshots or screen recordings as memory have mostly met skepticism in the group.

- In April, when Codex's Chronicle started using screen recordings as memory, one member worried about "a pair of eyes watching everything you do all the time", and another added that it could be dug up as evidence if you get sued〔2026-04-21-daily#3〕.
- Chronicle was cloned as open source within 48 hours of launch. Members questioned how efficient and accurate it is to get context from screenshots. One thought it's better to use UIA (Windows UI Automation) directly when needed, and another said "if there's some SOP, I'll just have Claude Code take a look and write it down, done"〔2026-04-25-daily#3〕.
- One desktop-pet project that takes screenshots continuously stresses in its repo that all screen content is uploaded to the model, and recommends connecting it only to a [local model]({{ '/wiki/local-inference/' | relative_url }})〔2026-10-06-daily#9〕.

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| 200 lines / 25 KB | Per-session injection cap for Claude Code auto memory | Shared 2026-11 | 〔2026-11-08-daily#7〕 |
| 13% → 48% | Anthropic's test score as dreaming scaled from 2 to 128 sessions | Shared 2026-11 | 〔2026-11-08-daily#7〕 |
| 61% vs 53% | Wiki + search vs search alone; the former also saves about 20,000 tokens per question | Shared 2026-11 | 〔2026-11-08-daily#7〕 |
| 413 files vs 9 files | Pokémon test: Sonnet 3.7 earned 1 badge, [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) earned 4 | Shared 2026-11 | 〔2026-11-08-daily#7〕 |
| 57 → 41 entries | [Multiple agents]({{ '/wiki/multi-agent/' | relative_url }}) writing to the same table at once, overwriting facts | Shared 2026-11 | 〔2026-11-08-daily#7〕 |
| 96% / 52% | Share of ChatGPT memories created by the system / containing inferences about mental state | 2026-07 | 〔2026-07-17-daily#20〕 |
| 10,000+ → 224 entries | Mem0 case: accumulated over 32 days, kept after manual cleanup | 2026-07 | 〔2026-07-17-daily#20〕 |
| 77.7 KB ≈ 19,000 tokens | One member's full bundle of memory + AGENTS.md + guides | 2026-11 | 〔2026-11-13-daily#10〕 |
| 6x | Increase in Harvey's task completion rate with Managed Agents Dreaming | 2026-05 | 〔2026-05-06-daily#2〕 |

## Disputes and disagreements

### Built-in memory: on or off

- **The "off" side**: it only gets in the way, drifts, has odd triggers, and wrong memories get hidden in the context〔2026-06-15-daily#17〕〔2026-07-17-daily#20〕. In December one member who turned memory off had the agent git commit everything instead, so his several machines have fully equivalent environments and migrating is easy〔2026-12-20-daily#6〕.
- **The "on" side**: one member keeps it on, at the cost of checking and cleaning it by hand regularly〔2026-07-17-daily#20〕. In June another member also recommended "scrub it regularly", but by July that member had turned all of it off〔2026-06-15-daily#17〕〔2026-07-17-daily#20〕.

### Letting the agent decide what to write

The concrete question in November: when a single WeChat chat mixes work and personal information, how finely should it be split when saved to memory〔2026-11-18-daily#6〕.

- **Leave it to the agent and fix the rules when it errs**: One member's rules spell out what must be redacted, and his transcripts automatically replace personal matters with "personal matter, omitted". He argues for treating the agent as the DRI (directly responsible individual): "you can't hand-hold this thing forever". Another member thinks that when it gets something wrong, you have it fix its own skills and rules〔2026-11-18-daily#6〕.
- **Not comfortable handing it to the model**: The member who asked the question thinks it's fine for a personal agent, but a team or business agent managing its own permissions "still doesn't really work", and he would prefer a CI/CD-style pipeline. Another said the ceiling is set by model capability: "it's not like you can let go just because you want to"〔2026-11-18-daily#6〕.
- The same kind of split showed up back in May over shared enterprise memory: one member argued for letting shared memory be tested in practice and having the wrong parts drop out automatically; another countered that when the audience is human, the cost of trial and error can be high〔2026-05-01-daily#9〕.

### Mixing across domains or isolating by domain

- **The isolate-by-project side**: Development projects have precise boundaries. One member, who uses project-specific context organized as a DAG, thinks general-purpose systems encourage mixing domains and don't suit development〔2026-11-10-daily#8〕; a coding agent shouldn't have cross-project memory〔2026-09-19-daily#9〕.
- **The connect-across-domains side**: Lao Ya Tang's value lies in crossing domains and members borrowing from each other; changing a skill is enough to plant someone else's experience in your own setup〔2026-09-16-daily#1〕. See [Lao Ya Tang]({{ '/wiki/lao-ya-tang/' | relative_url }}).

### Where shared enterprise memory comes from

- One member proposed that shared understanding can only be generated by AI from everyone's sessions, but "pushing this at a company is hard; it basically amounts to volunteering to be distilled". Another said the company just needs to build a gateway that logs all AI usage, and the first member confirmed his company already does this〔2026-05-02-daily#5〕.
- The difficulties mentioned by a member building a shared KB: team members need to contribute on their own, agents mustn't randomly rewrite each other's core knowledge, and someone has to do quality control〔2026-05-01-daily#9〕.

## Practical tips

- **Turn off built-in memory or clean it regularly**: If you don't plan to manage it, turn it off; if you leave it on, scrub it regularly〔2026-06-15-daily#17〕〔2026-07-17-daily#20〕.
- **Export sessions daily and retrieve with grep or semantic search**: One member said "grep alone is already really valuable"; another did this and searches half a year of sessions, and "it usually digs up how I did it before"〔2026-08-21-daily#2〕〔2026-09-16-daily#1〕.
- **Write only corrections; promote to a rule only after repetition**: One member stores only things the agent got right after he corrected it〔2026-06-15-daily#17〕; another member's Lao Ya Tang stores one-off lessons as observations and promotes them to axioms only after three different situations〔2026-08-09-daily#5〕.
- **Keep a record of failures too**: One member has the AI, when it realizes it's heading the wrong way, first write a post-mortem and commit the failed code before switching approaches. [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) sometimes goes into the archive on its own to look up its earlier attempts, which sidesteps the problems with compaction, and it "keeps going for a dozen-plus hours"〔2026-10-13-daily#7〕.
- **Extract before compacting**: When one member needs to compact, he first runs a context extraction pass, then opens a new session and loads the result; he admits he basically never reads the extracted output himself〔2026-10-18-daily#2〕.
- **Tell the model what memory is for, don't hard-code rules**: In Anthropic's research, giving [Opus 5]({{ '/wiki/claude-opus/' | relative_url }}) and Opus 4.7 rules like "record only failures" wiped out most of the gain; only older models need the prompt "read your memory before answering"〔2026-11-08-daily#7〕. In November a member tidying up messy memory was advised to run through this research's approach, backing up first〔2026-11-10-daily#8〕.
- **Separate concurrent writes**: Multiple agents writing to the same memory overwrite each other; switch to one page per object, written by a single agent〔2026-11-08-daily#7〕.
- **Mind the shape of memory, not just its size**: When one member showed off his memory size, his caption explained that Claude Code's MEMORY.md is an index pointing to other files, while his L2 and L3 are the content itself and get loaded in full, so the difference in shape matters more than size〔2026-11-13-daily#10〕.
- **Inject frequently used facts instead of looking them up every time**: One member said "push the firmware to the NAS", and the agent ran a dozen or so bash steps just to find where the NAS was〔2026-11-14-daily#12〕.
- **Don't rely on memory and hooks alone**: One real log reads "This is the fourth time. Memory already has three records of it, and after the third a blocking hook was even installed"; the hook only intercepted Bash and couldn't catch the built-in browser〔2026-11-10-daily#8〕.

## Timeline

| Month | Main changes |
|---|---|
| 2026-04 | Codex Chronicle's screen-recording memory raises privacy concerns and is cloned as open source within 48 hours〔2026-04-21-daily#3〕〔2026-04-25-daily#3〕 |
| 2026-05 | Anthropic Managed Agents launches Dreaming〔2026-05-06-daily#2〕 |
| 2026-06 | ChatGPT Dreaming V3 released; a wave of complaints in the group about Claude Code's built-in memory writing junk〔2026-06-06-daily#6〕〔2026-06-17-daily#10〕 |
| 2026-07 | Preview of an article arguing for precision first; several members say they have already turned off built-in memory〔2026-07-17-daily#20〕 |
| 2026-08 | Discussion of "files + grep beat fancy memory systems"〔2026-08-21-daily#2〕 |
| 2026-10 | Tencent Hunyuan open-sources Hy Memory 2.0 and MemHub〔2026-10-16-daily#15〕 |
| 2026-11 | Anthropic's agent memory research shared in the group and used as a reference for tidying up memory〔2026-11-08-daily#7〕〔2026-11-10-daily#8〕 |
| 2026-12 | Discussion of moving off Claude Code: keep memory outside the harness, or just turn memory off〔2026-12-20-daily#6〕 |
