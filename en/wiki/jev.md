---
layout: wiki
title: Jev and Decision Models
wiki_id: jev
kind: model
updated: 2026-11-17
permalink: /wiki/jev/
---

A "decision model" is a model that does not generate long text. Given a structured question, it returns only option probabilities, a yes/no, or a score. The flagship example is Jev, released by TypeSafe AI in mid-September 2026, followed by Kev (an open-weights family released by Jared Palmer) and Microsoft-Decision-1. Jev was all over Twitter on launch day, and the group discussed it for a week straight, moving from "I don't get what's so great about it" to technical teardowns and finally to "a marketing product"〔2026-09-16-daily#5〕〔2026-09-18-daily#1〕. When the discussion wound down in late September, @Big Day in the Group concluded that within a week, open-source approaches with no fine-tuning had "at least caught up with" Jev on accuracy, calibration, cost, and speed, and several members questioned the "only judge, never chat" approach itself〔2026-09-21-daily#1〕〔2026-09-21-daily#2〕. After the open-weights Kev and Microsoft's Microsoft-Decision-1 appeared in October, one member said Jev was being squeezed from both sides〔2026-10-02-daily#5〕. The digests record only a few members actually putting it to use, mostly for cheap high-frequency classification and local automation〔2026-09-21-daily#3〕〔2026-10-20-daily#5〕.

| Item | Details |
|---|---|
| What it is | A single forward pass that does a constrained classification for every field of a JSON schema and outputs valid JSON plus probabilities〔2026-09-16-daily#5〕 |
| Price | Jev and Microsoft-Decision-1 both charge $0.042 per million input tokens, with output free〔2026-09-19-daily#1〕〔2026-10-10-daily#11〕 |
| What the group uses it for | Examples (one member each): replacing a vision model to drive WeChat automation locally, classifying business queries, game-playing tests〔2026-10-20-daily#5〕〔2026-09-21-daily#3〕 |
| Main complaints | API-only〔2026-09-17-daily#7〕; calibration and accuracy fall short of the marketing〔2026-09-21-daily#1〕; outdated knowledge〔2026-09-18-daily#1〕 |
| Current status | Open-source replicas, then Kev and Microsoft-Decision-1, have appeared one after another, and its moat is considered gone〔2026-10-02-daily#5〕〔2026-10-10-daily#11〕 |

## Versions and Similar Models

Decision models came in a cluster between mid-September and early October: within a week of Jev's release the community had produced several open-source replicas, and October brought the open-weights Kev and Microsoft's Microsoft-Decision-1.

| Model | Developer | When | Positioning | What the group said |
|---|---|---|---|---|
| Jev (version 1.13 on OpenRouter) | TypeSafe AI | mid-September 2026 | API-only〔2026-09-17-daily#7〕, trained with RLCD〔2026-09-16-daily#5〕, 32K context〔2026-09-19-daily#1〕 | "Personally I don't think there's anything to understand, it's a marketing product"〔2026-09-18-daily#1〕 |
| Community replicas (SemIf/openjev, NanoJev, reflex-27b, etc.) | Open-source community | mid-to-late September 2026 | Read option probabilities off a [Qwen]({{ '/wiki/qwen/' | relative_url }}) base model, mostly without fine-tuning〔2026-09-18-daily#1〕〔2026-09-21-daily#1〕 | Within a week, "surpassed it on every dimension, or at least caught up"〔2026-09-21-daily#1〕 |
| tev1-4B | Together AI | September 2026 | Reportedly trained for $17〔2026-09-24-daily#2〕 | Cited in press coverage as evidence of how thin the moat is〔2026-09-24-daily#2〕 |
| Kev 1.0 (27B / 9B) | Jared Palmer | early October 2026 | Open weights, 64K context window, supports custom fine-tuning〔2026-10-02-daily#5〕 | "This repo has basically stripped JEV's technical moat bare"〔2026-10-02-daily#5〕 |
| Microsoft-Decision-1 | Microsoft | early October 2026 | Post-trained from Qwen3.5-9B, scores with calibrated probabilities〔2026-10-09-daily#2〕 | One member: "Doesn't MAI have its own models?"〔2026-10-09-daily#2〕 |

A few more notes:

- **How Jev works**: after prefilling "context + JSON schema", it reuses the KV cache to run one vocabulary-constrained classification per field, which the company calls speculative fan-out. "Zero hallucination" only means the format is always valid, not that the answers are correct〔2026-09-16-daily#5〕〔2026-09-18-daily#1〕.
- **The idea behind RLCD**: a technical teardown article says that a classifier models the label distribution, while RLCD models the loss that wrong probabilities cause for downstream decisions; since those downstream decisions aren't differentiable, it has to be trained with policy gradients. The author infers that the moat lies in the data loop, with the reference answers for evaluation coming from the average of [GPT-6 Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) and Claude [Fable 5.1]({{ '/wiki/fable-5/' | relative_url }}) with high thinking〔2026-09-20-daily#9〕.
- **Where Kev came from**: according to @Big Day in the Group, a researcher published an article that reverse-engineered Jev's architecture through extensive ablations, and Kev reproduced it on that basis: "it really can, to a large extent, fully rebuild JEV Performance"〔2026-10-02-daily#5〕.
- **On the [OpenAI]({{ '/wiki/openai/' | relative_url }}) side**: during DevDay, one member noticed in the livestream that Luna can directly emulate what Jev does〔2026-09-29-daily#3〕; Microsoft's comparison table also lists GPT-6 Luna Decisions〔2026-10-09-daily#2〕.
- **Microsoft-Decision-1's official numbers** (all from Microsoft's own testing): 83.5% average accuracy across 36 benchmarks; p50 latency of 85 ms on JevBench versus 240 ms for Jev 1.13.0, which was left unranked; an average decision-flip rate of 1.3% under 8 kinds of perturbation. Microsoft says it will later move to MAI and OpenAI base models〔2026-10-09-daily#2〕〔2026-10-10-daily#11〕.

## Current Assessment

Around September 18, the group's view of Jev shifted from excitement to disillusionment〔2026-09-18-daily#1〕. The conclusion several members reached: the interface pattern is nothing new, since Structured Outputs, tool use, and JSON mode can all guarantee error-free formatting〔2026-09-18-daily#1〕〔2026-09-19-daily#1〕; speed is its only selling point, and the marketing dressed it up as a paradigm shift, so the hype outran the technology〔2026-09-18-daily#1〕.

| Aspect | What the group thinks | When |
|---|---|---|
| Technical novelty | "A narrow-interface JSON classifier wearing a frontier model's skin" (a Zhihu answer that members reposted and agreed with)〔2026-09-18-daily#1〕 | mid-September |
| Accuracy and calibration | One member thinks open-source reproductions have caught up; in a community benchmark, calibration basically broke down on the hard questions〔2026-09-21-daily#1〕 | late September |
| Cost | Genuinely cheap; several members who actually called it all mentioned very low bills〔2026-09-21-daily#3〕〔2026-10-20-daily#5〕 | September–October |
| Marketing | "Textbook-level packaging and marketing promotion (meant as a compliment)"〔2026-09-21-daily#1〕; "kept quite a few influencers fed"〔2026-10-10-daily#11〕 | September–October |
| Outlook | "Squeezed from both sides by frontier labs and open weights"〔2026-10-02-daily#5〕 | early October |

There were positive voices in mid-October too: after @Attentive Panda swapped the vision model driving his local WeChat automation for Jev, he posted that 40,015 tokens cost only $0.0016 and changed his tune: "jev is actually great"〔2026-10-20-daily#5〕. In November, Jev also showed up inside a local knowledge-base tool, which two members saw as nothing more than BM25 retrieval followed by a fast LLM judgment〔2026-11-10-daily#8〕.

## How the Group Uses It

Every real-world example comes from a single member, and they cluster around cheap, high-frequency judgments where errors are tolerable.

| Use | Who | Numbers / result |
|---|---|---|
| Replacing a vision model to drive local WeChat automation | @Attentive Panda (October) | 40,015 tokens, $0.0016〔2026-10-20-daily#5〕 |
| Sorting user queries into six categories inside a data-analysis agent | @Calm Elk (late September) | Very high accuracy on 100 questions, about 1.7 seconds, under $0.00004 per call, better than the previous end-to-end LLM judgment〔2026-09-21-daily#3〕 |
| Long-running game matches | A community game evaluation (late September) | 11 million tokens over 24 hours, $0.43〔2026-09-21-daily#3〕 |

Driving a local desktop or WeChat falls under [computer use]({{ '/wiki/computer-use/' | relative_url }}). @Calm Elk also said he would not depend on the closed-source Jev long term and planned to switch to a small local model〔2026-09-21-daily#3〕; in the same discussion, @Attentive Panda said he also planned to try a locally deployed minicpm 5〔2026-10-20-daily#5〕.

A member also shared an open-source Android chat copilot: it reads the chat on screen and has Jev answer seven judgment questions in one pass (real intent, danger level, whether to reply right away, and so on); [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) drafts candidate replies, Jev ranks them, and the tool only fills in the reply without sending it. The project says it already works on WeChat, QQ, and X DMs〔2026-09-21-daily#10〕.

Ideas members floated but never reported testing:

- **Production-line early warning**: raise an instant alert when aging equipment causes a slight drop in yield, instead of waiting for the defect rate to spike (@Upright Grizzly)〔2026-09-16-daily#5〕.
- **Millisecond trading**: turn a set of factors into an instant buy/sell decision (@Sharp Beaver)〔2026-09-17-daily#7〕. One news report mentioned a developer who built a fully automated trading bot on Jev and, as of publication, had lost $31,680〔2026-09-24-daily#2〕.
- **Ranking input-method candidates**: "it doesn't matter if it picks wrong, it just needs to be fast" (@Do-Gooder Mao Yiren); **prompt guardrails** (@Attentive Panda)〔2026-09-21-daily#3〕.
- **Classifying a recording as a voice memo or a diary entry**, and **sorting and ranking email**〔2026-09-20-daily#17〕〔2026-09-24-daily#13〕.

## Hands-on Tests

Tests run in the group, or shared into it by members, mostly came out against Jev; for more on evaluation methods see [Evaluations and Benchmarks]({{ '/wiki/benchmark/' | relative_url }}).

| Test | Who / setup | Result |
|---|---|---|
| Current-events knowledge | @Optimistic Hamster, official API, asked "Is the current US president Biden?" | 72% probability of true; its knowledge stops in the Biden era, with no search〔2026-09-18-daily#1〕 |
| The 102 official judgment tasks | A quantitative analysis; the open-source SemIf with a frozen Qwen3.5-4B and zero training | 84.5% agreement rate, versus 88.3% for Jev〔2026-09-19-daily#1〕 |
| Latency | Same analysis; jev-fire running a 0.8B Qwen in the browser via WebGPU | Median 71 ms per step, versus 178 ms for the Jev API〔2026-09-19-daily#1〕 |
| Self-consistency | Same analysis; 14 questions from the official handbook, each repeated 15 times | Some probabilities swung between 0.43 and 0.53, crossing 0.5〔2026-09-19-daily#1〕 |
| Community Jev Bench (a few hundred questions) | Relayed by @Big Day in the Group | Accuracy: DeepSeek V4.1 Flash 95%, reflex-27b 76%, Jev 74%; on the hard questions, average confidence differed by only 0.006 between right and wrong answers〔2026-09-21-daily#1〕 |
| Snake-style head-to-head match | @Carefree Owl, Jev cloud API vs. local Qwen 0.8B | Jev latency 751–786 ms, Qwen 217–236 ms; Jev lost 60:40〔2026-09-20-daily#17〕 |
| Tetris / Snake with Jev deciding on its own | A community evaluation that removed the programmatic assistance found in community projects | Zero points in all six Tetris games; Snake scores far below a purely programmatic baseline〔2026-09-21-daily#3〕 |
| Pac-Man | An open-source experiment with a local decision model | Before fine-tuning, the 0.8B model ate 69 pellets per game and an off-the-shelf 4B model 148; the 0.8B model after distillation fine-tuning ate 456 and often cleared the level〔2026-09-30-daily#7〕; Jev "can't beat phi 4 mini (no fine-tuning, a bare LLM)"〔2026-10-01-daily#5〕 |

Some notes:

- **Calibration error**: the same quantitative analysis reports ECE (expected calibration error) of 0.066 for Jev, 0.061 for [Gemini]({{ '/wiki/gemini/' | relative_url }}) Flash Lite, and 0.067 for Claude Haiku 4.5, so Jev does not lead. Jev is ahead by about 10 percentage points only on adversarial examples, but there were just 108 of them, and the author admits the conclusion had already flipped three times〔2026-09-19-daily#1〕.
- **Community high scores mostly come from the code doing the work**: one community evaluation went through the source and found that a Tetris project claiming 14,300 points first computed the optimal drop position with a fixed formula and only then fed it to Jev, while a Snake project split each decision into nine local judgments that the program then combined〔2026-09-21-daily#3〕.
- **How the Pac-Man experiment worked**: a search oracle labeled the data, a small 0.8B LLM was distillation fine-tuned on it, and each step does one prefill that returns the probabilities of all options at once. It runs at 10+ fps on a Mac and 1.5–2 fps on an iPhone, stuttering when the phone overheats〔2026-09-30-daily#7〕〔2026-10-01-daily#5〕. In October, a public lecture demonstrated that small open-source LLMs with no extra training can match or even beat Jev〔2026-10-07-daily#11〕. For on-device hardware and speeds, see [Local Models and Inference]({{ '/wiki/local-inference/' | relative_url }}).
- **Other third-party numbers** (secondhand): Every.to planted 7 flaws in a text, and Jev caught 6 while the comparison models caught all of them; Good Start Labs measured a 91.5% agreement rate but stressed that agreement is not the same as correctness〔2026-09-18-daily#1〕.
- **Political leaning**: a Vals AI report says Qwen-based decision models (including Microsoft-Decision-1) inherit a pro-China leaning, and Jev leans more pro-China than these Qwen fine-tunes〔2026-10-12-daily#5〕.

## Where It Fits and Where It Doesn't

**Good fit** (members' judgments, mostly hypothetical):

- **Cheap, high-frequency, narrow classification**: @Calm Elk's six-category business classification worked well in testing at extremely low cost〔2026-09-21-daily#3〕.
- **Ranking where a wrong pick is harmless and only speed matters**: input-method candidates, guardrails, and the like〔2026-09-21-daily#3〕.
- **Millisecond decisions that need calibrated probabilities**: the September 18 discussion held that probability calibration is valuable in settings like trading〔2026-09-18-daily#1〕.

**Poor fit**:

- **Anything needing reasoning or complex negation**: the technical teardown points out that a single forward pass has no chain of thought, handles complex negation unreliably, does no symbolic computation, and does not deal with adversarial input〔2026-09-20-daily#9〕.
- **Anything needing new knowledge**: its knowledge cutoff is stuck in an older period, and it has no search〔2026-09-18-daily#1〕.
- **Borderline calls that would be executed automatically**: the company itself recommends flagging probabilities between 0.30 and 0.70 as uncertain and routing them to a human〔2026-09-19-daily#1〕; one article used a Jev insurance-claims experiment to show that being more stable than other models does not mean it is safe to act on automatically〔2026-09-20-daily#2〕.
- **Real-time games**: the cloud API's per-step latency was more than three times that of a local 0.8B model, and Jev lost the match〔2026-09-20-daily#17〕.
- **Planning problems**: someone claimed to have used a "super decision model" to do 24 Universal Studios attractions in one day; @Cautious Grizzly pointed out that this is route planning and has nothing to do with System 1-style decision models〔2026-10-04-daily#8〕.

## Debates and Disagreements

### Are decision models a real direction?

- **Those who see value**: @Attentive Panda compared Jev to LLMs as LISP is to Python: structured output lets judgments run in parallel, and decision making is a form of intelligence in its own right, without needing to do extrapolation〔2026-09-17-daily#7〕. After pushback he conceded that "the members' analysis makes a lot of sense", but still held that getting a new architecture to train to convergence is valuable in itself〔2026-09-18-daily#1〕.
- **Those who see a detour**: @Big Day in the Group argued it has nothing to do with inference and comes down to probability calibration〔2026-09-18-daily#1〕; looking back over a decade-plus of NLP, first training an LLM that can chat and then using it to classify crushes directly trained classifiers on accuracy〔2026-09-21-daily#2〕. @Open-minded Hippo's explanation was that LLMs know more and can work zero-shot; @Cheerful Penguin argued that speed is no longer the problem and what remains unsolved is quantifying uncertainty〔2026-09-21-daily#2〕.
- **Practical objections**: @Do-Gooder Mao Yiren pointed out that Jev can't speak freely, so you still need an LLM to pose the questions to it, which is "a bit of a pointless extra step"〔2026-09-17-daily#7〕; @Carefree Owl: "Isn't this just a matter of defining one tool that must be used?"〔2026-09-19-daily#1〕

### "RLHF is a detour"

The November 17 digest ran an item titled "Jev and 'RLHF is a detour'": @Cheerful Penguin read a translated article from September and felt Diogo Almeida "seems to have time-traveled here from 2 years ago". The article described Jev as returning only options, scores, or yes/no probabilities for structured questions, with latency of 70–500 milliseconds; the digest noted that all of its benchmarks were self-built evaluations with no third-party verification〔2026-11-17-daily#17〕. The group did not discuss this view further.

### Moat and timing

- **"Born at the wrong time"**: @Attentive Panda's view was that as soon as Jev came out, one company after another reproduced it〔2026-10-10-daily#11〕.
- **"There was never a moat"**: @Big Day in the Group argued that being reproduced within 72 hours shows there was no technical moat; conversely, if LLM technology weren't at the point where it could be reproduced right away, Jev couldn't have been built either〔2026-10-10-daily#11〕. A quantitative analysis in September focused on Jev's timing, attributing its rise to longer agent call chains needing judgments in the hundreds of milliseconds, the distillation dividend, the founder's halo, and availability on several platforms within 72 hours of launch〔2026-09-19-daily#1〕.
- **How the marketing worked**: as @Big Day in the Group put it in the group, saying honestly that it is "faster than Qwen 4B, slower than Qwen 0.5B, with accuracy on par with Qwen 27B" would have made it unremarkable; only by calling it a system 1 model and a whole new paradigm did it become a talking point〔2026-09-21-daily#2〕. One article also used Jev as an example, noting that it compared itself against autoregressive LLMs when the right comparison is a small local model reading logits directly, or a BERT classifier〔2026-09-20-daily#2〕.

### The self-consistency numbers don't match

A technical teardown claims Jev's inference determinism is locked at deployment, with a standard deviation of 0.0 when the same question is repeated 5 times〔2026-09-20-daily#9〕; but in the quantitative analysis, questions from the official handbook repeated 15 times saw some probabilities fluctuate between 0.43 and 0.53〔2026-09-19-daily#1〕. Nobody in the group checked why the two differ.

## Practical Tips and Pitfalls

- **Try reading probabilities directly from an open-source model first**: in the community Jev Bench in late September, reflex-27b (Qwen 3.8 27B), which reads token probabilities directly with no fine-tuning, scored 76% accuracy, slightly above Jev's 74%〔2026-09-21-daily#1〕; a frozen Qwen3.5-4B reached an 84.5% agreement rate, 3.8 percentage points below Jev, but with the potential for lower latency〔2026-09-19-daily#1〕.
- **Get all option probabilities from a single prefill**: the Pac-Man experiment does just one prefill per step rather than one request per option〔2026-09-30-daily#7〕.
- **Distill if you need more accuracy**: distilling a 0.8B model on data labeled by a search oracle beat an off-the-shelf 4B model; training needs a CUDA GPU, but inference runs fine on Ollama〔2026-09-30-daily#7〕.
- **Check how open-source replicas are actually implemented**: among the September replicas, some just turn the question into multiple choice and read the logits, some state in the README that they only replicate the interface, and one is an NLI three-way cross-encoder; [NanoJev](https://github.com/TianyuCodings/NanoJev) (Qwen3-0.6B + decision heads) was considered the closest to Jev's architecture〔2026-09-18-daily#1〕.
- **Read the source before trusting a game demo**: high-scoring community projects mostly have the program compute the answer〔2026-09-21-daily#3〕.
- **Treat middling probabilities as "uncertain"**: the company recommends routing 0.30–0.70 to a human〔2026-09-19-daily#1〕.
- **Don't make it chat**: Jev predicts only one token per call; someone on X had it chat token by token, which was extremely slow, and it claimed to be Qwen〔2026-09-24-daily#2〕.
- **Access from mainland China**: in September it was reachable through the [OpenRouter endpoint](https://openrouter.ai/typesafe/jev-1.13)〔2026-09-19-daily#1〕; the official docs are at [docs.typesafe.ai](https://docs.typesafe.ai/introduction)〔2026-10-20-daily#5〕.

## Timeline

| Month | Key developments |
|---|---|
| 2026-09 | The September 16 digest reported Jev's release, which was all over Twitter; someone open-sourced a Qwen-2.5-1B-RLCD reproduction after just two hours〔2026-09-16-daily#5〕; on September 18 the group turned disillusioned〔2026-09-18-daily#1〕; according to QbitAI (a Chinese AI news outlet), TypeSafe raised its seed round at a $200 million valuation and nine days later was in talks at a valuation of $10 billion or more〔2026-09-24-daily#2〕; at DevDay, Luna was found to be able to emulate Jev〔2026-09-29-daily#3〕 |
| 2026-10 | Kev and Microsoft-Decision-1 were released in turn (see the version table above), and @80-HD judged Jev "pretty much dead"〔2026-10-02-daily#5〕; in a discussion of [personal agent]({{ '/wiki/personal-agent/' | relative_url }}) valuations, one member said "jev itself is a lottery ticket"〔2026-10-07-daily#6〕; a member used Jev in place of a vision model for local automation〔2026-10-20-daily#5〕 |
| 2026-11 | A translated article about "RLHF is a detour" was judged outdated by a member〔2026-11-17-daily#17〕 |
