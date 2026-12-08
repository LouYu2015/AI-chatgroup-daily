---
layout: wiki
title: Alpha/Beta Theory
wiki_id: alpha-beta
kind: concept
updated: 2026-07-30
permalink: /wiki/alpha-beta/
---

Alpha and Beta are investing terms: Alpha is the excess return from beating the market, and Beta is the return you get just by tracking it. In late May 2026, @Composed Hamster carried the pair over to using AI. Using only the best off-the-shelf tools is Beta; hacking on tools, studying prompts, and building [MCP]({{ '/wiki/mcp/' | relative_url }}) setups are all Alpha. And for most people, the results of all that tinkering are worse than simply waiting for the official tools to improve 〔2026-05-30-daily#1〕. The idea kept the group talking for several days. Several members offered conflicting definitions of Alpha 〔2026-06-01-daily#1〕〔2026-06-01-daily#3〕, and the daily digest covered an article that splits chasing Alpha into two kinds 〔2026-06-01-daily#4〕. In late June the framework ran into the discussion of how to hand industry know-how to AI 〔2026-06-27-daily#9〕. As of July 2026, the group has no shared definition of Alpha and is still split on whether it is worth chasing.

| Item | Details |
|---|---|
| What it means for AI | Beta: use out-of-the-box tools such as [Codex]({{ '/wiki/codex/' | relative_url }}) and [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) as they are; Alpha: modify tools yourself, tune prompts, bolt on add-ons 〔2026-05-30-daily#1〕 |
| Core claim | Most people who chase Alpha end up with lower real returns than Beta 〔2026-05-30-daily#1〕 |
| Main disagreements | Is Alpha skill, luck, or "making something different"? Is Beta following the crowd, or sticking to simple best practices? |
| Related topics | [Know-how distillation]({{ '/wiki/know-how-distillation/' | relative_url }}), [AI and careers]({{ '/wiki/ai-career/' | relative_url }}) |

## Core Questions

### Should you chase Alpha when using AI?

Bottom line: the original position is no, wait for the tools to improve; the opposing view is that most people try so little that a small effort already yields Alpha 〔2026-05-30-daily#1〕.

- **The Beta philosophy**: On May 30, @Composed Hamster said he never joins discussions about hacking on tools and just "quietly waits for Claude Code or Codex to get upgraded." He applies the same logic to credit cards: a no-annual-fee card with 2% cash back is Beta, while signing up for a pile of annual-fee cards to milk the freebies is Alpha, and "in the end it's the credit cards milking you" 〔2026-05-30-daily#1〕.
- **A ready-made example**: The same day, @Attentive Egret said he had planned to build a [skill]({{ '/wiki/skill/' | relative_url }}) for making slides, but lost the motivation after seeing how much [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }})'s slide-making had recently improved 〔2026-05-30-daily#1〕.
- **Programmers rating themselves**: On June 19, @Composed Hamster called himself a "beta programmer: I only use things that work out of the box, and if they don't, I'm gone." @I'll Be a Psionic Master posted his own version in the same format, only widening the scope to "extending tools through their documented interfaces." @Attentive Panda replied, "I'm a sigma programmer" 〔2026-06-19-daily#17〕.

### What exactly is Alpha?

Bottom line: three members gave four definitions; @Cautious Grizzly gave two of them, on different days.

| Definition | Who and when |
|---|---|
| Whatever the era is shortest of is Alpha; examples: buying [Nvidia]({{ '/wiki/nvidia/' | relative_url }}) and Tesla a few years ago, SanDisk and MU (Micron) last year | @Cautious Grizzly, May 30 〔2026-05-30-daily#1〕 |
| "Alpha is skill. Alpha is effort." It is also zero-sum: you have to beat most of the people doing the same thing | @Witty Rhino, June 1 〔2026-06-01-daily#1〕 |
| Alpha is often luck: pick the wrong field and no amount of good work captures this era's Alpha; right now the strongest Alpha belongs to model researchers and infra experts | @Cautious Grizzly, June 1 〔2026-06-01-daily#1〕 |
| Doing the same work as everyone else and grinding against each other is Beta; making something fundamentally different is Alpha, and that requires being able to see the structure | Ke Daibiao Lizheng, June 1 〔2026-06-01-daily#3〕 |

Ke Daibiao Lizheng starts from power-law distributions. In a power-law system the average is set by the outliers and has no ceiling, so investing's Alpha/Beta can't be applied to work as-is. The key ability for creating Alpha is seeing structure: "Only if you can see the structure of different things can you go beyond that structure. If you can't see the structure, all you can do is grind against others inside it." 〔2026-06-01-daily#3〕 He also shared Veritasium's [video](https://m.youtube.com/watch?v=HBluLfX2F_k&pp=iggCQAE%3D) on power laws and his own [video on three counterintuitive compounding formulas](https://youtu.be/4V8aNnJZAJw) 〔2026-06-01-daily#3〕.

### Why the Alpha from tuning tools doesn't last

Bottom line: an article covered in the June 1 digest splits chasing Alpha into Tweak and Build, and argues that a Tweak-type edge disappears as the tools evolve 〔2026-06-01-daily#4〕.

- **Tweak**: fine-tuning an existing system, such as editing prompts, studying credit card rules, or comparing tool configurations; the feedback loop is long and noisy 〔2026-06-01-daily#4〕.
- **Build**: putting up a new structure from scratch, such as writing a tool or designing a workflow; the feedback is short and clear, so you can iterate continuously 〔2026-06-01-daily#4〕.
- **Why the edge disappears**: the thing you are optimizing is itself evolving, possibly faster than you. The article's example is a carefully tuned Claude Code prompt that may stop working two months later after a model upgrade. Beta returns, by contrast, keep compounding 〔2026-06-01-daily#4〕.
- **Three tests for whether an Alpha is worth investing in**: can it accumulate for ten years or more; can the feedback separate ability from luck; is there a track record that can verify your comparative advantage. Only fields that pass all three are worth investing in, and you should keep just one or two 〔2026-06-01-daily#4〕.

### Where it meets know-how distillation

Bottom line: on June 27, @Composed Hamster turned the framework around: instead of having AI hunt for Alpha, tell AI what Beta is 〔2026-06-27-daily#9〕. For the full discussion see [Know-how distillation]({{ '/wiki/know-how-distillation/' | relative_url }}).

- **Beta is simple best practice**: in his view, taste and "know-how you can't put into words" are Alpha-leaning descriptions. Organize an industry's best practices and save them to disk, and AI can get far ahead, much like "eat three proper meals a day, sleep well, exercise well" 〔2026-06-27-daily#9〕. @Three Nurglings replied with an image saying "dollar-cost average into VOO" 〔2026-06-27-daily#9〕.
- **The other view: know-how can't be described**: the same day, Ke Daibiao Lizheng argued that know-how is at heart a felt sense. Quoting the Tao Te Ching ("the Tao that can be spoken is not the eternal Tao"), he said that "to truly understand know-how, you first have to accept that it can't be described, can't be articulated." He posted three articles from his Dynamic Quality series: [Dynamic Quality](https://www.superlinear.academy/c/posts/dynamic-quality), [Taste](https://www.superlinear.academy/c/posts/taste-quality) (the typical bad work of the AI era is "correct but not right"), and [Quality and AI](https://www.superlinear.academy/c/ai-resources/quality) (humans sense dynamic Quality; AI executes and scales static Quality) 〔2026-06-27-daily#9〕.
- **Why you need to tell AI**: an article discussed the same day argues that AI's default priors come from success stories on the public internet, not from the rent, margins, and cash flow of real businesses 〔2026-06-27-daily#9〕. Its case study is an exam-prep website: following AI's advice, it built a subscription for popular finance exams and made less than ¥100 in six months; after switching to a large number of long-tail exams with free access and ads, it earned about $15,000 a month in ad revenue 〔2026-06-29-daily#8〕.
- **What you distill is only good enough for Beta**: on June 28, someone used AI to extract 24 judgments from 102 restaurant-business livestream call-in videos. @80-HD rated them broadly consistent with the source videos but short on detail, usable only as a guiding framework. Where the discussion landed: this kind of distillation does little for Alpha and can only serve as Beta 〔2026-06-28-daily#1〕.

### Alpha/Beta in hiring and careers

Bottom line: the digest linked one startup's hiring method to the framework, and a late-July discussion applied it to day jobs versus side projects.

- **Splitting a candidate's track record**: Viktor, covered on May 31, is an AI coworker company that reached $15 million in ARR within 10 weeks. When hiring, its co-founder first works out how much of a candidate's past numbers came from the product and how much the candidate squeezed out personally. The digest saw this as echoing the previous day's discussion 〔2026-05-31-daily#8〕.
- **Day job vs side projects**: on July 30, @80-HD cited @Composed Hamster's earlier line "don't do extra work for your company." @Lively Alpaca corrected this: what he meant was that side projects should only be the kind that accumulate over the long term and that you can eventually hand off, and that doing your day job well is the real alpha or beta 〔2026-07-30-daily#17〕. This is @Lively Alpaca's paraphrase; the digest has no response from @Composed Hamster himself.

## Key Numbers

| Number | Meaning | Date | Source |
|---|---|---|---|
| 2% | Cash back on a no-annual-fee card, cited as the Beta of credit cards | 2026-05-30 | 〔2026-05-30-daily#1〕 |
| 7%, top 10 days | Buying the broad market returns about 7% a year, mostly from the 10 best trading days; take those out and you roughly break even (@Big Day in the Group's claim) | 2026-06-01 | 〔2026-06-01-daily#3〕 |
| Two to three months → almost none | From an investor interview episode by Ke Daibiao Lizheng: the window before consensus forms was two to three months in 2015, three to six months in 2024, and almost nothing in 2026 | 2026-06-10 | 〔2026-06-10-daily#9〕 |
| 102 videos | Source material for the restaurant know-how extraction, about 690,000 Chinese characters of transcripts | 2026-06-28 | 〔2026-06-28-daily#1〕 |
| Under ¥100 vs $15,000/month | Exam-prep site: subscription built on AI's advice vs long-tail exams plus ads | 2026-06-29 | 〔2026-06-29-daily#8〕 |

## Disagreements

### Chase Beta or chase Alpha?

- **Team Beta**: @Composed Hamster thinks most people who chase Alpha earn less in practice than Beta, and that someone whose life has piled up enough Beta "looks, to others, like a darling of the times" 〔2026-05-30-daily#1〕.
- **Alpha is there for the taking**: Ke Daibiao Lizheng thinks most people put far too little effort into things that matter, so "do just a little and there's plenty of alpha" 〔2026-05-30-daily#1〕.
- **The two can't be separated**: @Cheerful Penguin said "being able to pursue beta is itself a kind of alpha," and since Beta eventually ends, you have to learn when to get out. @Open-minded Grizzly said "finding the right homework to copy counts as alpha too." @Witty Dolphin thinks staying focused on Beta takes enormous discipline, and that people who always seem to catch Alpha look more like survivorship bias 〔2026-05-30-daily#1〕.
- **Not interested in comparing**: @I'll Be a Psionic Master thinks comparison never ends ("why didn't you mine crypto in 2010?") and that what you actually experience is what's real 〔2026-06-01-daily#1〕.
- **Temperamentally incapable**: @Warm Hippo said "asking me to be a bit more Beta is the same as asking me to die" 〔2026-06-27-daily#9〕.

### Is Beta just "following the crowd"?

On June 27, after @Breezy Raccoon explained the original investing meaning for members unfamiliar with the terms, @Composed Hamster added that Beta is not following the crowd but sticking to some simple best practice: "that's not even the crowd anymore" 〔2026-06-27-daily#9〕.

### Does "Alpha comes from skill" hold up?

- **@Witty Rhino**: Alpha is skill and effort, which is why it pays well and is hard. Returns on your time also compound: "Some knowledge compounds, but not all" 〔2026-06-01-daily#1〕.
- **@Cautious Grizzly**: partly agreed, but felt it "says nothing, a bit of a feel-good platitude"; Alpha is often luck too 〔2026-06-01-daily#1〕.

## Practical Takeaways

Each item comes from a specific claim in the group or an article it discussed, and each assumes different conditions:

- **Wait for official upgrades before deciding to build your own**: @Composed Hamster only uses out-of-the-box tools and switches when one doesn't work well 〔2026-05-30-daily#1〕〔2026-06-19-daily#17〕; @Attentive Egret dropped the slides skill because the official capability improved 〔2026-05-30-daily#1〕.
- **Tell Tweak from Build**: optimizations like tuning prompts and configs stop working as models are upgraded; put your effort first into new structures with clear feedback that keep accumulating 〔2026-06-01-daily#4〕.
- **Feed AI best practices and real data**: rather than asking AI for original insight, give it the industry's best practices and your own real business data, to offset its prior toward success stories 〔2026-06-27-daily#9〕〔2026-06-29-daily#8〕.
- **Separate the platform from the person when reading a track record**: when assessing others (or yourself), first work out how much of the numbers came from the product or the market and how much the person produced 〔2026-05-31-daily#8〕.

## Timeline

| Month | Main developments |
|---|---|
| 2026-05 | @Composed Hamster proposes the "Beta philosophy" of using AI, drawing supporters and opponents 〔2026-05-30-daily#1〕; the digest compares Viktor's hiring method to it 〔2026-05-31-daily#8〕 |
| 2026-06 | On June 1, two redefinitions appear (skill/zero-sum, and power law), and an article proposes the Tweak/Build split 〔2026-06-01-daily#1〕〔2026-06-01-daily#3〕〔2026-06-01-daily#4〕; at month's end the framework turns toward know-how distillation: "tell AI what Beta is" 〔2026-06-27-daily#9〕 |
| 2026-07 | The discussion extends to trade-offs between day jobs and side projects 〔2026-07-30-daily#17〕 |
