---
layout: wiki
title: Fake Work
wiki_id: fake-work
kind: concept
updated: 2026-10-28
permalink: /wiki/fake-work/
---

Fake work means substituting visible activity for value that is hard to measure: lots of documents, reports and dashboards get made, yet the real outcome gets no closer 〔2026-08-28-daily#1〕. Complaints along these lines were already showing up in the group in July 2026, about coworkers and bosses using AI to mass-produce long documents nobody reads 〔2026-07-20-daily#14〕. In late August, Ke Daibiao Lizheng's article [How to Spot and Eliminate Fake Work](https://www.superlinear.academy/c/ai-resources/fake-work) gave the idea a name, and later discussions of vibe coding addiction, "10x output, all of it garbage" and students doing homework with AI were all read against it 〔2026-08-30-daily#12〕〔2026-09-01-daily#9〕〔2026-10-11-daily#9〕. As of October 2026, the main argument of his book *Feels Like Progress* is that AI first makes fake work more plentiful, then makes it worthless; the test is whether anyone downstream changes a decision because of the work 〔2026-10-21-daily#5〕. Related topics: [Cognitive Offloading]({{ '/wiki/cognitive-offloading/' | relative_url }}), [AI and Work]({{ '/wiki/ai-and-work/' | relative_url }}).

| Item | Details |
|---|---|
| Definition | Visible activity standing in for value that is hard to measure 〔2026-08-28-daily#1〕 |
| Relation to AI | Agents can take over chores, but they also multiply fake work 〔2026-08-28-daily#1〕 |
| How to tell | Ask: once this output exists, who will change which decision or action? 〔2026-08-28-daily#1〕〔2026-10-21-daily#5〕 |
| Main disagreements | Does it count as output if leadership can't see it; should you push back, or is "as long as the pay is fine" good enough 〔2026-09-01-daily#9〕 |
| Key texts | Ke Daibiao Lizheng's article and his English-language book *[Feels Like Progress](https://a.co/d/0ia9lXTd)*; a podcast episode he appeared on, [a conversation on Fake Work](https://www.xiaoyuzhoufm.com/episode/6ae1e359c96c8942ec13bb1f); a talk titled *Fake Work, Fake Learning* |

## Core Questions

### Will AI make fake work more or less common

Ke Daibiao Lizheng's article says AI amplifies fake work; his book goes further and says it first grows, then loses its value.

- **The article (late August)**: Drawing on his experience leading teams at a big tech company, the article quotes Paul Graham: the most dangerous way to waste time is not slacking off but doing fake work, because a bad choice can slip past your alarms as long as it looks like a virtue. On the AI side, agents can take over information-organizing chores such as CRM updates, meeting notes and expense reconciliation, but they also multiply fake work many times over. If an organization treats reports and meeting notes as progress, agents will just produce that "progress" faster 〔2026-08-28-daily#1〕.
- **The book *[Feels Like Progress](https://a.co/d/0ia9lXTd)* (October)**: 180 pages, compiled from six years of his Chinese-language talks and writing, first drafted with AI translation and then revised through 11 versions 〔2026-10-21-daily#5〕. Its central claim is that AI will not eliminate fake work directly. Instead it first makes fake work more plentiful, then makes it worthless. Reports, decks and code used to be expensive to produce, so their existence at least proved someone had spent time on them; now they can be generated in moments, and that guarantee is gone 〔2026-10-21-daily#5〕.

When the group discussed the article, he said he is strongly against fake work and the "fake effort" of pouring time into the wrong work, and that you would honestly be better off scrolling Douyin (the Chinese TikTok) or playing games 〔2026-08-28-daily#1〕.

### AI-made fake work seen in the group

The cases in the digests fall into two groups: long documents written to be looked at, and internal tools nobody uses.

| Case | When and source |
|---|---|
| A coworker generated documents dozens of pages long with Claude, asked people to review them, and even had Claude grade them. When reviewers turned him down he found someone else to sign off; things eventually went wrong and ended in an argument. The member telling the story felt this dragged down the whole team's efficiency | 2026-07 〔2026-07-20-daily#14〕 |
| Another member's boss sent out a document tens of thousands of words long every couple of days; everything in it looked correct, yet nobody could remember any of it | 2026-07 〔2026-07-20-daily#14〕 |
| Programmers at one company really were producing 10x more, but what they built was UIs, dashboards and apps for internal engineers that nobody touched apart from leadership looking at them for an hour or two a week (@Attentive Panda) | late 2026-08 〔2026-09-01-daily#9〕 |
| [Codex]({{ '/wiki/codex/' | relative_url }}) did a round of fake work for @Spirited Koala over a weekend, and was then downgraded to the $20/month plan | 2026-08 〔2026-08-28-daily#1〕 |

In the July discussion, @Calm Elk said hearing "I discussed this with AI" in a meeting puts him off, because the subtext is "look how well I use AI" and "if something goes wrong, the AI said so" 〔2026-07-20-daily#14〕.

### How to tell whether it's fake work

The test lies downstream, not in the effort or the form.

- **Keep asking until you hit a real change**: The article suggests repeatedly asking "what will be different once this work is done?" until you reach a real change. If output goes up tenfold and the real outcome gets no closer, the extra nine units are fake work 〔2026-08-28-daily#1〕.
- **Look at who changes a decision**: The book's version of the question is: once this thing exists, who should change which decision or action? It gives an example from the author's own career. He once wrote a 36-page analysis to the standard of an economics paper. Only one junior engineer read it page by page, and that engineer's only question was "so what should I do now?", which he couldn't answer. His director, starting from "who needs to know what", finished in half an hour an analysis he had estimated would take two weeks. The book argues that the most dangerous kind is diligent fake work: rigorous and complete, but not aimed at anyone's decision, so it never gets punished, only skimmed 〔2026-10-21-daily#5〕.
- **Watch out for grading yourself**: In July a member pointed out that most engineers at big and mid-sized companies never had accurate metrics tied to the business in the first place; they grade themselves, and AI just speeds up building promotion-bait projects 〔2026-07-20-daily#14〕. An example from the book: an anti-counterfeiting team's headline metric counted only the problem orders caught by its own model (on the order of a hundred thousand), so a better model would actually make the number look worse. Meanwhile, customers choosing "defective" when returning items numbered in the tens of millions, two orders of magnitude more 〔2026-10-21-daily#5〕.

### Why metrics produce fake work

The book cites Holmström and Milgrom's 1991 multitask model: if you reward only the measurable part heavily, effort flows there naturally, without anyone needing to cheat 〔2026-10-21-daily#5〕. The boundary the book draws is that proxy metrics are unavoidable, but they should be checked regularly against what customers actually do, and allowed to expire. It also gives the example of a team that hit both of its targets and still got a poor review: the retention target could not be attributed during the holiday season anyway, and a caveat everyone had verbally accepted in a meeting was later used to declare the result void. The author's conclusion is that when the scoreboard cannot tell effort from luck, metrics become a tool for people with power to announce decisions already made and make them sound like arithmetic 〔2026-10-21-daily#5〕.

### Fake work in learning

An October news report said that Wu Yanhui of the University of Hong Kong and colleagues traced 30 months of academic records for 26,811 secondary school students in a county in central China. After the students started using AI, their homework got faster and better, but their exam scores fell 〔2026-10-11-daily#9〕. @Mysterious Penguin connected this with the transcript of a talk, *Fake Work, Fake Learning*: education assumes "done means learned", AI breaks that assumption, and AI should be treated like a spotter at the gym rather than a forklift 〔2026-10-11-daily#9〕. More at [AI in Education]({{ '/wiki/ai-education/' | relative_url }}).

## Key Numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| 10x | Increase in programmers' output at one company, mostly internal tools nobody uses | late 2026-08 | 〔2026-09-01-daily#9〕 |
| 5–10 people → 2 | One member's estimate of how far outsourced work can be shrunk | 2026-09 | 〔2026-09-03-daily#10〕 |
| ~100,000 vs tens of millions | Example from the book: a self-graded metric vs the real signal from customer returns, two orders of magnitude apart | 2026-10 | 〔2026-10-21-daily#5〕 |
| −20% / −24% / −18% | Drop in students' scores after using AI: monthly exams (within 6 months), high school entrance exam, college entrance exam (gaokao) | 2026-10 | 〔2026-10-11-daily#9〕 |
| 36 pages vs half an hour | Example from the book: an analysis nobody could use vs the director's analysis built around a decision | 2026-10 | 〔2026-10-21-daily#5〕 |

## Debates and Disagreements

### If leadership can't see it, does it count as output

- **The "wrong direction" camp**: @Attentive Panda argued that the time should go into organizing data, writing CLIs, and building [skills]({{ '/wiki/skill/' | relative_url }}) and [MCP]({{ '/wiki/mcp/' | relative_url }}) servers, instead of using AI's speed to accelerate in the wrong direction 〔2026-09-01-daily#9〕.
- **The "real constraints" camp**: @Candid Dolphin said that if leadership can't see it, it doesn't count as output; @Lively Tiger suggested building a chat interface so leadership can just ask questions in a chat box 〔2026-09-01-daily#9〕.
- **The relaxed camp**: @80-HD's view was that it's all grunt work anyway, so as long as the pay is fine, take the time you save and slack off 〔2026-09-01-daily#9〕.

### Why bosses don't have to do fake work

@Optimistic Otter's explanation: whatever bosses don't like doing, they hand to employees 〔2026-10-28-daily#11〕. @80-HD drew this distinction: as an employee, someone else sets the problem and you solve it; to make money on your own, you have to set the problem yourself 〔2026-10-28-daily#11〕.

### Does vibe coding count as fake work

In late August the group reflected on vibe coding addiction, and the digest set that discussion side by side with the fake work article 〔2026-08-30-daily#12〕. @Easygoing Penguin said he vibe-codes at least 10 hours a day, often until 2 a.m.; Ke Daibiao Lizheng's take was that people can't stay idle because being idle forces them to face harder questions 〔2026-08-30-daily#12〕. In September @Steady Dolphin said that when you push many projects forward in parallel with AI, you still have to judge whether what you are doing is fake work, since a lot of "optimizations" are just nice to have 〔2026-09-06-daily#4〕. See [Vibe Coding]({{ '/wiki/vibe-coding/' | relative_url }}).

## Practical Approaches

From Ke Daibiao Lizheng's article, the podcast he appeared on, and specific suggestions from group members:

- **Delete first, then automate**: The core advice of an article on eliminating fake work that Ke Daibiao Lizheng shared in September; the cheaper useless work is, the more likely it is to live forever 〔2026-09-03-daily#10〕. The podcast episode he appeared on in October, [a conversation on Fake Work](https://www.xiaoyuzhoufm.com/episode/6ae1e359c96c8942ec13bb1f), likewise says to start by finding the processes that shouldn't exist at all 〔2026-10-28-daily#11〕.
- **Give the boss a short conclusion, not a thick pile of material**: The episode suggests a few sentences, one core recommendation and how confident you are, in place of dozens of pages 〔2026-10-28-daily#11〕.
- **Use AI to get non-core work to a passing 60 (out of 100)**: Save your energy for what matters more (same episode) 〔2026-10-28-daily#11〕.
- **Find a small loop with real business feedback**: You can do this without leaving your current job (same episode) 〔2026-10-28-daily#11〕.
- **Let AI read the long documents AI wrote**: For the boss's documents tens of thousands of words long, @80-HD's advice was to fight reading with reading; @Steady Dolphin uses his own meeting prep assistant to read the material before meetings and give him two or three points to raise 〔2026-07-20-daily#14〕.
- **Don't put off human acceptance checks**: @Do-Gooder Mao Yiren warned that if the task you hand over is big enough, AI will cut corners on whatever you didn't spell out 〔2026-08-28-daily#1〕.
- **Only one project a week**: @Mysterious Penguin's iron rule; when he pushes several at once, most of them get abandoned half-done 〔2026-08-30-daily#12〕.
- **No agents in the hour before bed**: Ke Daibiao Lizheng's prescription for vibe coding addiction 〔2026-08-30-daily#12〕.

## Timeline

| Month | Main developments |
|---|---|
| 2026-07 | Members complain about coworkers and bosses mass-producing long documents with AI 〔2026-07-20-daily#14〕 |
| 2026-08 | Ke Daibiao Lizheng's article gives the topic a name; vibe coding addiction is compared with it 〔2026-08-28-daily#1〕〔2026-08-30-daily#12〕 |
| 2026-09 | "10x output, all of it garbage"; "delete first, then automate" 〔2026-09-01-daily#9〕〔2026-09-03-daily#10〕 |
| 2026-10 | Extends to learning (the talk *Fake Work, Fake Learning*); Ke Daibiao Lizheng's book *Feels Like Progress* launches on Amazon; the podcast he appeared on offers a list of things to cut 〔2026-10-11-daily#9〕〔2026-10-21-daily#5〕〔2026-10-28-daily#11〕 |
