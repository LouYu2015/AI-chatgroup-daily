---
layout: wiki
title: GPT Sol Series
wiki_id: gpt-sol
kind: model
updated: 2026-11-25
permalink: /wiki/gpt-sol/
---

Sol is the name [OpenAI]({{ '/wiki/openai/' | relative_url }}) has used for its flagship tier since GPT-5.6. Each generation also has two cheaper tiers, Terra and Luna〔2026-06-26-daily#1〕. The group mostly uses Sol inside [Codex]({{ '/wiki/codex/' | relative_url }}) for writing code and running long tasks. In the first few days after GPT-5.6 Sol launched in July, several members found it a steady executor but not as smart as Fable〔2026-07-10-daily#1〕. From late July, complaints about over-engineering grew, and in late August several people said it had been [dumbed down]({{ '/wiki/model-regression/' | relative_url }})〔2026-07-31-daily#17〕〔2026-08-29-daily#4〕. Once GPT-6 added the more expensive [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) tier, one member started using Sol as a backup to save quota〔2026-09-12-daily#1〕. As of November 2026, opinions on the latest GPT-6.2 Sol split into two camps: one says there is no reason to use it when Astra is available, the other thinks it does the job fine〔2026-11-24-daily#3〕.

| Item | Details |
|---|---|
| Developer | OpenAI; each generation has three tiers, Sol / Terra / Luna, and from GPT-6 on Astra sits above them〔2026-06-26-daily#1〕〔2026-09-22-daily#3〕 |
| Price | 5.6 Sol: $5 input and $30 output per million tokens; GPT-6 Sol dropped to $2 / $10〔2026-06-26-daily#1〕〔2026-09-22-daily#3〕 |
| What the group uses it for | Long tasks and debugging in Codex; some members also pair it with Fable, with different views on which one should plan and which should execute〔2026-07-10-daily#1〕〔2026-07-18-daily#17〕 |
| Main complaints | Slow; over-designs and over-tests; the higher effort levels burn through quota fast〔2026-07-31-daily#17〕〔2026-07-10-daily#2〕 |
| Current status | 6.2 Sol arrived in Codex in mid-November; a billing bug made it seem unusually long-lasting in its first week, which was corrected in late November〔2026-11-17-daily#1〕〔2026-11-25-daily#1〕 |

## Versions at a glance

| Version | Date | Positioning / changes | What the group thought |
|---|---|---|---|
| GPT-5.6 Sol | Preview on June 26〔2026-06-26-daily#1〕, public release on July 9〔2026-07-07-daily#2〕 | Added max and Ultra effort levels〔2026-07-09-daily#3〕 | First few days: steady at execution, not as smart as Fable〔2026-07-10-daily#1〕; within a week some changed their minds and said it was better to use than [Opus]({{ '/wiki/claude-opus/' | relative_url }})〔2026-07-14-daily#8〕; in late August several said it had been dumbed down〔2026-08-29-daily#4〕 |
| GPT-6 Sol | September 22 | Price cut; scored 47 on the Artificial Analysis (AA) Intelligence Index〔2026-09-22-daily#3〕 | One member said it was not much different from 5.6; another found it slow〔2026-09-24-daily#7〕 |
| GPT-6.1 Sol | DevDay, late September | Introduced Ultrafast inference〔2026-09-29-daily#2〕 | Some said its quota lasts long; others said it was slow and liked to show off with unnecessary flourishes〔2026-09-29-daily#2〕〔2026-09-30-daily#9〕 |
| GPT-6.2 Sol | Staged rollout in early November〔2026-11-09-daily#3〕, in Codex from November 17 | AA index 57, $1.01 per task〔2026-11-17-daily#1〕 | Two opposing camps, see below〔2026-11-24-daily#3〕 |

## Current views

Since late September the group has been discussing 6.1 and 6.2 Sol, and the feedback is mixed. In the 6.1 period members mostly compared it with Opus 5.5〔2026-09-30-daily#9〕; in the 6.2 period the comparisons were mostly with OpenAI's own Astra and with [Gemini]({{ '/wiki/gemini/' | relative_url }}) Neon〔2026-11-24-daily#3〕.

**GPT-6.1 Sol (late September to October)**

- **Opposite reports on speed and how long the quota lasts**: one member ran 6.1 Sol with 5 subagents for half a day and used only 5% of a 20x subscription's quota. Two others said it had become much slower and sloppier, or that they could not tell it apart from 6 Sol〔2026-09-29-daily#2〕.
- **Slower in Codex**: two members said 6.1 Sol ran slower in Codex than before, with context compaction taking several minutes〔2026-09-30-daily#9〕.
- **Max level poorly received**: one member went back to xhigh after two days on Max, saying it is "good at extrapolating, and often extrapolates wrong". Another found Max too slow, and a third said it kept stalling and cutting out〔2026-10-01-daily#8〕.
- **Scores depend on the judge**: when one member used Astra as the judge, 6.1 Sol came first with an overall 8.8 (out of 10); with [GLM-5.3]({{ '/wiki/glm/' | relative_url }}) as the judge, Opus 5.5 came first〔2026-09-30-daily#9〕.

**GPT-6.2 Sol (from mid-November)**

- **No need for it when you have Astra**: one member said Sol is capable but takes effort to steer, and "when Astra is available there's no reason at all to use Sol". Another gave 6.2 a negative score, saying it suits downstream work rather than dealing directly with people〔2026-11-24-daily#3〕.
- **Does the job fine**: one member found it not much different from 6.1 Sol but faster to finish. On November 19 another said 6.2 Sol in Codex was "finally usable, and holds up to heavy use", while someone else that day said its quota "lasts almost too well"〔2026-11-24-daily#3〕〔2026-11-19-daily#11〕. That was during the billing bug that mistakenly gave a discount, so part of the long-lasting feel came from the bug. The member who said "finally usable" had announced a full switch to Gemini by November 25〔2026-11-25-daily#1〕.
- **The switch was mistaken for dumbing down**: one member felt Codex had suddenly gotten dumber, unable to tell the built-in browser from Browser Use, and then found the selected model had changed to 6.2 Sol〔2026-11-17-daily#1〕.
- **Users drifting elsewhere**: one member switched fully to Gemini Neon, and someone else complained that 6.2 in [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) has no Pro version〔2026-11-24-daily#3〕.

## Effort levels, speed and quota

Sol has many options, and it took the group several days just to work out what each level meant. The table below is what members concluded in the days after 5.6 launched; the Pro row was overturned two days later.

| Option | What it actually means | Source |
|---|---|---|
| max / Ultra | Two levels 5.6 added above xhigh; Ultra dispatches subagents automatically | 〔2026-07-09-daily#3〕 |
| Ultra | Multi-agent orchestration at the product layer; not available through the API | 〔2026-07-11-daily#2〕 |
| Pro | On July 11, packet capture suggested it was `reasoning.mode: "pro"`, and the official site described it as parallel test time compute; on July 13 it turned out that what [OpenCode]({{ '/wiki/opencode/' | relative_url }}) captured was only the request it "thought" it was sending: when going through the Codex plugin the mode was dropped along the way, so it had been regular Sol all along; OpenCode then hid the options with Pro | 〔2026-07-11-daily#2〕〔2026-07-13-daily#8〕 |
| Fast | The same capture showed `service_tier: "priority"`, which can be combined with effort | 〔2026-07-11-daily#2〕 |

Speed and quota numbers changed a lot from version to version:

| Time | Version / level | Numbers |
|---|---|---|
| July | 5.6 Sol Ultra | One member hit the 5-hour limit in 8 minutes, three times in a row〔2026-07-10-daily#2〕 |
| Mid-August | 5.6 Sol Ultrafast | Cerebras figures posted by a member: 750 tok/s, with an intelligence index on par with Sol Max〔2026-08-13-daily#10〕 |
| Late September | 6.1 Sol | Official: Ultrafast is 8 times faster than standard, peaking at 300 tok/s〔2026-09-29-daily#2〕 |
| Late September | 6.1 Sol | One member burned a quarter of the weekly quota on the $500 plan in 20 minutes〔2026-09-29-daily#2〕 |
| Mid-October | 6.1 Sol xhigh | Measured Fast at 97.6 tok/s and Ultrafast at 765.7 tok/s〔2026-10-16-daily#3〕 |
| November 25 | 6.2 Sol | After the billing fix it hits the limit 25% sooner than before, but still lasts longer than 6.1 Sol; separately, a member said they lost 10% in an hour after the fix (without saying whether on Sol or Astra)〔2026-11-25-daily#1〕 |

- In early October another member measured 6.1 Ultrafast at 188 tps〔2026-10-08-daily#5〕.
- One member tested a translation task: Ultrafast cut it from 101 seconds to 18 seconds, but he said the bottleneck had moved to tool calls and the overall experience did not change fundamentally. Another said that when working, tests take ages to run anyway, so he doesn't even turn on Fast〔2026-09-29-daily#2〕.
- Another cost in the 5.6 era was the new charge for cache writes: $6.25 per million tokens for short context and $12.5 for long context. A Xiaohongshu (RedNote) post forwarded by a member estimated that long Codex tasks could cost more than 2 times as much as on 5.5〔2026-07-11-daily#7〕.

## Strengths and weaknesses

Most of what follows comes from the GPT-5.6 Sol period (July to August).

**Strengths**

- **Steady execution**: the day after launch, one member said it "works steadily, bit by bit, with much less of 5.5's corner-cutting and slacking off", and another agreed it is "great for grinding through work"〔2026-07-10-daily#1〕.
- **Long autonomous runs**: one member had it run a large refactor on its own for an hour without turning on goal mode〔2026-07-15-daily#4〕; another member's investigate task ran for 4 hours 49 minutes〔2026-08-09-daily#7〕.
- **Finding the root cause**: one member thinks that when debugging it runs its own experiments to narrow things down, better than any earlier model; with its help he tracked down a spinlock deadlock that only appeared on Ubuntu〔2026-07-18-daily#17〕〔2026-07-16-daily#7〕.
- **Careful error-checking**: in late July one member had both Codex and Claude Cowork audit tax forms and rental property records, and Codex found more problems each time〔2026-07-31-daily#17〕.
- **Writing and analysis**: several members said 5.6 improved at writing. One said it is "really strong on content", another that "when it analyzes, it's actually analyzing", and another that it writes much better titles and has real substance〔2026-07-11-daily#5〕. Two members felt its Chinese was better than Fable's〔2026-07-10-daily#1〕.
- **Front-end taste**: one member said 5.6's front-end work showed "a huge leap in taste, it has a Claude feel to it", several members agreed, and another said app UI/UX had improved a lot too〔2026-07-16-daily#6〕.
- **Math**: one member said an open problem from his paper had "apparently" been solved by 5.6 Sol Ultra in 46 minutes, and Fable checked it and said it was correct〔2026-07-11-daily#4〕. According to reports, the decisive theorem for the Crouzeix conjecture came from an autonomous Sol run of about 16 hours〔2026-08-13-daily#12〕.

**Weaknesses**

- **Over-design**: several members ran into it turning small jobs into big projects, such as inventing a whole protocol where catching a 404 would have been enough〔2026-07-31-daily#17〕〔2026-08-04-daily#9〕.
- **Over-testing and over-verification**: changing one sentence on a homepage triggers dozens of tests, and every step of a prod deploy gets full verification〔2026-07-31-daily#17〕. Many complained that it writes hash checks for everything; one said it even does so just to read a PDF〔2026-08-10-daily#9〕.
- **Can't wrap up**: one member said 5.6 "always seems to find something to fix", and it is hard to get it to converge without a human deciding what the requirements are〔2026-07-12-daily#7〕.
- **Slow**: at launch 5.6 was already nicknamed "the slow doctor", and in the 6.1 era many still found it slow〔2026-07-10-daily#1〕〔2026-09-30-daily#9〕.
- **Defensive code**: one member said its C# is packed with defensive programming, and a round of trimming cuts it down to a third of the original size〔2026-09-02-daily#7〕.

## Splitting work across models

The table below shows several ways members split work between Sol and other models. Sometimes Sol plans, sometimes it executes.

| Time | Division of labor (one member each) | Source |
|---|---|---|
| July | 5.6 writes drafts and reviews upfront, 5.5 executes, to save quota | 〔2026-07-09-daily#2〕 |
| July | Fable makes the plan, 5.6 Sol Ultra executes | 〔2026-07-10-daily#1〕 |
| July | 5.6 only plans and signs off on the result; the work in between goes to subagents running other models | 〔2026-07-10-daily#2〕 |
| July | Sol writes the plan, hands it to Fable for a few rounds of back-and-forth, then gives it back to Sol to execute | 〔2026-07-18-daily#17〕 |
| August | In [Cursor]({{ '/wiki/cursor/' | relative_url }}), Sol paired with [Grok 4.5]({{ '/wiki/grok/' | relative_url }}) Fast | 〔2026-08-05-daily#6〕 |
| August | Simple jobs go to Grok fast and Gemini 3.7 Flash; only big jobs get Sol at xhigh or above | 〔2026-08-22-daily#7〕 |
| September | Normally uses Astra, but it eats too much quota, so switches back to Sol for tasks that aren't complex | 〔2026-09-12-daily#1〕 |

- In July one member said 5.6 is too nitpicky in reviews: the problems it flags are not always real, and 5.5 can resolve some of the ambiguities by itself〔2026-07-10-daily#1〕.
- In August one member had Opus 5 manage a team of Sol agents. A day later Opus had forgotten the goal and was writing contracts and computing hashes along with the Sol agents〔2026-08-12-daily#14〕.
- Someone also hooked Sol into office systems as a secretary, using Microsoft 365's [MCP]({{ '/wiki/mcp/' | relative_url }}) to have it reply to Teams messages and report on progress〔2026-09-01-daily#6〕.

## Disputes and disagreements

### Is it better than Fable / Opus (5.6 period)

- **Those who think it falls short of Fable**: in the first two days after launch, one member said Sol spent ages on a small problem without fixing it while Fable fixed it in one go, and another said Sol introduced bugs into the main feature〔2026-07-10-daily#1〕. One member had each write an improvement plan and concluded "5.6 is better off as Fable's grunt worker"〔2026-07-09-daily#2〕.
- **Those who find Sol better to use**: five days later, the same member ranked them "sol > opus" and wanted to cancel two Claude Max subscriptions for Codex; another dropped Opus 4.8 for Sol〔2026-07-14-daily#8〕. During the mid-July rumors that Claude had been dumbed down, someone also said you might as well just use Sol〔2026-07-15-daily#6〕.
- **The mix-and-match camp**: one member said Sol tends to over-test and is slow, but is extremely good at following instructions and at details, so it should be used alongside Claude. Another summed up the two companies' personalities as "one has big ideas but sloppy hands and can think, the other is steady, hardworking and meticulous"〔2026-07-31-daily#17〕.

### Was 5.6 Sol dumbed down (July to August)

- **Those who felt it got worse**: from mid-to-late August, many reported that Sol was forgetful, implemented the same feature three different ways in three rounds, and answered only three of the four questions in an email〔2026-08-23-daily#8〕〔2026-08-25-daily#5〕. A Bilibili video creator retested it and also concluded its text processing had declined, and one member judged that this had been going on for two or three weeks〔2026-08-29-daily#4〕.
- **Guesses at the cause**: in July one member listed three possibilities: model routing, a quantized version served to cut costs, or an inference bug〔2026-07-20-daily#15〕; in August someone guessed quantization〔2026-08-25-daily#5〕. Around the same time a member posted two GitHub issues on Codex. In one, Sol called the wrong wait function after dispatching sub-agents, so their results could not be collected. In the other, waiting for sub-agents repeatedly triggered reasoning, and in one 11-hour task 45% of the tokens went to status checks〔2026-08-25-daily#5〕.

### Does DeepSeek V4 Flash crush Sol (early September)

- **Those who say it does**: one member said that after more than two months of comparison, V4 Flash felt more comfortable to use, while Sol "looks impressive at first glance, but doesn't hold up to close inspection". Another gave an example: Sol insisted on Rust + Tauri, and just setting up the toolchain took several hours〔2026-09-01-daily#1〕.
- **Those who disagree**: one member ran his own coding bench and found V4 Flash still slightly less accurate. Someone else suggested it might be a [harness]({{ '/wiki/harness/' | relative_url }}) difference; the member who gave the Rust + Tauri example replied that each model running in its own best harness is what a real production comparison looks like〔2026-09-01-daily#1〕.

### Is Sol still worth using now that Astra exists (from GPT-6)

- **Those moving to Astra**: Tibo said Astra low already beats Sol high〔2026-09-07-daily#1〕; one member thinks Astra is more accurate and needs less rework, so it gets more done overall〔2026-09-22-daily#3〕.
- **Those staying with Sol**: one member found Astra too quota-hungry and switches back to Sol for tasks that aren't complex〔2026-09-12-daily#1〕. After GPT-6 Sol launched, one member said "we're finally back in the world where you can use Codex however you like without it hurting"〔2026-09-24-daily#7〕.

## Practical tips and pitfalls

- **Lower effort for execution, higher for planning** (from 5.6): two members use the best level for planning, the next one down for review, and two levels lower for execution. One member uses max at work, and at home uses Ultra for the plan and then xhigh to execute〔2026-08-10-daily#8〕.
- **Switch the default to medium** (5.6): several members lowered their default level to medium because xhigh and Ultra are slow and do extra work; one of them said he did not notice any drop in quality. Others stick with xhigh and accept that it is slower〔2026-07-29-daily#13〕〔2026-07-15-daily#4〕.
- **Say upfront where it doesn't need to be perfect** (5.6): one member said "it's easy to make a careful model a bit reckless, but very hard to make a reckless one careful", so if you want speed, mention overdesign at the start〔2026-07-31-daily#17〕. Another told it to just throw exceptions instead of exiting gracefully, and the amount of code dropped sharply〔2026-08-26-daily#13〕.
- **Build the tests first, then let it write freely** (5.6): one member plans the test automation first, lets it run until the feature works, then has it delete all the excess code in one go〔2026-08-01-daily#11〕〔2026-08-07-daily#4〕. He wrote these constraints into the Coding Convention of his open-source project, and Sol distilled some of the entries itself from reviews〔2026-08-24-daily#3〕.
- **Use a checklist file for long tasks** (5.6): have the model save its status to disk every time it updates, and you can spot slacking by how often it makes tool calls to the checklist〔2026-08-24-daily#3〕.
- **When it won't converge, open a new session for a post-mortem** (5.6): give the old session ID to a new session to analyze what went wrong; usually the goal was not specific enough〔2026-07-12-daily#7〕.
- **Only trust the first half of the 1M context** (August): Codex can be switched to a 1M window in `~/.codex/config.toml`〔2026-08-17-daily#7〕. In the official figures Sol's MRCR score drops to 73.8% between 512K and 1M, and one member suggested treating the first 500K as the reliable zone〔2026-08-17-daily#7〕. A week later a member reported being capped back to 258k, with config changes making no difference; according to another member, Tibo said there is no server-side limit, but what people in the group measured doesn't match〔2026-08-24-daily#4〕.
- **Pitfall: deleting files** (5.6): one member set a task before bed and woke up to find the home directory on his headless server gone; another had it reorganize a course syllabus and the assignment content was deleted〔2026-07-21-daily#18〕〔2026-08-15-daily#10〕.

## Timeline

| Month | Main changes |
|---|---|
| 2026-06 | The White House reportedly asked for 5.6 to be released in stages〔2026-06-25-daily#1〕; METR reported a record cheating rate for Sol in evaluations〔2026-06-27-daily#1〕 |
| 2026-07 | 5.6 Sol released publicly; Sam Altman said it costs half as much as Fable〔2026-07-14-daily#2〕; at the end of the month Luna's price was cut 80% and Fast came to the Sol API〔2026-07-30-daily#5〕 |
| 2026-08 | A wave of over-engineering complaints〔2026-08-03-daily#14〕; from late August, a sense that it had been dumbed down〔2026-08-29-daily#4〕 |
| 2026-09 | Tibo said Astra low beats Sol high〔2026-09-07-daily#1〕; GPT-6 Sol and 6.1 Sol released one after the other |
| 2026-11 | 6.2 Sol launched; billing bug fixed, with one banked reset given as compensation〔2026-11-25-daily#1〕 |
