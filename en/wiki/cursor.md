---
layout: wiki
title: Cursor
wiki_id: cursor
kind: tool
updated: 2026-11-07
permalink: /wiki/cursor/
---

Cursor is an AI coding IDE. Besides hooking into outside models such as Claude and GPT, it has its own in-house Composer model series. The daily digests started mentioning it in April 2026. In April the talk was about one company's quota controls and SpaceX/xAI buying an option to acquire Cursor〔2026-04-15-daily#9〕〔2026-04-21-daily#5〕. In late May it was the newly released Composer 2.5 and Multitask Mode〔2026-05-18-daily#3〕〔2026-05-26-daily#4〕. In July several members were using subsidized [Grok]({{ '/wiki/grok/' | relative_url }}) and GLM 5.2 inside Cursor〔2026-07-08-daily#2〕〔2026-07-29-daily#8〕. In June SpaceX announced it would exercise the option and acquire Cursor〔2026-06-16-daily#5〕; at the end of August, according to what a member relayed, [OpenAI]({{ '/wiki/openai/' | relative_url }}) announced it would stop supplying models to Cursor〔2026-08-29-daily#1〕. As of November 2026 the group has said little new about Cursor itself. The most recent discussion was about using its built-in [image generation]({{ '/wiki/image-generation/' | relative_url }}) tool to illustrate a web novel〔2026-11-07-daily#4〕.

| Item | Details |
|---|---|
| Ownership | In June SpaceX announced it would exercise its option and buy Cursor in an all-stock deal〔2026-06-16-daily#5〕; in August reports said the deal could close as early as the following week and that the Cursor brand would gradually disappear〔2026-08-07-daily#6〕 |
| Billing (July) | According to one member, a plan hands you 30 days of quota up front, with no 5-hour or weekly caps〔2026-07-11-daily#16〕〔2026-07-29-daily#8〕; grandfathered old plans are billed per request〔2026-07-25-daily#9〕 |
| How the group uses it | In July several members ran Grok and GLM 5.2 in it〔2026-07-02-daily#13〕〔2026-07-08-daily#2〕; some get it issued by their company〔2026-04-15-daily#9〕 |
| Complaints, for example | Two members each once suspected that the model actually running was not the one labeled〔2026-05-11-daily#13〕〔2026-11-07-daily#4〕; in August a member complained that custom APIs are only open to paying users and can't be mixed with plan quota〔2026-08-28-daily#7〕 |
| Model supply | According to what a member relayed, OpenAI planned to cut off supply on 2026-11-12, with newer models (including [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }})) no longer offered; the digests have no follow-up on whether the cutoff went ahead〔2026-08-29-daily#1〕 |

## Current verdict

From September to early November there was only one usage discussion centered on Cursor, not enough for any new overall verdict. By late July a member was already wondering what Cursor was still needed for〔2026-07-29-daily#8〕; the late-August discussion focused on OpenAI cutting off supply and on limits to API access〔2026-08-28-daily#7〕〔2026-08-29-daily#1〕.

- **Built-in image generation (November)**: @Steady Dolphin used the GenerateImage tool added in Cursor 2.4 to illustrate a web-page version of a web novel, and felt the reading experience was "dozens of notches better"〔2026-11-07-daily#4〕.
- **Low image quota cost, questionable quality**: in the same session the quota consumption was surprisingly small. The changelog says the tool uses Nano Banana Pro, but he figured "if it really used that, the quota would have blown up," and after switching to agy the image quality was clearly higher. Another member guessed a diffusion model sits behind it and isn't billed by tokens〔2026-11-07-daily#4〕.

## Models and billing: verdicts by period

The models on offer in Cursor and its billing changed a lot over half a year, so each verdict should be read together with its period and model.

| Period | Model | Billing / usage | What the group said |
|---|---|---|---|
| April | Company edition, model not specified | One company gives each person $120 a month; going over $200 needs a department head's approval | A member complained that this treats overage as abuse to be policed〔2026-04-15-daily#9〕 |
| Mid-May | [Opus 4.7]({{ '/wiki/claude-opus/' | relative_url }}) | 20 million tokens burned on a single article | Neither quality nor speed felt like Opus; the model described itself as "Claude Opus 4.7 under the composer-2-fast framework," and he suspected he'd been "handed a Composer 2"〔2026-05-11-daily#13〕 |
| Late May | Composer 2.5 | At launch Cursor announced included usage would double within the next week〔2026-05-18-daily#3〕 | A member said it is much better than Composer 2 and he no longer needs to switch to Claude〔2026-05-20-daily#9〕 |
| Early July | GLM 5.2 | The same member first said "it's subsidized, you can burn through it"〔2026-07-02-daily#13〕, then later said it is charged as extra API cost, unlike Grok, which draws on the included usage〔2026-07-08-daily#2〕 | A member said that after his company cut quotas, his coworkers all switched to GLM〔2026-07-02-daily#13〕 |
| July | Grok 4.5 | Draws on the included usage and "seems to be all-you-can-eat" | A member called it "pretty smooth," on the same level as GLM 5.2〔2026-07-08-daily#2〕〔2026-07-11-daily#16〕 |
| July | Fable | Needs extra approval | According to one member it ignores Cursor's privacy settings and always stores conversations, so it basically has no chance in company editions〔2026-07-07-daily#21〕 |

**Composer 2.5's official benchmarks** (at launch on May 18): 69.3% on Terminal-Bench 2.0, against 69.4% for Opus 4.7 and 82.7% for GPT-5.5; 63.2% on CursorBench v3.1, below Opus 4.7's 64.8%〔2026-05-18-daily#3〕.

**Teams plan** (email of June 1): starting July 1, each Teams seat (still $40) gets a separate usage pool for Cursor's own models; a new Premium seat ($120/seat) offers 5x the usage; and the dashboard can show usage by model〔2026-06-01-daily#12〕.

## Typical uses

| Use | How | Source |
|---|---|---|
| Parallel development with Multitask | @Big Day in the Group used Composer 2.5 to merge 28 PRs in parallel in one hour, building an iOS [voice input]({{ '/wiki/voice-input/' | relative_url }}) app from scratch with no merge conflicts (May) | 〔2026-05-26-daily#4〕 |
| Comparing models | A member gave the same prompt to Composer 2.5 and to [Gemini 3.5]({{ '/wiki/gemini/' | relative_url }}) Flash in [Antigravity]({{ '/wiki/antigravity/' | relative_url }}): for browsing and building pages Gemini was faster but shallower; on fuzzy tasks the two were about even, with Gemini taking twice as long (May) | 〔2026-05-20-daily#9〕 |
| Phone access via the Cloud SDK | A member wrapped the Cursor Cloud SDK in a web server and connected it to a phone app (May) | 〔2026-05-01-daily#3〕 |
| Illustrating a web novel | GenerateImage plus a style lock, a character lock and reference images, one image per call (November) | 〔2026-11-07-daily#4〕 |

There was a side episode in that comparison: Composer 2.5 found a similar earlier project on its own and simply reused it, so the tester had to rerun the comparison to keep it fair〔2026-05-20-daily#9〕.

## Disputes and disagreements

### What is left of Cursor after the acquisition

- **xAI is buying the data**: in April a member argued that what xAI mainly wants is Cursor's data, to build a coding agent for Grok〔2026-04-21-daily#5〕; a report shared in August also listed Cursor's enterprise customers and real-world coding data as what props up its valuation〔2026-08-07-daily#6〕.
- **A new kind of acquisition**: in April a member saw this approach of first buying an option to acquire, in effect a "trial period," as a new model following the Character AI deal, where only the core team was hired away, and worried that it is getting ever harder for employees to benefit when a startup's value grows〔2026-04-21-daily#5〕.
- **The motive given in reports**: Grok's enterprise adoption in coding is only 7%, while Cursor has 50,000 enterprise customers and a million paying users〔2026-08-07-daily#6〕.
- **Impact on users**: @Composed Hamster worried that Cursor's coding plan would be folded into Grok Build, leaving one fewer standalone coding plan; that day's digest also noted worries in the developer community that Cursor would lose its model neutrality〔2026-08-07-daily#6〕.

### Why OpenAI cut off supply

On August 28 a member shared a post from Xiaohongshu (RedNote, a Chinese social app) saying OpenAI had ended its partnership with Cursor〔2026-08-28-daily#7〕. The next day @Innocent Raccoon filled in the story: the trigger was SpaceX's acquisition of Cursor, and OpenAI notified SpaceX that, using the longest notice period the contract allows, it would stop supplying models on November 12. As he relayed it, the statement said that based on its experience with Musk's companies breaching agreements, OpenAI could not be confident SpaceX would use its technology within the terms of service; Musk promptly hit back on X〔2026-08-29-daily#1〕. The day before, a member used the news to complain about Cursor's API restrictions: if it opened up free access to third-party APIs, it should be able to attract quite a few users〔2026-08-28-daily#7〕.

## Practical tips and pitfalls

- **Watch the request cost of different models (July)**: for @Big Day in the Group, Composer 2.5 cost 2 requests per message, while a single message to grok-4.5-high-fast ate 154.1 requests and 3.8M tokens〔2026-07-25-daily#9〕.
- **Upgrading refunds by the day (July)**: @Composed Hamster used up 30 days of quota on the $60 tier in about one day (roughly 2B tokens); when he upgraded to the $200 tier he got a little over $50 refunded, prorated by day〔2026-07-11-daily#16〕.
- **Old plans get Grok cheap (July)**: on July 25 @Big Day in the Group said Grok is also free on grandfathered plans〔2026-07-25-daily#9〕; on July 29 he added that on this old $20 plan, Grok 5 lets him use more than 20 times the plan's rated usage, and that when his credit ran out halfway through a task the day before, Cursor topped him up with $20 unprompted〔2026-07-29-daily#8〕.
- **The subsidy has limits**: Cursor grants quota a whole month at a time, but when asked whether it offers subsidies of dozens of times the price like Codex and [Claude Code]({{ '/wiki/claude-code/' | relative_url }}), the conversation suggested it can't match [Codex]({{ '/wiki/codex/' | relative_url }}), which was subsidizing nearly 100x that month〔2026-07-11-daily#16〕.
- **Where to find Multitask**: pick Multitask from the dropdown in Agent mode; prompts need no special changes〔2026-05-26-daily#4〕.
- **If you suspect routing, just ask**: in May a member pressed the model for its ID and got "Claude Opus 4.7 under the composer-2-fast framework"; another member joked "could it be that this just is Opus 4.7," and nothing was settled〔2026-05-11-daily#13〕.

## Timeline

| Month | Main changes |
|---|---|
| 2026-04 | SpaceX/xAI paid $10B for the right to acquire Cursor for $60B within a year〔2026-04-21-daily#5〕; Cursor published an article on its Agent [Harness]({{ '/wiki/harness/' | relative_url }}), and one commentary argued its underlying theme was evaluation-first〔2026-04-30-daily#4〕 |
| 2026-05 | Composer 2.5 released〔2026-05-18-daily#3〕; Multitask Mode launched〔2026-05-26-daily#4〕 |
| 2026-06 | SpaceX announced it would exercise its option to acquire Cursor, and models trained jointly by the two would be released on both Cursor and Grok Build〔2026-06-16-daily#5〕 |
| 2026-07 | [GLM 5.2]({{ '/wiki/glm/' | relative_url }}) added〔2026-07-02-daily#13〕; Jenny Wen left [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) to become Cursor's head of design〔2026-07-13-daily#5〕 |
| 2026-08 | Reports put the acquisition at $60 billion, closing as early as the following week, with Cursor to be merged into SpaceX AI〔2026-08-07-daily#6〕; a member analyzed how its desktop agent gives dynamic tools only a one-line hint and pulls the full schema only when needed, to avoid invalidating the KV cache〔2026-08-27-daily#6〕; according to what a member relayed, OpenAI planned to cut off supply on November 12〔2026-08-29-daily#1〕 |
| 2026-11 | Cursor 2.4's GenerateImage was used to illustrate a web novel〔2026-11-07-daily#4〕 |
