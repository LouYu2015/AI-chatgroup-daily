---
layout: wiki
title: Frontier Models
wiki_id: frontier-models
kind: hub
updated: 2027-01-01
permalink: /wiki/frontier-models/
---

This page compares the six closed frontier model lines the group uses most: Anthropic's Fable and Opus, OpenAI's GPT-6 Astra and Sol, Google's Gemini, and xAI's Grok. Over the period covered by the digest archive, one group member kept a tally of the model that "felt dominant" at any given time. It went from GPT-5.5 to Fable 5, then to GPT-6 Astra and Opus 5.5, and the shortest reigns lasted only a dozen or so days〔2026-09-28-daily#6〕. As of early January 2027, discussion of how to split work between models since September has mostly centered on Opus 5.5 and Astra. In late November Gemini 4 Neon became the new main model for several members, and in December several members were using Neon to set direction or act as the interface with the human, and Astra or GPT to execute〔2026-10-13-daily#5〕〔2026-11-17-daily#2〕〔2026-11-29-daily#2〕〔2026-12-01-daily#1〕〔2026-12-11-daily#3〕. On December 21 Opus 5.6 replaced 5.5 at the same price; on the 24th two members said they were dropping Claude; both favored GPT-6.3 Astra paired with Neon, and one had already made it their main setup〔2026-12-21-daily#1〕〔2026-12-24-daily#1〕. In late December Grok 5 began a small-scale beta and ranked fourth on the AA index, but nobody in the group has been able to use it yet〔2026-12-31-daily#1〕〔2027-01-01-daily#3〕. Many members mix models from several vendors, and each splits the work differently〔2026-08-31-daily#3〕〔2026-10-13-daily#5〕〔2026-11-29-daily#2〕.

## Comparison

| Model line | Positioning | Price / access | What the group says | Current status |
|---|---|---|---|---|
| [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) | Anthropic; same base as Mythos, and requests that trip the safety classifier get downgraded to Opus〔2026-06-09-daily#1〕 | 5.2 costs $8/$40 per million tokens (input/output)〔2026-11-09-daily#1〕 | Several members praised it on launch day〔2026-06-09-daily#5〕; a hands-on review shared in November found it too expensive and best suited to planning and directing other models〔2026-11-09-daily#1〕 | Fable 5.2; at its November launch Anthropic recommended starting with Opus 5.5 for everyday work〔2026-11-09-daily#1〕 |
| [Claude Opus]({{ '/wiki/claude-opus/' | relative_url }}) | Anthropic's main workhorse line; became the default model on the Max plan when Opus 5 launched〔2026-07-24-daily#1〕 | 5.6 costs $4/$20, same as 5.5〔2026-12-21-daily#1〕; in September a member said 5.5 couldn't be used in mainland China〔2026-09-27-daily#1〕 | In early June 4.8 was seen as a step backwards, and some people rolled back to the older version〔2026-06-03-daily#1〕; 5.5 won back its reputation as fast and good at orchestrating other agents〔2026-10-02-daily#10〕〔2026-11-13-daily#6〕; on 5.6's first day three members called it strong, while two saw no obvious improvement (one of them said it was much faster)〔2026-12-21-daily#1〕 | Opus 5.6 (December 21)〔2026-12-21-daily#1〕; some members had already run into stricter safety blocks in November (on 5.5)〔2026-11-02-daily#3〕, and 5.6 added a pretraining-research restriction, under which even a beginner question like explaining tokenizers gets switched back to 5.5〔2026-12-21-daily#2〕〔2026-12-22-daily#1〕 |
| [GPT-6 Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) | OpenAI's flagship; from GPT-6 on it ranks above Sol〔2026-09-22-daily#3〕 | 6.3 API $8/$40〔2026-12-11-daily#1〕; [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) Plus, Pro and Business plans all include quota for it, and it is available in [Codex]({{ '/wiki/codex/' | relative_url }})〔2026-12-11-daily#1〕 | Strong on long tasks with a clear spec〔2026-10-20-daily#6〕; over-engineers and hedges defensively〔2026-10-21-daily#1〕; in the GPT-6 days members complained that it burned through quota〔2026-09-13-daily#1〕 | 6.3 Astra was released on December 11. OpenAI says the same plan now gets 3x the usage allowance of 6.2 (members measured each run costing about 1/3 as much as on 6.2). First-day praise focused on understanding requirements, 3D, and finding 6.2's bugs; members still complain it doesn't talk like a person〔2026-12-11-daily#1〕〔2026-12-11-daily#2〕; a week or so after launch, there was disagreement over whether it drifts off course on open-ended tasks and whether the quota had shrunk〔2026-12-15-daily#4〕〔2026-12-20-daily#1〕 |
| [GPT Sol series]({{ '/wiki/gpt-sol/' | relative_url }}) | The flagship-tier name from 5.6 on; from GPT-6 on, Astra sits above it〔2026-06-26-daily#1〕〔2026-09-22-daily#3〕 | GPT-6 Sol dropped to $2/$10〔2026-09-22-daily#3〕 | 5.6 executes solidly but isn't as smart as Fable〔2026-07-10-daily#1〕; over-designs and is slow〔2026-07-31-daily#17〕 | 6.2 Sol is in Codex〔2026-11-17-daily#1〕; the group is split into two opposing camps〔2026-11-24-daily#3〕 |
| [Gemini]({{ '/wiki/gemini/' | relative_url }}) | Google; Gemini 4 names its tiers after chemical elements〔2026-11-18-daily#1〕 | Neon $3/$15〔2026-11-18-daily#1〕; subscriptions mostly go through [Antigravity]({{ '/wiki/antigravity/' | relative_url }})〔2026-10-25-daily#4〕 | Before version 4, good [benchmark]({{ '/wiki/benchmark/' | relative_url }}) scores but disappointing in real use〔2026-05-19-daily#4〕; from October several members praised its writing〔2026-11-16-daily#9〕 | Neon became the main model for several members, mostly used to set direction and review〔2026-11-29-daily#2〕〔2026-12-01-daily#1〕; in mid-December Google released Helium, faster and cheaper than Hydrogen〔2026-12-18-daily#9〕 |
| [Grok]({{ '/wiki/grok/' | relative_url }}) | xAI; the group uses it for high-volume grunt work and tasks Claude refuses〔2026-09-21-daily#5〕〔2026-09-09-daily#9〕 | 4.7 costs $2/$6〔2026-09-21-daily#5〕; Grok 5 has the same list price, but AA still marks it "no public API yet"〔2026-12-31-daily#1〕; generous subscription quota〔2026-07-30-daily#1〕 | Members have mentioned the big quota, the speed and the loose restrictions〔2026-08-16-daily#1〕〔2026-09-09-daily#9〕〔2026-10-29-daily#3〕; 4.7 is behind Fable at terminal coding〔2026-09-21-daily#5〕 | Grok 5 is in beta for a small number of users only and ranks fourth on the AA index; as of January 1, 2027 nobody in the group had access〔2026-12-30-daily#5〕〔2026-12-31-daily#1〕〔2027-01-01-daily#3〕; in early November several members complained that the previous generation, 4.7, had been [dumbed down]({{ '/wiki/model-regression/' | relative_url }}) and was laggy〔2026-11-07-daily#3〕 |

## Tiers and Pricing

All three vendors release models in tiers. The table below uses the versions current in late December 2026, lined up roughly from cheapest to most expensive. Each vendor draws its tiers and sets its prices differently, so the alignment is only approximate. OpenAI's Sol moved down to the second tier starting with GPT-6〔2026-09-22-daily#3〕. Google says Carbon is its most capable model〔2026-11-10-daily#11〕, so it goes in the flagship row, but it is priced the same as Opus 5.6, which leaves Google's cell in the main-model row empty.

| Tier | Anthropic | OpenAI | Google |
|---|---|---|---|
| Lightweight | Haiku 5.5〔2026-10-07-daily#3〕 | GPT-6 Luna〔2026-09-22-daily#3〕 | 4 Hydrogen〔2026-11-18-daily#1〕; the cheaper Helium since mid-December〔2026-12-18-daily#9〕 |
| Mid-range | Sonnet 5.6〔2026-12-21-daily#1〕 | GPT-6.1 Terra〔2026-10-26-daily#7〕 | 4 Neon〔2026-11-18-daily#1〕 |
| Main model | Opus 5.6〔2026-12-21-daily#1〕 | GPT-6.2 Sol〔2026-11-24-daily#3〕 | — |
| Flagship | Fable 5.2〔2026-11-09-daily#1〕 | GPT-6.3 Astra〔2026-12-11-daily#1〕 | 4 Carbon〔2026-11-10-daily#11〕 |

Neon sits between Hydrogen and Carbon〔2026-11-18-daily#1〕. 4 Argon is left out because the group considers it sidelined or replaced by Carbon〔2026-11-18-daily#1〕.

Current API list prices for the main-model and flagship tiers are below. The digests never recorded an exact price for OpenAI's current 6.2 Sol, so the table gives GPT-6 Sol's launch price for reference.

| Model | Input / output ($ per million tokens) | In effect |
|---|---|---|
| Opus 5.6 | $4 / $20 | Since 2026-12-21, same as 5.5〔2026-12-21-daily#1〕 |
| Fable 5.2 | $8 / $40 | Since 2026-11-09, 20% cheaper than 5.1〔2026-11-09-daily#1〕 |
| GPT-6 Sol | $2 / $10 | Launch price on September 22〔2026-09-22-daily#3〕 |
| GPT-6.3 Astra | $8 / $40 | Since 2026-12-11, same as 6.2〔2026-12-11-daily#1〕; GPT-6 Astra launched at $10 / $50〔2026-09-03-daily#2〕 |
| 4 Carbon | $4 / $20 | From November 30; $2 / $10 before that〔2026-11-10-daily#11〕〔2026-11-18-daily#1〕 |

For each vendor's full lineup, older versions and price history, see the three company pages: [Anthropic]({{ '/wiki/anthropic/' | relative_url }}), [OpenAI]({{ '/wiki/openai/' | relative_url }}) and [Google]({{ '/wiki/google/' | relative_url }}).

## Choosing Models and Splitting the Work

The table below lists, by period, the ways group members have split work between models. Most rows are one or two members' personal setups, not the whole group's. The planning model was mostly Fable from June to August; in September some people switched to Astra, and in November some switched to Neon.

| Period | Division of labor | Who uses it |
|---|---|---|
| April | GPT for coding, Opus for writing and deep thinking | Several members〔2026-04-15-daily#3〕〔2026-04-16-daily#11〕 |
| June–July | Opus as the main agent, calling in Fable as an advisor when stuck | Proposed by one member〔2026-06-10-daily#2〕; in July Anthropic recommended Sonnet 5 for execution with Fable 5 as Advisor〔2026-07-07-daily#3〕 |
| July | Fable plans, 5.6 Sol executes | Two members〔2026-07-10-daily#1〕〔2026-07-25-daily#4〕; another had Fable plan and sign off on the work while codex xhigh did the work〔2026-07-09-daily#2〕 |
| August | Fable designs → Opus orchestrates → Sonnet executes → Fable checks | One member〔2026-08-14-daily#10〕 |
| September | Astra writes the plan, Terra or Luna executes | Proposed by one member and endorsed by another〔2026-09-12-daily#1〕〔2026-09-16-daily#3〕〔2026-09-24-daily#8〕 |
| September–October | Astra thinks and hands out tasks, Opus 5.5 does the work | Two members〔2026-09-30-daily#9〕〔2026-10-13-daily#5〕; another used Opus as middle management with Sonnet and Sol as the laborers〔2026-10-13-daily#5〕 |
| October–November | Claude writes instructions or orchestrates, Gemini and Sol do the work | One member〔2026-10-16-daily#5〕〔2026-11-13-daily#6〕 |
| November–December | Neon plans, leads, acts as the interface with the human, or reviews; Astra or GPT executes and breaks new ground; some add Claude as a third-party reviewer | Several members〔2026-11-29-daily#2〕〔2026-11-30-daily#3〕〔2026-12-01-daily#1〕〔2026-12-11-daily#3〕 |
| Late December | Neon as the orchestrator: Astra first does a read-only survey, then Neon drafts the task file and hands off to Opus 5.6 for phase two | One member〔2026-12-24-daily#6〕 |

Choices mentioned in the group, by use case (with period and number of people):

- **Writing**: In April several members thought Opus wrote well〔2026-04-16-daily#11〕. At the end of July one member ranked Gemini the strongest and GPT pretty bad〔2026-07-30-daily#4〕. In October and November several members praised Gemini 4's writing, and some end up having Gemini review and rewrite everything as the last step〔2026-11-16-daily#9〕〔2026-11-23-daily#5〕. A shared complaint from several members in November was that GPT fills reports with disclaimers〔2026-11-13-daily#6〕.
- **Long tasks left to run on their own**: In June one member ran GPT-5.5 on a single goal for dozens of hours〔2026-06-06-daily#3〕. In July a member said GPT-5.6 was something you could set and forget, while letting Claude or Gemini work for more than half an hour made them anxious〔2026-07-31-daily#17〕.
- **Urgent work and troubleshooting**: In October a member's web app wouldn't load in Fujian province. Astra couldn't find the cause, while Opus 5.5 quickly worked out that the domain was blocked, and another member agreed Opus is better at handling incidents〔2026-10-01-daily#7〕. In November a member said Opus is fast and accurate at grunt work, while Astra suits jobs you aren't watching over〔2026-11-17-daily#2〕.
- **Big jobs with a clear spec**: One member writes grunt work out in full in a markdown file and hands the whole thing to Astra〔2026-11-17-daily#2〕. Another uses 6.1 Sol high day to day and Astra for reviews and design proposals〔2026-11-16-daily#8〕. In early December a member said that as long as you can state what "correct" looks like, Astra is the best choice. When a task needs creativity, let Neon do the creative part first, then write the details up as "what correct looks like" and hand that to Astra〔2026-12-01-daily#1〕.
- **Frontend design taste**: In October a member felt Gemini 4 was "far behind opus 5.5" at building websites〔2026-10-14-daily#1〕. At the end of November, a member who had switched to Neon also admitted Opus 5.5 is still better for frontend〔2026-11-29-daily#2〕.
- **Detail work that has to follow rules**: In early December a member's document stated that every comment must be anchored to the source text. Opus and Fable never got this wrong, but Neon deleted the comments right away. Another member also said Neon makes mistakes on detail work〔2026-12-01-daily#1〕.
- **Coding and mixed work**: In early December a member said Opus is still in a class of its own for coding, used Astra 6 for mixed work that involves research, and found Fable good but too expensive〔2026-12-01-daily#1〕.
- **Open-ended research optimization**: An article shared in the group in early December described an astronomy team that had coding agents repeatedly rewrite a program that searches for trans-Neptunian objects. Under the same setup, Fable 5.2 beat Opus 5.5's best result from 152 rounds by round 3. The nominal total cost of the two runs was $238 (Fable) and $630 (Opus)〔2026-12-03-daily#3〕.
- **Speed for simple jobs**: In July one member used Gemini 3.5 Flash for simple tasks and Opus for hard ones, because Opus "finishes in one go with no rework"〔2026-07-07-daily#18〕. In August the same member gave simple jobs to Grok fast and Gemini Flash and only brought out Sol xhigh for big ones〔2026-08-22-daily#7〕.

A few lessons that apply across models:

- **Plan with the best model, execute two tiers lower**: In August two members summed up how to set effort levels this way〔2026-08-10-daily#8〕.
- **The executing model can't be too weak**: In July a member argued that execution always runs into something unexpected〔2026-07-21-daily#1〕. In September a member said Astra planning and Terra executing could run for more than ten hours, and the member from July added that this assumes nothing unexpected comes up during execution〔2026-09-16-daily#3〕.
- **Splitting the work doesn't necessarily save money**: A blog post shared in July reported a test where Opus wrote the plan and Gemini Flash implemented it, which cost 14% more than Opus doing everything alone, because the cheaper model had to read the code all over again. Someone in the group cautioned that the claim was unverified〔2026-07-23-daily#10〕.
- **Subscriptions do the bulk, the API tops up**: In September a member said you only need a Coding Plan from one or two state-of-the-art vendors, with everything else going through the API〔2026-09-14-daily#6〕. A long article covered in a November digest ranked four vendors' subscriptions this way: Opus 5.5 has the highest ceiling on intelligence, OpenAI gives generous quota, Gemini can handle everyday development, and Grok is half a step behind but heavily subsidized〔2026-11-23-daily#8〕.
- **Always keep a backup**: After Fable was cut off in June, a member concluded "don't depend on things that can be cut off at any moment"〔2026-06-14-daily#12〕. After Codex went down late one night in July, another said "you always need a second model"〔2026-07-26-daily#6〕. In a December discussion about what to do when quota runs out, one person gives every session its own model order, so that when one quota is used up it automatically switches to the next〔2026-12-26-daily#6〕.

## Disputes and Disagreements

### Which is more dependable, OpenAI or Anthropic

Since July the group has kept comparing the two vendors' "personalities": GPT models lean cautious and over-engineer, while Claude models tend to wander off and cut corners〔2026-07-31-daily#17〕〔2026-08-31-daily#3〕. The disagreement is over which flaw is easier to live with.

- **Those who trust GPT more**: One member had both sides audit tax forms and rental payment records at the same time, and Codex found more problems every time〔2026-07-31-daily#17〕. In August a member said Sol does what it's told, while Claude often doesn't know what it's supposed to be doing〔2026-08-30-daily#13〕. One member put it this way: over-engineering is a matter of style and easy to fix, but laziness is a matter of attitude and hard to fix〔2026-08-31-daily#3〕. On December 24 one member, worried that Claude would break their core code, wanted to drop it and found 6.3 Astra paired with Neon works very well; another announced they were dropping Claude and made the same combination their main setup; a third complained that you never know when it has been dumbed down, and that tracking down the cause costs too much〔2026-12-24-daily#1〕.
- **Those who find Claude better to work with**: In August a member gave similar goal tasks to models from three vendors. Claude and Grok finished within ten hours, while Codex ran for 48 hours and inflated 10 issues into 80〔2026-08-24-daily#1〕. In November a member said Claude gets aligned with a repo's historical context in two or three rounds, while Astra "brute-forces it on raw intelligence"〔2026-11-16-daily#8〕. Another member, after being banned from Claude, switched to [GLM]({{ '/wiki/glm/' | relative_url }}), Codex and [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}), and got only about half as much work done with the same number of tokens〔2026-11-10-daily#9〕.

### Is intelligence already more than enough

- **Those who say it is**: In September a member said more than 90% of their tasks run on cheap models, and in October said more than 95%; only long autonomous runs or tasks that can't tolerate a single mistake need a strong model〔2026-09-02-daily#4〕〔2026-10-13-daily#5〕. In November at least four more members said intelligence is already more than enough, or enough for most industries〔2026-11-16-daily#8〕〔2026-11-24-daily#3〕.
- **Those who say it isn't**: One member said a one-line TODO from several years ago still has to be expanded 100-fold before AI can do it well〔2026-11-13-daily#6〕. Another thought even Astra-level models often make mistakes, especially on visual work〔2026-11-16-daily#8〕.

In early December another member came at it from a different angle: model capability has broadly reached a stage where each vendor's distinctive character matters more than raw capability〔2026-12-01-daily#2〕.

### Can the leaderboards be trusted

Many of the rankings from late September to late December were questioned or challenged by group members. AA index scores change when the index version changes: the same Neon scores 62 on v5.0.2 and 59 on v5.1, so scores shouldn't be compared directly across versions〔2026-12-02-daily#3〕〔2026-12-21-daily#1〕.

| Leaderboard | Result | Reaction in the group |
|---|---|---|
| Community tier list (September) | Opus 5.5 alone in SSS, Astra in SS〔2026-09-27-daily#1〕 | Around the same time a member downgraded their OpenAI subscription at renewal〔2026-09-27-daily#1〕 |
| A member's own test (late September) | With Astra as judge, 6.1 Sol came first; with GLM as judge, Opus 5.5 came first〔2026-09-30-daily#9〕 | A member suspected Astra wasn't a neutral judge〔2026-09-30-daily#9〕 |
| Artificial Analysis (AA) Intelligence Index v5.0 (late October) | Opus 5.5 scored 58, Astra 57, Fable 5.1 only 49〔2026-10-29-daily#3〕 | One member called it "complete nonsense"〔2026-10-29-daily#3〕 |
| GDPx software engineering (November) | Fable 5.2 far ahead at 24.4%, 6.2 Astra 13.3%〔2026-11-26-daily#1〕 | Only 15 questions; two members didn't believe it〔2026-11-26-daily#1〕 |
| AA Intelligence Index v5.0.2 (early December) | Fable 5.2 scored 65, 6.2 Astra and Neon tied at 62〔2026-12-02-daily#3〕 | A member asked why Astra feels dumber in use; another answered that benchmark questions are clearly specified, and Astra struggles with vague tasks〔2026-12-02-daily#3〕 |
| AA Intelligence Index v5.1 (late December, quoted from Anthropic's official comparison table) | Opus 5.6 scored 65, 6.3 Astra 61, Sonnet 5.6 and Neon tied at 59〔2026-12-21-daily#1〕 | One member noticed that Sonnet 5.6 and Neon have the same score〔2026-12-21-daily#1〕 |
| AA Intelligence Index (December 31, version not stated) | Opus 5.6 scored 65, Fable 5.2 62, 6.3 Astra 61, Grok 5 60; Grok 5's hallucination rate is 6%, the lowest in the table〔2026-12-31-daily#1〕 | One member concluded from this that "Anthropic is done for"; another disagreed, saying that in use Opus 5.6 combines Gemini's way of talking like a person with Astra's carefulness〔2026-12-31-daily#1〕 |

In the part of this official comparison table excerpted in the digest, Opus 5.6 beats 6.3 Astra on every item, but it doesn't come first on all of them: on AutomationBench 1.5, Gemini 4 Neon leads with 71.0%, against 63.0% for Opus 5.6〔2026-12-21-daily#1〕.

### Who is ahead

In mid-November two members ranked the vendors in opposite order〔2026-11-15-daily#1〕.

- **Anthropic is ahead**: One member thought OpenAI was about 3 months behind Anthropic, citing comparisons of game demos built from identical prompts, where Opus 5.5 was clearly stronger than Astra.
- **OpenAI is ahead**: The other thought Anthropic was behind OpenAI, citing GPT-6 Pro almost fully recreating Minecraft back in September, and said Fable is "kinda weak" at backend work too. The first member replied that comparisons have to be made under the same conditions.

## How the Field Has Shifted

| Month | Main changes |
|---|---|
| 2026-04 | Several members use GPT for coding and Opus for writing〔2026-04-15-daily#3〕〔2026-04-16-daily#11〕 |
| 2026-06 | Opus 4.8's reputation faded, and some members moved to Codex〔2026-06-04-daily#2〕; three days after launch, Fable 5 was placed under [export controls]({{ '/wiki/export-control/' | relative_url }}) and cut off, until the restriction was lifted on June 30〔2026-06-12-daily#2〕〔2026-06-30-daily#3〕 |
| 2026-07 | 5.6 Sol launched at half Fable's price〔2026-07-09-daily#2〕; Opus 5 came close to Fable 5 at half the price〔2026-07-24-daily#1〕 |
| 2026-08 | A Grok subscription discount set off a round of members rushing to milk the freebies, and the buzz was compared to that around the big three〔2026-08-16-daily#1〕 |
| 2026-09 | Astra (on the 3rd) and Opus 5.5 (on the 22nd) launched in quick succession; one member's tally of which model "felt dominant" went from Fable to Astra to Opus 5.5〔2026-09-28-daily#6〕 |
| 2026-10 | Gemini 4 Argon became available on the 13th〔2026-10-13-daily#1〕 and its writing built a reputation〔2026-10-25-daily#4〕; Carbon scored 59 on the AA Intelligence Index〔2026-10-28-daily#1〕 |
| 2026-11 | Fable 5.2 got a 20% price cut〔2026-11-09-daily#1〕, and 6.2 Astra and Sol went live〔2026-11-17-daily#1〕; several members switched from Opus to Neon〔2026-11-29-daily#2〕; on the 29th, spending on Google models on OpenRouter passed Anthropic for the first time in 2026〔2026-12-01-daily#2〕 |
| 2026-12 | GPT-6.3 Astra (on the 11th) and Opus 5.6 and Sonnet 5.6 (on the 21st) launched in succession, all with API prices unchanged〔2026-12-11-daily#1〕〔2026-12-21-daily#1〕; OpenAI introduced GPT-Ada, which is not open to the public and goes only to vetted companies and research institutions〔2026-12-21-daily#3〕; at the end of the month Grok 5 began a small-scale beta, scoring 60 on the AA index against only 34 for the previous generation, 4.7〔2026-12-30-daily#5〕〔2026-12-31-daily#1〕 |
