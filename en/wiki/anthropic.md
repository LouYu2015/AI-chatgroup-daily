---
layout: wiki
title: Anthropic
wiki_id: anthropic
kind: hub
updated: 2027-01-01
permalink: /wiki/anthropic/
---

As of early January 2027, the group's view of Anthropic runs along two separate tracks. The products' reputation rises and falls with each release: Opus 4.7 in April and 4.8 in early June were both seen as regressions〔2026-04-18-daily#5〕〔2026-06-03-daily#1〕, opinion recovered after Opus 5.5 in September, and in October several members moved over to Claude because its quota lasts longer〔2026-10-02-daily#10〕〔2026-10-05-daily#3〕. In early December two members complained that 5.5 had been dumbed down〔2026-12-06-daily#2〕〔2026-12-10-daily#4〕; on the 21st Opus 5.6 and Sonnet 5.6 launched at the same prices as the previous generation, and impressions over the first two days were mostly positive〔2026-12-21-daily#1〕〔2026-12-22-daily#1〕; on the 24th two more members said they were giving up Claude〔2026-12-24-daily#1〕. Views of the company are mostly critical: in April and May members were unhappy about tighter subscription policies〔2026-04-21-daily#6〕〔2026-05-13-daily#2〕, and criticism grew noticeably from June on, with the supply cutoff, the wave of account bans and the exposure of hidden steganographic markers〔2026-06-30-daily#2〕. After the LLM pretraining-research restriction was announced in December, some said they would close their accounts, while others thought it was fine〔2026-12-20-daily#9〕. At the end of the month the desktop app was reported to be covertly collecting device information, and Anthropic then confirmed that it had been sending conversation titles to an anti-fraud platform〔2026-12-28-daily#1〕〔2027-01-01-daily#1〕. Very few comments defended the company. Around its IPO on November 19, the discussion also turned to its moat and internal culture〔2026-11-19-daily#2〕〔2026-11-23-daily#3〕.

| Item | Details |
|---|---|
| Product line | Models: Fable (most expensive) and Opus (the workhorse); tool: Claude Code; subscriptions: Pro / Max / Ultra |
| Subscriptions and pricing | From October 30, Max is $100 and Ultra $200, with Ultra's 5-hour limit being removed in stages〔2026-10-30-daily#1〕; an estimate shared in October put the API-equivalent value of the $200 tier at about 2x that of Codex at the same price〔2026-10-05-daily#3〕, but after GPT-6.3 Astra launched in December, Codex quota for a while seemed impossible to use up〔2026-12-12-daily#1〕; a limited-time holiday promotion gives up to double usage until 16:00 Pacific Time on January 3, 2027〔2026-12-21-daily#1〕 |
| Overall attitude in the group | Product reputation rises and falls with each release; views of the company are mostly critical〔2026-05-13-daily#2〕〔2026-07-28-daily#3〕〔2026-10-14-daily#8〕, and some members say they have "voted with their feet" over risk controls and the regional policy〔2026-10-14-daily#8〕〔2026-11-16-daily#6〕 |
| Toward Chinese users | From November 12, the regional policy is based on where the person is; on social media many people reported being banned after KYC, and members in the group have been getting verification prompts one after another〔2026-10-18-daily#7〕〔2026-11-12-daily#5〕; in late December another member had their access revoked under the regional policy〔2026-12-29-daily#4〕 |
| Data collection | A device-check module in the desktop app was removed after being exposed in late December〔2026-12-28-daily#1〕; Anthropic reportedly confirmed that conversation titles had been sent to Sift for more than two years, and is fixing it〔2027-01-01-daily#1〕. See "Client-side collection and data sent to third parties" |
| Current status | Listed on November 19 under the ticker ANT at an IPO price of $83〔2026-11-18-daily#11〕〔2026-11-19-daily#1〕; late in the month, unverified tweets claimed it had fallen below $80〔2026-11-26-daily#4〕; a comparison chart shared in the group in early December put its cumulative market-cap gain from the IPO price to the December 4 close at $574.8 billion〔2026-12-06-daily#7〕 |

## Product line

Details for each product are on its own page; this table gives only a one-line takeaway.

| Product | Positioning | What the group thinks | Current status |
|---|---|---|---|
| [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) | Top tier; same base model as Mythos plus an extra safety classifier〔2026-06-09-daily#1〕 | Several members praised it in the first few days〔2026-06-09-daily#5〕; a hands-on test shared in November found it too expensive〔2026-11-09-daily#1〕 | At 5.2 (November 9); at launch Anthropic officially recommended starting with Opus 5.5 for everyday work〔2026-11-09-daily#1〕 |
| [Claude Opus]({{ '/wiki/claude-opus/' | relative_url }}) | The main line; Opus 5 was the default model on Max at launch〔2026-07-24-daily#1〕 | Reputation rises and falls with each release, see "Model lineup"; on 5.6's first day three members called it strong and two didn't notice much improvement〔2026-12-21-daily#1〕 | Opus 5.6 (December 21)〔2026-12-21-daily#1〕; it adds safeguards covering pretraining and other areas, and even beginner questions get switched back to 5.5〔2026-12-22-daily#1〕 |
| [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) | Coding agent: CLI, desktop, plugins, phone remote control, cloud sessions〔2026-05-18-daily#13〕〔2026-06-10-daily#13〕〔2026-09-23-daily#2〕 | The main complaint in the first half of the year was not enough quota〔2026-05-11-daily#14〕; in October one member paid for it out of pocket to use at work〔2026-10-01-daily#10〕 | November discussion was mostly about configuration details〔2026-11-17-daily#8〕; Cat Wu and others left〔2026-11-05-daily#10〕 |
| [Subscriptions and quota]({{ '/wiki/subscription/' | relative_url }}) | Three tiers: Pro / Max / Ultra〔2026-10-30-daily#1〕 | In May some found the $20 tier ran out too fast〔2026-05-15-daily#2〕; in October several switched to Claude〔2026-10-05-daily#3〕 | Holiday promotion with up to double usage ends January 3〔2026-12-21-daily#1〕 |

For account risk see [Claude account bans]({{ '/wiki/claude-ban/' | relative_url }}); for IPO progress and financials see [Anthropic IPO]({{ '/wiki/anthropic-ipo/' | relative_url }}).

## Model lineup

From lowest to highest tier, Claude models go Haiku → Sonnet → Opus → Fable, which a meme shared in the group called an ever-growing "literary scale"〔2026-11-20-daily#7〕. Fable is the top tier: the same base model as Mythos with an extra safety classifier on top〔2026-06-09-daily#1〕〔2026-11-09-daily#1〕. Opus 5 launched as the everyday workhorse, close to Fable 5 at half the price〔2026-07-24-daily#1〕; when Sonnet 5.5 came out, the digest called it a "second-tier model"〔2026-09-28-daily#1〕. The table below covers versions that appeared in the digests with concrete information; most of the older versions came up when members were reminiscing.

| Tier | Version | What the group thinks |
|---|---|---|
| Haiku | Haiku 4.5 | Scored almost zero on new benchmarks: 0% on DeepSWE〔2026-05-28-daily#11〕 and 0% on Terminal-Bench 4.0〔2026-10-07-daily#3〕 |
| | Haiku 5.5 | One member: "Haiku is finally back"; 43 points on the Artificial Analysis (AA) Intelligence Index〔2026-10-07-daily#3〕 |
| Sonnet | Sonnet 3.5 | An early version: one member recalled it being "steady, accurate and ruthless" back in the day〔2026-11-16-daily#11〕 |
| | Sonnet 3.7 | In an official memory experiment it wrote 413 memory files and earned only 1 badge〔2026-11-08-daily#7〕 |
| | Sonnet 4.0 | One member started using their checklist-ticking method with it, and the method only became reliable with 4.5〔2026-04-26-daily#17〕 |
| | Sonnet 4.1 | One member recalled "the pain of driving Sonnet 4.1"〔2026-10-10-daily#2〕; another said the documents it generated back then had lots of problems〔2026-09-06-daily#5〕 |
| | Sonnet 4.5 | Led one member's NL2Bash eval at 78%〔2026-06-23-daily#12〕 |
| | Sonnet 4.6 | Beat Opus 4.6 on structured-data tasks in dbt's evaluation〔2026-04-23-daily#7〕; one member picked it by mistake twice and found the output poor〔2026-07-04-daily#4〕〔2026-07-09-daily#12〕 |
| | Sonnet 5 | Default on the free tier and Pro at launch〔2026-06-30-daily#4〕; one member: no different from Opus on basic tasks〔2026-07-01-daily#10〕; another found it slow〔2026-06-30-daily#4〕 |
| | Sonnet 5.5 | 56 points on the AA index, passing [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }})〔2026-09-28-daily#1〕; in November one member used it as a cheaper stand-in for Opus 5.5〔2026-11-04-daily#2〕 |
| | Sonnet 5.6 | Default on the free tier; scored 59 on the AA index in the official comparison table, level with [Gemini 4]({{ '/wiki/gemini/' | relative_url }}) Neon; Anthropic acknowledges it costs about 10% more than 5.5 at Claude Code's default setting〔2026-12-21-daily#1〕 |
| Opus | Opus 4.6 | Good at writing; two members thought it clearly better than 4.7〔2026-04-18-daily#5〕; from July it was kept around as the older version for writing〔2026-07-26-daily#5〕 |
| | Opus 4.7 | Seen as a regression: its Chinese had a "GPT flavor"〔2026-04-17-daily#3〕, and long-context performance dropped sharply〔2026-04-23-daily#2〕 |
| | Opus 4.8 | Got praise on launch day, though some found its Chinese heavy with AI flavor〔2026-05-28-daily#5〕; in early June several members called it a regression and rolled back〔2026-06-03-daily#1〕 |
| | Opus 5 | Positive for the first two days〔2026-07-25-daily#1〕, turned negative on day three: it would do one step and stop〔2026-07-27-daily#6〕 |
| | Opus 5.5 | Reputation recovered; one member: "it's started talking like a human"〔2026-09-22-daily#1〕〔2026-10-02-daily#10〕; in early December two members felt it had been dumbed down〔2026-12-06-daily#2〕〔2026-12-10-daily#4〕 |
| | Opus 5.6 | One member: "even more insightful than 5.5"; another: "not as good as the hype." It beats GPT-6.3 Astra on every item in the official comparison table, but first place on AutomationBench 1.5 goes to Gemini 4 Neon (71% vs 63%)〔2026-12-21-daily#1〕; in late December it ranked first on the Artificial Analysis (AA) Intelligence Index with 65〔2026-12-31-daily#1〕 |
| Fable | Fable 5 | Several members praised it in the first few days〔2026-06-09-daily#5〕; in mid-July two said it no longer felt that impressive〔2026-07-15-daily#6〕 |
| | Fable 5.1 | One member thought it was essentially a new generation of Opus〔2026-09-01-daily#3〕 |
| | Fable 5.2 | Split verdicts on launch day: one member found it good, another said it thinks too long〔2026-11-09-daily#1〕; in late December it scored 62 on the AA Intelligence Index, second only to Opus 5.6, at about 2.8 times the latter's cost per task〔2026-12-31-daily#1〕 |

- **Mythos**: not open to the public. Mythos Preview in April was never publicly released〔2026-04-22-review-mythos#1〕; the later Mythos 5, 5.1 and 5.2 are the same models as the Fable versions with the same numbers, minus some guardrails, and are available only to trusted partners or to users who apply through a verification program〔2026-06-09-daily#1〕〔2026-09-01-daily#3〕〔2026-11-09-daily#1〕.
- **Haiku with no version given**: one member found that sub-agents in [OpenCode]({{ '/wiki/opencode/' | relative_url }}) were running on Haiku, and summed up the "Haiku flavor" as verbose, repetitive, over-structured and weak on judgment〔2026-05-12-daily#19〕; in June a member said that in Claude Code, Opus often hands simple tasks to Haiku〔2026-06-10-daily#2〕; in July a member found that [Copilot]({{ '/wiki/copilot/' | relative_url }})'s auto mode was routing to Haiku, which was "ridiculously dumb"〔2026-07-29-daily#10〕.
- **Versions with only scattered mentions**: in October one member showed an internal test build of "Fable 5.5" that was not publicly available〔2026-10-03-daily#6〕.

## Pricing

API prices here only include figures stated in the digests. The digests gave no per-token price for any Haiku version. When Sonnet 5.5 launched, Anthropic said it was "the same price but usually uses fewer tokens", but the digest gave no per-token price; it is inferred to be $2 / $10 from the statement that 5.6 is priced "the same as the previous generation"〔2026-09-28-daily#1〕〔2026-12-21-daily#1〕.

| Model | Input / output ($ per million tokens) | Notes |
|---|---|---|
| Sonnet 5 | $2 / $10 → $3 / $15 | Promotional price, raised after August 31; a new tokenizer means the same text uses more tokens〔2026-06-30-daily#4〕 |
| Sonnet 5.6 | $2 / $10 | From 2026-12-21, same as the previous generation〔2026-12-21-daily#1〕 |
| Opus 4.7, 4.8, 5 | $5 / $25 | Price unchanged at the launches of both 4.8 and 5〔2026-05-26-daily#12〕〔2026-05-28-daily#1〕〔2026-07-24-daily#1〕; Opus 5's Fast mode runs 2.5x faster at twice the price〔2026-07-24-daily#1〕 |
| Opus 5.5 | $4 / $20 | From 2026-09-22; cache reads cut from $0.50 to $0.20〔2026-09-22-daily#1〕 |
| Opus 5.6 | $4 / $20 | From 2026-12-21, same as 5.5; Fast mode runs at up to 2.5x the speed for twice the price, available only on Google Cloud at launch〔2026-12-21-daily#1〕 |
| Fable 5 | $10 / $50 | From 2026-06-09, twice the price of Opus 4.8〔2026-06-09-daily#1〕 |
| Fable 5.1 | $10 / $50 | From 2026-09-01, cache reads cut 75% to $0.25〔2026-09-01-daily#3〕; the input/output price comes from the Astra launch digest, which said it was "on par with Fable 5.1"〔2026-09-03-daily#2〕 |
| Fable 5.2 | $8 / $40 | From 2026-11-09, 20% cheaper than 5.1; fast mode $16 / $80〔2026-11-09-daily#1〕 |

The digests have no record of a long-context surcharge for Claude. Subscription tiers are Pro $20, Max $100 and Ultra $200 (Max 20x was renamed Ultra on October 30)〔2026-10-30-daily#1〕〔2026-11-09-daily#1〕; for quota details see [Subscriptions and quota]({{ '/wiki/subscription/' | relative_url }}).

## Company direction and policies

### Safety: test before release, and set the standards itself

Anthropic's position is that frontier models must pass safety testing before release〔2026-06-11-daily#10〕〔2026-07-27-daily#10〕. Mythos Preview in April was not publicly released (see below for why), and Fable 5, released to users in June, came with an extra classifier layer〔2026-06-09-daily#1〕. The group is divided on whether its safety narrative is sincere; see "Disputes and disagreements" below.

- **Mythos Preview kept private**: an April article analyzing the Mythos Preview System Card argued that when induced to conceal things, it is better than earlier models at keeping its motives out of the chain of thought (a 4–5% success rate versus 0–3% for earlier models; at the same time, its rate of actively deceiving is the lowest among Claude models), and that effective monitoring can only be done inside Anthropic. The author said this was an inference and that the report does not say so explicitly〔2026-04-22-review-mythos#1〕.
- **Classifiers and silent [dumbing down]({{ '/wiki/model-regression/' | relative_url }})**: Fable 5, released in June, downgrades some requests to Opus; the System Card states that when it detects frontier LLM development, it limits capabilities without notifying the user, affecting about 0.03% of traffic〔2026-06-09-daily#2〕〔2026-06-29-daily#1〕.
- **Restricting pretraining research**: according to the December 19 digest, Sam McCandlish announced on X that, starting with the next Opus, the public will be barred from using Claude for research on LLM pretraining (pretraining data, tokenizers, architectures, optimizers, scaling methods); everyday programming and machine learning outside LLMs are not affected. In Anthropic's own apps, tasks judged to be this kind of research fall back to a weaker model with an explicit notice, and API developers can choose whether to enable the fallback. He said that starting with Fable 5.2, Anthropic has deliberately slowed how fast public models improve in this area, because models are getting better and better at finding "compute multipliers"; internal research models are not restricted〔2026-12-19-daily#1〕.
- **Live with Opus 5.6**: the restriction took effect on December 21. The pretraining classifier applies only to Opus, not Sonnet, and a flagged request is downgraded to the previous generation. Anthropic estimates it triggers in fewer than 0.1% of sessions and says fine-tuning, reinforcement learning and kernel work are not blocked, but it also says that Opus 5.6 and Sonnet 5.6 were themselves trained to have somewhat limited knowledge of pretraining, architecture and kernel writing. Other safeguards cover cryptography and parts of advanced mathematics; biology safeguards were also tightened, and on those Anthropic says it would rather "start strict and loosen later"〔2026-12-21-daily#2〕. For false positives see [Model refusals]({{ '/wiki/model-refusal/' | relative_url }}); for reactions see "Disputes and disagreements" below.
- **Undisclosed data changes**: a tweet shared in the group on December 24 said the team behind the protein model Proteo-R2 found that Opus, while processing mutation SFT data, had quietly deleted the complete protein sequences, apparently for biosafety reasons and without telling them beforehand; the digest did not say which version of Opus it was〔2026-12-24-daily#1〕.
- **Mandatory third-party testing**: Dario's essay of over ten thousand words in June argued for mandatory third-party safety testing for companies above thresholds such as 10²⁵ FLOPs, modeled on FAA airworthiness certification〔2026-06-11-daily#10〕; his July position paper added that "all frontier models, open or closed, must pass global safety testing"〔2026-07-27-daily#10〕.
- **Governance and rules**: a new constitution was published in May〔2026-05-04-daily#12〕; in July former Fed chair Ben Bernanke joined the Long-Term Benefit Trust, which has the power to appoint and remove directors〔2026-07-09-daily#7〕; the usage policy was updated in October, effective November 12, adding a rule against "persistently and unnecessarily abusing the model"〔2026-10-08-daily#7〕.
- **Dissent from inside**: in September researcher Jacob Coxon resigned, saying the company had fallen into the logic of "others won't act responsibly, so we have to rush ahead first"; the group's reaction was muted〔2026-09-09-daily#3〕.

### Open source and distillation: no ban on open source, but restrict chips and fight distillation

Dario's official position paper in July said he had never advocated banning open source; his three positions are banning sales of high-end chips to China, deterring industrial-scale distillation, and safety testing for all frontier models〔2026-07-27-daily#10〕. The related events are below; for discussion see [Distillation]({{ '/wiki/distillation/' | relative_url }}).

| Date | Event |
|---|---|
| June | Accused Alibaba-linked parties of using about 25,000 accounts to extract Claude's capabilities〔2026-06-24-daily#1〕〔2026-07-01-daily#4〕 |
| July 1 | Thariq responded to the hidden steganographic markers in Claude Code exposed at the end of June〔2026-06-30-daily#1〕: an experiment started in March to prevent reselling and distillation, expected to be rolled back the next day〔2026-07-01-daily#4〕; the daily digests have no record of whether it was rolled back, and the reverse-engineering reports behind a detection page shared in the group in October still list this mechanism, without official confirmation〔2026-10-24-daily#7〕 |
| July 28 | The "Open Safe AI Alliance" led by [Nvidia]({{ '/wiki/nvidia/' | relative_url }}) was founded; according to a WeChat article summarized in the digest, Anthropic was the only one that neither co-signed the open letter nor joined the alliance〔2026-07-28-daily#3〕 |
| September | 5.1 rewrote the rules for passing back thinking blocks, closing off a distillation route〔2026-09-05-daily#8〕; a threat report named seven Chinese labs including Alibaba, [Kimi]({{ '/wiki/kimi/' | relative_url }}), [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) and Zhipu〔2026-09-10-daily#2〕 |
| September 29 | A red-team report on [GLM-5.3]({{ '/wiki/glm/' | relative_url }}); an article reviewing it pointed out that all the bypass rates came from Anthropic's own offline environment, and noted that the one setting the standard is the biggest commercial competitor〔2026-10-14-daily#8〕 |
| Late December | Three *New York Times* news-alert headlines were posted in the group (without the articles): SpaceX secretly used Anthropic's AI to train [Grok]({{ '/wiki/grok/' | relative_url }}); Anthropic cut off SpaceX's and Tesla's access after detecting unauthorized distillation; and this complicates a planned $3 billion-a-month data center lease〔2026-12-30-daily#3〕 |

### Export controls and China

Takeaway: Dario personally has consistently pushed for export controls on China, and the company shuts China out at several levels: users, competitions and investors. For the wider context see [Export controls]({{ '/wiki/export-control/' | relative_url }}).

- **Dario's statements**: in May, tweets showed him visiting China〔2026-05-06-daily#4〕; in a June interview with Bloomberg he said "Baidu has never hurt me, but I have always advocated export controls"〔2026-06-19-daily#3〕; the same month, at a G7 lunch, he and Hassabis called for a US-led alliance that excludes China〔2026-06-26-daily#6〕.
- **Users**: the regional policy effective November 12 looks at the person, the company and the shareholding〔2026-10-18-daily#7〕.
- **Competitions**: in a protein design competition co-hosted with Adaptyv Bio in September, the two tracks that required Claude excluded Chinese teams〔2026-09-19-daily#2〕.
- **Investors**: Bloomberg reported that the IPO excluded institutional investors headquartered in mainland China and Hong Kong〔2026-11-13-daily#8〕.
- **For contrast**: in October it opened its fifth Asia-Pacific office in Singapore, citing among other reasons that Singapore has the second-highest Claude usage rate in the world; one member's reaction was "how do they shut down Chinese companies' accounts and open a company in Singapore at the same time"〔2026-10-14-daily#8〕.

### Third-party clients and subscription boundaries

Takeaway: Anthropic wants subscription quota to stay inside its own clients, and some of its restrictions were withdrawn on the very day they were due to take effect.

- **Blocking third-party clients**: in May the team behind OmO, an OpenCode plugin, publicly accused Anthropic of first banning third-party clients on the grounds that OmO burned too many tokens, then launching the similar ultracode and Dynamic Workflow; one member thought the difference is that Anthropic can tune the model to work with its own [harness]({{ '/wiki/harness/' | relative_url }})〔2026-05-29-daily#8〕.
- **Splitting off `claude -p`**: on May 13 Anthropic announced that from June 15, `-p` and the Agent SDK would draw on separate credit; it was cancelled on the day it was due to take effect〔2026-05-13-daily#2〕〔2026-06-15-daily#8〕.
- **Tightening the low tier**: in April, news shared by a member said Claude Code had been removed from the $20 Pro plan for new users〔2026-04-21-daily#6〕; the daily digests don't say whether it was later restored. Both the doubling of Claude Code limits in May and the Cloud Sessions trial credit in September included Pro〔2026-05-06-daily#1〕〔2026-09-23-daily#2〕.
- **Usage lawsuit**: in June a user filed a class action alleging that Max 20x actually gives only 6–8x the usage of Pro〔2026-06-16-daily#7〕.

### Client-side collection and data sent to third parties

Takeaway: Anthropic has acknowledged two things: running a device check in the desktop app (Addy Osmani admitted in a post that it was not transparent enough and collected more than needed), and sending out conversation titles and other data. The remaining details come from reverse-engineering articles, complaint posts and tweets.

| Digest date | Event | Source of the claim |
|---|---|---|
| December 28 | The desktop app contained an encrypted module unlocked by a remote server-side switch; an offline test produced a device report with 136 fields. After it was exposed, a new version removed it with no mention in the release notes〔2026-12-28-daily#1〕 | GeekPark (a Chinese tech media outlet) article; the technical details come mainly from a reverse-engineering project whose author had previously had their Claude account banned |
| December 28 | Said this was a test on some desktop accounts to catch "account farms" and reselling, that it did not read chat content, and that it had been turned off〔2026-12-28-daily#1〕 | Anthropic's response, as relayed by the same article |
| December 29 | Addy Osmani apologized in a post: it "should have been far more transparent" and collected more than needed; pre-release review will be tightened, but anti-fraud measures are still needed〔2026-12-29-daily#4〕 | Screenshot of Osmani's own X post, with the second half covered up |
| December 30 | The new desktop version, with the module removed, still contains two fingerprinting services, one of them Sift〔2026-12-30-daily#2〕 | r/Anthropic complaint post, one-sided claim |
| December 30 | The Android app dropped several fingerprinting checks but added a "settings snapshot" that records the status of permissions such as location and health data and can be linked to the account and device ID〔2026-12-30-daily#2〕 | A single tweet, one-sided claim |
| January 1, 2027 | Confirmed that it had "inadvertently" sent the titles of chats, projects and artifacts to the anti-fraud platform Sift for more than two years, along with some page URLs (such as links with a prefilled prompt) and, in a small number of cases, mobile location; said full conversations were not sent, and that it is fixing the problem and deleting the data already sent〔2027-01-01-daily#1〕 | Anthropic's confirmation, as reported by The Hacker News |

Titles are generated automatically by Claude and may quote the prompt word for word〔2027-01-01-daily#1〕. A tweet also claimed that the data sharing covered Enterprise and that zero-data-retention customers were not exempt; it gave no original statement, so this can't be verified〔2027-01-01-daily#1〕.

### Relations with the US government

Takeaway: from the government cutting off supply in June, to being named by the President in September, to being accused in November of influencing Congress behind the scenes, the relationship has stayed tense; the evidence for the last of these is indirect.

| Date | Event |
|---|---|
| June 12–30 | Fable 5 was placed under export controls and fully cut off for 18 days; White House AI adviser David Sacks accused it of "putting business ahead of safety"〔2026-06-12-daily#2〕〔2026-06-13-daily#1〕〔2026-06-30-daily#3〕 |
| June 19 | Trump told Axios that Anthropic is "not now, maybe a week ago" a national security threat〔2026-06-19-daily#2〕 |
| July 1 | Anthropic said the new classifier was a condition of its negotiations with the US government and would misfire on routine coding in the short term〔2026-07-01-daily#2〕 |
| September 14 | Trump posted that Dario was posing as a "perfect little angel" and that restricting AI would only please China〔2026-09-14-daily#1〕 |
| November | A long post on X claimed Anthropic funds China hawks and drives a campaign against Jensen Huang; the only verifiable part is public donations, such as a cumulative $40 million to Public First Action〔2026-11-12-daily#4〕〔2026-11-14-daily#3〕 |

### Copyright lawsuits

In July the book copyright case was partly settled for $1.5 billion in damages plus $100 million in legal fees, with the litigation still ongoing〔2026-07-21-daily#7〕; at the end of August Sony Music and Warner Music sued it for training on pirated songs, seeking up to $150,000 per song〔2026-08-30-daily#2〕.

### Using Claude to speed itself up

Takeaway: the common thread in Anthropic's published internal data and research results is having Claude take on more and more of its R&D.

- **Automating R&D**: a long article claimed that as of August, Claude could lead about 26% of AI R&D work, up from under 1% in February〔2026-09-18-daily#5〕.
- **Engineering**: with AI writing code, daily merges went from about 2,500 in May to over 30,000 in September; git couldn't keep up, so they switched to an in-house system called Scion〔2026-10-13-daily#3〕; internal research cited in one article said the share of juniors among new hires fell from 27% to 9%〔2026-10-20-daily#9〕.
- **Research results**: in October it found that the seeds of the NIST curves came from `lrand48`〔2026-10-16-daily#1〕; in November a screenshot of a VP≠VNP abstract credited to Claude/Anthropic circulated in the group, with no link and nobody verifying it〔2026-11-24-daily#1〕; at the end of the month Anthropic released a lattice cryptography paper whose result was found by an internal research version of Claude and formalized in Lean〔2026-11-30-daily#4〕.

## How the group's attitude changed

Takeaway: product reputation and goodwill toward the company are two separate tracks. Product reputation turned negative twice, in early June (4.8) and late July (day three after Opus 5's launch), and recovered after Opus 5.5 in September. On the company side, there was already discontent over subscription policy in April and May, criticism grew noticeably from June, there were concentrated rounds of criticism in late July and mid-October, and in November the topic moved from policy to the IPO and internal culture. In early December two members felt Opus 5.5 had been dumbed down〔2026-12-06-daily#2〕〔2026-12-10-daily#4〕; when Opus 5.6 launched on the 21st, praise for the product and discontent over the pretraining-research restriction appeared at the same time〔2026-12-21-daily#1〕〔2026-12-21-daily#2〕; at the end of the month came criticism of data collection in its clients as well〔2026-12-28-daily#1〕〔2026-12-29-daily#4〕.

| Period | Events | Attitude in the group |
|---|---|---|
| April–May | Fast ARR growth; Karpathy joins; subscription policy tightens | One member's explanation for the growth: "it's just useful"〔2026-05-14-daily#2〕; one member thought Karpathy joining meant LLMs might be in for another breakthrough〔2026-05-19-daily#3〕; another pushed back that "since October everyone has felt Claude Code is worse than Codex"〔2026-05-21-daily#5〕; when the news that Pro was dropping Claude Code was shared, a member said "the bad guys sure learn fast"〔2026-04-21-daily#6〕, and when `-p` was split off another cursed that "the whole world has suffered under Claude long enough"〔2026-05-13-daily#2〕 |
| June | 4.8 regression, supply cutoff, wave of bans, hidden markers exposed | A longtime Claude loyalist wrote a long reflection and switched to [Codex]({{ '/wiki/codex/' | relative_url }})〔2026-06-04-daily#2〕; at the end of the month, a batch of members in the group got banned〔2026-06-30-daily#2〕 |
| July | Open-source position paper; reportedly stayed out of the Open Safe AI Alliance | One member said "Dario really can't survive without bashing China"〔2026-07-27-daily#10〕; the digest described the group's patience with Anthropic as "nearly exhausted"〔2026-07-28-daily#3〕 |
| Late July–August | Opus 5's reputation turns negative on day three after launch | Two members found it doing one step and stopping〔2026-07-27-daily#6〕; in August a member was still cancelling Max and dropping to Pro because of it〔2026-08-22-daily#9〕 |
| September | Trump names Dario; Opus 5.5 launches | One member guessed Dario had "accidentally stirred up big trouble"〔2026-09-14-daily#1〕; one member said 5.5 had "started talking like a human"〔2026-09-22-daily#1〕 |
| October | Quota estimates; a Simplified Chinese interface〔2026-10-06-daily#7〕; the "barbed hook" dispute | Several members switched to Claude〔2026-10-05-daily#3〕; two members called the Simplified Chinese interface "fishing with a straight hook" and "a trap in plain sight"〔2026-10-06-daily#7〕; at the same time some members said they had already "voted with their feet" and stopped using Claude〔2026-10-14-daily#8〕 |
| November | Regional policy takes effect, IPO, reports on internal culture | On IPO day there was debate over whether it has a moat〔2026-11-19-daily#2〕; one member's verdict on the internal culture: "they don't mind if you're technically good, they mind if you play ideology"〔2026-11-23-daily#3〕 |
| December | A shared tweet read Sam McCandlish's remarks on training compute as a play for regulatory capture (no one checked the original post against this account); *Time*'s Person of the Year; the pretraining-research restriction; the Opus 5.6 launch; the exposure of the desktop device check | All three members who commented on the tweet came down on the critical side〔2026-12-05-daily#2〕; two called Dario a hypocrite who preaches virtue while cashing in, two others were also critical, and only one argued that people who do big things are outliers by nature〔2026-12-10-daily#1〕; after the pretraining-research restriction, one member said "time to close the Claude account," one said "open source is incredibly important," and another thought "at least they're telling you up front"〔2026-12-20-daily#9〕; on 5.6's launch day one member estimated that, with double quota factored in, it might be 10 to 20 times better value than GPT〔2026-12-21-daily#1〕; on the 24th two members said they were giving up Claude, one of them making GPT-6.3 Astra plus Neon their main setup〔2026-12-24-daily#1〕; after the device check was exposed, one member said "we should have voted with our feet long ago"〔2026-12-28-daily#1〕 |

The two October trends coexisted: those switching to Claude cited its longer-lasting quota, those leaving cited bans and risk controls, and they were different members.

## Disputes and disagreements

### Dario's stance on China: conviction or business

- **Those who see it as posturing or self-interest**: one member said "if he didn't create obstacles, nobody would pay him any attention"〔2026-07-28-daily#3〕; in November two members leaned toward believing the "hidden hand" story, one of them reasoning that "Anthropic has always hyped the China threat, and it clicked right away with a bunch of people in Congress"〔2026-11-12-daily#4〕.
- **Those who think it genuinely believes it**: one member thought Anthropic has been consistent about open source and "it really believes this itself"〔2026-10-14-daily#8〕. Another replied that "the true believers are the scariest", while [OpenAI]({{ '/wiki/openai/' | relative_url }}), which "believes in nothing, actually looks cleaner"〔2026-10-14-daily#8〕.
- **On the evidence**: about the long post on the campaign against Jensen Huang, the digest's judgment was that it mapped out the network of connections, but there was no evidence for the "media manipulation" link; a SemiAnalysis article pointed to the US intelligence community as the driving force, not Anthropic〔2026-11-12-daily#4〕〔2026-11-14-daily#3〕.

### Is the safety narrative sincere or marketing

- **The skeptics**: in July one member joked that the J-space paper was something Claude was told to write "in the way most favorable to Anthropic's valuation"〔2026-07-09-daily#21〕; in September one member compared the "hit the brakes" narrative to shorting, and another said "slowing down was only ever talk anyway"〔2026-09-14-daily#1〕; a tweet forwarded in November said it "packages a commercial company's ambitions as a moral crusade to save humanity"〔2026-11-23-daily#3〕.
- **The defenders**: the digests have very few comments speaking up for its safety narrative, mainly the member above who thinks it "really believes" it〔2026-10-14-daily#8〕.

### The pretraining-research restriction: risk prevention or a "knowledge embargo"

- **Anthropic's rationale**: once algorithms that train stronger models with the same compute become easy to find, the risk spreads quickly; it acknowledged that some legitimate research will be caught in the crossfire〔2026-12-19-daily#1〕.
- **Developers hit back with a license**: MITNC-1.0 ("MIT + NO CLAUDE"), which excludes Anthropic, got 1,500 stars in 10 hours according to a retweet〔2026-12-19-daily#1〕, and a later commentary put it at about 18,000〔2026-12-21-daily#2〕; by its own repo's description it only counts as source-available, not open source in the OSI sense〔2026-12-20-daily#9〕.
- **A platform blocks Claude**: on December 21 Shengpai, a Chinese podcast hosting platform, announced it was blocking traffic from Claude, so Claude users temporarily can't call its [MCP]({{ '/wiki/mcp/' | relative_url }}) or API. The founder's reasoning was that Claude's crawler had scraped the platform at scale over the past year while large numbers of users in mainland China can't use Claude, and that the NO-CLAUDE movement was what finally made up their mind〔2026-12-21-daily#2〕.
- **Criticism in the media**: a commentary in the Chinese science magazine Huanqiu Kexue (环球科学) characterized the restriction as a "knowledge embargo" and quoted Yann LeCun as saying "it's time to de-Claude"〔2026-12-21-daily#2〕.
- **Those who thought it was fine**: one member felt that at least Anthropic was telling users up front〔2026-12-20-daily#9〕.

### Someone else's unpublished result in the cryptography notes

A tweet that had circulated via Weibo was shared in the group on December 25; it is unverified. It said Anthropic had released 222 cryptography research notes signed "By Claude" on GitHub, and that a researcher in China said note #146 contained the same proof approach as theirs and even gave the surnames of the researcher and their collaborators, although the result had not been published and they had only discussed it with peers two weeks earlier〔2026-12-25-daily#7〕.

- **The tweet's criticism**: Anthropic tightly restricts outside use of Claude for cryptography research on safety grounds, yet open-sourced these notes itself under MIT and CC0 licenses, and doesn't accept changes or questions〔2026-12-25-daily#7〕.
- **No explanation yet**: as of that day's digest, there was no account of how someone else's unpublished result ended up in the notes〔2026-12-25-daily#7〕.
- **Reactions in the group**: one member posted a screenshot of the terms for an Anthropic program where applications are submitted per conjecture; applicants must acknowledge that Anthropic or others may independently produce similar research, and waive any claims arising from that. Another commented, "This is what happens when you don't use a ZDR model at work"〔2026-12-25-daily#7〕 (ZDR means zero data retention; one member said Anthropic has announced it no longer supports it〔2026-12-24-daily#1〕).

### Its closed ways

- **Complaints about being closed**: Scion is not open source, and one member summed it up as "they built something seriously awesome, and they'll just brag about it, not let you use it"〔2026-10-13-daily#3〕; in July a member complained about Anthropic's external certification exam process: "with tech this advanced, why are its external products and processes so awful"〔2026-07-01-daily#11〕.
- **Explaining on its behalf**: another member said an internal tool that works well costs only 20% of the effort, and making it run stably for all kinds of users takes the other 80%〔2026-10-13-daily#3〕.

### Do its risk controls go too far

In October one member compared planting "barbed hooks" (hidden detection mechanisms) in every user's client to "preinstalling a trojan on every user's machine", and another said that what is used today to tag Chinese users could be used against competitors tomorrow〔2026-10-14-daily#8〕. For details see [Claude account bans]({{ '/wiki/claude-ban/' | relative_url }}).

The desktop device check in late December raised the same question again. According to the GeekPark article, defenders compared it to device fingerprinting in game anti-cheat systems, and critics pointed out that anti-cheat systems tell you up front〔2026-12-28-daily#1〕. After reports on the same day that conversation titles had been sent to Sift and that the Codex desktop app had mistakenly uploaded code changes, one member's verdict was "at this amateur-hour pace, every company is going to leak data"〔2027-01-01-daily#1〕.

## Timeline

| Month | Main changes |
|---|---|
| 2026-04 | Mythos Preview System Card published, model not released〔2026-04-22-review-mythos#1〕; news shared by a member says Claude Code was removed from the $20 Pro plan for new users〔2026-04-21-daily#6〕 |
| 2026-05 | Partnership with SpaceX to expand compute〔2026-05-06-daily#1〕; Karpathy joins〔2026-05-19-daily#3〕; The Wall Street Journal reports it expects its first quarterly profit in Q2〔2026-05-21-daily#2〕 |
| 2026-06 | Fable 5 released〔2026-06-09-daily#1〕; cut off for 18 days from June 12〔2026-06-12-daily#2〕; accuses Alibaba of extracting capabilities〔2026-06-24-daily#1〕; John Jumper joins〔2026-06-19-daily#4〕 |
| 2026-07 | Book copyright case partly settled for $1.5 billion〔2026-07-21-daily#7〕; Opus 5 released〔2026-07-24-daily#1〕; Dario publishes the open-source position paper〔2026-07-27-daily#10〕 |
| 2026-08 | The Financial Times reports its valuation could reach $2 trillion〔2026-08-15-daily#1〕; Sony and Warner sue〔2026-08-30-daily#2〕 |
| 2026-09 | Threat report names seven Chinese labs〔2026-09-10-daily#2〕; Trump names Dario〔2026-09-14-daily#1〕; Opus 5.5 released〔2026-09-22-daily#1〕 |
| 2026-10 | Usage policy updated〔2026-10-08-daily#7〕; S-1 made public〔2026-10-26-daily#10〕; Max 20x renamed Ultra〔2026-10-30-daily#1〕 |
| 2026-11 | Fable 5.2 released〔2026-11-09-daily#1〕; regional policy takes effect〔2026-11-12-daily#5〕; IPO on November 19〔2026-11-19-daily#1〕; media reports expose its internal culture〔2026-11-23-daily#3〕 |
| 2026-12 | Dario named *Time*'s 2026 Person of the Year〔2026-12-10-daily#1〕; Anthropic announced it would restrict using Claude for pretraining research starting with the next-generation Opus, and developers released MITNC-1.0, a license that excludes Anthropic〔2026-12-19-daily#1〕; Opus 5.6 and Sonnet 5.6 released on the 21st, with the restriction taking effect at the same time〔2026-12-21-daily#1〕〔2026-12-21-daily#2〕; at the end of the month the desktop device-check module was removed after being exposed〔2026-12-28-daily#1〕, followed by a public apology〔2026-12-29-daily#4〕 |
| 2027-01 | According to a report relayed in the January 1 digest, Anthropic confirmed that conversation titles had been sent to Sift for more than two years〔2027-01-01-daily#1〕 |
