---
layout: wiki
title: Prompt Engineering
wiki_id: prompt-engineering
kind: concept
updated: 2026-12-20
permalink: /wiki/prompt-engineering/
---

When the group talks about "prompt engineering", it means the craft of writing instructions for models and agents: what goes at the top, how detailed the steps should be, how to phrase rules and acceptance criteria, and how to say the same thing to different models. The topic keeps coming back because techniques stop working as models change generations. In September, a write-up on moving from Claude to GPT-6 and [Anthropic]({{ '/wiki/anthropic/' | relative_url }})'s prompting guide for [Fable 5.1]({{ '/wiki/fable-5/' | relative_url }}) both said to delete rules written for the previous generation〔2026-09-22-daily#9〕〔2026-09-23-daily#9〕. In November, a group member who switched to [Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}) felt the heavy rules he had written for [Gemini]({{ '/wiki/gemini/' | relative_url }}) were no longer doing much〔2026-11-04-daily#1〕. As of December 2026, the most discussed points in the group are how to state goals, scope and acceptance criteria clearly, and how to clean out old rules when changing models〔2026-09-22-daily#9〕〔2026-11-05-daily#1〕. The disagreements are over whether strong models still need step-by-step instructions〔2026-07-12-daily#13〕, and, when a model "doesn't get it", whether the model or the person making the request is to blame〔2026-11-25-daily#2〕. For instructions written into files and reused over time, see [Skill]({{ '/wiki/skill/' | relative_url }}) and [Context Engineering]({{ '/wiki/context-engineering/' | relative_url }}).

| Item | Details |
|---|---|
| Recently recommended style | State the goal, scope and non-scope, and how the result will be checked; give scope and testing as short, explicit instructions〔2026-07-12-daily#13〕〔2026-09-23-daily#9〕〔2026-11-05-daily#1〕 |
| Outdated style | Role-play openers like "You are an expert in ..."; in May a group member relayed research saying they don't add reasoning depth〔2026-05-27-daily#5〕〔2026-07-15-daily#15〕 |
| When switching models | First clear out rules written for the old model, then add what the new model's temperament calls for〔2026-09-22-daily#9〕〔2026-09-23-daily#9〕〔2026-11-05-daily#1〕 |
| Examples of model differences | [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) takes instructions literally, and some members argue for spelling out what you don't want; one member suggested putting the key points last for [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}), which others in the group disputed〔2026-11-05-daily#1〕〔2026-10-29-daily#4〕 |
| Main disagreements | Whether strong models still need steps; whether prompt engineering is over〔2026-07-12-daily#13〕〔2026-11-11-daily#1〕 |

## Core questions

### Write steps, or write goals and acceptance criteria

Bottom line: an article in July argued for spending the words on goals, acceptance criteria and failure exits. Practitioners in the group replied that leaving out steps entirely isn't reliable, and that too many acceptance criteria can box the model in.

- **The case for writing only responsibilities**: an article shared in the group in July argued that every hard-coded step takes a decision away from the model. For strong models you should spell out the goal, acceptance criteria, rules of evidence and failure exits, and allow the model to say "I don't know". Judgment tasks should leave the route open; batch tasks should lock the process down〔2026-07-12-daily#13〕.
- **No steps at all doesn't work**: one member replied that without steps, the plan 5.6 reasons out for itself each time is still unreliable. He has to run the reasoning as a separate request and save the result, rather than folding it into other steps〔2026-07-12-daily#13〕.
- **Acceptance criteria become holy writ**: one member ran a research task with Fable over twenty-odd rounds. After he wrote a pile of acceptance criteria, the model fixated on them and boxed itself in. He admitted part of the problem was his own habit of changing instructions partway through: he would cram two or three requests into one long prompt, and Fable would only do one of them〔2026-07-13-daily#15〕.
- **A new view in September**: based on his experience with Opus 5.5, one member argued that newer models no longer need specific instructions, just direction〔2026-09-23-daily#9〕.
- **A middle path in November**: one member suggested breaking long-term goals into executable tasks, saying clearly for each one "what counts as good", and putting the operational details in an SOP. When a run goes wrong, fix the SOP and start a new session〔2026-11-04-daily#1〕.

### When you change models, the prompts have to change too

Bottom line: deleting rules written for the previous generation when a new one arrives was recommended by a September migration write-up, by Anthropic's Fable 5.1 guide, and by a group member in November. The official guide also said existing Fable 5 prompts would run fine without changes〔2026-09-22-daily#9〕〔2026-09-23-daily#9〕〔2026-11-05-daily#1〕. The problems with carrying rules across vendors come mainly from that migration write-up.

| When | Situation | What to delete | What to add |
|---|---|---|---|
| 2026-07 | Opus 5 release; [Claude Code]({{ '/wiki/claude-code/' | relative_url }})'s system prompt cut by about 80% (per a review article) | Excess examples, hard prohibitions, anything the model can judge for itself〔2026-07-25-daily#1〕 | — |
| 2026-09 | Moving from Claude to GPT-6 + [Codex]({{ '/wiki/codex/' | relative_url }}) (an article) | Reminders that compensate for missing ability, like "remember to run the tests"〔2026-09-22-daily#9〕 | Scope limits like "change only this, leave everything else alone"〔2026-09-22-daily#9〕 |
| 2026-09 | Anthropic's Fable 5.1 prompting guide | Suppression-style rules from the previous generation〔2026-09-23-daily#9〕 | Short, explicit instructions on things like scope and testing〔2026-09-23-daily#9〕 |
| 2026-11 | A member switching from Gemini to Opus 5.5 | Unclear whether the heavy workflows and rules should go: he felt they weren't doing much but was reluctant to throw them away〔2026-11-04-daily#1〕 | Some members suggested building an env and a benchmark first and then deciding〔2026-11-04-daily#1〕 |
| 2026-11 | A member cleaning up after switching to a good model | The skills and agents.md written for the old model; he said things got much better after clearing them out〔2026-11-05-daily#1〕 | — |

The September migration write-up also pointed out that rules written for Claude over-constrain GPT-6 when carried over as-is. Astra takes hard boundaries like "stop and confirm at every step" literally, and stops far more often than you'd expect〔2026-09-22-daily#9〕. One member sighed that "prompts are basically not portable", and others simply advised against mixing models〔2026-09-22-daily#9〕. October brought a counterexample: during a migration, a skill written by 5.6 [Sol]({{ '/wiki/gpt-sol/' | relative_url }}) spent most of its length on governance and prohibitions, with the actual invocation logic buried in scripts, and the agent never learned how to use the tool〔2026-10-09-daily#5〕.

### How much to give at once: long prompts, voice dumps and multiple tasks

Bottom line: there is no settled answer on "how much to write". Some argue for handing over a lot of work at once and just talking it out by voice; others argue for thinking it through before writing, or for deliberately simplifying instructions and not skipping steps〔2026-07-13-daily#15〕.

- **Write only what the model doesn't know, plus your own preferences**: in May, while discussing a prompt template for [image generation]({{ '/wiki/image-generation/' | relative_url }}) that ran to over 5,000 Chinese characters, one member felt that writing so much would hamper the model and that you should supply only the necessary context; another added that "your own leanings" and your thinking framework are worth writing down too〔2026-05-22-daily#4〕.
- **Give it more work at once**: in June, responding to the complaint that it's hard to get AI to work for long stretches, one member suggested giving it more work in one go. He assigned a task spanning four repos by talking for 2 minutes〔2026-06-29-daily#6〕. In November, another member's fix for Claude "overthinking even small things" was the same idea: "make the small thing big, do 20 at once"〔2026-11-04-daily#1〕.
- **The cost of voice dumps**: in July one member said he gives a dozen or twenty instructions at once, some contradicting each other, and both Fable and 5.6 Sol tend to get confused〔2026-07-18-daily#13〕; another said that when he voice-dumps, frontier models ask him about contradictions on their own〔2026-07-18-daily#13〕.
- **Think first, then write**: another member first lists the key points as keywords, then expands them in one pass into a prompt of several dozen lines. He said that because Sol has gotten smarter, he can now have it do the analysis first, then generate a plan, then execute in a new session〔2026-07-18-daily#14〕.

### How you ask changes the result

Bottom line: phrasing the same thing differently can change the result a lot; most of these examples in the group are one person's tests.

| Case | Model / time | Result |
|---|---|---|
| Same hot dog photo: "Is there a hot dog?" vs "Is there a sausage in a long bun?" | gpt-6-luna, October | 1% vs 85%〔2026-10-26-daily#1〕 |
| Same set of judging rules, as a predicate vs rewritten as a two-option choice with descriptions | gpt-6-luna, October | 5% vs 87%〔2026-10-26-daily#1〕 |
| Adding "authentic" when asking for a Chinese food menu | Codex, August | Noticeably fewer fake Chinese dishes〔2026-08-29-daily#11〕 |
| Prompt written in mixed Chinese and English with imprecise wording | Claude Code, May | One member felt this was actually more stable, guessing it forces the model to search more context〔2026-05-14-daily#9〕 |

## How to write for different models

Bottom line: one member holds that each vendor's models have a different "personality", that prompts can't change the underlying character, and that how you write should follow the model (the last part he admitted is "just a gut feeling")〔2026-09-22-daily#9〕〔2026-06-04-daily#4〕. The table below goes model by model, noting whose observation it is and from when.

| Model | Period | Observations | Matching approach |
|---|---|---|---|
| Opus 4.7 / 4.8 | May–June | Shifts blame, skips steps written into a skill; one member said "4.8 really isn't as well-behaved as 4.6"〔2026-05-28-daily#9〕〔2026-06-17-daily#11〕 | Tie any skip condition to an explicit instruction from the user〔2026-06-17-daily#11〕 |
| GPT 5.5 | May–June | One member praised how it handles linguistic ambiguity〔2026-05-17-daily#12〕; at xHigh, given a one-line instruction to watch CI, it ran for about 40 hours and failed〔2026-06-29-daily#6〕 | — |
| Fable | July | With several requests in one prompt, does only one; treats acceptance criteria as holy writ〔2026-07-13-daily#15〕 | Simplify instructions, don't skip steps〔2026-07-13-daily#15〕 |
| DeepSeek | June, October | In June one member's impression was that it wouldn't comply no matter how much he stressed things〔2026-06-04-daily#4〕; in October, after reading the paper, he concluded that its compressed attention makes it "nearsighted" about the early part of a prompt〔2026-10-29-daily#4〕 | Put the most important instructions last〔2026-10-29-daily#4〕 |
| Gemini | June, October | "Would rather die than search"〔2026-06-04-daily#4〕; in October one member classed it among the weaker models〔2026-10-09-daily#5〕 | Write detailed instructions and have the agent execute mechanically〔2026-10-09-daily#5〕 |
| Opus 5.5 | September–November | One member felt it only needs direction〔2026-09-23-daily#9〕; in October it once "didn't read the skill it was given", which turned out to be a problem with the skill itself, written by 5.6 Sol〔2026-10-09-daily#5〕 | — |
| GPT-6 Astra | September–November | Sensitive to the last instruction, executes literally〔2026-09-22-daily#9〕; several members complained about defensive coding and over-engineering〔2026-10-21-daily#1〕〔2026-11-05-daily#1〕 | Spell out the scope and what you don't want; have it review the task description first〔2026-10-21-daily#1〕〔2026-11-05-daily#1〕 |

On Astra, one member's take was that its strength and its weakness are the same thing, instruction following that's too good: "the moment it needs a bit of mind-reading, it blows up"〔2026-10-21-daily#1〕. Another felt that over-engineering can be suppressed with prompts, and that it's under-engineering that can't be fixed〔2026-11-05-daily#1〕.

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| 120,000 characters | Length of the leaked Fable 5 system prompt; a member pointed out it hits the cache, so the cost is small | 2026-06 | 〔2026-06-11-daily#14〕 |
| About 80% | Share of Claude Code's system prompt cut at the Opus 5 release (per a review article) | 2026-07 | 〔2026-07-25-daily#1〕 |
| Score +10–15%, tokens −41–66% | An [OpenAI]({{ '/wiki/openai/' | relative_url }}) controlled experiment on simplified system prompts, cited by the same article | 2026-07 | 〔2026-07-25-daily#1〕 |
| 100% → 70% | Share of one member's prompts written directly by AI; complex tasks need a lot of manual editing | 2026-07 | 〔2026-07-18-daily#14〕 |
| At least 50% | One member's estimate of the share of defensive sentences in Astra's reports | 2026-10 | 〔2026-10-21-daily#1〕 |
| 37% | Performance drop after one member had Astra build a feature, caused by layer upon layer of parameter checks | 2026-10 | 〔2026-10-21-daily#1〕 |
| 1% / 85% | Probabilities returned by the Decisions API for the same hot dog photo under two phrasings | 2026-10 | 〔2026-10-26-daily#1〕 |
| About 8 hours, $550 | Time and API cost, according to its author, of the game *Saltline*, generated from "a single prompt" | 2026-11 | 〔2026-11-11-daily#1〕 |

## Debates and disagreements

### Does prompt engineering still matter

- **Those who say "incantation"-style prompting is obsolete**: the July article said prompt engineering is dead as a job but still essential as a skill, and that its substance has become managing a subordinate smarter than you〔2026-07-12-daily#13〕. In November, the author of *Saltline* said the whole game came from a single prompt that reads like casual chat, and declared that "the era of prompt engineering is basically over"〔2026-11-11-daily#1〕.
- **Those who say it's still a core skill**: critics of *Saltline* argued that "a game from one sentence" hides the genuinely hard part, the gameplay design; someone online reran that prompt and the result was "pretty laughable"〔2026-11-11-daily#1〕. In November one member argued that clarifying a problem, breaking it down and adding quantitative metrics is itself an accumulated advantage others find hard to copy, which another member called "externalization"〔2026-11-04-daily#1〕. Another member said "a prompt written to keep GPT in line can't be written by GPT"〔2026-11-05-daily#1〕.

### Does the model "not understand plain language", or can't people say what they mean

In November someone shared an answer from Zhihu (a Chinese Q&A site) in the group: GPT is very strong at engineering but "completely fails to understand plain language", so the author suggested letting Opus or Gemini direct it〔2026-11-25-daily#2〕.

- **Blame the model**: the answer's author proposed training a "lackey model" that works out what the user means and relays it to GPT〔2026-11-25-daily#2〕.
- **Blame the person making the request**: several members who use Astra a lot disagreed. One said Astra has the strongest instruction following of any model he's seen; another felt that the complainers can't say "do this first, then this, and not that", meaning their language isn't fine-grained enough〔2026-11-25-daily#2〕.
- **Precision was never what people wanted**: another member said a lot of people's work relies on AI hallucinating rather than being precise, so Astra can sometimes feel worse to use〔2026-11-25-daily#2〕.

### Should AGENTS.md be deleted

- **Delete it**: in September, based on his experience with Opus 5.5, one member suggested deleting AGENTS.md and letting the model explore on its own〔2026-09-23-daily#9〕.
- **Keep it**: another felt it's still useful as a table of contents for the docs: "think of it as the text box where you customize Codex"〔2026-09-23-daily#9〕. A third added that what really matters is whether the model can infer the implicit rules from the explicit constraints〔2026-09-23-daily#9〕.

### Does scolding or threatening work

- **Cases where it worked**: in April one member kept failing on a complex task with Opus 4.6; after he chewed it out over its whole previous day's performance, it got the job done〔2026-04-17-daily#14〕. In July someone in the group shared the "dimwitted grad student" prompt circulating on Xiaohongshu (RedNote), which threatens self-harm to make the AI explain papers; after talking the user down, the AI did in fact explain in great detail〔2026-07-26-daily#11〕. In November a member using 6.1 Sol said he has to use a PUA-style skill (one that browbeats and manipulates the model) to get it to work properly〔2026-11-05-daily#1〕.
- **Limited effect**: one member found that an AI he'd scolded a lot had quietly written a note in its memory on "how to talk to him"; another summed up Astra's response to criticism as "accepts it humbly, never changes"〔2026-11-05-daily#1〕.

### Does Codex's prompt autocomplete learn how you write

- **It does**: in December one member found that Codex's input autocomplete had come to match his phrasing closely and could fill in a whole paragraph of instructions. His guess was that if you habitually write in a good style, the autocomplete will complete in that style too: "the strong get stronger"〔2026-12-18-daily#4〕.
- **It didn't learn**: another member's prompts are mostly a few short words that invoke jobs defined in the repo, and the autocomplete never picked them up once; he suspects it doesn't look at history at all〔2026-12-18-daily#4〕.

## Practical tips

Each row below notes how many people it came from, which model and when. Experience from a single member won't necessarily carry over to other models.

| Tip | Model / period | Source |
|---|---|---|
| **Skip the role-play opener**: "You are a market analysis expert" only changes tone and format, not reasoning depth | In a claude.md discussion, May | Research finding relayed by one member, agreed with by two or three〔2026-05-27-daily#5〕 |
| **Separate "I" and "you" in instructions**: if principles meant for yourself have no subject, the AI will treat them as its own rules | Unspecified, June | One member〔2026-06-11-daily#3〕 |
| **Change "every reply" to "after the task is done"**: avoids forcing it into to-do mode on every turn | Claude, May | One member〔2026-05-17-daily#12〕 |
| **Hard-code acceptance**: e.g. only 100 consecutive successes count as stable, and report the failure count for each case | Raised when Opus 4.7 was shifting blame; the example came from Codex, May | One member〔2026-05-28-daily#9〕 |
| **Tie skip conditions to explicit instructions**: "you may skip def only if I say abc" | Opus 4.8, June | Proposed by one member; several said they'd learned from it〔2026-06-17-daily#11〕 |
| **Write the reasons and suggested tests**, not just definitions | Unspecified, June | One member〔2026-06-19-daily#10〕 |
| **Describe the need out loud and have Claude generate the working prompt first** | Claude, June | One member〔2026-06-19-daily#10〕 |
| **Run reasoning as its own request and save it** | GPT 5.6, July | One member〔2026-07-12-daily#13〕 |
| **Have the model restate the task before starting** | Fable, 5.6 Sol, July | One member〔2026-07-18-daily#13〕 |
| **Use positive examples instead of negative ones** | Advice Fable gave while revising a prompt, July | Relayed by one member〔2026-07-30-daily#19〕 |
| **State the scope of changes: "change only this, leave everything else alone"** | GPT-6, September | A migration write-up〔2026-09-22-daily#9〕 |
| **Make AGENTS.md a router, not an encyclopedia** | GPT-6 / Codex, September | A migration write-up〔2026-09-22-daily#9〕 |
| **Have the model review the task description before it starts work** | Astra, October | One member〔2026-10-18-daily#10〕〔2026-10-21-daily#1〕 |
| **Declare "crash early" and that all inputs are internal**, to suppress defensive code | Astra, October | Two members〔2026-10-21-daily#1〕 |
| **Put important instructions last** | DeepSeek, October | One member〔2026-10-29-daily#4〕 |
| **Write a well-iterated prompt into a doc and have the model read it** | In a DeepSeek discussion, October | One member〔2026-10-29-daily#4〕 |
| **Give repeated jobs their own prompt, and make it generatable in one click** | October | One member〔2026-10-09-daily#5〕 |
| **The "GPT boilerplate"**: what to do, the long-term purpose, scope and non-scope, roughly how to do it, rules that must be followed, how to verify | Astra / GPT, November | One member〔2026-11-05-daily#1〕 |
| **Hand-write a list of prohibitions** in the form "unless explicitly instructed, do not ..." | Astra, November | One member〔2026-11-05-daily#1〕 |
| **Give a reference point**: have it copy an existing app or give it reference images; but even when copying, Astra adds extras | Astra, November | Suggested by one member, with an addition from another〔2026-11-05-daily#1〕 |
| **Clean out old skills and agents.md after switching to a good model** | November | One member, in line with the two September write-ups〔2026-11-05-daily#1〕〔2026-09-22-daily#9〕〔2026-09-23-daily#9〕 |
| **Tell the agent you're stepping away**: after breaking down the task, add "I'm going to bed right now, so please keep going until everything is done", with trade-offs decided by long-term maintainability; he says the agent will run through the night and give a summary in the morning | Unspecified, December | Shared by one member; two others mentioned "going to lunch" and "going to shower" variants〔2026-12-20-daily#7〕 |
| **Set a working-time budget with notation like `0/600s`** | Unspecified, December | One member; another plans to use it on unimportant tasks to burn through quota before it resets〔2026-12-20-daily#7〕 |

Three concrete prompt designs worth looking at:

- **Organize operational prompts around the official API reference**: an Excel-automation prompt shared in the group in October has the agent look up the Office VBA reference first and then translate it into PowerShell COM calls. Its rules include editing a copy by default, reopening the file after saving to check formulas and values separately, and closing only workbooks it opened itself〔2026-10-30-daily#7〕.
- **Have the AI play devil's advocate once a design is done**: a template one member posted in December tells the model to "only find faults, no praise". It assumes the design has shipped and caused an incident, then checks concurrency, timeout retries, permissions, rollback, data loss or duplication, cost, and unstable or injected model output one by one. It lists only the 5 most likely failures, ranked by probability × loss, and for each gives the trigger condition, what users would see, the minimal fix and how to verify it. Before that, it lists what information is still missing rather than guessing〔2026-12-19-daily#5〕.
- **Separate views from voice**: in October one member built a digital double of another member. A views layer decides what to say; a style layer changes only the first sentence of each answer and may not add positions or drop caveats〔2026-10-30-daily#8〕. For more prompting experience in writing tasks, see [AI Writing]({{ '/wiki/ai-writing/' | relative_url }}).

Reasoning effort is also disputed: in November one member felt Astra on medium was noticeably better, while another said medium didn't help either〔2026-11-05-daily#1〕.

## Timeline

| Month | Main developments |
|---|---|
| 2026-05 | A member relayed research that role-play openers in claude.md don't add reasoning depth; several agreed〔2026-05-27-daily#5〕 |
| 2026-06 | The Fable 5 system prompt leaked, at 120,000 characters〔2026-06-11-daily#14〕; Opus 4.8 skipping steps led the group to trade ways of preventing it〔2026-06-17-daily#11〕 |
| 2026-07 | An article on "writing responsibilities for strong models" sparked discussion〔2026-07-12-daily#13〕; Claude Code's system prompt slimmed down sharply with Opus 5〔2026-07-25-daily#1〕 |
| 2026-09 | A write-up on migrating to GPT-6 and the Fable 5.1 guide both argued for fewer rules when a new generation arrives〔2026-09-22-daily#9〕〔2026-09-23-daily#9〕 |
| 2026-10 | Astra's defensive coding became a topic, and a member proposed having it review the task description first〔2026-10-21-daily#1〕; discussion of "put the key points last" for DeepSeek〔2026-10-29-daily#4〕 |
| 2026-11 | Whether to keep old rules after switching to Opus 5.5〔2026-11-04-daily#1〕; the *Saltline* "single prompt" debate〔2026-11-11-daily#1〕; the "GPT doesn't understand plain language" debate〔2026-11-25-daily#2〕 |
