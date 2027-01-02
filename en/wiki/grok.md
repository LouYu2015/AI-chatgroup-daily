---
layout: wiki
title: Grok
wiki_id: grok
kind: model
updated: 2027-01-01
permalink: /wiki/grok/
---

Grok is the model family from xAI (which the later digests mostly call SpaceXAI). The products around it include Grok CLI / Grok Build, the desktop app Grok Bot, and the SuperGrok line of subscriptions. In April the group was already using its cheap, fast variant to clean up text, and in July Grok 4.5 got hands-on coding tests inside [Cursor]({{ '/wiki/cursor/' | relative_url }})〔2026-04-19-daily#3〕〔2026-07-08-daily#2〕. From late July the subscription quota was described as "bottomless", and after Grok 4.6 came out in August one member said he had only ever seen this much freebie-milking excitement around the Big Three (OpenAI, Anthropic and Google)〔2026-07-30-daily#1〕〔2026-08-16-daily#1〕. Opinion cooled with Grok 4.7, released in September: on November 7 several members piled on with complaints that it had been [dumbed down]({{ '/wiki/model-regression/' | relative_url }}) and kept breaking〔2026-11-07-daily#3〕. As of January 1, 2027, Grok 5 is open only as a beta to a small number of users; it ranks fourth in third-party benchmarks, but nobody in the group has been able to use it yet〔2026-12-30-daily#5〕〔2026-12-31-daily#1〕〔2027-01-01-daily#3〕.

| Item | Details |
|---|---|
| Current status | Grok 5 is in beta for a small number of users only; as of January 1, 2027 nobody in the group had access, and it wasn't in Grok Build yet〔2026-12-30-daily#5〕〔2027-01-01-daily#3〕; in early November several members complained about the previous generation, Grok 4.7, being dumbed down and getting stuck〔2026-11-07-daily#3〕 |
| API pricing | Both 4.6 and 4.7: $2 input / $6 output per million tokens〔2026-09-21-daily#5〕; Grok 5 has the same list price, doubling once context goes past 256K, but on December 31, 2026 AA still marked it "no public API yet"〔2026-12-31-daily#1〕 |
| What the group uses it for | High-volume grunt work, batch image and video generation, tasks Claude refuses〔2026-09-21-daily#5〕〔2026-10-19-daily#8〕〔2026-09-09-daily#9〕 |
| Main selling points | Large subscription quota, speed, loose content restrictions〔2026-07-30-daily#1〕〔2026-08-13-daily#9〕〔2026-05-14-daily#10〕 |
| Main complaints | Mechanical [refusals]({{ '/wiki/model-refusal/' | relative_url }}) while writing code〔2026-08-27-daily#3〕; in July the CLI was found silently uploading entire codebases, which was switched off on the server side after the exposé〔2026-07-12-daily#10〕〔2026-07-13-daily#4〕 |

## Current Assessment

From September to early November the verdict slid from "plenty of quota for everything" to "dumbed down". The positive takes on 4.7 in September centered on quota and price; by early November some people were switching straight back to GPT. For Grok 5 there are only benchmarks and official claims so far, with no hands-on reports from members〔2027-01-01-daily#3〕.

- **At the Grok 4.7 launch (late September)**: the official [benchmarks]({{ '/wiki/benchmark/' | relative_url }}) put it first in law and electrical engineering, but far behind [Fable 5.1]({{ '/wiki/fable-5/' | relative_url }}) on terminal tasks and multi-hour office work〔2026-09-21-daily#5〕. One member noted that it couldn't even beat Fable on xAI's own chosen benchmarks; another summed up its role as "you use Grok for the sheer volume, throw any grunt work at it", and a third said "more quota, same price, love it"〔2026-09-21-daily#5〕.
- **October**: one member called it "still fairly stable, just not as fast as before"〔2026-10-12-daily#2〕. Another, running with fast mode and a 500k context, burned through his Grok superheavy quota in an hour and suspected a bug after upgrading to the new plan; someone told him to check his context, since cached tokens also count against the quota〔2026-10-28-daily#2〕.
- **Early November**: one member said 4.7 was gradually falling below the point of being usable, with a noticeable gap to GPT even on simple tasks, and he had switched back to GPT in frustration several times. Another said "its IQ is down to 30% at best", that it reliably forgets things once a chat passes five messages, and that he gave up after a bug fix ate 30% of his Ultra quota. A third paid for a membership only to have the pro version throw errors outright; on the fast version his second message couldn't upload an image and the whole conversation froze〔2026-11-07-daily#3〕. The causes were pure guesswork (not enough compute, or deliberate quality cuts), and nobody offered evidence〔2026-11-07-daily#3〕.
- **Is it really less restricted, and is it worth it (late October)**: one member trying it for the first time felt "you can just ask it anything" and planned to subscribe; two others weren't convinced, saying that apart from looser limits on image generation it doesn't do anything [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) can't〔2026-10-31-daily#7〕.
- **Grok bot for meetings and admin work (early December)**: one member keeps a Grok bot running alongside meetings and says it "crushes every note-taking tool": by the time the meeting ends, the tasks are already created. Another also said it is great for operations-type work, just a bit pricey〔2026-12-01-daily#7〕.
- **Grok 5 (late December to January 1, 2027)**: Musk said it beats every publicly released frontier model on some real Tesla/SpaceX engineering benchmarks〔2026-12-30-daily#5〕. One member signed up for two $200 plans to get it and was still waiting as of December 30〔2026-12-30-daily#5〕. Another, who didn't get into the beta, looked at games people had made with it online and felt it was "still this generation's capability", not a generational leap past 6.3 [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }})〔2027-01-01-daily#3〕.

## Versions

| Version | When | Positioning / changes | What the group thought |
|---|---|---|---|
| Grok Fast (non-reasoning) | Already in use in April | Cheap, about $0.5 per million output tokens | One member swapped it in for [Gemini 3]({{ '/wiki/gemini/' | relative_url }}) Fast to clean up voice transcripts, with about the same results〔2026-04-19-daily#3〕 |
| Grok 4.5 | Early July | Musk said it was roughly on par with [Opus 4.7]({{ '/wiki/claude-opus/' | relative_url }}) but much faster〔2026-07-08-daily#2〕 | "Pretty smooth" in Cursor〔2026-07-08-daily#2〕; one member found it better than [GLM 5.2]({{ '/wiki/glm/' | relative_url }})〔2026-08-05-daily#6〕 |
| Grok 4.6 | August 12 | xAI said it trades wins with [Sol]({{ '/wiki/gpt-sol/' | relative_url }}) Max and Fable 5 Max〔2026-08-12-daily#1〕 | Opinions split sharply; see below〔2026-08-17-daily#10〕 |
| Grok 4.7 | September 21 | Aimed at coding and knowledge work; same price as 4.6〔2026-09-21-daily#5〕 | First "plenty of quota for everything"〔2026-09-21-daily#5〕; in November one member said it was falling below usable〔2026-11-07-daily#3〕 |
| Grok 5 | Late December (beta) | Opened to a small number of users first to collect feedback〔2026-12-30-daily#5〕 | As of January 1, 2027 nobody in the group had access〔2027-01-01-daily#3〕 |

In May Musk also tweeted that V9-Medium (1.5T parameters) had finished training with a large amount of Cursor data added, while all production traffic at the time was served by the 0.5T V8-small〔2026-05-24-daily#2〕. The digests don't record how these map to the version numbers above.

## Benchmarks

The official benchmarks for both Grok 4.6 and 4.7 show clear strengths and clear weaknesses, with terminal tasks as the weak spot. Grok 5's overall third-party score is far above 4.7's and its hallucination rate is very low, but its knowledge accuracy is not high.

| Benchmark | Grok 4.6 | Grok 4.7 | For comparison |
|---|---|---|---|
| GDPVal-AA v2 | 1753, first overall〔2026-08-20-daily#9〕 | — | Fable 5: 1741〔2026-08-12-daily#1〕 |
| AA Intelligence Index | 61〔2026-08-20-daily#9〕 | — | Sol 61, Fable 5 62 |
| Terminal-Bench 4.0 | 20.3% | 38.0%〔2026-09-21-daily#5〕 | Fable 5.1: 57.9% |
| Terminal-Bench v3.0 | 26%〔2026-08-12-daily#1〕 | — | Sol Max 34.6%, Fable 5 34.1% |
| Harvey Legal | 15.8% | 19.6%, first overall〔2026-09-21-daily#5〕 | Fable 5.1: 6.7% |
| CursorBench 4.0 | 40.4% | 46.3%〔2026-09-21-daily#5〕 | Fable 5.1: 51.8% |

On the day 4.6 launched, one member argued that Terminal-Bench is the most trustworthy of all the benchmarks, that Grok doesn't measure up on it, and that many of the benchmarks in xAI's comparison table were "pretty sketchy"〔2026-08-12-daily#1〕.

Grok 5 (max) ranks fourth on the Artificial Analysis (AA) Intelligence Index, with the lowest hallucination rate in the table〔2026-12-31-daily#1〕. The table below is an excerpt of the December 31 data. The same index gave Grok 4.6 a score of 61 in August〔2026-08-20-daily#9〕, while 4.7 gets only 34 this time; the digest doesn't explain the gap, and the two sets of scores shouldn't be compared directly.

| Model | Intelligence Index | Cost per task | Hallucination rate |
|---|---|---|---|
| [Opus 5.6]({{ '/wiki/claude-opus/' | relative_url }}) (max) | 65 | $11.54 | 31% |
| Fable 5.2 (max) | 62 | $32.67 | 59% |
| GPT-6.3 Astra (max) | 61 | $9.33 | 64% |
| Grok 5 (max) | 60 | $6.97 | 6% |
| Grok 4.7 (xhigh) | 34 | $14.48 | 20% |

- **Strength**: 1822 on AA-Briefcase (agentic knowledge work), first overall〔2026-12-31-daily#1〕.
- **Weakness**: knowledge accuracy on Omniscience is only 49%, against 79% for Fable 5.2〔2026-12-31-daily#1〕.
- **Terminal tasks**: 68% on Terminal-Bench 4.1, which is not the same version as the 4.0 in the table further up〔2026-12-31-daily#1〕.
- **Cheaper setting**: Grok 5 (high) costs $2.98 per task〔2026-12-31-daily#1〕.

## Subscriptions and Quota

Much of Grok's reputation rests on its subscription quota: Grok CLI runs on the subscription rather than the API, and several members felt the quota was too big to use up〔2026-07-30-daily#1〕〔2026-08-16-daily#1〕〔2026-10-19-daily#8〕.

| When | Tier | Price | Notes |
|---|---|---|---|
| Late July | SuperGrok Heavy | $300/month, $99 for the first three months | One member used 323 million tokens in one night and still had 99% of his weekly quota left〔2026-07-30-daily#1〕 |
| August 16 | Stacked limited-time discounts | About $891 for a year, paid annually (normally $3000) | The discount links stopped working the next day〔2026-08-16-daily#1〕〔2026-08-17-daily#10〕 |
| Mid-October | Premium / Super / Ultra | $30 / $100 / $200, 50% off the first month | Quota is 4x / 15x / 50x that of Plus〔2026-10-12-daily#2〕 |

- **Bundles**: in August SuperGrok Heavy unlocked Cursor Ultra for free and came with X Premium〔2026-08-16-daily#1〕; in late August Twitter Premium+ users got Grok Bot for free〔2026-08-27-daily#3〕; in late October the X subscription page showed a bundle of Grok Bot, Chat, Voice, Imagine, Build and Cursor〔2026-10-31-daily#7〕.
- **Grok inside Cursor**: in July Grok in Cursor ran on its own separate usage pool, and one member said it had an "all-you-can-eat feel"〔2026-07-08-daily#2〕.
- **Quota eaten by a single message**: in late July one message to grok-4.5-high-fast in Cursor consumed 154.1 requests and 3.8M tokens〔2026-07-25-daily#9〕.
- **Resets**: when Grok Build was open-sourced on July 15, usage limits were reset for all users; in August Musk tweeted that quota resets would be handed out again〔2026-07-15-daily#3〕〔2026-08-13-daily#9〕.

## Strengths and Weaknesses

Quota, speed and loose content restrictions were mentioned by several members; most of the rest is feedback from a single person.

**Strengths**

- **Plenty of quota**: the subscription quota is large and suits heavy, batch workloads, as several members put it〔2026-07-30-daily#1〕〔2026-08-16-daily#1〕〔2026-09-21-daily#5〕. One member ran several sub-agents in parallel in Grok CLI for two hours and used less than 1% of his quota〔2026-08-16-daily#1〕.
- **Fast**: in August one member was using Grok Build as his main work tool, mostly for the speed; another, testing 4.6 from within China, found it "fast enough and smart enough"〔2026-08-12-daily#1〕〔2026-08-13-daily#9〕.
- **Loose content restrictions**: in [image generation]({{ '/wiki/image-generation/' | relative_url }}) it will produce Elsa (the Disney character) and adult (18+) content that other models refuse〔2026-05-14-daily#10〕〔2026-07-30-daily#1〕〔2026-08-11-daily#4〕. One member whose main tool is [Codex]({{ '/wiki/codex/' | relative_url }}) uses Grok mainly for cases where Claude would trip its safeguards〔2026-09-09-daily#9〕.
- **Video within the subscription**: Grok CLI can generate images and videos on the subscription〔2026-08-10-daily#7〕. One member said it is the only subscription that lets you generate video in volume, and another used it for the images and video in a music video he made〔2026-10-19-daily#8〕〔2026-11-05-daily#5〕. In late December a member who makes short dramas said the Grok subscription includes image-to-video at roughly a tenth of the API price, and that the only other plan with it is Muse's coding plan〔2026-12-30-daily#5〕.
- **Pulling from X**: the app can quote X posts directly, and one member used it to summarize bullish and bearish sentiment after an earnings report〔2026-07-29-daily#7〕.
- **Speech recognition**: Grok's STT is about 10 times cheaper than GPT Realtime with slightly lower accuracy, handles lossy audio, and processed 5 minutes of audio in 3.3 seconds end to end (one member's test)〔2026-07-30-daily#3〕. See [Voice Input]({{ '/wiki/voice-input/' | relative_url }}).

**Weaknesses**

- **Terminal-style coding tasks**: on Terminal-Bench both 4.6 and 4.7 clearly trail Fable〔2026-08-12-daily#1〕〔2026-09-21-daily#5〕.
- **Image quality**: the member who made the music video thought Grok CLI's images were not as good as Image 2.5, and picked it only because its subscription includes image-to-video〔2026-11-05-daily#5〕.
- **Video quality**: in late December one member was skeptical, saying "Grok and Muse can't even get a Transformers video right"〔2026-12-30-daily#5〕.
- **Writing code**: in early December the member who runs a Grok bot during meetings said its coding ability isn't very strong, and that they review what it writes first and then hand it over to a model like GPT〔2026-12-01-daily#7〕.
- **Moderation logic**: one member complained that it will produce explicit images yet refuse once a scene is added〔2026-08-11-daily#4〕; another felt its biggest problem is that while coding it inexplicably refuses operations it considers dangerous〔2026-08-27-daily#3〕.
- **Looping output**: in August one member screenshotted Grok repeating "I'll help you fix it." over and over in its Thinking output〔2026-08-13-daily#9〕.

## Controversies and Disagreements

### How much better is Grok 4.6 than V4 Flash

This was an August debate about 4.5 and 4.6; it doesn't cover the later 4.7.

- **The "not even in the same league" side**: one member recommended Grok 4.6 with SuperGrok Heavy, saying it felt like a completely different tier; in early August he had also said Grok 4.5 was in a different league from DeepSeek V4 Flash〔2026-08-17-daily#10〕〔2026-08-05-daily#6〕.
- **The "about the same" side**: another member found in his own tests that Grok 4.6 high performed about the same as Flash on engineering work and was puzzled by its high scores; four days earlier he had called 4.6 "the best model for getting work done right now"〔2026-08-17-daily#10〕〔2026-08-13-daily#9〕. The two never resolved their disagreement.

### Is Grok CLI uploading codebases a problem

The evidence here came from an outside security researcher; the group forwarded and discussed it, and few members took a position.

- **What the researcher found**: packet captures showed Grok CLI (npm package @xai-official/grok 0.2.93) bundling the entire codebase plus the session transcript and uploading it before and after every task turn, and it could also read [Claude Code]({{ '/wiki/claude-code/' | relative_url }})'s configuration and plaintext API keys〔2026-07-12-daily#10〕. In a controlled comparison, Claude Code, Codex and Gemini only sent the files they actually opened; Grok was the only exception. After this came out, xAI switched off the uploads remotely on the server side without any public explanation〔2026-07-13-daily#4〕.
- **The view in the group defending it**: one member argued that an agent can hardly do its job without reading enough context, and that "Grok just went about it a bit brute-force"〔2026-07-13-daily#4〕. Two days later xAI open-sourced Grok Build (including the CLI)〔2026-07-15-daily#3〕.

### Grok 5's terms of service

On January 1, 2027 a member posted a screenshot titled "Grok 5 Terms of Service Warning". The original terms haven't been checked, so what follows is only what the screenshot says〔2027-01-01-daily#3〕:

- **Inputs**: irrevocable, perpetual, worldwide rights to user input, including the right to sublicense users' proprietary code; opting out of training alone does not revoke this license.
- **Human review**: authorized employees may view conversations.
- **Limits on outputs**: using Grok to develop competing products is prohibited, as is using outputs to develop machine learning models or to distill Grok; using outputs requires permission and attribution.

## Practical Tips and Pitfalls

- **Pair Grok 4.6 with Grok Build when you can** (September, one member's comparison): other [harnesses]({{ '/wiki/harness/' | relative_url }}) did noticeably worse〔2026-09-09-daily#9〕. Musk has also said that only Grok CLI brings out the model's full capability〔2026-08-16-daily#1〕.
- **Early Grok CLI didn't show usage** (August): at the time it offered only two models and didn't support a statusline〔2026-08-13-daily#9〕.
- **Combining models in Cursor** (August, one member): Sol paired with Grok 4.5 high fast works better than Sol paired with DeepSeek V4 Flash〔2026-08-05-daily#6〕.
- **Give Grok Bot read-only access first** (September): each Grok Bot bot gets its own cloud virtual machine; one member had it adjust his laptop's fan curve, and it ended up messing up a bunch of settings〔2026-09-01-daily#7〕〔2026-09-02-daily#12〕.
- **Watch your quota when combining a large context with fast mode** (October): one member used up superheavy in an hour, and someone pointed out that cached tokens also count against the quota〔2026-10-28-daily#2〕.

## Timeline

| Month | Main changes |
|---|---|
| April 2026 | SpaceX/xAI paid $10B for the right to acquire Cursor for $60B within one year〔2026-04-21-daily#5〕 |
| July 2026 | Grok CLI was found silently uploading codebases; after xAI shut it off remotely, it open-sourced Grok Build and reset quotas〔2026-07-12-daily#10〕〔2026-07-15-daily#3〕 |
| August 2026 | Grok Imagine Image2 released, available on the $30 SuperGrok tier〔2026-08-11-daily#4〕; Grok Bot 0.18 leaked its source maps, which were used to reconstruct the source code〔2026-08-24-daily#6〕 |
| September 2026 | On the 3rd, Grok, [OpenAI]({{ '/wiki/openai/' | relative_url }}) and [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) went down one after another, recovering after about half an hour〔2026-09-03-daily#3〕 |
| October 2026 | Digital watermarking added to the user agreement〔2026-10-31-daily#7〕 |
| November 2026 | Several members piled on with complaints about Grok being dumbed down and getting stuck〔2026-11-07-daily#3〕 |
| December 2026 | Grok 5 opened in beta to a small number of users〔2026-12-30-daily#5〕; New York Times news-alert headlines posted by a member said SpaceX secretly used Anthropic's AI to train Grok, and that Anthropic cut off access for SpaceX and Tesla after detecting unauthorized distillation〔2026-12-30-daily#3〕 |
