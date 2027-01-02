---
layout: wiki
title: Model Distillation
wiki_id: distillation
kind: concept
updated: 2026-12-30
permalink: /wiki/distillation/
---

When the group talks about "model distillation", it mostly means training your own model on the outputs of a stronger one (usually closed models such as Claude or Fable), plus the countermeasures closed-model vendors take against it. As early as April 2026 someone in the group asked whether Chinese models had been relying on distillation all along 〔2026-04-16-daily#5〕. From late June on, accusations from [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) and assorted rumors kept surfacing 〔2026-07-01-daily#4〕〔2026-07-18-daily#2〕, and the discussion peaked in September, when Anthropic's threat intelligence report named seven Chinese labs 〔2026-09-10-daily#2〕. As of the end of December 2026 the group has not settled on either extreme, "it's all distilled" or "it's all a smear". One member thinks some distillation is certainly happening, but that "pure distillation would have a hard time reaching this score and this level" for [Kimi]({{ '/wiki/kimi/' | relative_url }}) 〔2026-07-21-daily#2〕. In both July and September, members questioned the credibility and motives of Anthropic's accusations 〔2026-07-18-daily#2〕〔2026-09-11-daily#2〕. The other kind of "distillation", turning personal experience and sessions into a [Skill]({{ '/wiki/skill/' | relative_url }}), is covered in [Know-how Distillation]({{ '/wiki/know-how-distillation/' | relative_url }}).

| Item | Details |
|---|---|
| Core question | How much of Chinese models' capability comes from distilling closed models; whether closed-model vendors can stop it |
| Most important accusation | Anthropic's September threat report: seven Chinese labs, with Alibaba alone at 151 million+ interactions 〔2026-09-10-daily#2〕 |
| Countermeasures | Fable 5.1 requires returned thinking blocks to match the original context 〔2026-09-05-daily#8〕; according to a tweet, requests judged to be distillation get a [refusal]({{ '/wiki/model-refusal/' | relative_url }}) and are still billed 〔2026-10-13-daily#4〕 |
| Main disagreements | Whether the accusations are credible, and whether there is a commercial motive behind them 〔2026-09-11-daily#2〕; how much of Chinese models' progress is due to distillation 〔2026-07-21-daily#2〕 |
| Chinese vendors | According to a leak, ByteDance said it won't distill 〔2026-08-06-daily#3〕; one industry analysis says China has moved from "hard distillation" to "soft distillation" 〔2026-09-20-daily#8〕 |

## Core questions

### What the accusations are, and what kind of claim each one is

Nearly every accusation recorded in the digests comes from Anthropic's side or from secondhand retellings. None of the named vendors responded to a distillation accusation in the digests, and none admitted to it. The table is ordered by digest date.

| Date | Accuser | Accused | Nature and the group's take |
|---|---|---|---|
| July 1 | Anthropic (per a RuntimeWire report) | An Alibaba-linked operator | Accusation: used 25,000 accounts to mine Claude in bulk to train [Qwen]({{ '/wiki/qwen/' | relative_url }}); the digest saw this as consistent with account sellers saying they were being watched "because of Alibaba" 〔2026-07-01-daily#4〕 |
| July 16 | None (member speculation) | Kimi K3 | Speculation: after K3 launched, one member joked that Anthropic would be publishing another post; another suspected API relays were selling the data 〔2026-07-16-daily#4〕 |
| July 18 | Rumored to be Anthropic | Kimi K3 | Unverified claim; as one member summarized it, the supposed evidence was that K3 sometimes answers "Claude" when asked "who are you"; some members thought it was more of a meme, spread by an X account known for its anti-China stance 〔2026-07-18-daily#2〕 |
| July 21 | A PDF circulating online | GLM, DeepSeek, Kimi and others | Rumor: claimed GLM had cracked Fable's encrypted chain of thought in April–May, but Fable only launched in June, so the group judged it fake 〔2026-07-21-daily#3〕 |
| After K3's launch (retold in the August 8 digest) | The White House (per a long profile piece) | Kimi K3 | Secondhand: while summarizing a long profile, the digest mentioned in passing that K3 topping Code Arena triggered a White House distillation accusation; timing and content unclear, not discussed in the group 〔2026-08-08-daily#1〕 |
| August 22 | None (rumor) | "Big tech companies" | Rumor: free Fable 5 reverse-proxy "charity" sites are run by big companies to collect distillation data; one member confirmed that buying data "happens out in the open" 〔2026-08-22-daily#8〕 |
| September 10 | Anthropic threat intelligence report | Alibaba, Moonshot AI, DeepSeek, Zhipu, Xiaomi, SenseTime, MiniMax | Accusation with volumes and methods (see table below); the group offered three explanations for "silently forwarding user requests" 〔2026-09-10-daily#2〕 |
| September 11 | Tweets and WeChat screenshots circulating online | Moonshot AI | Rumor (not a distillation accusation itself): "16 people taken away"; one member guessed it was linked to the September report; Moonshot AI's statement said the online claims about its founder and employees were pure fabrication and that it had reported them to the police, without mentioning distillation 〔2026-09-11-daily#1〕 |
| December 30 | Anthropic (per *New York Times* news-alert headlines) | SpaceX ([Grok]({{ '/wiki/grok/' | relative_url }})) | Only the headlines were posted in the group, without the articles: they said SpaceX secretly used Anthropic's AI to train Grok, and that Anthropic cut off SpaceX's and Tesla's access after detecting unauthorized distillation; the group did not discuss whether it was true 〔2026-12-30-daily#3〕 |

The September report is the only accusation that gives interaction volumes per lab. It says that DeepSeek and Moonshot, besides distilling directly, silently forwarded users' requests to Claude without the users' knowledge and used the responses as training data 〔2026-09-10-daily#2〕.

| Lab | Interaction volume per the report | Method per the report |
|---|---|---|
| Alibaba (Qwen) | 151 million+ (May–July) | 3 million per day at peak, 3,500+ fake accounts |
| Moonshot AI (Kimi) | 23 million+ (May–July) | Silently forwarded user requests; replayed requests across sessions to crack thinking signatures |
| DeepSeek | 12.1 million+ (14 days in July) | Targeted interception of [Claude Code]({{ '/wiki/claude-code/' | relative_url }})/SDK user traffic |
| Zhipu (GLM) | 3.4 million+ (17 days in June–July) | Extracted CoT, cleaned it and used it for training |
| Xiaomi | 400,000+ (20 days in March–April) | Harvested sessions after a free MiMo trial |
| SenseTime | Not listed | Bought users' conversations with Claude from third-party data vendors |
| MiniMax | Not listed | Set up API relays through shell companies |

All of these numbers come from the report 〔2026-09-10-daily#2〕; nobody in the group verified them independently. For the models themselves, see [Open and Chinese Models]({{ '/wiki/open-models/' | relative_url }}), [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) and [GLM]({{ '/wiki/glm/' | relative_url }}).

### How closed-model vendors fight distillation

The countermeasures mentioned in the digests are mostly Anthropic's. Some are about detection and tracing (steganographic markers); most aim to keep the other side from getting the chain of thought, or all of it, and to raise the cost of collecting data.

| Measure | When | What it does | Source and caveats |
|---|---|---|---|
| Hidden fingerprints and steganographic markers | Started in March, rollback promised on July 1 | An Anthropic product lead said this was an experiment against reseller abuse and distillation attacks, and that stronger mitigations had been deployed 〔2026-07-01-daily#4〕 | Official response on X; for the full story see [Claude Account Bans]({{ '/wiki/claude-ban/' | relative_url }}) |
| Thinking-block consistency check | Applies first to API accounts created after August 31 | Returned thinking blocks must exactly match the original system prompt, tools and history, or the request errors out or the blocks are silently dropped; this shuts the route of coaxing the model into spitting out its encrypted reasoning 〔2026-09-05-daily#8〕 | One news report; at the time of the report older accounts were not yet affected, and it said the check would later extend to all accounts; a side effect is a higher cache hit rate |
| Three lines of defense | A summary from mid-September | Classifiers that detect chain-of-thought extraction; hiding or compressing the chain of thought; detecting overlap between outputs and the chain of thought 〔2026-09-16-daily#8〕 | Interview with security researcher Liu Yi |
| Billed even when refused | October 13 | Requests judged to be "copying homework" are refused but the API fee is still charged, so distillation scripts burn money for nothing 〔2026-10-13-daily#4〕 | A tweet's retelling of an Anthropic article; the group did not dig into the original |

For details on the Fable 5.1 model, see [Fable 5]({{ '/wiki/fable-5/' | relative_url }}). On thinking signatures: the September report says Moonshot AI "replayed requests across sessions to crack thinking signatures" 〔2026-09-10-daily#2〕, and back in July one member had already said that "using the signature to reverse-engineer the chain of thought is an open secret" 〔2026-07-21-daily#2〕.

### Can distillation be stopped in principle

Liu Yi's view is that "anti-distillation is a false proposition": it can't be defended against in theory. The more realistic goal for US frontier companies is to raise rivals' cost of collecting data and extend their own lead, and the business logic matters more than the technical logic 〔2026-09-16-daily#8〕. He also pointed out that platform-side detection can only produce attribution evidence: GLM, Kimi and DeepSeek release their weights but not their datasets, so there is no white-box way to confirm where the data came from 〔2026-09-16-daily#8〕.

On whether the countermeasures actually work, the digests contain only two unverified claims:
- **Claim that they work**: the October tweet said "refuse but still bill" wiped out over 90% of the data theft, at the cost of making wrongly flagged users pay too 〔2026-10-13-daily#4〕.
- **Claim that they've been cracked**: on September 2 a member relayed a claim from X that Fable 5.1's anti-distillation had been cracked, without saying which mechanism. This predates the September 5 report on the new thinking-block rule, so there's no telling whether it refers to the same mechanism 〔2026-09-02-daily#3〕.

### How to tell whether a model is distilled

Several members lean toward "you can't": outside users have a hard time telling, and the usual "tests" don't hold up.
- **Asking "who are you" doesn't tell you anything**: @Big Day in the Group argued that identity usually isn't trained into the model but set by the system prompt at serving time, so random answers are normal when there's no such prompt. A distiller can also choose what to distill and wouldn't spend money distilling "who are you" 〔2026-07-18-daily#2〕. He added that open and closed models from every vendor show identity confusion, and that more accusations might actually push vendors to train an identity in for PR reasons 〔2026-07-18-daily#2〕.
- **Writing style is just a gut feeling**: one member felt Kimi K2.5 and K2.6 have "a Claude flavor", and that since Chinese models "started distilling hard", only DeepSeek still has its own Chinese writing style 〔2026-07-16-daily#4〕. The same day another member said half-jokingly that GPT used to be almost the only model that mixed Chinese, Japanese and Korean characters, and now GPT has lost that habit while other models have picked it up 〔2026-07-16-daily#4〕.
- **[Benchmarks]({{ '/wiki/benchmark/' | relative_url }}) don't support "pure distillation"**: one member said Kimi scored several points higher than [Opus]({{ '/wiki/claude-opus/' | relative_url }}) on their private test set, and "pure distillation would have a hard time reaching this score and this level". Gaming a test set isn't cheap either: one run of 100 questions on Opus costs several thousand dollars 〔2026-07-21-daily#2〕.

### Chinese vendors' stance and practice are shifting

| When | Event | Caveat |
|---|---|---|
| April | One member said you can now distill RL-style: use answers from OpenAI and Claude to build a reward and update the student model; with OpenAI and Claude being closed, traditional distillation "really isn't worth much" 〔2026-04-16-daily#5〕 | Personal opinion |
| August 6 | ByteDance's founder said at an all-hands meeting the previous month that the company would not use distillation as a shortcut even if it fell behind; the reason was thought to be fear of a TikTok-style ban happening again, and employees saw this as the main reason Doubao (ByteDance's chatbot app) lags behind 〔2026-08-06-daily#3〕 | Secondhand leak |
| September 13 | A job-posting screenshot showed Alibaba hiring an "intelligence engineer, AI track" in Hangzhou; requirements included figuring out how other vendors' models build their skills, cracking sign-up restrictions, and device fingerprint obfuscation 〔2026-09-13-daily#5〕 | One member's first reaction was "isn't this a meme image?" |
| September 20 | A screenshot of an industry analysis: early "hard distillation" copied full pipeline data from overseas models for pretraining; today's "soft distillation" routes only the hardest parts to overseas models, compares rewards, then iterates with RL. Citing data disclosed by Anthropic, the analysis says call volume from Chinese sources has dropped to the hundreds of thousands 〔2026-09-20-daily#8〕 | The screenshot carries a Feishu (ByteDance's workplace chat app) doc watermark and its source is unknown; this order of magnitude doesn't match the September report's figures 〔2026-09-10-daily#2〕 |
| October 13 | New versions of Qwen 4, Kimi K4 and DeepSeek were all stuck in "difficult labor"; one member thought the GPU shortage was "definitely one of the major reasons"; another, after seeing the anti-distillation article, said "so scared Qwen 4 will be stuck forever" 〔2026-10-13-daily#14〕 | Jokes and speculation |

The same industry analysis cited MiniMax as a case of falling behind, on the grounds that its parameter count was stuck at the tens-of-billions level 〔2026-09-20-daily#8〕. For US government controls on frontier models and chips, see [Export Controls]({{ '/wiki/export-control/' | relative_url }}).

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| 25,000 accounts | Number of accounts the Alibaba-linked party reportedly used to mine Claude | Early July | 〔2026-07-01-daily#4〕 |
| 151 million+ | Alibaba's distillation interaction volume per the September report, the highest of the seven | May–July | 〔2026-09-10-daily#2〕 |
| ¥800–1000 | Reported price data companies charge for one long-horizon task chain of thought | September | 〔2026-09-16-daily#8〕 |
| Several thousand dollars | Cost of one 100-question evaluation run on Opus | July | 〔2026-07-21-daily#2〕 |
| 25–50K × 16 months | Monthly salary range (RMB) times 16 months' pay a year for Alibaba's "intelligence engineer", per the job-posting screenshot | September | 〔2026-09-13-daily#5〕 |

## Controversies and disagreements

### Are Anthropic's accusations credible

- **Mostly credible**: one member thought the core purpose of Moonshot AI forwarding requests was distillation, not serving normal traffic 〔2026-09-10-daily#2〕. @Big Day in the Group focused on the irony that users pick Kimi precisely "for the peace of mind of a Chinese model", yet if the report is accurate, their data ended up flowing overseas through the distillation pipeline 〔2026-09-11-daily#2〕.
- **There may be another explanation**: one member said sampling requests to run through Claude for comparison, to check your own quality, is nothing unusual in engineering terms. Another thought the user queries might have been pulled back to synthesize data with Claude Code 〔2026-09-10-daily#2〕, or that an API relay in the middle harvested the data rather than Kimi itself forwarding it 〔2026-09-11-daily#2〕.
- **Not credible, or motivated**: one member said Anthropic "often states uncertain things with absolute certainty", and that its conclusions about the traffic paths might just be inferred from system prompts. Another pointed out that the [Anthropic IPO]({{ '/wiki/anthropic-ipo/' | relative_url }}) is coming up, so these reports "all have an agenda". A third said "A\ (Anthropic) has less than half its credibility" 〔2026-09-11-daily#2〕.
- **A different angle, Anthropic's PR**: after the K3 episode in July, one member set aside whether the accusations were true and instead criticized Anthropic's messaging as backfiring and having "a cult vibe" 〔2026-07-18-daily#3〕.

### How much of Chinese models' progress is due to distillation

- **Middle ground**: @Unfazed Sea Turtle thought some distillation is certainly happening, and probably chain-of-thought reverse-engineering too, but the accusation's timeline doesn't hold up and Kimi is unlikely to be purely distilled 〔2026-07-21-daily#2〕.
- **Using this to question the "China relies entirely on distillation" narrative**: @Big Day in the Group pointed out that Dario's case for slowing down implicitly assumes Chinese models rely entirely on distillation. Another member countered that if the US really hit the brakes and Chinese models then overtook, that assumption would be "exposed on the spot" 〔2026-09-13-daily#8〕. Liu Yi read Dario's call to pause as a sign he had hit a bottleneck 〔2026-09-16-daily#8〕.
- **Game theory**: one member argued that if US companies brake, others won't, and "China just steals the car" 〔2026-09-13-daily#8〕.
- **A general observation (not directly about Chinese models)**: a Dwarkesh podcast roundtable mentioned that a model trained only on pre-1930 data, after fine-tuning on modern coding-agent data, beat Claude 3 Opus on SWE-bench. The digest's reading was that the distillation bottleneck lies in the prompt distribution, not in model capability 〔2026-09-14-daily#11〕.

### Double standards and gray areas

- A tweet from Travis Kalanick was shared in the group: you can't sue when Chinese models distill American models, but distilling a Chinese model counts as stealing from an American company, so what should the policy be 〔2026-07-18-daily#2〕.
- On Alibaba's job posting, one member said "used against Chinese companies it's the crime of sabotaging internet information; used against foreign companies, nobody cares" 〔2026-09-13-daily#5〕.

## Practical tips

- **Don't use "who are you" to judge distillation**: for the reasons above, a model's answer about its identity is shaped by the system prompt and says nothing about its training data 〔2026-07-18-daily#2〕.
- **Check the timeline on any distillation "exposé" first**: the viral PDF in July claimed GLM cracked Fable's chain of thought before Fable was even released, which fell apart as soon as anyone checked the dates. The person who first shared it took away the lesson "from now on everything has to go through an AI first" 〔2026-07-21-daily#3〕. One member warned that such documents involve listed companies, so spreading them could lead to lawsuits 〔2026-07-21-daily#3〕; another member found that even models as strong as Fable and [Sol]({{ '/wiki/gpt-sol/' | relative_url }}) had a fairly hard time debunking this kind of rumor 〔2026-07-23-daily#8〕.
- **Be careful with free reverse-proxy APIs**: these sites are rumored to be collecting distillation data, and in principle you can't know which model is actually behind them 〔2026-08-22-daily#8〕.
- **Fable 5.1 API developers should return thinking blocks unmodified**: the new rule applies first to API accounts created after August 31; tampered blocks cause an error or are silently dropped, and returning them correctly also raises your cache hit rate 〔2026-09-05-daily#8〕.
- **The other kind of distillation, shrinking a big model into your own small one**: one member distilled a large image-classification model step by step into a very small CNN with essentially no loss in accuracy, small enough to run on a cheap microcontroller 〔2026-08-05-daily#5〕. An open-source experiment used data labeled by a search oracle to distill and fine-tune a 0.8B model for a real-time game, raising its score per game from 69 to 456, beating the 148 of an off-the-shelf 4B model 〔2026-09-30-daily#7〕〔2026-10-01-daily#5〕.

## Timeline

| Month | Main developments |
|---|---|
| April 2026 | The group debates whether Chinese models rely on distillation; someone proposes RL-style distillation 〔2026-04-16-daily#5〕 |
| July 2026 | Anthropic responds to the steganography controversy and promises a rollback 〔2026-07-01-daily#4〕; the K3 distillation rumor and the "who are you" debate 〔2026-07-18-daily#2〕; the viral PDF is debunked 〔2026-07-21-daily#3〕 |
| August 2026 | Leak that ByteDance said it won't distill 〔2026-08-06-daily#3〕 |
| September 2026 | Fable 5.1's new thinking-block rule 〔2026-09-05-daily#8〕; the seven-lab report and Moonshot AI's denial of the rumors 〔2026-09-10-daily#2〕〔2026-09-11-daily#1〕; the "can't be defended against in theory" interview 〔2026-09-16-daily#8〕; the "hard distillation to soft distillation" analysis 〔2026-09-20-daily#8〕 |
| October 2026 | The "refuse but still bill" anti-distillation article; worries that new Chinese models will stay stuck in difficult labor 〔2026-10-13-daily#4〕〔2026-10-13-daily#14〕 |
| December 2026 | *New York Times* news-alert headlines said SpaceX used Anthropic's AI to train Grok and had its access cut off 〔2026-12-30-daily#3〕 |
