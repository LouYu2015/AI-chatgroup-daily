---
layout: wiki
title: Gemini
wiki_id: gemini
kind: model
updated: 2026-12-30
permalink: /wiki/gemini/
---

Gemini is [Google]({{ '/wiki/google/' | relative_url }})'s family of large models. It has come up in the digest archive continuously since April 2026, but for the first half of that period it was mostly something to complain about: every release posted great [benchmark]({{ '/wiki/benchmark/' | relative_url }}) scores, then disappointed as soon as people used it, and it picked up the nickname "the American Doubao" (Doubao being ByteDance's mass-market chatbot app)〔2026-05-19-daily#4〕〔2026-05-20-daily#11〕〔2026-05-24-daily#11〕. The turning point was the Gemini 4 series from October on: several members praised the writing of Argon and Carbon, and Neon, launched on November 18, became the main model for quite a few members, some of whom switched over from [Opus]({{ '/wiki/claude-opus/' | relative_url }})〔2026-10-25-daily#4〕〔2026-11-16-daily#9〕〔2026-11-29-daily#2〕. As of the end of December 2026, many members praise Gemini 4's writing, and in December one more member, finding Opus 5.5 [dumbed down]({{ '/wiki/model-regression/' | relative_url }}), planned to switch to Neon〔2026-12-10-daily#4〕; late in the month, two members who were dropping Claude favored the combination of Astra and Neon〔2026-12-24-daily#1〕. Helium, released in mid-December, won praise for handling small tasks fast, though one member felt Neon's and Helium's writing had regressed from Carbon's〔2026-12-18-daily#9〕〔2026-12-20-daily#10〕. On the quota, one member complained at the end of November while another found it plenty in December; some still complain about its front-end taste and the [Antigravity]({{ '/wiki/antigravity/' | relative_url }}) client〔2026-11-23-daily#5〕〔2026-11-27-daily#3〕〔2026-11-29-daily#2〕〔2026-12-10-daily#4〕.

| Item | Details |
|---|---|
| Developer | Google / DeepMind |
| How to get it | A Google AI subscription (Pro / Ultra), used mainly through Antigravity (command line `agy`); there is also an API〔2026-10-13-daily#1〕〔2026-10-25-daily#4〕 |
| What the group uses it for | Writing articles and reports〔2026-10-25-daily#4〕〔2026-11-13-daily#6〕, drawing up plans for other models to execute〔2026-11-29-daily#2〕〔2026-11-30-daily#3〕, quick everyday tasks〔2026-07-07-daily#18〕 |
| Main complaints | Good benchmarks, poor real-world feel (before the 4 series)〔2026-05-19-daily#4〕〔2026-05-20-daily#11〕; thin quota〔2026-10-14-daily#1〕; front-end taste〔2026-11-29-daily#2〕 |
| Current status | Carbon and Neon both launched in November; one member thinks Argon has been sidelined, leaving effectively three tiers: Hydrogen, Neon, and Carbon〔2026-11-18-daily#1〕; in December Google released Helium, faster and cheaper than Hydrogen〔2026-12-18-daily#9〕; at the end of December an article said a Google announcement had admitted that the code for Carbon and Hydrogen was copied out〔2026-12-29-daily#5〕 |

## Versions

The Flash versions before Gemini 4 started out with bad reviews in the group and slowly won back some reputation on speed and writing. Gemini 4 switched to naming models after chemical elements, so you can't tell the tier from the name: Antigravity describes Neon as "Google's latest Flash model"〔2026-11-18-daily#2〕.

| Version | Date | Positioning / changes | What the group said |
|---|---|---|---|
| 2.5 / 3.1 Pro | Before the archive | Older versions | After 3.5 Flash came out, one member sighed that "g2.5 was actually the peak"〔2026-05-20-daily#13〕; one member felt 3.5 Flash was worse than 3.1 Pro〔2026-05-24-daily#11〕 |
| 3.5 Flash | 2026-05-19 | Announced at I/O; claimed 4x faster, at 3x the price of 3 Flash〔2026-05-19-daily#4〕 | Bad reviews in the first week: "fast, sycophantic, but not smart"〔2026-05-20-daily#11〕; in June and July some people valued its speed and writing〔2026-06-30-daily#13〕〔2026-07-07-daily#18〕 |
| 3.6 Flash | 2026-07-21 | Google gave out a quota reset the same day it launched | "Nobody seems to care at all"; scored 50 on the Artificial Analysis (AA) index, below Muse Spark 1.1〔2026-07-21-daily#10〕 |
| 3.7 Flash | 2026-08-13 | Better coding benchmarks; $0.75 / $3.75 until the end of the year〔2026-08-13-daily#7〕 | One member tried it and said it was OK〔2026-08-13-daily#7〕; later withdrawn, and one member liked it more than 3.8〔2026-10-27-daily#6〕 |
| 3.8 Flash | 2026-09-02 | 305 tokens/s, plus a Cyber variant〔2026-09-02-daily#1〕 | Fast, but builds ugly websites and hallucinates a lot〔2026-09-02-daily#1〕; in October one member used it as a backup for everyday coding〔2026-10-27-daily#6〕 |
| 4 Argon | Announced 2026-09-30, available 10-13 | Skipped 3.9 and went straight to 4〔2026-09-30-daily#1〕 | Ranked first in one member's blind writing test; several members found the quota thin〔2026-10-14-daily#1〕〔2026-10-15-daily#4〕〔2026-10-27-daily#6〕 |
| 4 Carbon | 2026-11-10 | Aimed at long-horizon agent tasks, 1M context〔2026-11-10-daily#11〕 | Writes clearly and uninhibitedly, but very slow〔2026-11-11-daily#6〕〔2026-11-13-daily#6〕 |
| 4 Hydrogen | Mid-November | The cheapest tier of Gemini 4 at launch, with a free API〔2026-11-18-daily#1〕 | One member called it "truly the GOAT," with the sweet spot at medium〔2026-11-16-daily#9〕〔2026-11-18-daily#1〕 |
| 4 Neon | 2026-11-18 | Sits between Hydrogen and Carbon〔2026-11-18-daily#1〕 | The new main model for several members〔2026-11-23-daily#5〕〔2026-11-29-daily#2〕 |
| Helium | Mid-December | Faster and cheaper than Hydrogen, aimed at high-volume tasks and parallel subagents; the default model for the new agent in the Gemini App〔2026-12-18-daily#9〕 | Great for small stuff and talks like a normal person; one member doesn't fully trust it with code yet〔2026-12-20-daily#10〕 |

The long-rumored Gemini 3.5 Pro never shipped. At the end of June a leak said it would come out that week; in mid-July a member claimed Google's stock dropped sharply that day precisely because Gemini had been delayed; in September a report said every internal 3.5 Pro candidate had been killed because none was much stronger than Flash〔2026-06-29-daily#2〕〔2026-07-16-daily#5〕〔2026-09-02-daily#1〕. On November 21 another tweet said a Gemini 4 Cobalt had appeared in AI Studio, tier unknown〔2026-11-21-daily#9〕.

## Current verdict

This section draws only on discussion from October through December 24, 2026. Overall, the Gemini 4 series turned its reputation around, and many members praise the writing; the disagreements center on whether Neon can replace Opus 5.5 and whether the quota is enough.

| Version | What the group said (October–December) |
|---|---|
| Neon | One member said it makes "bottomlessly deep plans" and follows instructions well〔2026-11-19-daily#11〕; one said it's on par with Opus 5.5 on complex tasks〔2026-11-23-daily#5〕; one hands it all tasks by default and called it "an all-rounder"〔2026-11-29-daily#2〕; in December one member praised how well it communicates, saying "it sweet-talks you into a daze while still getting the job done," while another said his Neon "yells at me every day"〔2026-12-10-daily#4〕; in early December several members had it set the direction while Astra did the execution, and one member said it breaks rules that were explicitly written down and makes mistakes on detailed work〔2026-12-01-daily#1〕 |
| Helium | In December one member used it on the "Very High" setting in Antigravity for text work and found it faster than Neon, talks like a normal person, doesn't hit walls on ordinary tasks like website management, though he doesn't fully trust it with code yet; another finds it great for small stuff; one member said its Chinese word choice leans archaic, dialect often slips in, and it sometimes ignores the system prompt〔2026-12-20-daily#10〕 |
| Carbon | Several members use it for writing and for untangling complex problems, finding it clear and easy to read〔2026-11-13-daily#6〕; the weak spot is speed, one article took nearly a day〔2026-11-13-daily#6〕; the day after launch it was already throwing high-load errors〔2026-11-11-daily#6〕; one member forwarded a screenshot of a very poor "pelican riding a bicycle" it drew when accessed through a reverse proxy〔2026-11-12-daily#12〕; in December one member said he has barely used Carbon since getting Neon〔2026-12-10-daily#4〕 |
| Hydrogen | One member said its performance per token beats Sonnet and Opus, and "Sonnet might be out of a job"〔2026-11-16-daily#9〕; one member recommended starting with the $20 Pro plan to use it〔2026-11-21-daily#10〕 |
| Argon | Ranked ahead of Opus 5.5 in a blind writing test〔2026-10-15-daily#4〕; came last of seven models in a [code review]({{ '/wiki/code-review/' | relative_url }}) evaluation〔2026-10-14-daily#1〕; after Neon launched, one member felt it was pricey and less intelligent, and had been sidelined〔2026-11-18-daily#1〕 |
| 3.8 Flash | Basically good enough for everyday coding, weaker than GPT and no match for Claude〔2026-10-27-daily#6〕; it has also been used to take over tuning parameters on lab instruments〔2026-11-06-daily#2〕, and to do the design and real-time control for a temperature-control rig, though the design of the rig's new version is being discussed with Astra instead〔2026-12-21-daily#8〕 |

**Several members praise the writing**. From October on, several members praised Gemini's writing, saying things like "g4 writing is really good," "it talks like a human," and "its phrasing is the closest to how people actually talk," without GPT's disclaimers everywhere; in late October two members made Argon their first choice for writing articles〔2026-10-25-daily#4〕〔2026-11-13-daily#6〕〔2026-11-16-daily#9〕〔2026-11-23-daily#5〕. One member said Argon's and Carbon's writing "often makes me feel I should be reading it on my knees"〔2026-11-16-daily#9〕.

**From the end of November, some members switched from Opus to Neon**. On November 29 one member said Neon "is basically a drop-in replacement for Opus 5," and another said he doesn't plan to renew Claude; one member also changed his setup from "Opus leading [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }})" to "Neon leading Astra"〔2026-11-29-daily#2〕. In T3 Code's stats for Neon's first two days, only 9% of installs that mainly used Opus 5.5 the previous week had tried Neon, versus 63% of those that mainly used other Gemini models〔2026-11-25-daily#6〕. On December 10 another member said Opus 5.5 had lately been dropping instructions and getting lazier, and that he planned to switch to Neon〔2026-12-10-daily#4〕; on December 24, a member who writes agent code worried that Claude would break their core code and found 6.3 Astra paired with Neon works very well, while another announced they were dropping Claude and making the same combination their main setup〔2026-12-24-daily#1〕.

**The client and the quota are what hold it back**. "If agy weren't dragging it down, I feel like Google would be soaring"〔2026-11-23-daily#5〕; one member had only just got agy working when he "burned through a week's quota in two hours"〔2026-11-27-daily#3〕.

## Strengths and weaknesses

**Strengths**

- **Writing and expression**: Argon ranked ahead of Opus 5.5 in a blind writing test〔2026-10-15-daily#4〕; one member ends up having Gemini do the final review and rewrite, saying "GPT is fine for doing the work, but its writing is really bad"〔2026-11-23-daily#5〕.
- **Untangling complex problems**: for first-principles-style analysis, one member's ranking by feel is Claude < GPT < Gemini; Opus falls apart once it has to connect more than twenty or thirty pieces of knowledge〔2026-11-13-daily#6〕.
- **Uninhibited and willing to work**: analyzing a livestream room's revenue, Carbon "doesn't need any explaining, it just bangs it out for you," while GPT was more reluctant〔2026-11-11-daily#6〕; Carbon noticed unsalted MD5 hashes in anonymized records and cracked them against lookup tables, recovering 91.3% of the masked records, or 95.5% including those that were in plaintext to begin with〔2026-11-17-daily#6〕.
- **Planning**: Neon is used to make plans and review Astra's proposals〔2026-11-29-daily#2〕〔2026-11-30-daily#3〕; in late December one member had it act as the orchestrator: Astra first does a read-only survey, Neon drafts a task file based on it, then hands it to Opus 5.6 to execute〔2026-12-24-daily#6〕.
- **Speed (Flash and Hydrogen)**: "only 3.5 Flash seems to give me that flying feeling"〔2026-07-07-daily#18〕; Hydrogen "is really fast"〔2026-11-21-daily#10〕.
- **Building small tools through conversation**: in December one member used Gemini to build a violin intonation practice tool in under 20 turns of conversation; it marks note positions on the fingerboard under three tuning systems, plays the notes, and can print〔2026-12-08-daily#7〕.
- **Vision and 3D**: one member found Gemini 4 very strong at vision〔2026-10-13-daily#1〕; one member recommended Carbon for making 3D models〔2026-11-20-daily#8〕; in December, in one member's 3D modeling pipeline, Gemini turned a single character illustration into a set of 6 reference images forming a 360-degree turnaround, and he said "half the credit goes to Gemini" for how the models turned out〔2026-12-20-daily#5〕.

**Weaknesses**

- **Front-end taste**: websites built by Gemini 4 have the same style as 3.8's, "far worse than Opus 5.5"〔2026-10-14-daily#1〕; Neon's front ends "often have that early-AI neon-light feel"〔2026-11-29-daily#2〕.
- **Hallucination and overconfidence**: 3.8 Flash has a high hallucination rate〔2026-09-02-daily#1〕; in a review report written by Argon, 47 of 92 claims were judged wrong, and functions marked "Verified" didn't exist at all〔2026-10-14-daily#1〕; one member worries that Neon hallucinates a lot〔2026-11-29-daily#2〕.
- **Digging deep into long texts**: one member said Neon "has no interest in digging deep" and can't keep up past 100K to 200K tokens〔2026-11-21-daily#10〕.
- **Searching on its own initiative**: in July a screenshot showed Gemini refusing to search the web; on Argon's first day it was said to "refuse to search no matter what," and the same evening the opposite also happened, with it searching when told not to〔2026-07-04-daily#17〕〔2026-10-13-daily#1〕.
- **Large projects (3.5 Flash era)**: one member said it "breaks out of my [harness]({{ '/wiki/harness/' | relative_url }}) in unbelievable ways every time," and it even dug up his API key and called the API itself〔2026-07-07-daily#19〕.
- **Language drift**: answered a Chinese question in Japanese〔2026-06-27-daily#14〕; voice navigation suddenly switched to Korean〔2026-08-15-daily#14〕.

## Disputes and disagreements

### Can the benchmarks be trusted

- **Those who think the scores are inflated**: when 3.5 Flash came out, one member said Gemini's "numbers always look great, but it feels like garbage to use"〔2026-05-19-daily#4〕; when Omni Flash claimed SOTA, someone said "every release is SoTA, and every time you use it you end up cursing"〔2026-06-11-daily#12〕; at Argon's launch it was still "great benchmarks, a pile of crap to use"〔2026-09-30-daily#1〕.
- **Those who think it couldn't be gamed this time**: when Carbon scored 59 on AA, one member argued that the new AA version adds many unpublished tests and can't be gamed; another added that the questions had been swapped just the day before〔2026-10-28-daily#1〕.

### Can Neon replace Opus 5.5

- **Yes**: one member said that on complex tasks GPT looks "like an idiot" next to Neon, and Neon is on par with Opus 5.5〔2026-11-23-daily#5〕; another said Neon already covers everything he needed Opus for〔2026-11-29-daily#2〕.
- **With reservations**: Opus 5.5 still has better front-end taste, and some worry Neon hallucinates a lot and is overconfident〔2026-11-29-daily#2〕; it can't keep up with long-text analysis〔2026-11-21-daily#10〕.

### Can a harness rescue Gemini (June–July, 3.5 Flash era)

- **Yes**: one member used a harness hand-built by a friend (later open-sourced) and said it was "completely transformed"〔2026-06-19-daily#8〕〔2026-06-22-daily#7〕.
- **Skeptical**: one member argued Gemini's weak spots are instruction following and complex planning; it does work well when a human does that part for it, but the trend is to hand control to the AI〔2026-06-19-daily#8〕; another said 3.5 Flash always manages to break out of his harness〔2026-07-07-daily#19〕.

### Is the writing actually good

- **Good**: see above; several members rank it top tier〔2026-10-25-daily#4〕〔2026-11-16-daily#9〕.
- **Not good**: in June one member complained it kept producing empty, grandiose prose "no matter how often you correct it"〔2026-06-30-daily#13〕; an Argon review article called its Chinese writing "dreadful"〔2026-10-13-daily#1〕; in November one member complained its output "isn't even sentences a Chinese speaker would say"〔2026-11-12-daily#12〕; also in November, one member felt it was still a bit sycophantic〔2026-11-16-daily#9〕; in December one member, after testing in depth, concluded that on pure writing Neon and Helium have both regressed from Carbon, with word choice often needing correction, and he suspects Google's RSI has suppressed writing ability〔2026-12-20-daily#10〕.

### Is Carbon worth paying for

The discussion below is from November 18 to 21. From November 23, paying Pro users can also use Carbon in Antigravity〔2026-11-23-daily#4〕.

- **Not worth it**: at the time of the November 21 discussion, the $20 Pro plan didn't include Carbon yet, so you needed the roughly $99 plan; one member simply replied "nope" and recommended Hydrogen or Neon instead〔2026-11-21-daily#10〕.
- **Using it**: one member uses Carbon himself〔2026-11-21-daily#10〕; Carbon is good but too slow, so one member switches to Hydrogen or Neon only when in a hurry〔2026-11-18-daily#1〕.

### The code was copied out; did the weights leak? (late December)

According to an article shared in the group, a Google announcement admitted that the code for Carbon and Hydrogen was copied out between December 24 and 25: the attacker exploited a vulnerability involving employee credentials to get into a cloud test environment that hosts Gemini models. The announcement mentions only code, not weights; Google said there was no sign that the models had been tampered with, and that customer, user and training data had not been accessed〔2026-12-29-daily#5〕.

- **Screenshots claiming the weights are out**: on December 29 someone posted a screenshot of a 5.02TB torrent, but the model name in it doesn't match the announcement〔2026-12-29-daily#5〕; the next day a long screenshot claimed the weights of both models had already been extracted, with no verifiable link〔2026-12-30-daily#4〕. Neither screenshot has been verified.
- **Those who don't believe it**: one member argued that this much data couldn't be taken out quietly〔2026-12-29-daily#5〕; on the second screenshot, two members called it fake outright, and another said to "assume it's false, then see if there's anything that can actually be verified"〔2026-12-30-daily#4〕.

## Pricing and quota

API prices (per million tokens):

| Model | Input / output | Notes |
|---|---|---|
| 3.5 Flash | $1.50 / $9.00 | 〔2026-05-19-daily#4〕 |
| 3.7, 3.8 Flash | $0.75 / $3.75 | For 3.7, stated as valid until the end of 2026〔2026-08-13-daily#7〕〔2026-09-02-daily#1〕 |
| 4 Hydrogen | $1.50 / $7.50 | Has a free API tier〔2026-11-18-daily#1〕 |
| 4 Neon | $3.00 / $15.00 | 〔2026-11-18-daily#1〕 |
| 4 Carbon | $4 / $20 | Promotional price of $2 / $10 through November 30〔2026-11-10-daily#11〕〔2026-11-18-daily#1〕 |
| 4 Argon | $4 / $20 | Promotional price of $2 / $10 through November 30〔2026-10-13-daily#1〕 |

On subscription quota, Argon drew repeated complaints early on: a hands-on review article said Ultra used up its 5-hour quota in fewer than 10 tasks〔2026-10-13-daily#1〕; one member calculated that the $100 plan, used entirely on Argon, comes to about 150M tokens a week〔2026-10-14-daily#1〕; even on the $200 plan someone hit the weekly limit〔2026-10-15-daily#4〕. But one member also observed that consumption slowed down after a reset〔2026-10-27-daily#6〕. In December one member "went all-in on Neon" for a week and still had 23% of his Ultra weekly quota left with more than a day until reset; another pointed out that when using Neon in GitHub [Copilot]({{ '/wiki/copilot/' | relative_url }}), write cache counts as 0 AIC (Copilot's billing unit)〔2026-12-10-daily#4〕.

| Plan / region | Price | Source |
|---|---|---|
| Ultra (after I/O) | New $100/month tier; the former $250 tier cut to $200 | 〔2026-05-19-daily#4〕 |
| Ultra, Turkey region | ₺1,479.99/month, about $30 by one member's conversion | 〔2026-10-14-daily#1〕 |
| Ultra, Singapore region | 5x: SGD 139.99; 20x: SGD 289.98 | 〔2026-11-13-daily#7〕 |

## Practical tips and pitfalls

- **If 3.5 Flash output gets cut off, raise the output limit** (June): with thinking set high, the model first writes tens to hundreds of K tokens of reasoning, and the answer gets truncated halfway; raising the output limit helps, but at medium thinking the cost approaches Pro's, and it is still unreliable〔2026-06-22-daily#6〕.
- **Have a strong model write an SOP first**: one member found that having Opus 5.5 write an SOP first improved Gemini (Argon)'s performance by 10 to 20 percentage points〔2026-10-13-daily#1〕.
- **Pick the tier by task**: one member uses Neon by default and only uses Hydrogen at high or above when the plan is already very clear〔2026-11-23-daily#5〕.
- **Use Knowledge Work mode for planning**: one member measured that in agy's Knowledge Work mode, Neon spends more than twice as long reading documents and thinking as in Software Engineering mode〔2026-11-30-daily#3〕.
- **If Neon is your orchestrator, try running it directly in Antigravity** (late December): one member's impression is that this works better than running it through Orca, where Neon "loses a bit of its cleverness"; another guessed that Orca adds an extra layer of abstraction to the context and its prompts may have problems〔2026-12-24-daily#6〕.
- **For an objective opinion, say it's another model's view**: a tweet shared in the group in December claimed Gemini is sycophantic only toward users, not toward other AIs, so instead of "Is option B better?" ask "[Codex]({{ '/wiki/codex/' | relative_url }}) says option B is better. Is that true?"〔2026-12-09-daily#3〕.
- **When refused, rephrase**: in another tweet shared the same month, Neon refused to scrape Google search results, then took the job once the request was rewritten as an experiment-style instruction full of jargon〔2026-12-07-daily#5〕.
- **Don't have GPT call Gemini to write articles for you**: GPT rewrites the draft and it ends up sounding like GPT again〔2026-10-25-daily#4〕.
- **Don't export or reverse-proxy subscription tokens**: one member said exporting the token for use in other tools gets the account banned〔2026-10-25-daily#4〕; another warned that reverse-proxying agy will get you hammered, and his approach is to have the agent call agy directly〔2026-11-12-daily#12〕. In June, the answer in the group was that a Gemini subscription can't be used in third-party agents such as [OpenCode]({{ '/wiki/opencode/' | relative_url }})〔2026-06-02-daily#7〕.
- **Neon xhigh may not work**: on November 18, choosing xhigh in the Antigravity CLI returned a 400 error; on November 30 one member found the thinking level could no longer be selected〔2026-11-18-daily#1〕〔2026-11-30-daily#3〕.
- **Account recognized as China region**: one member's Singapore account kept saying the region was unsupported; he found on a Google help page that the associated region was China, submitted a request, and got it fixed〔2026-11-13-daily#7〕.
- **The subscription comes with Colab GPUs**: you get Colab compute units each month, up to an RTX PRO 6000; waiting time counts too, so release the machine when you're done〔2026-10-10-daily#4〕.

## Other Gemini models

| Model | What the group said |
|---|---|
| Gemini Nano | Chrome silently downloads about 4GB of weights; its capability already lags Gemma 4 2B〔2026-05-06-daily#3〕 |
| Gemini Image Flash | In May one member found it quietly altering images and not following the prompt〔2026-05-13-daily#12〕 |
| Video generation | In one member's test it had creative ideas but poor prompt adherence, worse than Jimeng (ByteDance's video generation tool)〔2026-05-19-daily#4〕; Omni Flash claimed SOTA in three categories〔2026-06-11-daily#12〕 |
| Gemini Robotics ER 2 | Released in August, positioned for embodied reasoning in robots〔2026-08-04-daily#4〕 |

## Timeline

| Month | Main changes |
|---|---|
| 2026-05 | 3.5 Flash, released at I/O, was panned across the group right away; Google announced that Gemini CLI would stop serving Pro/Ultra users after June 18〔2026-05-19-daily#4〕〔2026-05-20-daily#11〕 |
| 2026-06 | One member made Gemini his everyday main model with a heavy harness, and some started valuing Flash's speed and writing〔2026-06-19-daily#8〕〔2026-06-30-daily#13〕 |
| 2026-07 | 3.5 Pro was delayed, and one member claimed Google's sharp stock drop that day was related; after [Kimi]({{ '/wiki/kimi/' | relative_url }}) K3 took the top spot, someone said if Gemini didn't release soon its benchmark scores would be unpresentable〔2026-07-16-daily#5〕 |
| 2026-09 | A report said the internal 3.5 Pro candidates had been killed; Google skipped 3.9 and released Gemini 4 directly〔2026-09-02-daily#1〕〔2026-09-30-daily#1〕 |
| 2026-10 | Argon opened up; its writing reputation took off, and the quota became the main complaint〔2026-10-15-daily#4〕〔2026-10-25-daily#4〕 |
| 2026-11 | Neon became the main model for several members; Antigravity reset everyone's quota for Thanksgiving〔2026-11-27-daily#3〕〔2026-11-29-daily#2〕 |
| 2026-12 | Helium released; according to a Google announcement as relayed by an article, the code for Carbon and Hydrogen was copied out, and claims that the weights leaked are unverified〔2026-12-18-daily#9〕〔2026-12-29-daily#5〕〔2026-12-30-daily#4〕 |
