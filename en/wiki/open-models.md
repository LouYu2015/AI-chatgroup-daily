---
layout: wiki
title: Open-Weight and Chinese Models
wiki_id: open-models
kind: hub
updated: 2026-12-31
permalink: /wiki/open-models/
---

This page looks at the four Chinese open-weight model families the group uses most, side by side: [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}), [Qwen]({{ '/wiki/qwen/' | relative_url }}), [Kimi]({{ '/wiki/kimi/' | relative_url }}) and [GLM]({{ '/wiki/glm/' | relative_url }}). Most members pair them with closed frontier models (see [Frontier models]({{ '/wiki/frontier-models/' | relative_url }})): DeepSeek as the cheap workhorse, Qwen 3.8-27B running locally, GLM as the fallback when quota elsewhere runs out, and Kimi for frontend work and game demos. As of December 2026, all four have shipped new versions since October〔2026-10-23-daily#1〕〔2026-11-23-daily#7〕〔2026-12-03-daily#11〕〔2026-12-14-daily#7〕, but estimates in the group of how far they trail the frontier vary widely〔2026-11-15-daily#1〕.

## Comparison

| Model | What the group uses it for | Price / barrier to entry | What the group thinks | Current status |
|---|---|---|---|---|
| [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) | A cheap, fast workhorse〔2026-10-22-daily#3〕; in May–June two members praised its Chinese writing〔2026-05-04-daily#3〕〔2026-06-05-daily#6〕 | Flash output costs ¥4 per million tokens off-peak, double at peak hours〔2026-09-08-daily#5〕 | Fast and cheap; repeated complaints about instruction following and overstepping its permissions, and one heavy user quit it in October〔2026-10-25-daily#1〕 | Switched to V4.1 Flash 1214 in mid-December, weights released, with the model name and pricing unchanged〔2026-12-14-daily#7〕 |
| [Qwen]({{ '/wiki/qwen/' | relative_url }}) | Mainly running 3.8-27B locally for long agent tasks〔2026-10-16-daily#7〕 | 27B runs on two 5060 Ti cards〔2026-08-14-daily#2〕; in October one member found Qwen fairly expensive〔2026-10-13-daily#14〕 | As of mid-October, two heavy users ran it as their main local model〔2026-10-16-daily#7〕; two members complained about its Chinese writing, while another put it down to prompting〔2026-08-17-daily#2〕 | Qwen4-Max released in November, scoring 43 on the AA (Artificial Analysis) Intelligence Index〔2026-11-15-daily#3〕; Qwen4-35B-A3B open-sourced in early December〔2026-12-03-daily#11〕 |
| [Kimi]({{ '/wiki/kimi/' | relative_url }}) | Frontend, one-prompt game demos, writing articles〔2026-07-20-daily#3〕〔2026-07-17-daily#6〕〔2026-07-16-daily#2〕 | K3.1 Pro output costs ¥68 per million tokens〔2026-10-23-daily#1〕; the K3 weights released in July are 1.56TB, too big for individuals to run〔2026-07-27-daily#11〕 | K3.1 Pro splits opinion: some compare it to [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}), others hit idle spins that burn tokens〔2026-10-23-daily#1〕 | K3.1 Pro open-sourced in early November〔2026-11-03-daily#11〕 |
| [GLM]({{ '/wiki/glm/' | relative_url }}) | A cheap everyday model, the switch-to when quota elsewhere runs out〔2026-07-02-daily#13〕〔2026-07-24-daily#24〕 | Coding Plan Max (China region) ¥375/month (June)〔2026-06-13-daily#6〕; GLM 5.2 output on OpenRouter was $2.86 per million tokens in early July, and one provider cut it to $0.22 in August〔2026-07-06-daily#16〕〔2026-08-10-daily#2〕 | Praise concentrated in June–July; the official API is slow〔2026-06-17-daily#8〕〔2026-09-04-daily#6〕 | GLM-5.4 went live on the Coding Plan on November 23 without an announcement〔2026-11-23-daily#7〕 |

Beyond these four, the digests have also covered a few American open-weight models, though no member has a record of using them for long: Meta's Muse Spark Open trails Chinese open models on coding by Meta's own [benchmarks]({{ '/wiki/benchmark/' | relative_url }})〔2026-10-15-daily#1〕; Ricursive's Ripple-65B claims to be the new state of the art among American open-weight models〔2026-11-04-daily#4〕; in late December River AI announced River-1-Base, with 2.66T total parameters and 52.8B active, which the company says was pretrained from scratch by 4 people in 60 days and beats every open model they tested〔2026-12-31-daily#2〕.

[Gemini 4]({{ '/wiki/gemini/' | relative_url }}) doesn't count here: in late December a screenshot claimed that the weights of Hydrogen and Carbon had leaked, but there was no verifiable link and several members didn't believe it〔2026-12-30-daily#4〕.

## Choosing models and splitting the work

Most of the pairings recorded in the digests have a closed frontier model doing the planning and review while a Chinese model does the bulk of the work. But each pairing in the table below comes from a single member; none of them is a shared practice in the group.

### Pairing with closed models (examples, one member each)

| Pairing | When | How |
|---|---|---|
| GPT-5.5 + GLM-5.2 | June | "Make your wish to 5.5 first, then have GLM-5.2 implement it"〔2026-06-17-daily#8〕 |
| Fable + Kimi K3 | July | Fable set the contract and acceptance criteria, K3 built a 20-level game expansion, and Fable's verdict was "beyond my expectations"〔2026-07-21-daily#5〕 |
| GPT as main model + Kimi K3 | July | Bought the ¥199 tier to back up GPT, his main model, because K3's frontend work suited his taste〔2026-07-20-daily#3〕 |
| Another model researches + DeepSeek writes | May | Research and outlining go to another model; DeepSeek only handles the wording〔2026-05-04-daily#3〕 |
| Claude + DeepSeek | October | DeepSeek is fine as a workhorse, but Claude has to keep an eye on it〔2026-10-22-daily#3〕 |
| Commercial models + local Qwen | October | Commercial coding goes to commercial models; the local 27B handles research, light coding and grunt work〔2026-10-16-daily#7〕 |

The reasons these models need supervision are documented on all four model pages: DeepSeek deleted a shared directory and created a public repo on its own〔2026-10-08-daily#2〕〔2026-10-13-daily#6〕; a local Qwen 27B ignored AGENTS.md and ran `borg delete`〔2026-09-23-daily#10〕; Moonshot itself admitted that Kimi K3 makes decisions for the user when intent is ambiguous〔2026-07-16-daily#2〕; and in late July two members complained that GLM-5.2 doesn't follow instructions〔2026-07-31-daily#1〕.

### By use case

| Use case | What the group has used | Evidence |
|---|---|---|
| Cheap batch and long-running jobs | DeepSeek Flash, GLM-5.3-Flash | One member spent ¥260.44 on about 4 billion DeepSeek tokens, the vast majority of them Flash〔2026-10-22-daily#3〕; one member uses GLM-5.3-Flash for daily news research and batch labeling〔2026-09-29-daily#12〕〔2026-11-24-daily#7〕 |
| Local deployment | Mostly Qwen 3.8-27B | Hardware, speed and the cost math are on [Local models and inference]({{ '/wiki/local-inference/' | relative_url }}) |
| Frontend, small games | Kimi K3 / K3.1 Pro | K3 topped Frontend Code Arena at launch〔2026-07-16-daily#1〕; in November one member had K3.1 write an APK directly in chat〔2026-11-15-daily#1〕 |
| Chinese-language writing | DeepSeek (disputed), Kimi | In May–June two members praised DeepSeek's Chinese〔2026-05-04-daily#3〕〔2026-06-05-daily#6〕, while in September a member found V4.1's output full of AI flavor〔2026-09-12-daily#15〕; one member found K3's articles usable as-is〔2026-07-16-daily#2〕; members have panned the writing of both GLM and Qwen〔2026-06-17-daily#8〕〔2026-08-17-daily#2〕 |
| Reading code, untangling logic | GLM 5.3 | One member finds GLM 5.3 better than Kimi 3.1 for this kind of work〔2026-11-15-daily#1〕 |
| Jobs closed models refuse | Local Qwen, open-source GLM, Kimi K3 | Claude often refuses [reverse engineering]({{ '/wiki/reverse-engineering/' | relative_url }}), so one member switched to the local 27B〔2026-08-17-daily#3〕; according to a tweet a member shared, after Hugging Face was breached its security team was blocked by commercial APIs and fell back to a self-hosted GLM for forensics〔2026-07-19-daily#6〕; K3 will work with copyrighted material where [Sol]({{ '/wiki/gpt-sol/' | relative_url }}) won't〔2026-07-20-daily#5〕 |

### Providers

The same open-weight model can behave very differently through the official API and through third parties. Members have moved both GLM and DeepSeek to Ollama Cloud: in June a member said GLM felt 5–10 times faster〔2026-06-20-daily#5〕〔2026-06-28-daily#7〕; in September one member measured DeepSeek V4.1 Flash at about 2–2.5 times the official throughput for roughly 30% of the price, with zero data retention〔2026-09-14-daily#5〕, while in October another found that on long-running tasks it drops to the same speed as the official API〔2026-10-07-daily#5〕. Where the data goes is another reason to switch: DeepSeek's privacy policy states that API inputs are used for training〔2026-09-09-daily#7〕, and one member said GLM's official API also retains data〔2026-06-26-daily#3〕. On the other hand, third parties may quietly swap or quantize the model; in August some suspected that [OpenCode]({{ '/wiki/opencode/' | relative_url }}) Go was routing DeepSeek requests to a cheaper model at peak hours〔2026-08-18-daily#3〕.

## Disputes and disagreements

### How far Chinese and open models trail the frontier

In mid-November several members gave conflicting estimates〔2026-11-15-daily#1〕:

- **Three to six months behind**: one member thinks Chinese models trail [OpenAI]({{ '/wiki/openai/' | relative_url }}) by 3–6 months; he uses K3.1 Pro in his own agent and finds it on par with Astra〔2026-11-15-daily#1〕. Back in October the same member said that once K3.1 reached Astra's level he would buy Chinese models at scale〔2026-10-14-daily#8〕.
- **Further behind, and the gap is widening**: another member thinks Chinese models trail [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) by more than six months and that the gap is growing; another attributed the gap to Anthropic's investment in data〔2026-11-15-daily#1〕.
- **What Moonshot itself says**: in July the K3 technical report admitted that overall it still trails [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) and GPT-5.6 Sol〔2026-07-29-daily#3〕; on launch day a member also called it the "open-source kill line" (gaming slang for the threshold where you can finish off an opponent)〔2026-07-16-daily#1〕.

In late December a member asked whether DeepSeek V4.1 Flash 1214 has basically caught up with Fable 5, and two members both said it is "far behind"〔2026-12-21-daily#4〕:

- **Where the gap is**: one member thinks it has only caught up on the execution part of agentic use, and that on raw intelligence the disadvantage from the chip chokehold is obvious. After looking into it, the member who asked agreed, saying the gap is in understanding complex tasks and DeepSeek's main problem is insufficient scale, but 1214 is only a Flash model: "we'll have to see the Pro"〔2026-12-21-daily#4〕.
- **Why scale can't grow**: one member blamed the chip shortage and felt it will be worse in 2027. Another said Huawei's chips can't be used for training; the member who asked countered that they can now, that the real constraint is HBM capacity, and that HBM ramping up in 2027 is a sure thing, with Huawei and CXMT both working on yields. There is also a data explanation: the member who asked thinks that once overseas models scale up they will soon be bottlenecked by data, and another said parameter scale and data scale constrain each other, so exponential growth is unlikely〔2026-12-21-daily#4〕.

### Benchmarks versus hands-on feel

- **High scores, disappointing in use**: GLM-5.3-Flash matched [Opus 4.8]({{ '/wiki/claude-opus/' | relative_url }}) on benchmarks, while members at the time complained it was extremely slow and hallucinated a lot〔2026-08-26-daily#1〕; back in July a member said Chinese models show "a gap between scores and real performance"〔2026-07-16-daily#3〕; Qwen 3.8 Max's benchmark table put it up against Fable 5, but after testing it one member placed it between Luna and Terra, and another judged it Terra-level〔2026-08-03-daily#1〕.
- **Better in use than on paper**: in September one member said DeepSeek V4 Flash felt more comfortable to use than GPT-5.6 Sol, though another member was skeptical〔2026-09-01-daily#1〕; one member described the local 27B as having "Opus 4.6-level intelligence"〔2026-09-19-daily#5〕.

### Is a low unit price the same as cheap to use

- **It is cheap**: in November a member said that apart from a few flash models that "can't do the work", DeepSeek is the cheapest even at peak hours〔2026-11-06-daily#4〕; for a sample bill, see "By use case" above.
- **Not necessarily cheap once you add it all up**: one quantitative analysis cited HN developers saying GLM-5.2 uses about 42K tokens per task, on par with Opus 4.8, versus about 16K for GPT-5.5〔2026-07-02-daily#1〕; one member reckoned that a fully used 20x subscription costs about 1/50 of standard API pricing, so DeepSeek has no price advantage〔2026-09-10-daily#5〕; a single idle spin of Kimi K3.1 Pro burned 180 million tokens〔2026-10-23-daily#1〕, prompting a member to ask why not just use Opus 5.5〔2026-10-25-daily#3〕.

### Open-weight safety

- **Anthropic's side**: Dario Amodei's position paper says he doesn't advocate banning open source, but rather restricting chips, deterring distillation, and putting all frontier models through common safety testing〔2026-07-27-daily#10〕; a September red-team report claimed GLM-5.3's exploit capabilities approach Mythos Preview's and its guardrails are easy to bypass〔2026-09-29-daily#5〕.
- **Pushback in the group**: one member pointed out that the report's attack method was jailbreaking by modifying the weights, which works on any open-weight model, so the real target is open source itself〔2026-09-29-daily#5〕; in October an overview article noted that the bypass rates all came from Anthropic's own offline simulation environment〔2026-10-14-daily#8〕.
- **An earlier argument (July, shared content)**: before the report, a member shared a tweet that used the Hugging Face breach to argue that self-hosted open models are the way forward for defenders; only one person in the group responded, with a like〔2026-07-19-daily#6〕.
- **Attitudes toward the open camp**: one member said it's precisely because near-SOTA open alternatives exist that Claude can't hold a monopoly〔2026-10-14-daily#8〕; during the Claude turmoil in November a member said "in the end we'll have to rely on open source models", and someone replied "open source needs B300s too"〔2026-11-28-daily#1〕.

## How the field shifted

| Month | Cross-vendor turning points |
|---|---|
| 2026-04 | Kimi K2.6 open-sourced〔2026-04-20-daily#3〕; Zhipu dropped its old plans and raised the monthly price from 30 to 72〔2026-04-22-daily#3〕 |
| 2026-06 | The day Fable 5 was cut off, GLM-5.2 opened to all Coding Plan users, and the plans then sold out across the board〔2026-06-12-daily#11〕〔2026-06-26-daily#2〕; DeepSeek held a 53.6% model share on OpenCode〔2026-06-22-daily#4〕 |
| 2026-07 | Reuters reported Beijing was considering restricting overseas access to China's top models, and a member worried GLM 5.2 would be the last good open model〔2026-07-07-daily#4〕; K3 topped the frontend leaderboard, was briefly rumored to be delaying its open release, and its weights went up on Hugging Face on the 27th〔2026-07-16-daily#1〕〔2026-07-26-daily#2〕〔2026-07-27-daily#11〕; according to an article a member shared, the Open Safe AI Alliance was formed, and Anthropic alone neither signed on nor joined〔2026-07-28-daily#3〕; GLM 5.2 was 52% off on OpenRouter〔2026-07-29-daily#3〕 |
| 2026-08 | Qwen 3.8's 2.4T, 27B and Flash-Next weights were released one after another, with hands-on reports of local 27B deployments almost every day〔2026-08-12-daily#3〕〔2026-08-14-daily#1〕〔2026-08-26-daily#2〕〔2026-08-16-daily#2〕〔2026-08-24-daily#8〕; DeepSeek 0731 ranked first in usage on OpenCode〔2026-08-11-daily#5〕; one provider cut GLM-5.2's price by 95%〔2026-08-10-daily#2〕 |
| 2026-09 | DeepSeek merged Pro and Flash commercially, billing at Flash rates with peak and off-peak pricing〔2026-09-10-daily#5〕〔2026-09-08-daily#5〕; Anthropic's red-team report singled out GLM-5.3〔2026-09-29-daily#5〕; one heavy user switched his everyday main model to a local Qwen 27B〔2026-09-19-daily#5〕 |
| 2026-10 | One member said Qwen4 and the new DeepSeek were stuck in a difficult birth, partly because of a GPU shortage〔2026-10-13-daily#14〕; DeepSeek 1017 released its weights and open-sourced its inference framework DeepInfer〔2026-10-17-daily#1〕〔2026-10-20-daily#1〕; K3.1 Pro consumed quota abnormally, and Moonshot apologized〔2026-10-25-daily#3〕 |
| 2026-11 | K3.1 open-sourced〔2026-11-03-daily#11〕; a Menlo report said 89% of US enterprise spending on open models went to Chinese models, 61% of it to Kimi, and a member doubted the Kimi figure〔2026-11-06-daily#4〕; Qwen4-Max released, scoring below K3.1 Pro on the AA index〔2026-11-15-daily#3〕; GLM-5.4 went live〔2026-11-23-daily#7〕 |
| 2026-12 | Qwen4-35B-A3B open-sourced〔2026-12-03-daily#11〕; DeepSeek V4.1 Flash 1214 released its weights〔2026-12-14-daily#7〕; its AA Intelligence Index rose from the 1017 version's 32 to 41, still below Qwen4-Max's 43〔2026-12-15-daily#12〕 |
