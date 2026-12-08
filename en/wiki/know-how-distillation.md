---
layout: wiki
title: Know-how Distillation
wiki_id: know-how-distillation
kind: concept
updated: 2026-10-17
permalink: /wiki/know-how-distillation/
---

When the group talks about "distillation", it means one of two things. This page covers only one of them: turning human experience, industry know-how and everyday work sessions into Skills, documents and context that AI can use. The other kind, training a model on a stronger model's outputs, is covered in [Distillation]({{ '/wiki/distillation/' | relative_url }}). Know-how distillation often comes up alongside context systems like [Lao Ya Tang]({{ '/wiki/lao-ya-tang/' | relative_url }}) (老鸭汤, "old duck soup"). Automatically extracting industry know-how has hit a ceiling: one attempt was judged by domain experts to have "a very junior perspective" 〔2026-06-27-daily#9〕, and another was rated by a member who had watched the source videos as "fine as a guiding framework, and that's about it" 〔2026-06-28-daily#1〕. On distilling your own sessions, some members argue for mining, in bulk, the patterns in how users correct the AI, and say this can be automated 〔2026-07-23-daily#16〕〔2026-09-05-daily#10〕; others complain that what comes out is "correct but useless platitudes" 〔2026-07-23-daily#16〕. As of October 2026, the group is still split on whether tacit industry judgment can be distilled at all, and whether frontline experience is still a moat 〔2026-10-11-daily#10〕〔2026-10-17-daily#7〕.

| Item | Details |
|---|---|
| What gets distilled | Your own sessions and correction history 〔2026-07-23-daily#16〕, videos 〔2026-06-28-daily#1〕, papers 〔2026-08-31-daily#17〕, team wikis 〔2026-06-15-daily#5〕 |
| What it becomes | Skills, axioms, project-level documents, a searchable session library |
| What works better | Finding recurring failure patterns and user corrections across many sessions 〔2026-07-23-daily#16〕〔2026-09-05-daily#10〕 |
| The ceiling | Distilled industry know-how reads like a textbook and lacks the "deciding factors" 〔2026-06-27-daily#9〕 |
| Main disagreements | Whether know-how can be put into words; whether frontline experience is still a moat 〔2026-06-27-daily#9〕〔2026-10-11-daily#10〕 |

## Core questions

### Distilling your own sessions: it works, but look for patterns in bulk

Bottom line: a single session is mostly noise. Only by looking at how users correct the AI across many sessions can you distill general patterns 〔2026-07-23-daily#16〕.

- **Daily sessions plus a weekly reflection**: in May, @Calm Elk shared his routine: consolidate at the session level every day, then run a reflective distillation every week. The AI's output "keeps getting closer to the right flavor." He also noticed that knowing a session would become raw material for distillation made him push each task one step further, so later tasks benefit from the compounding returns of each correction 〔2026-05-04-daily#2〕.
- **Let the AI distill on a schedule**: the same day, a member asked how to systematically distill their own Slack and GitHub activity plus all their coding-agent conversations. @Calm Elk suggested looking at the [Context Infrastructure]({{ '/wiki/context-infrastructure/' | relative_url }}) project and writing scripts with daily and weekly jobs so the AI does it automatically. @Unfazed Snow Leopard added that [Opus]({{ '/wiki/claude-opus/' | relative_url }}) will sweep through all of the work, but gets sloppy when there are too many rounds 〔2026-05-04-daily#2〕.
- **Long sessions distill into "correct but useless platitudes"**: in July, @Upright Grizzly said that what you distill from long sessions tends to be correct but useless, and it doesn't capture the process either. @80-HD thought the valuable ones are the sessions that went wrong, but those have to be distilled by hand. Another member's answer was to first get session saving, export, parsing and indexing right, then have the AI look in bulk for consistent failure patterns and see how the user corrected them; he considered this automatable 〔2026-07-23-daily#16〕.
- **Preferences live in the corrections**: in September, a member introduced a skill that exports interaction history from [Claude Code]({{ '/wiki/claude-code/' | relative_url }}), [Cursor]({{ '/wiki/cursor/' | relative_url }}), [DSH]({{ '/wiki/dsh/' | relative_url }}), [Codex]({{ '/wiki/codex/' | relative_url }}) and [OpenCode]({{ '/wiki/opencode/' | relative_url }}) to Markdown. His view is that subjective preferences and values are largely hidden in how you correct the AI: when you scold it, when you're satisfied, what feedback you give. Have the AI read a few thousand past corrections and it can summarize them into a writing Skill, and there are statistical patterns to work with 〔2026-09-05-daily#10〕.

### Distilling industry know-how: you get a framework, not judgment

Bottom line: the daily digests record two attempts to automatically extract industry know-how from public material. One was judged junior by domain experts 〔2026-06-27-daily#9〕; the other was rated "broadly consistent" by a member who had watched the source videos, but only good enough as a guiding framework 〔2026-06-28-daily#1〕. The specific projects are listed in the "What the group has tried" section below.

- **Experts agreed**: a member wrote a Skill that crawled know-how from three fields (Data Science, Investment Banking, and Material Science Research) to build a knowledge base. The experts' feedback was strikingly consistent: "a very junior perspective, not real know-how, more like a textbook" 〔2026-06-27-daily#9〕.
- **Missing the deciding factors**: @Mysterious Penguin's take was that what the AI summarizes covers a lot of ground, but "the deciding factors in there, it doesn't know them" 〔2026-06-27-daily#9〕.
- **It was never in the training data**: an article discussed in a June daily digest argued that AI's priors come from the most widely circulated success stories online. Failure cases and industry know-how are mostly unpublished, so the model has never seen them. The fix it proposed is to feed real business data to the AI regularly and let it judge from the data 〔2026-06-23-daily#1〕. In September, @Lively Alpaca likewise said that real knowledge work involves a great deal of know-how that isn't in public training data, so full automation is still far off 〔2026-09-03-daily#10〕.

### Why experts struggle to hand their experience to AI: the curse of knowledge

Bottom line: being able to do something, knowing which part is key, and being able to explain it to someone else are three different levels of difficulty 〔2026-05-26-daily#2〕.

- In May, after reading an article about Skills, @Calm Elk wrote nearly a thousand Chinese characters of reflections: proficiency erases your sense of what's different, and once a technique becomes muscle memory you forget that it was the key. His conclusion: "The most common mistake experts make when teaching beginners is picking a key point from their own body of knowledge, instead of finding the best point of leverage in the beginner's body of mistakes." 〔2026-05-26-daily#2〕
- @80-HD agreed, saying that when he explains things to beginners he also forgets what level they're at 〔2026-05-26-daily#2〕.
- Another member extended this to organizations: a colleague who most likely doesn't share your knowledge is in the same position as an agent, so externalizing knowledge matters just as much in large organizations 〔2026-05-26-daily#2〕.
- The Yong Ge case in June shows the same problem. Yong Ge is a Bilibili creator who advises restaurant owners over livestream calls. Many of his judgments come from a "quick scan" when he has the caller pan their phone around the shop, and he will suddenly ask about revenue again to check whether the person is lying. None of this is easy to write down as rules 〔2026-06-28-daily#1〕.

### Individual experience versus organizational experience

Bottom line: what one person distills can't be used directly by someone else; you have to re-distill it for your own situation. The group is divided on whether and how organizations should build their own "Lao Ya Tang" 〔2026-05-08-daily#12〕〔2026-06-15-daily#5〕.

- **Copying it doesn't work**: in May, @80-HD recommended Lao Ya Tang to a colleague, who said they couldn't use it because so much of it was specific to its author. His analogy: "it's like someone weighed out two pounds of Lego for you and then showed you a photo of their finished build" 〔2026-05-08-daily#12〕.
- **A company needs its own memory**: in June, @I'll Be a Psionic Master argued that relying on each person to build up their own won't work. His team started with one huge wiki, and every task is redone by a person working with the AI, filling in the wiki as they go 〔2026-06-15-daily#5〕.
- **How to share team Alpha**: in June, @Witty Rhino imagined a four-person team with individual Alpha (which data to pull from where) and shared team Alpha ("in this industry profit doesn't matter, customer growth does"), and asked how to protect each person's context advantage while still building up team context. @Cheerful Penguin's current approach is a shared team agent backed by Codex that anyone can ask directly 〔2026-06-27-daily#5〕.
- **Who owns this experience**: in July, Satya Nadella described a "reverse information paradox": the prompts and correction records a company writes should become its own proprietary knowledge, but may instead end up helping model vendors improve their products. He urged companies to keep these learnings in their own hands 〔2026-07-12-daily#12〕.
- **Distilling experts takes people on site**: in October, a member said one of the three things an [FDE]({{ '/wiki/fde/' | relative_url }}) has to solve is "distilling" domain experts. Another member said tribal knowledge requires building the infrastructure first, which people are usually unwilling to do, so only FDEs can push it through 〔2026-10-17-daily#7〕.

## What the group has tried, and the results

| Approach | Source → output | Result | Source |
|---|---|---|---|
| Daily session consolidation + weekly reflection | Work sessions → Skills | Output "keeps getting closer to the right flavor" (one member) | 〔2026-05-04-daily#2〕 |
| Rebuilding a report pipeline with distilled Skills | Skills → three agents for data prep, review and writing | Reports "much better" than those produced directly by the Lao Ya Tang pipeline | 〔2026-05-04-daily#8〕 |
| Talk for ten minutes, then write | Dictation + writing skill → researched essay | Author's own verdict: "has flesh and blood" | 〔2026-05-08-daily#12〕 |
| Crawling industry know-how | Public material → knowledge bases for three fields | Experts: "a very junior perspective" | 〔2026-06-27-daily#9〕 |
| Automatic extraction from videos | 102 livestream call-in videos → 24 judgments | "Broadly consistent," but "not detailed enough" | 〔2026-06-28-daily#1〕 |
| Distilling papers | 97 papers → a Skill with 14 design principles | No usage feedback seen | 〔2026-08-31-daily#17〕 |
| Building up rules automatically from reviews | Review comments → Coding Convention | Some rules summarized by the model on its own | 〔2026-08-24-daily#3〕 |
| Summarizing corrections | A few thousand corrections → writing Skill | Reportedly produces articles with no AI flavor | 〔2026-09-05-daily#10〕 |
| Exporting six months of sessions | Sessions → searchable library | Search before solving a problem; "it usually finds how I did it before" | 〔2026-09-16-daily#1〕 |
| Adding a distillation layer in the middle | Material with dates and sources → judgments plus the conditions under which they hold | Author says it often beats the Pro models from Claude and GPT | 〔2026-10-05-daily#5〕 |

### Case: 24 restaurant judgments distilled from 102 videos

In June, the group discussed a set of 24 core judgments about starting a restaurant business, extracted automatically by an AI workflow from 102 of Yong Ge's Bilibili livestream call-in videos (about 690,000 Chinese characters of transcripts) 〔2026-06-28-daily#1〕.

- **A five-layer framework**: preliminary checks (physical reality, the owner's commitment, how well they know their numbers) → veto check (the location "slot": foot traffic is not the same as customers) → quantitative accounting (cross-checking capacity limits against break-even) → separating problems of understanding from structural problems → cut losses or optimize 〔2026-06-28-daily#1〕.
- **What someone who watched the videos thought**: @80-HD said it was "basically consistent" with the videos, but "not detailed enough, fine as a guiding framework and that's about it" 〔2026-06-28-daily#1〕. The daily digest records no assessment from Yong Ge himself.
- **The poster's own conclusion**: this is exactly why he is pessimistic about legal AI: "a lot of the time the fight isn't over the statute, it's over very specific details and interpretations." He thought the workflow, once polished, could be used in companies, extracting domain principles from team documents and preferences from personal knowledge bases, "maybe not much use for alpha, just use it purely as beta" 〔2026-06-28-daily#1〕.
- **What it missed**: @Calm Elk pointed out that most of Yong Ge's judgments come from a quick scan of the shop video, so turning this into a product would need feedback from the real environment rather than users' own accounts. @80-HD added Yong Ge's trick of repeatedly asking about revenue to catch lies 〔2026-06-28-daily#1〕. @Mysterious Elk's framing was that procedural knowledge alone isn't enough; you also need conditional knowledge, meaning knowing when and within what scope something applies 〔2026-06-28-daily#1〕.
- **Insider additions**: one member added that many restaurants change hands every three to five years because of the cycle of tax incentives, and another said the same logic applies elsewhere 〔2026-06-28-daily#1〕.

### Case: adding a middle layer of "judgments + conditions"

In early October, a member reviewed a Q&A product he had launched. Running [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) V4 Flash with his own context, it often beat the latest Pro models from Claude and GPT at giving advice (by the author's own account) 〔2026-10-05-daily#5〕. It relies on the system prompt hardly at all. Two things are key: every piece of material carries its date and source, and a middle distillation layer extracts the judgments he makes repeatedly and spells out the conditions under which each holds. Without that, the AI reading his original words would think the author contradicts himself 〔2026-10-05-daily#5〕.

## Key numbers

| Number | Meaning | Date | Source |
|---|---|---|---|
| 102 videos, about 690,000 Chinese characters | Raw material for Yong Ge's restaurant judgments | 2026-06 | 〔2026-06-28-daily#1〕 |
| 24 judgments / 5 layers | The distilled restaurant judgments and their framework | 2026-06 | 〔2026-06-28-daily#1〕 |
| 3 fields | Attempt to crawl industry know-how; all judged junior | 2026-06 | 〔2026-06-27-daily#9〕 |
| 97 papers → 14 principles | Papers distilled into design principles for system reliability | 2026-08 | 〔2026-08-31-daily#17〕 |
| A few thousand | Past correction records used to distill a Writing Skill | 2026-09 | 〔2026-09-05-daily#10〕 |
| 147,055 | Number of archived group-chat messages; discussion of whether anything could be distilled from them | 2026-07 | 〔2026-07-27-daily#23〕 |

## Debates and disagreements

### Can know-how be put into words?

| One side | The other side |
|---|---|
| **@Calm Flying Squirrel**: know-how is at heart a felt sense and can't be described in language; as the Tao Te Ching puts it, "the Tao that can be spoken is not the eternal Tao" 〔2026-06-27-daily#9〕 | **@Composed Hamster**: "taste" and "indescribable" are descriptions that lean toward Alpha. What he wants is to tell the AI what Beta is: store the industry's best practices on disk and the AI will be far ahead 〔2026-06-27-daily#9〕 |

- **Beta doesn't mean following the crowd**: @Composed Hamster added that Beta means "sticking to some simple best practice," like eating, sleeping and exercising properly. @Three Nurglings chimed in with "dollar-cost average into VOO.jpg" 〔2026-06-27-daily#9〕.
- **Simple things can pass for secret lore**: @Mysterious Penguin compared it to family secrets in traditional Chinese medicine: some of them are actually very simple, and what makes the practitioners good is that they learn only that one thing and believe in it completely 〔2026-06-27-daily#9〕.
- **Against Beta**: @Warm Hippo said "asking me to be a bit more Beta is the same as asking me to die" 〔2026-06-27-daily#9〕.

### Is frontline experience still a moat?

- **Those who say yes**: @Innocent Whale thought that a connection to, and deep understanding of, the real world may be an advantage in the AI era 〔2026-10-11-daily#10〕.
- **Those who say no**: @Smart Hummingbird said embodied-AI companies already have people wear cameras on the job to collect data, so a supervisor's industry knowledge will soon be overtaken by data, and frontline workers won't necessarily become the people who design the systems. @Open-minded Zebra added that once deployment is cheap enough you can brute-force a solution first and optimize later, which makes frontline experience something you only get after execution 〔2026-10-11-daily#10〕.
- **At the organizational level**: @Steady Dolphin imagined a future where what gets sold is AI employees "that have accumulated knowledge and Lao Ya Tang". @I'll Be a Psionic Master argued that anyone can accumulate general knowledge, so it won't be a barrier 〔2026-06-15-daily#5〕.

### Does steady consolidation make ordinary people better, or more biased?

- @Calm Elk sees Lao Ya Tang as a neutral amplifier: capable people get more capable, while people with fixations end up reinforcing their biases 〔2026-09-16-daily#1〕.
- @Upright Grizzly's verdict: it "will definitely drag down the level of the large model" 〔2026-09-16-daily#1〕.
- One member valued the community effect: everyone learns from and distills each other, and by tweaking a skill you can plant someone else's mindset into your own system 〔2026-09-16-daily#1〕.

### How fine-grained should distillation be?

- **Keep the details**: @Upright Grizzly wants to reuse the details of technical investigations (for example, a driver that adds a 50ms sleep before grabbing a frame), but sorting them by domain runs against the idea of connecting across domains. @Do-Gooder Mao Yiren thought re-researching everything each time doesn't work 〔2026-09-16-daily#1〕.
- **Keep only axioms globally**: @Clever Otter thought technical details belong in project-level ctx files, with only axioms kept globally; otherwise things easily bloat 〔2026-09-16-daily#1〕.
- **Project-level agents or project-level documents**: in April, @Cheerful Penguin argued that both end up as continuously consolidated knowledge, and the form depends on the person and the project 〔2026-04-27-daily#8〕.

### Is learning from courses automatically enough?

In August, @Sharp Beaver proposed using a skill to distill video courses and literature so the AI could teach itself specialist knowledge. @Attentive Panda's reply: that's called self-learning AI, also known as AGI 〔2026-08-22-daily#13〕. In October, @Witty Giraffe guessed that even if you wrote a skill for every small process and built up thousands of them, agents in a complex company would still go off the rails, and execution would still depend on human taste and knowledge 〔2026-10-17-daily#7〕.

## Practical tips

- **Save your sessions first**: set up two kinds of skills, one for session export and one for semantic search, and search old sessions before tackling a problem. @Steady Dolphin did this and can usually find how he handled it before 〔2026-09-16-daily#1〕. For storage and retrieval details, see [Agent Memory]({{ '/wiki/agent-memory/' | relative_url }}).
- **Look for failure patterns in bulk, not one session at a time**: a single session is mostly noise. Have the AI look in bulk for consistent failure patterns, focusing on how you corrected it 〔2026-07-23-daily#16〕.
- **Sessions that went wrong are worth the most**: in @80-HD's experience, the failed sessions are the ones worth distilling 〔2026-07-23-daily#16〕.
- **Separate objective experience from subjective preferences**: for technical experience, retrieval is enough; preferences such as writing style are noisy and need careful polishing 〔2026-09-16-daily#1〕.
- **Build distillation into your routine**: consolidate at the session level daily and reflect weekly; you can set these up as scheduled jobs for the AI to run automatically 〔2026-05-04-daily#2〕.
- **Re-distill other people's Skills**: first ask the original author how they updated it step by step, then have the AI help you make a similar plan and distill your own version bit by bit 〔2026-05-08-daily#12〕. For how to write a Skill itself, see [Skill]({{ '/wiki/skill/' | relative_url }}).
- **Spell out the conditions when distilling judgments**: give material its date and source, and when extracting, state the conditions under which each judgment holds, so the AI doesn't conclude the original words contradict each other 〔2026-10-05-daily#5〕. This maps onto the distinction between procedural and conditional knowledge 〔2026-06-28-daily#1〕.
- **Give every principle acceptance criteria and counterexamples**: each of the 14 principles distilled from 97 papers comes with a guideline, acceptance criteria, examples and counterexamples, and can be invoked explicitly in an agent 〔2026-08-31-daily#17〕.
- **Let the model build up rules from reviews**: part of one member's Coding Convention was summarized by the model itself from review comments 〔2026-08-24-daily#3〕.
- **Put in manual work before indexing**: in @Focused Swordfish's experience, even for your own know-how library, the step before indexing takes heavy manual effort, and that is what makes later agent retrieval work well 〔2026-07-17-daily#17〕.
- **Use a checklist when distilling chat logs**: @Lively Alpaca's extraction checklist is forward-looking judgments and mindset, concrete practices and failure patterns, and specific techniques 〔2026-07-27-daily#23〕.
- **Talk first, then write**: in @Calm Elk's experience, anything written in general terms is unreadable. If you first ramble at the AI for ten minutes with [voice input]({{ '/wiki/voice-input/' | relative_url }}) and then write, the result has flesh and blood 〔2026-05-08-daily#12〕.
- **Add guardrails when industry experience faces outsiders**: a member who imagined using a distilled agent to negotiate prices with suppliers warned that suppliers may not be willing to negotiate with an AI, the writing style needs to lose its AI flavor, and you need to define when a real person must step in: "you don't want the AI to place a 5M order for you halfway through the negotiation, do you?" 〔2026-10-17-daily#7〕.

## Timeline

| Month | Main developments |
|---|---|
| 2026-04 | Discussion of how teams can share Skills, with principles written as axioms and put into context 〔2026-04-23-daily#10〕 |
| 2026-05 | The daily-session + weekly-reflection routine is shared 〔2026-05-04-daily#2〕; "curse of knowledge" discussion 〔2026-05-26-daily#2〕 |
| 2026-06 | Distilled industry know-how judged junior, and the [Alpha/Beta]({{ '/wiki/alpha-beta/' | relative_url }}) framework is proposed 〔2026-06-27-daily#9〕; the 24 restaurant judgments are published 〔2026-06-28-daily#1〕 |
| 2026-07 | Satya Nadella's "reverse information paradox" 〔2026-07-12-daily#12〕; a member proposes distilling by mining sessions in bulk for failure patterns 〔2026-07-23-daily#16〕 |
| 2026-09 | The approach of distilling a Writing Skill from a few thousand correction records is introduced 〔2026-09-05-daily#10〕; debate over whether personal consolidation makes people better or more biased 〔2026-09-16-daily#1〕 |
| 2026-10 | The middle-layer "judgments + conditions" approach 〔2026-10-05-daily#5〕; debate over frontline experience as a moat 〔2026-10-11-daily#10〕; FDEs distilling domain experts 〔2026-10-17-daily#7〕 |
