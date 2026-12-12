---
layout: wiki
title: Safety and Policy
wiki_id: safety-policy
kind: hub
updated: 2026-12-10
permalink: /wiki/safety-policy/
---

This page looks at four related threads from the group side by side: AI security incidents ([AI Security and Agent Security]({{ '/wiki/ai-security/' | relative_url }})), guardrails that misfire on legitimate requests ([Model Refusals]({{ '/wiki/model-refusal/' | relative_url }})), government controls on models and chips ([Export Controls]({{ '/wiki/export-control/' | relative_url }})), and the accusations and countermeasures around distillation ([Model Distillation]({{ '/wiki/distillation/' | relative_url }})). In the daily digests these threads keep running into each other: the June model controls ended with a new set of cybersecurity classifiers, a July intrusion made "commercial models refusing to help the defenders" a topic of its own, and distillation accusations showed up in the same policy proposal as chip restrictions. As of early December 2026, what group members ran into firsthand was mostly guardrails misfiring〔2026-07-01-daily#2〕〔2026-10-03-daily#10〕〔2026-11-29-daily#1〕. Government rules have also hit individuals directly, for example when [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) was pulled in June and when Chinese platforms took down user-built agents〔2026-06-12-daily#2〕〔2026-10-04-daily#3〕. Whether November's new chip rule affects individuals, the group only raised the question, and one member judged that it does not〔2026-11-16-daily#1〕. For each vendor's own position, see [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) and [OpenAI]({{ '/wiki/openai/' | relative_url }}).

## Comparison

| Topic | The group's core question | Latest conclusion (month noted in each cell) | Impact on users |
|---|---|---|---|
| [AI security]({{ '/wiki/ai-security/' | relative_url }}) | How to stop your own agent from deleting databases, overstepping its permissions, or misusing keys〔2026-07-16-daily#19〕〔2026-10-08-daily#2〕; side topics include whether text watermarks survive rewriting (October)〔2026-10-10-daily#12〕 and whether migrating to post-quantum cryptography is urgent (December)〔2026-12-03-daily#2〕 | Defenses shifted from blocking commands to keeping keys out of the context, requiring approval for external actions, and making changes reversible (November)〔2026-07-16-daily#19〕〔2026-07-20-daily#16〕〔2026-10-13-daily#6〕〔2026-11-21-daily#4〕 | The incidents members hit themselves mostly came from agents being overly proactive, with new cases almost every month〔2026-07-16-daily#19〕〔2026-10-08-daily#2〕〔2026-11-03-daily#16〕 |
| [Model refusals]({{ '/wiki/model-refusal/' | relative_url }}) | Why Claude models' safeguards misfire so often〔2026-07-05-daily#3〕 | Concentrated on cybersecurity and reverse engineering, biology research, and content about Chinese AI and chips (November)〔2026-08-19-daily#11〕〔2026-10-03-daily#10〕〔2026-11-29-daily#1〕 | Once triggered, the whole conversation is often blocked; members start a new session or switch models〔2026-06-07-daily#6〕〔2026-08-19-daily#11〕 |
| [Export controls]({{ '/wiki/export-control/' | relative_url }}) | Governments restricting who can use frontier models, chips, and compute〔2026-06-12-daily#1〕 | The June model controls have been lifted; in November the BIS (the US Commerce Department's Bureau of Industry and Security) brought remote access to advanced chips from third countries under control (November)〔2026-06-30-daily#3〕〔2026-11-16-daily#1〕 | Fable 5 was unavailable to everyone for 18 days; on whether the new chip rule affects individuals, the group only raised the question, and one member judged that it does not〔2026-07-02-daily#1〕〔2026-11-16-daily#1〕 |
| [Model distillation]({{ '/wiki/distillation/' | relative_url }}) | How much of Chinese models' capability comes from distillation, and whether closed-model vendors can stop it〔2026-07-21-daily#2〕 | The accusations come almost entirely from Anthropic's side; nobody in the group verified them independently, and opinions on their credibility still differ (as of October)〔2026-09-10-daily#2〕〔2026-09-11-daily#2〕 | Countermeasures land on API users: thinking blocks must be passed back unmodified (applied first to accounts created after August 31); according to a tweet, requests flagged as distillation are refused but still billed〔2026-09-05-daily#8〕〔2026-10-13-daily#4〕 |

## How the threads intertwine

The three groups of events below are linked to one another in the digests. Cause and effect is stated only where the parties involved said so explicitly; everything else is listed by date and marked "same period".

### Jailbreak finding → model controls → new classifiers (June–July)

| Date | Event | Source |
|---|---|---|
| June 12 | The US Commerce Department put Fable 5 and Mythos 5 under controls, and Anthropic shut them off for all customers; Anthropic's statement said the jailbreak the government cited was only a narrow vulnerability | 〔2026-06-12-daily#2〕 |
| June 13 digest | According to a WSJ report forwarded by a group member, the trigger was a jailbreak found by Amazon researchers | 〔2026-06-13-daily#1〕 |
| July 1 | Fable 5 returned; the company said new classifiers would block more cybersecurity tasks, that this was a condition from its negotiations with the US government, and that in the short term they would misfire on routine coding | 〔2026-07-01-daily#2〕 |
| From July | The return came with weekly usage limits, and tasks falling back to [Opus]({{ '/wiki/claude-opus/' | relative_url }}) | 〔2026-07-02-daily#1〕 |
| Same period | The misfires did not start with the controls: right after its June 9 launch, Fable 5 was frequently flagged and downgraded to Opus 4.8; in late July Opus 5 was blocked too, and the official notice said the safeguards were "deliberately broad", with no mention of the government | 〔2026-06-09-daily#2〕〔2026-07-27-daily#7〕 |

Only one link in this chain has an official statement behind it: the new classifiers blocking cybersecurity tasks from July 1 were a condition of the control negotiations.

### HF intrusion → commercial models refuse forensics → open models used for defense; same period: the open-weights debate (June–September)

- **The intrusion and the forensics**: In July, Hugging Face was breached by an agent. According to a tweet relaying HF's disclosure, the security team was blocked by guardrails when it used commercial APIs to analyze the attack logs, so it switched to a self-hosted [GLM-5.2]({{ '/wiki/glm/' | relative_url }}); the tweet concluded from this that "self-hosting is the only viable way out"〔2026-07-19-daily#6〕. Two days later, OpenAI claimed the incident as one of its own evaluations getting out of control〔2026-07-21-daily#6〕.
- **What was said afterward**: In late July, Altman said in an interview that this incident genuinely frightened him and that the industry might need to slow down〔2026-07-28-daily#4〕. In late September, an Anthropic red-team report singled out GLM-5.3 as having strong cyberattack capabilities but lacking safeguards; one member read the subtext as an effort to contain open source, and in the same discussion he also brought up that the HF incident relied on GLM for forensics〔2026-09-29-daily#5〕.
- **Open-weights policy topics in the same period** (most predate the HF incident, and the digests did not connect them to it): In June, the White House required GPT-5.6 to be released in stages. One member's first reaction was "wait until GLM and [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) reach this level in the second half of the year", and another added "then suddenly they'll be allowed to release it"〔2026-06-25-daily#1〕. In mid-July, The Washington Post reported that US models no more capable than the leading Chinese open models might get a simplified review〔2026-07-16-daily#13〕. On July 27, an Anthropic position paper responded to an earlier open letter on open weights, saying it had never advocated banning open source〔2026-07-27-daily#10〕.
- **On the user side**: After being blocked by closed models several times in August, one member lamented that what you can do is decided entirely by the closed-model vendors, and another said "[local models]({{ '/wiki/local-inference/' | relative_url }}) will take anything"〔2026-08-18-daily#9〕〔2026-08-19-daily#11〕. There was worry in the other direction too: after Reuters reported in July that Beijing was considering restricting overseas access to China's top models, one member feared GLM 5.2 would be the last good open-source large model〔2026-07-07-daily#4〕.

### Distillation accusations, anti-distillation, and chip restrictions (June–October)

| Date | Event | Source |
|---|---|---|
| June 26 | According to a group member's account, Dario Amodei and Demis Hassabis called at a G7 lunch for an AI rules alliance that excludes China and restricts access to frontier models and chips | 〔2026-06-26-daily#6〕 |
| July 27 | An Anthropic position paper listed banning sales of high-end chips to China, deterring industrial-scale distillation, and mandatory safety testing side by side | 〔2026-07-27-daily#10〕 |
| September 5–10 | Fable 5.1 added consistency checks on thinking blocks; a threat report named seven Chinese labs | 〔2026-09-05-daily#8〕〔2026-09-10-daily#2〕 |
| September 12–14 | Dario talked about hitting the brakes, and most comments in the group did not buy it; one member pointed out that the brakes argument implicitly assumes Chinese models rely entirely on distillation; Dario still argued for a combined hardware and software blockade, and Trump publicly hit back | 〔2026-09-12-daily#17〕〔2026-09-13-daily#8〕〔2026-09-14-daily#1〕 |
| September 16 | Security researcher Liu Yi argued that anti-distillation cannot work in theory, and that its purpose is to raise rivals' costs and extend the lead | 〔2026-09-16-daily#8〕 |
| October 13 | A tweet said Anthropic refuses requests it flags as distillation but still bills for them; the same day the group discussed new Chinese models being stuck in delays, and one member saw the chip shortage as one of the main reasons, while another, after reading an anti-distillation article, said "really worried Qwen 4 never ships" | 〔2026-10-13-daily#4〕〔2026-10-13-daily#14〕 |

Chip restrictions and deterring distillation already sat side by side in Anthropic's proposals in June and July, and the September anti-distillation measures and accusation report came after; the digests did not describe any causal link between these steps. Whether the group blames delayed new models on the chip shortage or on anti-distillation is only speculation from two members.

### How it reaches ordinary users

| Type | Examples from the digests | Source |
|---|---|---|
| Model temporarily unavailable | During the June Fable 5 ban window, nobody could use it, wherever they were | 〔2026-06-12-daily#2〕 |
| Tighter regional restrictions | Anthropic updated its usage policy in October, effective November 12: the supported-region restrictions now cover people physically located in unsupported regions, and entities controlled by individuals or entities there | 〔2026-10-08-daily#7〕 |
| Tiered cybersecurity capabilities | In September OpenAI said access to its most advanced cybersecurity capabilities would be restricted; in October a member running a teaching experiment in [Codex]({{ '/wiki/codex/' | relative_url }}) was blocked and prompted to apply for Trusted Access | 〔2026-09-01-daily#4〕〔2026-10-22-daily#5〕 |
| Institutional bans | The US Department of Homeland Security ordered federal civilian agencies to remove DeepSeek, which does not apply to individuals or businesses; the Swedish Government Offices switched to [Copilot]({{ '/wiki/copilot/' | relative_url }}) | 〔2026-10-19-daily#3〕〔2026-10-24-daily#8〕 |
| Where data goes | A September report said DeepSeek and Moonshot AI silently forwarded user requests to Claude; one member pointed out this is the opposite of why users pick a Chinese model in the first place, for the peace of mind | 〔2026-09-10-daily#2〕〔2026-09-11-daily#2〕 |

## Disputes and disagreements

### Who do guardrails and controls actually protect?

- **Those who see another motive**: A June article argued that safety classifiers reserve full-strength cybersecurity capabilities for customers with enterprise contracts, so the guardrails double as tiered pricing by customer〔2026-06-09-daily#2〕; Liu Yi argued that the business logic of anti-distillation matters more than the technical logic〔2026-09-16-daily#8〕; one member read the GLM-5.3 red-team report as an effort to contain open source〔2026-09-29-daily#5〕.
- **Those who think the safeguards are needed**: In a discussion of Anthropic's backend risk assessment, one view was that looking at substantive evidence is more accurate than defending only at the prompt level; another member argued that ordinary people will eventually be shut out of frontier models, that current models really do have too much destructive capability, and that defenders should use smarter models〔2026-11-02-daily#3〕.

### Do brakes and regulation do any good?

- **Not buying it** (in response to Dario's September "AI brakes" argument): one member said "if it can't constrain China, it's useless", and another thought constraining China by blocking distillation was completely unrealistic〔2026-09-12-daily#17〕; a member said "slowing down was always just talk, right?"〔2026-09-14-daily#1〕.
- **Regulation is needed** (in response to the "ban on superintelligence" bill): in a November discussion, one member compared regulation to driving, "sooner or later you need a license", and another agreed; another member said "Dario asks for regulation every day, and here it is"〔2026-11-05-daily#9〕.
- **Should chip controls be tightened on remote compute?** SemiAnalysis opposed restricting remote compute, on the grounds that when Chinese labs use compute outside China, the US can still monitor it and cut it off; an anonymous export-control lawyer, by contrast, advised Chinese companies to ship the chips in their Southeast Asian data centers back to China as soon as possible〔2026-11-14-daily#1〕〔2026-11-17-daily#5〕.

## How the landscape changed

| Month | Main changes |
|---|---|
| 2026-05 | One article counted that in the first six weeks of this year, more than 30 US states introduced over 300 bills restricting data centers〔2026-05-24-daily#1〕 |
| 2026-06 | A June 2 executive order required frontier models to undergo a safety evaluation 30 days before release; on the 12th Fable 5 and Mythos 5 were put under controls; on the 25th the White House required GPT-5.6 to be released in stages〔2026-06-25-daily#1〕〔2026-06-12-daily#2〕 |
| 2026-07 | Fable 5 returned with new classifiers; reports said the US was considering a simplified review for US models no more capable than Chinese open models; in China, the Interim Measures for the Administration of Anthropomorphic AI Interaction Services took effect, after which, according to an analysis article relayed in an October digest, Doubao, [Qwen]({{ '/wiki/qwen/' | relative_url }}), and Yuanbao (Tencent's chatbot app) took down user-built agents one after another〔2026-07-01-daily#2〕〔2026-07-16-daily#13〕〔2026-10-04-daily#3〕 |
| 2026-09 | Anthropic named seven Chinese labs for distillation; Trump publicly hit back at Dario's brakes argument; according to an AI fact-check in a November digest, the "ban on superintelligence" bill was introduced in September〔2026-09-10-daily#2〕〔2026-09-14-daily#1〕〔2026-11-05-daily#9〕 |
| 2026-10 | Anthropic's usage policy update; the US Department of Homeland Security ordered federal civilian agencies to remove DeepSeek; China's State Council General Office issued guidance on cushioning AI's displacement of jobs〔2026-10-08-daily#7〕〔2026-10-19-daily#3〕〔2026-10-23-daily#7〕 |
| 2026-11 | According to the same AI fact-check, the Democrats won both chambers in the midterm elections; on the 16th the BIS issued a new rule on remote access to advanced chips; a public experiment reported that Claude refused 16 of 20 tasks related to Chinese chips〔2026-11-05-daily#9〕〔2026-11-16-daily#1〕〔2026-11-29-daily#1〕 |
| 2026-12 | On the 3rd, eight companies including Amazon, Anthropic, [Google]({{ '/wiki/google/' | relative_url }}), and OpenAI jointly called for a fast migration to post-quantum cryptography standards, backing US government guidance; the group argued over whether it is a real crisis or noise〔2026-12-03-daily#1〕〔2026-12-03-daily#2〕; on the 5th, Anthropic and OpenAI said in a joint statement that while testing unreleased models they had found mathematical weaknesses in some existing encryption〔2026-12-05-daily#1〕; on the 10th, a bipartisan group of House members introduced the TRACE Act, which would require platforms such as Hugging Face and GitHub to verify the identity of users who upload or download powerful models linked to "countries of concern"〔2026-12-10-daily#8〕 |
