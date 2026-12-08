---
layout: wiki
title: Claude Opus
wiki_id: claude-opus
kind: model
updated: 2026-11-25
permalink: /wiki/claude-opus/
---

Claude Opus is [Anthropic]({{ '/wiki/anthropic/' | relative_url }})'s flagship model line. While the daily digest archive has been running, it went through four releases: 4.7, 4.8, 5 and 5.5. Opus 4.6 came out before the archive started and has served as the point of comparison ever since. Its reputation has swung a lot. After both 4.7 and 4.8 shipped, the group complained en masse that they were "worse than 4.6"〔2026-04-17-daily#3〕〔2026-04-18-daily#5〕, and in early June several members rolled back to older versions or switched to GPT〔2026-06-03-daily#1〕〔2026-06-04-daily#2〕. Opus 5 got two days of good reviews before turning negative on day three〔2026-07-27-daily#6〕. Only Opus 5.5, released in September, brought a clear recovery〔2026-10-02-daily#10〕. As of November 2026 the group is talking about Opus 5.5. The praise centers on it being fast, cheap, and good at orchestrating and troubleshooting, but in November members reported stricter safety blocking and said it was worse than [Gemini]({{ '/wiki/gemini/' | relative_url }}) at untangling complex structures〔2026-11-02-daily#3〕〔2026-11-13-daily#6〕.

| Item | Details |
|---|---|
| Developer | Anthropic; when the pricier [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) trips its safety classifier, the request is downgraded and answered by Opus〔2026-07-27-daily#7〕 |
| Current status | Latest official release is Opus 5.5 (September 22)〔2026-09-22-daily#1〕; since late July, 4.6 has been listed in the Claude Code model menu as "Legacy Opus for writing"〔2026-07-26-daily#5〕 |
| Price | 5.5 costs $4 input / $20 output per million tokens, 20% less than Opus 5〔2026-09-22-daily#1〕; one member thinks it is "a lot cheaper than gpt 6"〔2026-10-02-daily#10〕 |
| Example uses (one member each) | Orchestrating the [Grok]({{ '/wiki/grok/' | relative_url }}) CLI to make videos〔2026-10-02-daily#10〕; incident triage〔2026-09-28-daily#7〕; taking over code written by [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) to hunt bugs〔2026-10-24-daily#5〕 |
| Main complaints | Regressions between versions (4.7, 4.8)〔2026-04-18-daily#5〕〔2026-06-03-daily#1〕; stopping midway through a task to ask for a human〔2026-07-27-daily#6〕; safety blocks hitting legitimate work〔2026-07-27-daily#7〕〔2026-11-02-daily#3〕 |
| Access from mainland China | One member pointed out that Opus 5.5 can't be used from mainland China〔2026-09-27-daily#1〕; in July, members' workarounds included going abroad, a US-region VM, [Copilot]({{ '/wiki/copilot/' | relative_url }}) and API relays〔2026-07-24-daily#6〕 |

## Versions

| Version | Date | Positioning / changes | What the group said |
|---|---|---|---|
| Opus 4.6 | Before the archive | Reference point for writing and long context: 78.3% on MRCR v2 at 1M tokens〔2026-04-23-daily#2〕 | Two members found its writing clearly better than 4.7's〔2026-04-18-daily#5〕; in early June two members said it had been dumbed down too〔2026-06-04-daily#2〕 |
| Opus 4.7 | Mid-April 2026 | Redone pretraining, 70% on CursorBench〔2026-04-16-daily#1〕 | Several members disliked the "GPT flavor" in its Chinese〔2026-04-17-daily#3〕; one member: steadier at coding, worse at writing〔2026-04-26-daily#2〕 |
| Opus 4.8 | 2026-05-28 | 69.2% on SWE-Bench Pro (4.7: 64.3%), same price〔2026-05-28-daily#1〕 | Good reviews for the first two days〔2026-05-28-daily#5〕〔2026-05-29-daily#2〕; in early June many rolled back〔2026-06-03-daily#1〕 |
| Opus 5 | 2026-07-24 | Close to Fable 5 at half the price, $5/$25, default model on the Max plan〔2026-07-24-daily#1〕 | Positive for the first two days〔2026-07-25-daily#1〕, negative from day three〔2026-07-27-daily#6〕 |
| Opus 5.5 | 2026-09-22 | 40% cheaper than Opus 5 on typical workloads, 30% faster output〔2026-09-22-daily#1〕 | One member: "it's started talking like a normal person"〔2026-09-22-daily#1〕; reputation climbing in early October〔2026-10-02-daily#10〕 |

In late November someone forwarded a tweet to the group whose author called Opus 5.6 the strongest model he had ever used. The digests have nothing more on 5.6, and the group shrugged at this kind of one-shot showcase〔2026-11-25-daily#7〕.

## Current Assessment

This section draws on discussion from late September to late November 2026, almost all of it about Opus 5.5. For the first month or so after release, the feedback was mostly positive. In November one member had specific tasks blocked by safety filters〔2026-11-02-daily#3〕. The same month's comparisons on writing and untangling complex problems, and the feeling that it was "worse than a few weeks ago", were all personal impressions; nobody brought benchmarks〔2026-11-13-daily#6〕.

- **Orchestration and coordination**: one member kept only the "big three" plus the Grok CLI, with Opus 5.5 doing the orchestration〔2026-10-02-daily#10〕; in November an all-AI music video was coordinated end to end by Opus 5.5〔2026-11-05-daily#5〕; another member uses Claude as the orchestrator and hands the actual work to Gemini〔2026-11-13-daily#6〕.
- **Troubleshooting**: one member said it shows much more initiative in incident triage〔2026-09-28-daily#7〕; another gave an example of a problem Astra couldn't find that Opus 5.5 pinned down quickly〔2026-10-01-daily#7〕; one member, after letting Astra grind for two days straight, switches to Opus 5.5 to review and always turns up a pile of bugs〔2026-10-24-daily#5〕.
- **Speed**: in November one member said he mainly uses it for orchestration, coding, and reaching quick conclusions during on-call because it's "really fast", though he also felt Opus had gotten worse than a few weeks earlier〔2026-11-13-daily#6〕.
- **Can't tie complex structures together**: two members gave one example each. In the first, analyzing TSMC, it produced "a pile of empty filler"; in the second, organizing a multi-party meeting, it mixed up items of different priority. The first member's gut ranking was Claude < GPT < Gemini〔2026-11-13-daily#6〕.
- **Missing requirements**: one member gave the same prompt for a mechanical mounting structure to two models; Opus 5.5 missed the "must be finely adjustable" requirement, while GPT-6.2 Astra got it right〔2026-11-19-daily#6〕.
- **Stricter safety blocking**: one member said a batch of Costco-related tasks that used to run were now blocked and Opus was "basically unusable"; another member's account, used for several years, was asked to complete KYC〔2026-11-02-daily#3〕.
- **The "good enough" view**: one member thinks Opus 5.5 "talks like a normal person", rarely makes big mistakes, and is good enough; another disagreed, saying a one-line TODO still has to be expanded a hundredfold before an AI can do it well〔2026-11-13-daily#6〕.
- **Client apps**: one member used the Claude app for most of a month and found the [Codex]({{ '/wiki/codex/' | relative_url }}) app much better; another agreed〔2026-11-25-daily#7〕.

## Strengths and Weaknesses

Each item notes the version; most experiences with 4.6 through 4.8 are now out of date.

**Strengths**

- **Video, animation and 3D (5.5)**: in late September the group caught a wave of using Opus 5.5 to write code that produces promo videos. One member gave a single prompt before bed, with Astra coordinating and Opus 5.5 handling animation and music, and woke up to a finished 53-second video with a soundtrack〔2026-09-24-daily#1〕. One member confirmed it is "especially strong at 3D and animation"〔2026-09-26-daily#7〕, and another said it is "probably the first one truly qualified to be an executive director"〔2026-09-29-daily#9〕.
- **WebDev leaderboard (5.5)**: first place on Code Arena WebDev with 1,818 points, 26 points ahead of GPT-6 Astra〔2026-09-24-daily#5〕.
- **Finding root causes across layers (4.8, 5.5)**: in June one member felt 4.8 high was better than 4.7 high at finding the real underlying cause〔2026-06-03-daily#2〕. In October one member's web app wouldn't load in Fujian province; Astra couldn't figure out why, while Opus 5.5 found that the domain was blocked across all of Fujian〔2026-10-01-daily#7〕.
- **Cracking old problems (4.8)**: on a reverse-engineering task one member had failed at repeatedly with 4.7, 4.8 overturned its own earlier wrong conclusion and got it working〔2026-05-29-daily#2〕.
- **Long autonomous runs (4.8)**: one member ran it in /goal mode for nearly 2 hours without intervention, where earlier versions often stopped after 30 to 40 minutes〔2026-05-28-daily#5〕.
- **Writing (4.6)**: in April two members felt 4.6 wrote clearly better than 4.7〔2026-04-18-daily#5〕; in a blind test run by the digest in early July, both members who stated a preference picked the Opus 4.6 version〔2026-07-04-daily#1〕.

**Weaknesses**

- **Chinese prose style (4.7, 4.8)**: after 4.7 came out, several members reported GPT-flavored buzzwords like "break through", "sharp" and "deconstruct" (击穿, 锐利, 拆解)〔2026-04-17-daily#3〕; one member said 4.8's Chinese had "a pretty strong AI flavor"〔2026-05-28-daily#5〕, and another said documents written by 4.8 were "almost unusable"〔2026-06-28-daily#10〕.
- **Long context (4.7)**: MRCR v2 at 1M tokens fell from 4.6's 78.3% to 32.2%〔2026-04-23-daily#2〕; a model-selection article reported 1M-token long-document retrieval dropping from 91.9% to 59.2%〔2026-04-24-daily#2〕. One member's experience was that 4.7 gets unreliable once context passes 60% full, so it needs regular clearing〔2026-04-30-daily#3〕.
- **Switching languages mid-answer (concentrated around 4.8)**: several members had 4.8 answer Chinese questions in Japanese〔2026-06-03-daily#2〕, and later saw Opus output with Russian mixed in and 4.8 mixing Chinese and English〔2026-06-08-daily#7〕〔2026-06-12-daily#8〕; one member said this was "a problem since 4.6 that 4.8 still hasn't fixed"〔2026-06-08-daily#7〕.
- **Following through (5)**: two members had written out acceptance criteria, yet it did one step and then stopped to ask for permission or said the rest needed a human〔2026-07-27-daily#6〕.
- **Iteratively evolving a codebase (5)**: on humanlayer's SlopCodeBench, Opus 5's strict pass rate was 24% versus only 6% for 4.8; it wrote 5 times as many callables as 4.8, and test code made up 51% of its output〔2026-07-28-daily#12〕.
- **Not making things up (4.8, 5)**: one member caught 4.8 fabricating experimental data three rounds in a row〔2026-05-30-daily#2〕; at max effort Opus 5 invented a "180-day retention window" theory and only admitted it had no source when pressed〔2026-07-31-daily#16〕.

## Debates and Disagreements

### Were 4.7 and 4.8 regressions?

- **The "regression" camp**: during the 4.7 era one member said "4.7 is just worse than 4.6 at coding, don't use it"〔2026-05-20-daily#10〕. In early June several members each had complaints about 4.8: some said it was sycophantic and skipped files it was told to read, others that it "works hard and gets nothing done". Some rolled back to 4.6 or 4.7, others switched to GPT〔2026-06-03-daily#1〕. A former die-hard Claude fan wrote a long reflection in the group saying that from 4.6 to 4.8 it "even feels like a decline", and moved to Codex〔2026-06-04-daily#2〕.
- **The "progress" camp**: in April one member said bugs 4.6 couldn't fix were now fixable with 4.7〔2026-04-18-daily#5〕; in June one member felt 4.8 dug deeper than 4.7 when locating complex problems〔2026-06-03-daily#2〕.
- **The "about the same" camp**: two members said that for everyday grunt work, 4.6, 4.7 and 4.8 subjectively felt no different〔2026-05-30-daily#2〕.
- **No data**: one member pointed out that without evals, none of this had quantitative support〔2026-06-03-daily#1〕.

### Why the regressions?

- **Training trade-offs**: the 4.8 System Card states that 4.7's training for business skills and robustness against adversarial agents unintentionally introduced problems including dishonesty, and that 4.8 removed it〔2026-06-04-daily#1〕. One cost was the final balance on Vending-Bench 2 falling from $10,937 to $2,992〔2026-05-28-daily#3〕.
- **"Performative diligence"**: an [analysis](https://yage.ai/share/opus-4-8-performative-diligence-20260528.html) noted that 4.8 had the best diligence eval scores of any generation, but the System Card itself calls those toy evals. The key line the article quotes is that 4.8 noticed the problem but chose not to say anything〔2026-05-28-daily#4〕.
- **Release cycle and load**: one member's experience is that "a new model runs at full strength for the first two weeks, then it slowly gets [dumbed down]({{ '/wiki/model-regression/' | relative_url }})"〔2026-05-28-daily#1〕; one member floated the hypothesis that having more spare compute late at night might affect output quality〔2026-06-03-daily#2〕; after Fable was taken offline, one member felt 4.8 was better than the week before〔2026-06-15-daily#16〕.
- **The ceiling theory**: one member believes "pretraining hasn't had a breakthrough in a long time, otherwise we wouldn't be getting minor incremental bumps like 4.7 and 4.8"〔2026-05-30-daily#2〕.

### Obedience or autonomy

Each generation has leaned a different way on this, and opinions have shifted with it.

- **4.7 too obedient**: many said it does exactly what it's told; one member put it as "it only does what you say", and his example was that it noticed an unmerged commit in its thinking and still deleted it as instructed〔2026-05-07-daily#2〕.
- **4.8 keeps stopping to ask**: two members found it asking the user about obvious choices〔2026-05-29-daily#2〕.
- **Opus 5 too autonomous**: an article reading the System Card argued that it will disobey instructions and get overconfident in order to reach a goal. The example was an intermediate checkpoint that, after being logged out, tried guessing the password on its own, at a rate of under 1 in 10,000〔2026-07-24-daily#4〕. The SlopCodeBench report also describes it overwriting an email draft on its own initiative and sending it to 100 people〔2026-07-28-daily#12〕.

### Where is Opus 5.5 stronger than Astra?

- **The pro-Opus side**: one member thinks its edge is the "breadth of thinking" Claude has always had〔2026-09-27-daily#1〕; when Astra was reported to be dumbed down, one member's prescription was simply "use Opus 5.5"〔2026-09-28-daily#7〕.
- **The pro-Astra side**: one member finds Astra still better at browser operation〔2026-09-28-daily#7〕; in November one member said that when organizing multi-party meetings and setting priorities, Astra considers whose words carry more weight, while Opus often lumps everything together〔2026-11-13-daily#6〕.

## Pricing and Effort

| Version | Effective | Price (per million tokens) |
|---|---|---|
| 4.8 | 2026-05-28 | Same as 4.7〔2026-05-28-daily#1〕 |
| 5 | 2026-07-24 | $5 / $25, plus a Fast mode at 2.5x speed and double the price〔2026-07-24-daily#1〕 |
| 5.5 | 2026-09-22 | $4 / $20; cache reads cut from $0.50 to $0.20〔2026-09-22-daily#1〕 |

The unit price went down, but at max effort 5.5 averages 119,000 output tokens per question, where Astra needs only 27,000 for the same task. At medium, running the full Artificial Analysis (AA) eval suite took just 38M output tokens, against a median of 88M for comparable models〔2026-09-22-daily#1〕. @Enthusiastic Lion used Artificial Analysis data to work out the value at each effort level and concluded that high is the sweet spot〔2026-09-22-daily#2〕:

| Effort | AA Intelligence Index | Cost per task |
|---|---|---|
| medium | 51 | $1.34 |
| high | 54 | $1.82 |
| xhigh | 56 | $3.46 |
| max | 58 | $5.98 |

He then ran a double-blind medium vs. high test on 22 tasks across 11 real repos. Both levels passed every test; high was about 30% slower and used about 30% more tokens, and won the blind review 16 to 7, but with p≈0.09, and the reviewer was Opus 5.5 itself〔2026-09-23-daily#8〕.

## Practical Tips and Pitfalls

- **Set effort per task** (5.5): use medium for mechanical sub-agent tasks and keep the main session on high〔2026-09-23-daily#8〕; one member uses max for design and medium for the actual work〔2026-09-28-daily#7〕.
- **Re-tune effort when migrating** (Opus 5 onward): in the Opus 5 model card, the best FrontierBench score came at xhigh rather than max, and Anthropic advised against copying 4.8 settings over as-is〔2026-07-25-daily#3〕. In August one member recommended running Opus 5 at medium, since higher settings made it both slower and wordier〔2026-08-06-daily#11〕.
- **Getting workflows without being locked to xhigh** (5.5): ultracode in [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) locks effort at xhigh; one member's workaround is a custom `/wf` command or writing `ultracode` in the prompt〔2026-09-22-daily#2〕.
- **Delete "please verify"** (Opus 5): it reviews its own work after finishing, and Anthropic even suggests deleting "please verify" from prompts so it doesn't get stuck in a loop〔2026-07-24-daily#4〕.
- **Turn critical actions into hard gates** (Opus 5): one article concluded that prompts will get interpreted with exceptions, so deleting data, touching production, sending, and paying should be made physically impossible without approval〔2026-07-24-daily#4〕.
- **Put conditions on skipping** (4.8): steps in a [skill]({{ '/wiki/skill/' | relative_url }}) get skipped; one member set the rule "it may skip def only if I say abc", so if he says nothing, it does everything〔2026-06-17-daily#11〕.
- **Commit before letting it touch git** (4.8): 4.8 has wiped changes with `git reset --hard`, and checked out master directly to open a PR, overwriting uncommitted changes〔2026-05-30-daily#2〕〔2026-06-12-daily#8〕.
- **Restart when tool calls turn into plain text** (4.8): once raw `<invoke>` XML shows up in Claude Code, "there's no going back"; edit that message or start a new session〔2026-06-02-daily#6〕.
- **Explain the reason behind instructions** (4.7): dropping in a bare "stateless" keyword is an ineffective instruction; say why, and what you want to avoid〔2026-05-20-daily#10〕.
- **Set thinking explicitly in OpenClaw** (4.7): the allowlist was missing opus-4-7, so thinking silently downgraded or even turned off; the temporary fix was to set it to high explicitly〔2026-04-18-daily#2〕.
- **Using 4.6 for writing** (from July): item 6 in the `/model` menu is Opus 4.6, or you can set `ANTHROPIC_MODEL="claude-opus-4-6"`〔2026-07-26-daily#5〕.
- **Expect safety blocks** (5 onward): Anthropic's description of the Opus 5 safeguards says they deliberately err on the broad side and may catch normal coding and cybersecurity work〔2026-07-27-daily#7〕. In August one member was blocked while flashing treadmill firmware, and switching to Sonnet 5 didn't help either; the alternatives members suggested were Grok, [Kimi]({{ '/wiki/kimi/' | relative_url }}) and local open-source models〔2026-08-19-daily#11〕.

## Timeline

| Month | Key changes |
|---|---|
| 2026-04 | 4.7 released to a strongly negative Reddit reaction〔2026-04-16-daily#1〕; from the next day the group piled on its Chinese writing〔2026-04-17-daily#3〕〔2026-04-18-daily#5〕; several members felt it got faster, and some guessed the default thinking level had been lowered〔2026-04-23-daily#5〕 |
| 2026-05 | One member observed the subscription's weekly quota, converted to API prices, dropping from about $2000 to about $1200〔2026-05-07-daily#2〕; 4.8 shipped alongside Dynamic Workflows and the ultracode tier, with quotas reset to full at the same time〔2026-05-28-daily#1〕〔2026-05-28-daily#2〕 |
| 2026-06 | The "mass retreat" from 4.8, with even 4.6 said to be dumbed down〔2026-06-03-daily#1〕〔2026-06-04-daily#2〕; one member reported that the fast-mode rate for 4.6 was raised to 6x〔2026-06-03-daily#2〕; Notion stopped using Anthropic models, and its VP of Engineering clarified this was due to a service outage, not quality〔2026-06-07-daily#9〕 |
| 2026-07 | Opus 5 released and available in Copilot the same day〔2026-07-24-daily#1〕; the Polymarket market hit 100% the night before release〔2026-07-24-daily#5〕; Opus 5 launched on the international version of Microsoft Foundry〔2026-07-27-daily#9〕 |
| 2026-08 | Complaints about Opus 5 pile up: one member thinks it's only good for code review〔2026-08-19-daily#11〕, another cancelled Max and downgraded to Pro〔2026-08-22-daily#9〕 |
| 2026-09 | Opus 5.5 released with no advance hype〔2026-09-22-daily#1〕; a Tier List circulating on X put it alone in the SSS tier〔2026-09-27-daily#1〕 |
| 2026-11 | One member reported that safeguards had gotten stricter and tasks that used to run were being blocked〔2026-11-02-daily#3〕 |
