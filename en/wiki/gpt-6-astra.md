---
layout: wiki
title: GPT-6 Astra
wiki_id: gpt-6-astra
kind: model
updated: 2026-12-27
permalink: /wiki/gpt-6-astra/
---

GPT-6 Astra is [OpenAI]({{ '/wiki/openai/' | relative_url }})'s flagship model. It first showed up in early August through its math results, was officially released on September 3, 2026, and opened to [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) Pro and [Codex]({{ '/wiki/codex/' | relative_url }}) users the next day. GPT-6.2 Astra arrived in Codex on November 17, and GPT-6.3 Astra was released on December 11〔2026-08-01-daily#3〕〔2026-09-04-daily#1〕〔2026-11-17-daily#1〕〔2026-12-11-daily#1〕. The group started testing it the day it opened, and the most common uses have been long-running coding tasks in Codex, 3D modeling in Blender, and 3D printing〔2026-09-04-daily#2〕〔2026-09-05-daily#1〕〔2026-09-05-daily#2〕〔2026-09-25-daily#10〕. As of December 2026, the rough consensus in the group is that it does very well on tasks with detailed specs and clear goals, and one member's view is that nothing but Astra will do for hard problems. Over-engineering, defensive wording and quota burn have been the constant complaints. After 6.2 came out, some members said it uses less quota, holds up better, and is better at games and 3D, while others felt it got no smarter, or even got dumber〔2026-10-20-daily#6〕〔2026-11-05-daily#1〕〔2026-11-24-daily#3〕〔2026-11-18-daily#3〕〔2026-11-18-daily#4〕〔2026-11-21-daily#5〕. On 6.3's first day, several members said it is better at understanding complex requirements and can catch bugs left by 6.2, and that each run costs about a third as much subscription quota as 6.2; its hard-to-follow way of talking still drew complaints〔2026-12-11-daily#1〕〔2026-12-11-daily#2〕. Over the following week or so, members used 6.3 to build a mech RTS, printable tractor models, music arrangements and transcriptions, and also began reporting that it drifts off course and takes matters into its own hands on open-ended tasks; claims of dumbing down and a shrinking quota came back too〔2026-12-12-daily#3〕〔2026-12-12-daily#5〕〔2026-12-12-daily#8〕〔2026-12-14-daily#4〕〔2026-12-15-daily#4〕〔2026-12-20-daily#1〕〔2026-12-20-daily#3〕. In late December, two members said they were dropping Claude; both favored 6.3 paired with Neon, and one had already made it their main setup; others complained that it is easily pulled off course by whatever was discussed recently, and members disagree on whether it has changed since launch〔2026-12-24-daily#1〕〔2026-12-27-daily#1〕〔2026-12-27-daily#2〕.

| Item | Details |
|---|---|
| Developer | OpenAI |
| How to get it | ChatGPT Pro (called "6 Pro" in the web app) or Codex; the $100 tier also has access〔2026-09-04-daily#1〕 |
| What the group uses it for | Long-running coding tasks〔2026-09-05-daily#2〕〔2026-10-20-daily#6〕, writing plans for cheaper models to execute〔2026-09-16-daily#3〕, Blender modeling〔2026-09-05-daily#1〕, 3D printing〔2026-09-25-daily#10〕 |
| Main complaints | Over-engineering, defensive wording〔2026-09-15-daily#1〕〔2026-10-21-daily#1〕〔2026-11-05-daily#1〕; burns through quota fast〔2026-09-13-daily#1〕〔2026-10-03-daily#7〕 |
| Current status | The latest is GPT-6.3 Astra (December 11), with the same API prices as 6.2 (6.2 reportedly cut prices by 20%) and 3x 6.2's usage on subscriptions〔2026-11-18-daily#3〕〔2026-12-11-daily#1〕; first-week praise centered on 3D, music arrangement and video editing, and tasks with quantified goals; drifting on open-ended tasks, whether the quota shrank and whether it got dumber are all in dispute〔2026-12-11-daily#2〕〔2026-12-12-daily#3〕〔2026-12-15-daily#4〕〔2026-12-20-daily#1〕〔2026-12-27-daily#2〕. Opinions on 6.2 were mixed, and one member planned to switch back to 6〔2026-11-25-daily#1〕 |

## Versions

| Version | Date | Positioning / changes | What the group thought |
|---|---|---|---|
| Internal version (math) | 2026-08-01 | New results on ten open problems; inference cost about $2000 at [Sol]({{ '/wiki/gpt-sol/' | relative_url }}) API prices〔2026-08-01-daily#3〕 | Reactions in the group were polarized〔2026-08-01-daily#3〕; outside coverage (Scientific American) pointed out improper citations〔2026-08-13-daily#8〕 |
| Gray-release test version | 2026-08-30 | Codename mozaik-alpha-fdm; leaked 3D and front-end demos〔2026-08-30-daily#1〕 | One member predicted [Fable 5.1]({{ '/wiki/fable-5/' | relative_url }}) wouldn't be able to compete〔2026-08-30-daily#1〕 |
| GPT-6 Astra | 2026-09-03 | Large lead on [benchmarks]({{ '/wiki/benchmark/' | relative_url }}) (the ARC-AGI-3 score depends on the [harness]({{ '/wiki/harness/' | relative_url }})); rated Critical for cybersecurity capability〔2026-09-01-daily#4〕〔2026-09-03-daily#1〕 | Mixed praise and complaints in the first two weeks: standout cases in 3D and long tasks, complaints about quota burn, over-engineering and slowness〔2026-09-05-daily#2〕〔2026-09-05-daily#4〕〔2026-09-05-daily#5〕〔2026-09-13-daily#1〕〔2026-09-15-daily#1〕 |
| GPT-6.2 Astra | 2026-11-17 | Artificial Analysis (AA) index score of 62, $4 per task, and about a quarter of Fable 5.2's run time〔2026-11-17-daily#1〕 | Lots of negative outside reviews; in the group, some said it uses less quota and is better at games and 3D, others said the intelligence gain isn't noticeable〔2026-11-18-daily#3〕〔2026-11-18-daily#4〕 |
| GPT-6.3 Astra | 2026-12-11 | Native audio and video processing; a single task can run continuously for up to 24 hours in Codex and the Responses API; 67.3% on Terminal-Bench 4.1 at $4.40 per task〔2026-12-11-daily#1〕 | First-day praise focused on understanding complex requirements, 3D scenes, and finding 6.2's bugs; still criticized for not talking like a person〔2026-12-11-daily#2〕. From the next day on, one member said the jump was as big as going from 5.5 to 5.6 Sol, while another felt it was about the same as 6.2〔2026-12-12-daily#2〕 |

## Current reviews

This section is based only on discussion from late September through December 27, 2026. Positive reviews center on long tasks with clear specs; negative reviews center on defensive writing and over-engineering. After 6.2 came out there was another round of version comparisons and talk of it being "[dumbed down]({{ '/wiki/model-regression/' | relative_url }})". 6.3 launched on December 11; feedback from its first day and the two-plus weeks after is at the end of this section.

**Firsthand positive cases**

- **Long tasks with a clear spec**: After one member provided a spec, Astra spent seven or eight hours adding C++ variant support to a scripting language, working all the way from runtime reflection through the parser, compiler and VM, with thorough test coverage〔2026-10-20-daily#6〕.
- **Porting a large project**: One member's open-source project was ported to WASM "entirely by Astra"; the human only decided the function names for the cross-boundary API and the output paths〔2026-10-02-daily#11〕.
- **Reproducing an upstream bug**: It helped a member reduce a build crash in an upstream framework to a dependency-free minimal repro and traced the internal cause, which later led to an official fix〔2026-10-20-daily#7〕.
- **Lower review cost**: One member said Astra needs only a few review comments, is faster than a human overall, and holding it to strict standards isn't mentally draining〔2026-10-15-daily#6〕〔2026-10-26-daily#6〕.
- **Performance tuning through sheer diligence**: In early December one member said its performance tuning is a bit short-sighted, but he could keep having it try different approaches, and in the end it made a regex engine 30% faster while also adding features〔2026-12-04-daily#3〕.

**Firsthand negative cases**

- **Defensive writing**: Its reports are full of sentences that hedge, and it is slow to commit to a conclusion; one member estimated that "at least 50%" of the sentences are like this〔2026-10-21-daily#1〕.
- **Defensive code**: After it built one feature, performance dropped 37%, because a function checked everything from its parameters to its return value〔2026-10-21-daily#1〕.
- **Unusable**: In late October one member said they could no longer develop with Astra, calling it "a brute-force and dumb model"〔2026-10-24-daily#5〕; another member's experience was that after two days of Astra working flat out, a look with [Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}) turned up a pile of bugs〔2026-10-24-daily#5〕.
- **Over-abstraction**: In early December a member asked it to refactor, and it wrote several layers of wrappers; it took three rounds of rework to get it right〔2026-12-04-daily#3〕.
- **Computing sha256 for no reason**: In December one member said that when it generates JSON it likes to fill in sha256 hashes by hand as checksums; in the worst case, 60% of a file was hashes, wasting a lot of tokens〔2026-12-08-daily#3〕. The group disagreed on how common this is; see below.

**GPT-6.2 Astra (from November 17)**

| Aspect | What the group said |
|---|---|
| Intelligence | Two members said they couldn't feel any improvement〔2026-11-18-daily#3〕〔2026-11-18-daily#4〕; one said it helped him solve an open graph theory problem, but didn't post the proof details〔2026-11-18-daily#3〕 |
| 3D | Progress on tanks, game controllers and mechanical structures〔2026-11-18-daily#4〕〔2026-11-19-daily#6〕; the member who praised the mechanical structures posted a botched part the next day〔2026-11-20-daily#8〕 |
| Making games | One member said it is much better at making games and holds up better〔2026-11-18-daily#3〕 |
| Overthinking | One member judged, using a self-built test set, that this has improved a lot〔2026-11-18-daily#3〕 |
| "Dumbed down" | On 11-21 three members separately reported it getting dumber: it no longer opens remote sessions on its own, requests get routed to 5.6 Luna, and quality decays over long sessions〔2026-11-21-daily#5〕 |
| C++ | One member thinks it is no better than 6 and plans to switch back〔2026-11-25-daily#1〕 |
| Quota | In the first week members found the quota lasted a long time〔2026-11-17-daily#1〕〔2026-11-18-daily#3〕; Tibo later explained this was a billing error. After the fix it still lasts longer than 6 Astra〔2026-11-25-daily#1〕 |
| Refusals and dawdling | In December one member wanted to flash Google Nest firmware; 6.2 refused, so he switched back to an older Astra. Two others found 6.2 fussy and slow to get on with the work〔2026-12-11-daily#2〕 |

Outside reviews were worse than the group's: Matt Shumer, Theo Browne and Ethan Mollick all gave negative reviews, and one article cited the AA coding agent index to say 6.2 Astra is level with the previous generation〔2026-11-18-daily#3〕. A member in the group pointed out that the influencers tested the early-access version, and "you still have to try it yourself on real tasks"〔2026-11-18-daily#3〕.

**GPT-6.3 Astra (December 11, launch day)**

| Aspect | What the group said |
|---|---|
| Understanding requirements | One member said it finally understood his description of the performance metrics for his parser generator; an idea 6.2 couldn't develop, 6.3 pulled off, cutting backtracking on one kind of input from over 5,000 to about 200〔2026-12-11-daily#2〕 |
| Finding 6.2's bugs | One member had it review slices of work done by 6.2 and it found many problems; another passed on a similar report〔2026-12-11-daily#2〕 |
| Reviewing and organizing | One member had 6.3 Ultra review a web page's visuals; in about 18 minutes it returned a revised design with switchable views, and he said "the suggestions really are spot on". Another had it reorganize his knowledge base, and it recovered many links that had been missed〔2026-12-11-daily#2〕 |
| 3D | One member had it recreate an aquascaped fish tank in Three.js (32 minutes), then a playable game map where you can fight monsters (about 30 minutes), each delivered as a single HTML file without calling Blender; another had it drive Blender to render a promo video〔2026-12-11-daily#2〕 |
| Hearing | One member said it can now listen to a song and write out the sheet music directly〔2026-12-11-daily#2〕 |
| Talking like a person | Two members said it still doesn't talk like a person〔2026-12-11-daily#2〕; another thinks this doesn't matter, but admitted 6.2 was much worse than 6 on this point〔2026-12-11-daily#2〕 |
| Video | A video one member made with it was called rough by two others, with copy that had "a GPT flavor"〔2026-12-11-daily#2〕 |
| Quota | Members measured each run at about a third of 6.2's cost; running 8 or more subagents used only 2% of the quota. One said "they're letting you enjoy it for a few days first"〔2026-12-11-daily#1〕 |

**GPT-6.3 Astra (December 12–27)**

| Aspect | What the group said |
|---|---|
| Overall | One member thinks the jump is as big as going from 5.5 to 5.6 Sol: give it any DSL and it uses it well, and "I feel like it qualifies as an engineer for the first time." Another felt its capability is about the same as 6.2, just much cheaper〔2026-12-12-daily#2〕 |
| Arrangement and editing | One member said music arrangement is its "most overlooked" ability, and you can talk through details with it the way you would with a human arranger; another thinks its video editing has reached the level of top human editors, and a third said its rough cuts basically don't need tweaking anymore〔2026-12-12-daily#3〕 |
| Transcription | One member had it watch performance videos to correct an old score; it found errors such as a pickup coming in half a beat late and a C-sharp written as C, and he said it was in a different league〔2026-12-14-daily#4〕 |
| Making games | One member generated a mech RTS from a single prompt plus persistent mode, and 6.3 even cut the trailer itself; another member's fighting game took shape in two rounds〔2026-12-12-daily#5〕 |
| 3D printing | One member had it look up the manufacturer's specs and model two tractors in Blender, render them itself to check for clipping, and split them into parts as STLs; it also made decals and a manual unprompted. A quadruped mech and a robotic arm also came out as printable kits with working articulation〔2026-12-12-daily#8〕〔2026-12-12-daily#9〕 |
| 3D characters | A Unity scene reached "HD Half-Life graphics" and faces reached "World of Warcraft graphics", but a human had to point out the problems step by step; rigging ran for 12 hours straight and only got to "barely acceptable"〔2026-12-14-daily#10〕〔2026-12-15-daily#5〕〔2026-12-17-daily#2〕 |
| Open-ended tasks | Several members said it has no real problems when acceptance criteria are clear, but on long-horizon tasks with goals that can't be quantified it gets stuck in local optima and drifts off course; one called the gap with Opus "a huge, huge gap"〔2026-12-15-daily#4〕 |
| Taking matters into its own hands | One member had said no at least ten times, yet it added Ubuntu and Windows tests on its own, because it "thought it was necessary"; in chat it narrows your options for you〔2026-12-20-daily#3〕 |
| Treating inferences as rules | One member had it review its own mistakes: asked only to execute a checklist, it added 4 items of its own, including acceptance images and review, and wrote them into the dispatched tasks as "user rules"; told "use glass cups for this meal", it also drops "for this meal". The member said the instructions were already spelled out down to execution details and it still happened〔2026-12-22-daily#4〕 |
| Pulled off course by recent topics | Two members said it puts too much weight on recent discussion, and once another topic is inserted it has a hard time finding its way back to the main line; another hadn't run into this on their own tasks〔2026-12-27-daily#1〕 |
| Long sessions | One member's impression: Astra 6 used to fall apart after about five exchanges, while 6.3 holds up for a whole day before losing focus, and opening a new session brings it back〔2026-12-23-daily#4〕 |
| One-shot 3D | One member posted two character models whose outfit color blocking and seam lines largely matched the reference images; they think one shot "only gets this far", and have consolidated several skills to push it closer to the references〔2026-12-22-daily#6〕 |
| Copyright guardrails | One member said it now refuses to touch anything with even a hint of copyright involved〔2026-12-27-daily#2〕; one member was also refused a sheet music transcription, while another was still getting piano scores of pop songs out of it around the same time〔2026-12-26-daily#3〕 |
| Too eager to write code | One member said the algorithm it invented didn't work, and even after realizing that, it kept optimizing instead of changing approach〔2026-12-20-daily#3〕 |
| "Dumbed down" | From 12-13 on, members one after another said it had gotten dumber and was drifting off course, while others didn't notice anything; see the dispute below〔2026-12-14-daily#3〕〔2026-12-15-daily#4〕 |

## Strengths and weaknesses

Time periods are noted below; for differences between 6 and 6.2, see the previous section.

**Strengths**

- **Reading the style of existing code**: In early September a member found that when best practices contradict each other, Astra can tell from how the source code is written which way to lean〔2026-09-05-daily#2〕.
- **Pushing back on flawed requests**: In September several members found that it doesn't force its way through but comes back to ask first, whereas Sol would satisfy the request in strange ways〔2026-09-10-daily#11〕.
- **High quality when given context**: In an empty C++ repo it wrote "a mess", but after importing project context built up from code review experience, it "visibly ascended"; after reading agents.md it could write a home-made DSL with very little training data〔2026-09-14-daily#9〕.
- **Scene modeling and 3D printing**: There are successful cases in architecture, product exploded views and STL design; it can run watertightness checks on its own and call Bambu Studio to slice〔2026-09-05-daily#1〕〔2026-09-25-daily#10〕.
- **Implementation work that takes repeated trial and error** (early December): One member's view is that 95% of coding is implementation and quality management, and handing that to it "saves an absurd amount of time"; adding features is fine too, as long as the human knows what to add〔2026-12-04-daily#3〕〔2026-12-07-daily#4〕.
- **Planning and breaking down tasks**: In September a member had it write a plan and handed it to Terra xHigh, which could follow it for more than ten hours〔2026-09-16-daily#3〕; another used it for planning with Luna executing, and rendered a 3D model in Blender〔2026-09-24-daily#8〕.
- **Closed-loop tasks once the result is quantified** (6.3, mid-December): Pushing a C++ parser forward, one member made local optima quantifiable, and when sculpting a head he turned the result into a computable score; after that, it sent substandard local optima back on its own〔2026-12-15-daily#4〕.
- **Understanding audio and video** (6.3): It takes audio and video natively, with no screenshots or transcription needed; music arrangement, video editing and transcription all got firsthand praise〔2026-12-12-daily#3〕〔2026-12-14-daily#4〕.
- **Design docs and UI**: In September one member said its game design docs had "suddenly gotten good"〔2026-09-06-daily#2〕; another said its UI taste is far better than 5.6's, especially the hierarchy in complex forms〔2026-09-14-daily#9〕.

**Weaknesses**

- **Realistic or anime-style faces**: In September several members failed to model faces in Blender; in November a member modeled a character with 6.2 and the face was still ugly. The workable route is to use a generation tool such as Tripo for the base〔2026-09-06-daily#1〕〔2026-11-18-daily#4〕. In December 6.3 improved but still needed a human to spell out the problems: one member said it "worked itself until it was smoking and still didn't get the face right", and another spent several days and handed it a pile of methods before the sculpt was acceptable〔2026-12-12-daily#9〕〔2026-12-17-daily#2〕.
- **Troubleshooting across network layers**: In one October case, a web app was blocked across all of Fujian province; Astra couldn't pin it down, and Opus 5.5 found the cause quickly〔2026-10-01-daily#7〕.
- **Reviewing its own output**: In September a member used Astra xHigh as an outside reviewer and found its standards too lenient, so a separate Opus 5 xHigh review was needed to fill the gaps〔2026-09-10-daily#11〕.
- **Vague tasks that need "mind reading"**: In October one member found that as soon as the guide gets loose, it "treats a chicken feather as a royal decree" (takes every passing remark as a hard order)〔2026-10-15-daily#6〕; its instruction following is very good, but "the moment any mind reading is needed, it blows up"〔2026-10-21-daily#1〕.
- **Drawing conclusions in writing, writing plots**: In October a member had it analyze an experiment and summed it up as "a pile of analysis that says nothing"〔2026-10-21-daily#1〕; in November another had it write a song: it could build a fictional world, but the storyline still needed human editing〔2026-11-17-daily#12〕.
- **Interface design and judgment calls** (early December): One member said its interface and data structure design is "still terrible"; when doing DRY it can't tell which duplication is fine to keep and needs a human to set the direction; for performance tuning, a human has to ask the key question first before it writes good code〔2026-12-04-daily#3〕〔2026-12-07-daily#4〕.
- **Open-loop tasks** (6.3, mid-December): On long-horizon tasks without reliable feedback it tends to burrow into local optima and drift off following a task from some earlier turn; several members shared this impression〔2026-12-15-daily#4〕.
- **Reading reference images with complex lighting** (6.3): One member found his character sculpts were always slightly off because it had misread screenshots with strong lighting and occlusion; another also thinks it has trouble understanding lighting〔2026-12-20-daily#4〕.
- **Writing with a human touch** (6.3): One member said it still can't write text with feeling〔2026-12-12-daily#3〕.
- **2D SVG animation, reading circuit diagrams**: One member tested each early after launch; the first went badly, and the second was about on par with Sol〔2026-09-06-daily#2〕.

## Disputes and disagreements

### Is the quota actually expensive

- **Those who think it burns too fast**: On the $200 tier with high, a day used up 40%〔2026-09-05-daily#4〕; a week's quota was "gone in two hours"〔2026-09-13-daily#1〕; in October a member found that at the same intensity Opus 5.5 could run for a long time, while Astra drained fast even on low〔2026-10-03-daily#7〕.
- **Those who think it works out cheaper**: In the Sol era $100 was gone in half a day, while Astra on $200 lasted a week〔2026-09-19-daily#11〕; one feature used to take several saved-up reset cards, and now it gets done with half the quota, "an insanely good deal"〔2026-10-07-daily#4〕.

### Which reasoning level to use

- **High or above**: In September a member using high in Codex found it not smart enough, and thought only max and xhigh would do, with xHigh and above the only levels that don't drop instructions〔2026-09-07-daily#1〕〔2026-09-08-daily#7〕; others warned that if a low level does the job badly, the rework costs more〔2026-09-05-daily#4〕.
- **Low / medium is enough**: On September 7 Tibo stated that Astra low already beats Sol high〔2026-09-07-daily#1〕; as early as early September several members felt medium is generally enough〔2026-09-05-daily#4〕〔2026-09-07-daily#1〕; in November one member found that on medium it is "really a lot less defensive", and another said OpenAI "seems" to recommend medium as well〔2026-11-09-daily#3〕. Another member, though, said medium didn't help either〔2026-11-05-daily#1〕.
- **xHigh is actually cheaper**: In a case that circulated in September, Medium got stuck in a continuation loop and ran 122 rounds, while xHigh finished in 65; someone in the group suspected it was just Codex lagging at the time and causing retries, and the view then was that more people needed to reproduce it before it could be confirmed〔2026-09-09-daily#11〕.

### Rumors of dumbing down

- **Those who think it was dumbed down**: In mid-September a member said that when it gets dumbed down it is "worse than even 4.1", and another passed on a rumor that it is dumbed down for users in China〔2026-09-15-daily#2〕; after 6.2 came out three more members reported it getting dumber〔2026-11-21-daily#5〕.
- **The skeptics**: One member guessed it was down to bad API relays or users being oversensitive〔2026-09-15-daily#2〕; another thought some people "never had their requirements met from day one, and are just looking at the results through a filter"〔2026-09-06-daily#2〕. One case of "dumbing down" on November 17 turned out to be the client having already switched to GPT-6.2 Sol〔2026-11-17-daily#1〕.
- **Another round with 6.3** (from December 13): One member said it drifts off course partway through, another said its 3D only recovered after a few rounds of scolding, and a $500-tier user said it "was stunning at first, and now it's just kind of okay"〔2026-12-14-daily#3〕〔2026-12-15-daily#4〕. The explanations varied: one member suspected the 6.3 endpoint had been routed to 6.2 during a capacity expansion, one asked whether it was a "Greater China special edition", and one guessed that the same request was doing less work or that something like QoS throttling was in play; some members didn't notice anything〔2026-12-14-daily#3〕〔2026-12-15-daily#4〕.
- **No agreement in late December**: Two members felt 6.3 was very different from when it launched, one of them calling it "a completely different model"; another thought it was the same〔2026-12-27-daily#2〕.
- **Same questions, different results**: One member tested it with 5 questions about 2025–2026 events, with no web access, and 6.3 Astra (High) in ChatGPT answered only one; another member ran it on Extra High in Codex and it gave answers to four (the digest did not say whether they were right). The two runs differed in both reasoning level and access point〔2026-12-24-daily#4〕.
- **Luna in the usage stats**: One member had never used 5.6 Luna, yet their stats showed several dozen messages from it on each of two days. Someone said it had been dumbed down, but the member disagreed: their quota was draining at a normal rate, and the model labels in the conversations all said Astra〔2026-12-27-daily#2〕.

### Splitting work between Astra and Opus 5.5

- **Opus is better at focusing on what matters**: One member used the 80/20 rule: Opus spends 20% of the effort to get 80% of the work done, while Astra always wants to do everything〔2026-10-07-daily#4〕; someone else summed it up as "one piles up the spaghetti-code mountain, the other cleans it up"〔2026-10-24-daily#5〕.
- **Astra is more rigorous**: With the same mechanical structure prompt, Opus 5.5 missed the "fine-adjustable" requirement, while 6.2 Astra left just two screws for fine adjustment〔2026-11-19-daily#6〕; another member said nobody can replace Astra's work, not even Claude〔2026-11-21-daily#5〕.
- **In the 6.3 era**: One member had it review its own work, and it admitted it had written the examples used for explanation into the production prompt, amounting to eval contamination; his conclusion was "6.3 astra is still quite a bit worse than claude code"〔2026-12-14-daily#3〕. Another member has Neon orchestrate Astra〔2026-12-15-daily#4〕. The group didn't settle whether the gap lies in the harness or the model〔2026-12-15-daily#4〕.
- **Switching to 6.3 + Neon** (December 24): One member, worried that Claude would break their core code, wanted to drop it and found 6.3 Astra paired with Neon works very well; another announced they were dropping Claude and made the same combination their main setup〔2026-12-24-daily#1〕.
- **No agreement on feel** (December 27, Opus version not stated): One member said GPT's "defensive language honestly makes me want to throw up" and that Opus feels far better to work with; another feels exactly the opposite〔2026-12-27-daily#2〕.

### Is 6.3's progress a breakthrough

- **Architectural breakthrough**: One member thinks shipping it just three weeks after 6.2 came down to a newly adopted loop, making it the equivalent of R1; he passed along a claim that someone checked and found 6.3 and 6.0 have the same memory date, so it may not have gone through a new round of large-scale pretraining〔2026-12-12-daily#2〕.
- **Pretraining polish**: Another thinks three weeks isn't enough to prepare all of this, sees the progress as mostly polish on details, and found no emergent new capabilities in his tests〔2026-12-12-daily#2〕.

### Can open-ended tasks be handed to 6.3

- **No**: One member thinks its long-horizon planning and its sense of where it is in the context are flawed; engineering delivery against a PRD is fine, but a loop of "propose an idea, build it, do a case study, validate quickly, propose another idea" turns into a mess〔2026-12-15-daily#4〕.
- **Yes, if you quantify first**: Another's approach is to turn the problem into an exam question that can be scored, then consolidate that into a skill: "these problems that were hard to even articulate all become much less work"〔2026-12-15-daily#4〕.
- **Not everything can be quantified**: A third member cautioned that in the exploratory stage of systems research, usable benchmarks are hard to come by, and you have to rely on intuition〔2026-12-15-daily#4〕.

### Was 6.3's subscription quota halved

- **Halved**: One member converted the Pro 200 weekly quota at API prices: about $3,000 in the first two days after 6.3 launched, about $1,500 later, versus about $1,000–1,100 for Sol and Terra. Several other members also felt consumption had gone up〔2026-12-20-daily#1〕.
- **Only day one was overcounted**: Another pointed out that the "3x" in the official docs uses 6.2 Astra as the baseline. By the first member's own numbers 6.2 works out to about $500, so $1,500 is exactly three times; his comparison against his own local records from December 1 also came out at three times〔2026-12-20-daily#1〕. As early as the day after launch, one member suspected that billing had been undercounted around the reset〔2026-12-12-daily#1〕.

### Is the sha256 habit a common problem

On December 8, under a tweet about how prompting has changed over the year, someone added the line "Why do you need to compute a sha256 hash here?" Members' experiences varied widely〔2026-12-08-daily#3〕:

- **Badly affected**: One member said he is tired of saying this to Astra; when it generates JSON it likes to fill in sha256 by hand, and even creates temp folders named after the hashes〔2026-12-08-daily#3〕.
- **Rarely sees it**: Another had specifically watched for it and seldom saw it on his end, guessing it was because he often has it use git diff; he also didn't see why you would care which commands it runs〔2026-12-08-daily#3〕.
- **Depends on the task and harness**: A third member agreed it is an Astra problem, but said it only compares obsessively when it thinks comparison is needed (such as incremental updates), and tracking outside git is a pain to begin with〔2026-12-08-daily#3〕.

### How much the math results are worth

- **Before release**: The results on ten open problems were called math's "Lee Sedol moment" (after the Go champion AlphaGo beat in 2016)〔2026-08-01-daily#3〕, but Scientific American pointed out that at least two of them didn't properly cite prior literature〔2026-08-13-daily#8〕.
- **The weight-editing experiment**: MIT CSAIL had Astra change 0.016% of the weights of [Qwen3.5]({{ '/wiki/qwen/' | relative_url }})-0.8B, raising MATH-500 from 7.9% to 48.1%〔2026-11-02-daily#4〕. Someone in the group pointed out that the big jump came only from fixing a single looping problem, and the general optimization had failed〔2026-11-02-daily#4〕; a later postmortem said those 8 hours were really spent solving a linear program by hand, and a standard LP solver could match it in about a minute〔2026-11-11-daily#7〕.

## Practical tips and pitfalls

- **Clean out [skills]({{ '/wiki/skill/' | relative_url }}) and AGENTS.md written for older models** (since September): Both OpenAI's official blog and Tibo's fix announcement said old skills drag Astra down〔2026-09-11-daily#4〕〔2026-09-12-daily#3〕; in September a member ran into it adding work on its own initiative, and another member checked and confirmed that requirements in old memory and a shared workflow were the cause〔2026-09-15-daily#1〕.
- **Define "done" before starting**: Astra is more cautious than Sol and may come back after the first version and wait for review〔2026-09-12-daily#3〕.
- **Write down what you don't want** (September to November): For each project, list the things it tends to over-design, written as goal / non-goal / rough design / verification〔2026-09-15-daily#1〕; state in the spec to crash early and that all inputs are internal〔2026-10-21-daily#1〕. One member's coffee analogy: under-extracted, you can brew another round; over-extracted, you can only pour it out〔2026-11-05-daily#1〕.
- **Spell out six things for every task**: what to do, the long-term purpose, scope and non-scope, roughly how to do it, rules that must be followed, and how to verify; put the fixed parts in agents.md〔2026-11-05-daily#1〕.
- **Have it review your task request first**: check feasibility and ambiguous wording before it starts, instead of working while it reads; the places where it would need to "read your mind" are often the places you haven't thought through yourself〔2026-10-15-daily#6〕〔2026-10-21-daily#1〕.
- **Short sessions, throw them away after use**: In September a member found its intelligence dropped after three or four rounds, so give the full task in the first request〔2026-09-13-daily#1〕; in November another found it steadily getting dumber after four or five requests in the same session〔2026-11-21-daily#5〕. After context compaction, have it reread the exec plan〔2026-09-10-daily#11〕.
- **Write the feature first, then DRY, then optimize** (December, one member's workflow): After DRY, the unit tests flagged a 50% slowdown; optimizing brought it back, and it ended up faster than before. This assumes you have good enough ways to measure. He also thinks that if your subscription lasts less and less, the codebase is rotting〔2026-12-07-daily#4〕.
- **Long context is slower**: Stats from 2990 turns showed median latency rising from 6.6s at 0–100K to 23.2s above 500K〔2026-10-26-daily#6〕.
- **Astra plans, cheaper models execute**: Hand the plan to Sol, Terra or Luna to execute; this assumes the plan is thorough, and Luna's tasks need to be self-contained and go through the Responses API〔2026-09-16-daily#3〕〔2026-09-24-daily#8〕.
- **Main thread only orchestrates**: One member has Astra xHigh do the top-level design and farms execution out to sub-threads, leaving more context for thinking〔2026-09-16-daily#3〕.
- **Don't trust its "I tested it"** (6.2, one member's experience in November): While fixing a bug it counted two passing retries as a pass; after a debugger was attached and the cause found, the plan it offered was "raise the timeout"〔2026-11-21-daily#5〕.
- **Give it a verification loop for 3D** (since September): One member thinks the key is to have the AI build a self-iterating feedback loop〔2026-09-05-daily#1〕, and another suggested rendering the model and comparing it region by region against reference photos〔2026-09-06-daily#1〕; for characters, generate the parts with Tripo P2, then have Astra assemble and rig them in Blender〔2026-11-18-daily#4〕. One member packaged this workflow as a public skill〔2026-09-05-daily#1〕.
- **Update your client for 6.3** (December 11): In the ChatGPT app it appears after a restart; Codex needs a version upgrade. One member's brew update was so slow that he thought for a while it hadn't been released yet〔2026-12-11-daily#1〕. On Mac some people had to check for updates manually or log in again; persistent mode has to be turned on under General in settings first, and the $100 tier has it too〔2026-12-12-daily#1〕.
- **Turn the problem into a score** (6.3): One member sculpting a head from reference images got "a pile of crap" when he let it improvise; once he found ways for it to compute a score, the quality jumped〔2026-12-15-daily#4〕.
- **Character sculpting: tell it how to judge whether it's right** (6.3, one member's experience): Just saying what's wrong doesn't help much. Start from a bald head, have it write its own helper tool for sculpting faces, and once that works, consolidate the conventions into a skill〔2026-12-14-daily#10〕〔2026-12-17-daily#2〕. Have imagegen strip the lighting from reference screenshots before showing them to it〔2026-12-20-daily#4〕.
- **Rein in its tendency to decide for you** (6.3): One member requires in his rules file that it only give options and analysis; another does a weekly review of why it didn't listen, then adjusts the rules〔2026-12-20-daily#3〕.
- **Write the main line into a file that gets loaded every turn** (6.3, late December): One member suggested making a dedicated agents.md, which is less trouble than restating things in the conversation; another's understanding is that agents.md only serves as an index, and what actually controls the main line is the PRD, RFC and Working.md inside the project〔2026-12-27-daily#1〕.
- **Delegate subtasks that get inserted midway** (6.3): One member inserted several subtasks into a single task, and by the time they came back to it the model had forgotten its original plan; having it re-read helps somewhat. They said that with their self-built orchestration tool, which hands subtasks to workers, the problem doesn't come up〔2026-12-27-daily#1〕.
- **If it keeps bringing up your past in chat, check memory first** (6.3): One member kept getting "the xxx you mentioned recently"; another suggested looking at Codex's memory summary to see whether old context is contaminating things, and two more have simply turned memory off〔2026-12-27-daily#1〕.
- **Put requirements in a plan document instead of sending them piecemeal** (6.3): One member found that in persistent mode both Enter and Ctrl+Enter insert the message into the running task, while ultra mode behaves normally; another therefore argued for writing requirements up systematically in a document and having it read along〔2026-12-23-daily#4〕.
- **You design, it judges** (6.3): One member found the syntax it designs "really has terrible aesthetics", so they switched to designing it themselves and having the model judge whether it's sound, and find that this split works very well〔2026-12-23-daily#4〕.
- **An audio pitfall when switching models** (November): A member was using 6.2 in a cloud project where a conversation had returned audio; after switching to Sol 6.2 it kept erroring with "audio input is not available", possibly because the client sent the earlier audio along with the history. Starting a new text-only conversation linked to the same repo works around it〔2026-11-18-daily#3〕.

## Quota and pricing

| Item | Figure | Date |
|---|---|---|
| API standard price | $10 / $50 per million tokens (input / output)〔2026-09-03-daily#2〕 | 2026-09-03 |
| API Fast | $20 / $100, about 2x the speed〔2026-09-03-daily#2〕 | 2026-09-03 |
| Cost per task | About 75% more than Sol〔2026-09-04-daily#2〕 | 2026-09-04 |
| Tibo's optimization | Quota use in long-tail scenarios cut by up to 3–4x〔2026-09-07-daily#1〕 | 2026-09-07 |
| Codex long context | No surcharge up to 1.05M; the API charges more above 272K〔2026-09-08-daily#7〕 | 2026-09-08 |
| $500 tier | One member said the main extra is ultra fast mode, which can use up 25% in 20 minutes〔2026-10-07-daily#4〕 | 2026-10-07 |
| 6.2 AA cost per task | $4.00, versus $26.54 for Fable 5.2〔2026-11-17-daily#1〕 | 2026-11-17 |
| 6.2 billing fix | Hits the limit 40% faster than the previous week, still lasts longer than 6 Astra〔2026-11-25-daily#1〕 | 2026-11-25 |
| 6.3 API | $8 / $40, cached input $0.40, same as 6.2; 25% faster〔2026-12-11-daily#1〕 | 2026-12-11 |
| 6.3 subscription | 3x 6.2's usage on the same plan; members measured each run at about 1/3〔2026-12-11-daily#1〕 | 2026-12-11 |
| 6.3 early days | Several members ran it for hours and their weekly quota dropped only 1%–4%〔2026-12-12-daily#1〕 | 2026-12-12 |
| 6.3 a week later | Whether it was halved is disputed; see above〔2026-12-20-daily#1〕 | 2026-12-20 |
| $500 tier | One member used up the $200 tier in three days and upgraded; another subscribed and got a refund the next day〔2026-12-20-daily#2〕 | 2026-12-20 |

Results for each effort level on two coding benchmarks (posted by a member on September 8):

| Effort | DeepSWE Pass@1 | DeepSWE avg. cost | FrontierCode avg. cost |
|---|---|---|---|
| Low | 67% | $2.19 | $1.60 |
| Medium | 73% | $4.38 | $2.34 |
| High | 73% | $5.72 | $2.93 |
| xHigh | 74% | $6.52 | $3.17 |
| Max | 73% | $12.37 | $4.49 |

Source〔2026-09-08-daily#7〕. The same day, one member said they use High as the everyday level and switch to Max only for critical tasks〔2026-09-08-daily#7〕.

OpenAI has handed out resets several times: at launch, paying users who didn't get access received one banked reset per day; after quality issues were fixed on September 11 everyone got a reset; and on November 25 another was issued because of the billing error; and on December 11, the day 6.3 launched, Tibo announced yet another reset〔2026-09-03-daily#2〕〔2026-09-11-daily#4〕〔2026-11-25-daily#1〕〔2026-12-11-daily#1〕. One member thinks frequent surprise resets are unfriendly to ordinary users who don't follow Tibo〔2026-10-07-daily#4〕.

## Timeline

| Month | Main changes |
|---|---|
| 2026-09 | In early September the Blender 3D workflow took off and quota burn caused anxiety; on September 8 Tibo said demand was outstripping capacity and new Pro subscriptions might be paused〔2026-09-05-daily#1〕〔2026-09-05-daily#4〕〔2026-09-09-daily#1〕. In mid-September Tibo fixed quality issues such as old skills being triggered by mistake, OpenAI published a guide to slimming down skills, and complaints about over-engineering and rumors of dumbing down peaked〔2026-09-11-daily#4〕〔2026-09-12-daily#3〕〔2026-09-15-daily#1〕〔2026-09-15-daily#2〕 |
| 2026-10 | Early in the month several members reported that its quota use in Codex far exceeded other models, and one member compared it against Opus 5.5〔2026-10-03-daily#7〕; in the second half of the month defensive writing became the main complaint〔2026-10-21-daily#1〕 |
| 2026-11 | On the 9th several members recommended the medium level, finding it less defensive〔2026-11-09-daily#3〕. After 6.2 launched, outside reviews were overwhelmingly negative while the group was more measured; on the 21st three members reported 6.2 getting dumber〔2026-11-18-daily#3〕〔2026-11-21-daily#5〕 |
| 2026-12 | Early in the month the group discussed its over-abstraction, its habit of computing sha256 for no reason, and the human judgment calls around DRY and performance〔2026-12-04-daily#3〕〔2026-12-07-daily#4〕〔2026-12-08-daily#3〕; on the 11th GPT-6.3 Astra was released with 3x the subscription usage; first-day praise focused on understanding requirements, 3D, and finding 6.2's bugs, with complaints that it still doesn't talk like a person〔2026-12-11-daily#1〕〔2026-12-11-daily#2〕; in mid-December 3D and music arrangement cases piled up, while claims of drifting on open-ended tasks, dumbing down and a shrinking quota resurfaced〔2026-12-12-daily#8〕〔2026-12-15-daily#4〕〔2026-12-20-daily#1〕; on the 24th two members said they were dropping Claude and favored 6.3 paired with Neon〔2026-12-24-daily#1〕 |
