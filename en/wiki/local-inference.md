---
layout: wiki
title: Local Models and Inference
wiki_id: local-inference
kind: concept
updated: 2026-12-27
permalink: /wiki/local-inference/
---

When the group talks about "local models," it means running open-weight models on your own Mac, consumer GPUs or a small workstation, instead of calling a cloud API or paying for a subscription. The topic keeps coming back for two reasons. First, several members really have stacked multiple 5090s, 5060 Tis or an M5 Ultra at home, and new models, engines and speed numbers show up almost every week. Second, the economics never add up, and "why run locally at all?" was asked from May through November. After Qwen 3.8-27B came out in mid-August, one member said it was the first time he felt a consumer GPU could run a usable agentic model; since then the main local model has swung back and forth between the 27B dense model and large "Flash"-type MoE models〔2026-08-25-daily#6〕〔2026-10-16-daily#7〕. As of late December 2026, local models are used for reverse engineering, ops work (one member runs them around the clock), labeling, and processing private data〔2026-09-19-daily#5〕〔2026-11-24-daily#7〕〔2026-08-08-daily#4〕, while @Big Day in the Group still hands commercial coding and writing to other models〔2026-10-16-daily#7〕. Yet @Big Day in the Group, who has put a lot of effort into local inference, concluded that unless you have compliance requirements, local models are "of no value" and subscriptions win on cost every time〔2026-11-12-daily#8〕. The other side cites privacy, content restrictions on online models, a fallback when quotas run out, and being "safe and under your control"〔2026-11-13-daily#9〕〔2026-08-27-daily#12〕〔2026-10-23-daily#2〕.

| Item | Details |
|---|---|
| Main models | Qwen 3.8-27B (NVFP4) from August; from September some members switched to large MoE models such as Qwen 3.8 Flash-Next, DeepSeek V4.1 Flash and GLM-5.3-Flash, and in October two who had tried the Strata build of Flash-Next went back to the 27B〔2026-09-19-daily#5〕〔2026-09-02-daily#4〕〔2026-09-09-daily#7〕〔2026-10-29-daily#5〕〔2026-10-03-daily#1〕〔2026-10-10-daily#6〕 |
| Common setups | One or two 5090s, several 5060 Tis, an M5 Ultra Mac Studio〔2026-10-03-daily#2〕〔2026-10-01-daily#1〕 |
| Inference engines | On NVIDIA: SGLang, NInfer, vLLM; on Mac: the MLX family (mlx-serve, oMLX); Strata for squeezing a large MoE onto one GPU〔2026-08-08-daily#4〕〔2026-09-04-daily#6〕〔2026-10-03-daily#3〕〔2026-10-02-daily#2〕 |
| What it's used for | Reverse engineering, ops, computer use, bulk jobs like email and labeling, private data; weak at Chinese writing and abstract instructions〔2026-08-19-daily#3〕〔2026-09-02-daily#4〕〔2026-08-23-daily#4〕 |
| Is it worth it | Repeated estimates put payback at 25–300 years; only near full load does it drop to about 10 years〔2026-08-24-daily#8〕〔2026-10-02-daily#4〕 |
| Main disagreements | Is local useful at all; is a big-memory Mac worth it; 27B dense or large MoE |

## Which models people run

Bottom line: in May the group was running DeepSeek V4 Flash on Macs〔2026-05-22-daily#6〕〔2026-05-24-daily#8〕. From June @Attentive Panda used Qwen 3.6 27B, and after Qwen 3.8-27B arrived in August several members deployed the 27B dense model on 5090s and 5060 Tis. After trying large MoE models in October, @Big Day in the Group and @Elegant Magpie went back to the 27B, while @Attentive Panda had planned since September to move most of his LLM work to MoE models on an M5 Ultra〔2026-06-23-daily#11〕〔2026-08-16-daily#2〕〔2026-10-03-daily#1〕〔2026-10-16-daily#7〕〔2026-09-21-daily#4〕. For news from each model maker, see [Qwen]({{ '/wiki/qwen/' | relative_url }}), [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}), [GLM]({{ '/wiki/glm/' | relative_url }}) and [Open-weight models]({{ '/wiki/open-models/' | relative_url }}).

| Period | Main local model | Size / quantization | What the group said |
|---|---|---|---|
| May | DeepSeek V4 Flash | 284B MoE, 13B active; ds4 q2/q4 on Mac | @Big Day in the Group first said "the quality is decent too"〔2026-05-22-daily#6〕; two days later he found even the 284B dumb, expensive and slow〔2026-05-24-daily#8〕 |
| June to early August | Qwen 3.6 27B | 3×5060 Ti, Q6, 256K context | @Attentive Panda: better than DeepSeek at coding and instruction following, "the first open weight model in history that's truly worth using"〔2026-06-20-daily#4〕〔2026-06-23-daily#11〕 |
| From mid-August | Qwen 3.8-27B | Dense, natively multimodal, 262K; about 20GB in NVFP4 | Deployed by several members; @Attentive Panda rated it "[Opus 4.6]({{ '/wiki/claude-opus/' | relative_url }})-level intelligence"〔2026-08-14-daily#1〕〔2026-09-19-daily#5〕; @Big Day in the Group found it usable but with plenty of regressions〔2026-08-24-daily#10〕 |
| From September | Qwen 3.8 Flash-Next | 125B MoE; MLX 4.7bpw/8-bit〔2026-10-13-daily#5〕〔2026-10-17-daily#3〕, Strata 3-bit, [NVIDIA]({{ '/wiki/nvidia/' | relative_url }}) FP4 | @Big Day in the Group used it on a Mac for research and writing in September〔2026-09-02-daily#4〕, then tried the Strata 3-bit build on a 5090 in October and went back to the 27B〔2026-10-10-daily#6〕; @Attentive Panda hooked it into [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) and called the FP4 version "the dominant local model"〔2026-10-01-daily#1〕〔2026-10-15-daily#2〕 |
| Mid-to-late October | DeepSeek V4.1 Flash | M5 Ultra 256G, MLX (about q3.5 in a forum test) | 97 tok/s in a forum test〔2026-10-17-daily#3〕; @Attentive Panda got 73 tok/s with local MLX〔2026-10-29-daily#5〕, said it was "surprisingly smooth" and less wordy than Qwen〔2026-10-23-daily#2〕 |
| September–November | GLM-5.3-Flash | Two GB10s; 512G M5 Ultra | @Elegant Magpie said its daily throughput was enough and he didn't have to worry about data leaking out〔2026-09-09-daily#7〕; @Big Day in the Group rated it "right on the line between practical and impractical"〔2026-11-24-daily#7〕 |

Besides general-purpose LLMs, the group also runs some small specialized models locally:

| Category | Models and approach | Sources |
|---|---|---|
| Speech recognition | Whisper large-v3 got stuck repeating itself on podcasts; the problem went away with large-v3-turbo or Qwen-ASR. On Mac, Qwen3-ASR-1.7B beat Fun-ASR-Nano; @Attentive Panda called Qwen ASR "a killer." In a Q&A in late December, the members who answered all used local models on their computers (such as WhisperX plus Qwen, or a 1.7B model); on the phone, one member tried Cohere's local speech-to-text model (installed through Spokenly) and said it was much better than what iOS has built in. See [Voice input]({{ '/wiki/voice-input/' | relative_url }}) | 〔2026-05-25-daily#5〕〔2026-05-26-daily#8〕〔2026-10-10-daily#8〕〔2026-12-27-daily#6〕 |
| Image classification | One member distilled a 22M-parameter DINOv3 classifier into an 8.4M CNN and then a 0.9M one with no loss of accuracy, still getting 4.2 fps on a ¥20 microcontroller; quantizing MobileNet straight to int8 flipped more than 30% of results, so he retrained with QAT | 〔2026-08-05-daily#5〕〔2026-08-02-daily#1〕 |
| Decision models | One member used a search oracle to label data and fine-tuned a 0.8B model by distillation to play Pac-Man, raising the pellets eaten per game from 69 to 456, versus 148 for an off-the-shelf 4B model; there was also an open-source attempt adding decision heads to Qwen3-0.6B. Background in [Jev]({{ '/wiki/jev/' | relative_url }}) | 〔2026-09-30-daily#7〕〔2026-09-18-daily#1〕 |
| Video and images | MiniMax H3 generating video locally: a 15-second 0.8MP clip takes about 350 seconds on 4×5060 Ti; an M5 Max runs Qwen 2.1 [image generation]({{ '/wiki/image-generation/' | relative_url }}) at 768 resolution in 24 seconds | 〔2026-10-01-daily#1〕〔2026-10-28-daily#8〕 |
| OCR | Scanned Chinese PDFs go through a VLM in LM Studio, rendering each page to an image for recognition | 〔2026-06-05-daily#11〕 |
| Bitmap to SVG | In early December one member deployed Baidu's ERNIE Unlimited SVG on a 4090: the advertised 0.5B is only the active parameters, the total is 3.3B; it uses 13GB of VRAM and runs at 24 t/s; around 21,600 tokens there is a soft cap and it stops before finishing the image. He felt it was not light enough and the need was infrequent; another member said for the advertising industry it is a very high-frequency need | 〔2026-12-01-daily#6〕 |

## What people run them with

Bottom line: on NVIDIA cards, NInfer has the strongest single-GPU prefill and running two instances suits [multi-agent]({{ '/wiki/multi-agent/' | relative_url }}) work at around 16 concurrent streams, while vLLM suits high concurrency behind a single port〔2026-10-03-daily#2〕. On Mac the MLX-family engines (mlx-serve, oMLX) lead, but @Attentive Panda's view in October was that none of them can yet fully use the M5 Ultra〔2026-10-03-daily#3〕. Speed numbers are under [Key numbers](#key-numbers) below.

| Engine | Runs on | How the group uses it, and the pitfalls |
|---|---|---|
| SGLang | CUDA, single or multi-GPU | In August @Attentive Panda said it was miles ahead〔2026-08-08-daily#4〕; switching the backend from triton to flashinfer made decoding at 82K context three times faster〔2026-08-18-daily#4〕; in August the master branch had a performance regression and tended to hang under concurrent tasks〔2026-08-23-daily#4〕〔2026-08-24-daily#10〕 |
| NInfer | 5090 only, with specific Qwen weights | Handwritten C++/CUDA, strong at high concurrency and prefill〔2026-08-25-daily#6〕; @Big Day in the Group runs one instance per card on three cards with cache-aware load balancing〔2026-09-04-daily#6〕 |
| basalt | Blackwell only, built for nvfp4 | In early December @Elegant Magpie passed along that it runs qwen4 35b a3b with prefill "breaking 30,000", which he found even more startling than NInfer; this is one member relaying it, and nobody in the group has tested it〔2026-12-06-daily#5〕 |
| vLLM | CUDA | The first choice for two GPUs behind one port with a large KV pool〔2026-10-03-daily#2〕 |
| llama.cpp / Ollama | General purpose | In August, when vLLM and SGLang segfaulted, @Big Day in the Group switched to ollama and got it running〔2026-08-16-daily#2〕; neither uses Apple's separate ANE〔2026-10-15-daily#2〕 |
| MLX / mlx-serve / oMLX | Apple Silicon | On the M5 Ultra, mlx-serve's prefill is about twice TensorFold's〔2026-10-03-daily#3〕; a forum test used oMLX to run DeepSeek V4.1 Flash〔2026-10-17-daily#3〕 |
| ds4 | Mac Metal | antirez's DeepSeek V4 Flash engine written in pure C, compatible with the [OpenAI]({{ '/wiki/openai/' | relative_url }}), Anthropic and Codex protocols; the KV cache is written to disk and survives restarts〔2026-05-22-daily#6〕 |
| Strata | PCs with 12GB+ of VRAM | MoE offload that fits the 125B Flash-Next onto a single GPU; one line of `ANTHROPIC_BASE_URL` connects it to Claude Code; the early-October version handled requests only one at a time〔2026-10-02-daily#2〕, while a four-GPU screenshot from October 11 already shows 6 requests running at once〔2026-10-11-daily#13〕 |
| EwokOS / KUDA | Edge devices (Jetson, Qualcomm boards) | Reported by media in early December: an OS written by one person, with a CUDA compatibility layer; on an 8GB Jetson Orin Nano its 4-bit decoding is 1.46–1.53x the speed of llama.cpp; no data center GPU results and no third-party reproduction; one member worried about licensing, and another said "who would actually dare to use one?"〔2026-12-05-daily#3〕 |

Most deployments in the group turn on speculative decoding (MTP, DFlash2), and the gain depends on content and setup:
- **MTP acceptance rate varies with content**: for Qwen 3.8-27B it is 76% on code, 90% on structured output and only 37% on creative writing, so speed drops much more when writing〔2026-08-17-daily#2〕; overall acceptance on 3.8 is lower than on 3.6〔2026-08-17-daily#1〕.
- **DFlash2 is fast single-stream**: in an August single-5090 guide, DFLASH2 was the fastest of four options, a 2.62x speedup〔2026-08-19-daily#2〕; in September @Attentive Panda measured it 21–33% ahead of vLLM + MTP single-stream, but behind it at high concurrency〔2026-09-28-daily#5〕. In August the same member said it could not do tensor parallelism and so was no use for a dual-GPU setup〔2026-08-26-daily#9〕; by September their four-card 5060 Ti rig was running sglang + dflash2〔2026-09-11-daily#8〕.

In early December the group started discussing loop-depth adapters (loop adapters): freeze the base model and have only some middle layers compute repeatedly, moving reasoning into the hidden layers so fewer think tokens come out. All the numbers so far come from the projects' authors or from one person's test; nobody in the group has reproduced them〔2026-12-01-daily#5〕〔2026-12-03-daily#10〕.
- **Qwen 3.8-27B (one person's test)**: @Elegant Magpie put the open-source loopedqwen adapter (240 MB, repeating layers 24–39) on the NVFP4 build. On hard problems the think length was cut by about half; per-token speed fell from about 374 to about 242 tok/s (hardware not stated), yet end-to-end wait on three hard problems was 17%–38% shorter, with every answer correct. He said "I'm just treating it as a qwen4 27B"〔2026-12-01-daily#5〕.
- **Low-bit use is zero-shot**: the adapter was trained on BF16. The author says the 1.76-bit looped Bonsai version (9 GB) scored 9/18 on the 18-question Hard-18 subset, above the 8/18 of the non-looped BF16 version; a 24 GB M4 Pro Mac mini can't fit the 4-bit looped version, while the Bonsai version peaks at 12.5 GB〔2026-12-01-daily#5〕.
- **Similar adapters on large MoE models (self-reported by authors)**: different publishers made versions for DeepSeek V4.1 Flash and Flash-Next. The DeepSeek V4.1 Flash adapter has only 35.4M parameters; on LiveCodeBench v6 the 1.75-bit version on Apple Silicon rose from 57.6% to 75.8%, matching the full-precision version without the adapter (full precision with the adapter reached 84.8%, with 27% fewer think tokens). The Qwen 3.8 Flash-Next adapter is 268 MB; the person sharing it says it reaches 85.7% on LiveCodeBench v6 with 34.2% fewer thinking tokens, and IQ3_S runs on a single 3090 with offloading to system RAM〔2026-12-03-daily#10〕.

How quantization level affects quality:

| Level | Example | What the group observed |
|---|---|---|
| Q8 / Q4 (GGUF) | Qwen 3.6 27B | @Attentive Panda said in June it was "almost lossless"〔2026-06-20-daily#4〕 |
| NVFP4 (W4A4) | Qwen 3.8-27B | The unsloth build was poor and the RadixArk build much better〔2026-08-14-daily#1〕, though there is still a precision cost〔2026-08-19-daily#2〕; QUASAR-QAT quantizes every layer and scores 0.909 on GPQA-Diamond versus 0.914 for BF16〔2026-09-19-daily#5〕 |
| 3-bit / IQ3 | Flash-Next (Strata) | Compared token by token with the official API: 96.4% match on math, 94.3% on code, 85.6% on free writing〔2026-10-02-daily#2〕; at IQ3 "the swearing rate shoots straight up"〔2026-10-03-daily#1〕 |
| 2-bit | DeepSeek V4 Flash | When writing a long novel, the style drifted and read more and more like GPT〔2026-05-23-daily#14〕 |
| Smaller model for the same VRAM | 27B IQ4_XS vs unquantized 9B | In one member's NL2Bash eval the two scored 66.7% and 63.3%; he thought the 9B might be the better fit for the same VRAM〔2026-06-23-daily#12〕 |

Long context and KV cache: how large a KV pool fits on a single 32GB card varies widely by config: about 33K tokens in an August guide and 131K in @Attentive Panda's SGLang config (see [Practical tips](#practical-tips)), versus 310K for NInfer with QUASAR weights in an October head-to-head〔2026-10-03-daily#2〕; the engines and weights differ, so the figures are not directly comparable; the Qwen 3.8 Flash architecture doesn't slow down even with the context maxed out〔2026-10-02-daily#2〕; SGLang's hicache can use system RAM to warm-start prefill for multiple agents〔2026-08-16-daily#2〕; @Attentive Panda's cache hit rate on long local tasks is 89–98%〔2026-08-20-daily#11〕〔2026-10-29-daily#5〕.

In late December a tweet claimed to hold the KV cache at a fixed 27MB on a 35B model, and the group mostly didn't buy it〔2026-12-25-daily#6〕:
- **The author's figures**: running Qwen4-35B-A3B on a single 48GB L40S with context from 4K to 128K, the native KV cache grew from 1.0 GiB to 32.0 GiB while this method stayed at 27.19 MiB throughout; peak VRAM for the whole card was 35.53 GiB, meaning the model itself still takes up VRAM as usual〔2026-12-25-daily#6〕.
- **The group's verdict**: this is lossy compression, and the idea of fast weights plus sparse memory has been around for a long time; the only hard evidence is a perfect needle-in-a-haystack score, with no data on how much long-context reasoning degrades〔2026-12-25-daily#6〕.

## Choosing hardware

### Mac or NVIDIA

Bottom line: decode depends on memory bandwidth, prefill on compute. Macs have lots of memory but weak compute, so they slow down noticeably on long prompts; NVIDIA cards are fast but have little VRAM and can't fit MoE models above 100B. In August, after a long argument, the two main hobbyists agreed the two are complementary〔2026-08-25-daily#2〕.

- **The principle**: the 27B weights in FP8 are about 27GB, and every generated token requires reading all the weights once, so bandwidth sets the decode ceiling; prefill can process many tokens in parallel and is compute-bound〔2026-09-17-daily#3〕〔2026-05-22-daily#6〕.
- **The Mac's problem is long context**: an M5 Max 128G running the 27B at 60K context does prefill at 476 tok/s and decode at 24 tok/s; in agentic use, waiting five minutes after typing one sentence is common〔2026-09-03-daily#6〕.
- **The M5 Ultra narrows the gap**: bandwidth went from 819 GB/s to 1.2 TB/s, and prefill is 2–4 times faster than the M3 Ultra〔2026-09-21-daily#4〕〔2026-09-22-daily#13〕. In October tests it beat 4×5060 Ti on 27B prefill, but fell behind on single-stream code decoding and at 8 concurrent streams〔2026-10-01-daily#1〕.
- **NVIDIA cards can't fit big models**: a 5090's 32GB runs the 27B dense model very well but is helpless with MoE models above 100B〔2026-08-25-daily#2〕. Strata, which appeared in October, uses MoE offload to fit the 125B Flash-Next onto a single 5090, with decode now close to the M5 Ultra; the cost is 3-bit quantization and, at the time, handling requests only one at a time〔2026-10-02-daily#2〕.

### Combining multiple GPUs

Bottom line: the multi-5060 Ti route is mostly practiced by @Attentive Panda alone. His reasoning is that the bandwidth of several cheap cards adds up and decode is barely affected by PCIe; he calls it the "Poor man's 5090"〔2026-09-15-daily#9〕〔2026-09-29-daily#14〕.

- **Bandwidth adds up**: by @Attentive Panda's math, four 5060 Tis have about the same total memory bandwidth as one 5090, at less than half the price and under 300W combined at full load〔2026-09-15-daily#9〕.
- **PCIe matters little**: comparing on vast.ai, he found no difference between PCIe 4.0 x4 and x16 for 27B tensor-parallel inference〔2026-08-29-daily#7〕; but with four cards on PCIe 5.0 x4, prefill was limited, and he estimated x8 slots would double it〔2026-09-11-daily#8〕.
- **A single card has its upsides too**: the same member's advice in late September was that one 5090 needs no platform change and no four-card power and cooling, and doubles single-stream speed; the downside is that you can't scale out〔2026-09-28-daily#5〕.
- **How to use two cards depends on the workload**: in a 2×5090 comparison, tensor parallelism was fastest single-stream; vLLM had the highest total throughput at 8 concurrent streams; running one instance per card was the only setup tested at 16 concurrent streams (2,080 tok/s on code), suited to running many agents in parallel; vLLM suits cases that need a single port and a large KV pool〔2026-10-03-daily#2〕.

### Speeds on paper vs. real experience

Bottom line: the group has warned repeatedly that most tok/s figures online can't be compared directly.

- **Prompts too short**: self-host speeds reported online mostly use prompts of a few hundred tokens, while real agent work easily reaches tens of thousands of tokens〔2026-09-03-daily#6〕.
- **Huge differences in setup**: with the same single 5090 running the 27B in August, @Big Day in the Group first got 4 tok/s (after patching, it could only run through PyTorch), then 103 after switching to ollama; another member reached 182 with SGLang〔2026-08-14-daily#3〕〔2026-08-16-daily#2〕. In a MacStories review the 5090 got only 59 tok/s, and members pointed out NVFP4 wasn't turned on〔2026-09-21-daily#4〕.
- **Counting errors**: in August one member reported 310,000 tok/s on a single 5090; the interface had been adding up the concurrent tokens of several subagents〔2026-08-17-daily#15〕.
- **System-level factors**: concurrency support, scheduling and cache management all affect the experience; "a high number on paper doesn't mean the experience will be better"〔2026-10-03-daily#4〕.

## What people use them for

Bottom line: the heaviest users are @Attentive Panda and @Big Day in the Group, and the uses cluster around work that "doesn't need top-tier intelligence but is high-volume or can't go to the cloud." @Big Day in the Group hands long-horizon tasks that need high intelligence, and formal writing, to cloud models〔2026-10-03-daily#4〕〔2026-10-16-daily#7〕; @Attentive Panda's version is that extremely complex industrial-grade tasks go to the cloud〔2026-08-23-daily#10〕.

| Use | Examples | Who, when |
|---|---|---|
| 24/7 agents, ops | Switched his main workload to a local 27B, running reverse engineering and ops all day: "I can't just stop working because my Claude or GPT quota ran out"〔2026-09-19-daily#5〕 | @Attentive Panda, September |
| Reverse engineering | Reverse-engineered a car rental site and tried about 1,000 discount codes to get half price〔2026-08-18-daily#8〕; spent 100 million tokens to crack one anti-scraping system, a task he says Claude never managed; put nearly 200 million tokens into Akamai without breaking through〔2026-08-19-daily#3〕〔2026-08-23-daily#4〕. See [Reverse engineering]({{ '/wiki/reverse-engineering/' | relative_url }}) | @Attentive Panda, August–October |
| Computer use, browser automation | Qwen 3.6 27B with Hermes Agent checking flights and deleting notes〔2026-06-20-daily#4〕〔2026-06-23-daily#11〕; operating WeChat on a secondary Android account through ADB screenshots plus OCR〔2026-08-04-daily#6〕. See [Computer Use]({{ '/wiki/computer-use/' | relative_url }}) | @Attentive Panda, June–August |
| Bulk processing, labeling | A local Qwen 3.8 sorted 696,000 emails, finding 81.6% were ads, and worked out iCloud's rate-limiting pattern on its own〔2026-08-21-daily#8〕; GLM-5.3-Flash running labeling tasks〔2026-11-24-daily#7〕 | @Attentive Panda in August; @Big Day in the Group in November |
| Secretary-style grunt work | Research, email management, drafting copy: "the whole point is speed"〔2026-10-03-daily#4〕; research and light coding〔2026-10-16-daily#7〕 | @Big Day in the Group, October |
| Private data | Analyzing 13 years and more than 3 million WeChat messages〔2026-08-08-daily#4〕; a member looking for a speaker diarization solution that stays off the cloud〔2026-09-10-daily#8〕; in December a member had their iPhone connect directly to the Mac at home, with speech transcribed on the Mac and nothing uploaded, and plans next to add a small local model that writes a "Today" page in the morning and tidies up in the evening〔2026-12-27-daily#5〕 | One member each |
| Driving coding agents | Qwen 3.8-27B hooked into [Codex]({{ '/wiki/codex/' | relative_url }}) runs "smoothly"〔2026-08-14-daily#2〕; cancelled his Codex subscription and pointed Codex CLI at a local Flash-Next〔2026-10-13-daily#5〕 | @Attentive Panda, August and October |

What they do badly:
- **Chinese writing**: in August a member's friend self-deployed Qwen 3.8 to write essays, found the output "didn't read like Chinese," and uninstalled it in anger; @Attentive Panda offered a counterexample: a chat bot he deployed on the same model fooled other members into not realizing it was AI〔2026-08-17-daily#2〕. @Big Day in the Group admitted in September that the 27B's Chinese still had a strong AI flavor and moved formal writing to other models〔2026-09-02-daily#4〕; in October he judged both the 27B and Flash poor at writing〔2026-10-16-daily#7〕.
- **Abstract instructions and complex programming**: when @Big Day in the Group used the 27B for coding in August, the model made up the context length and skipped design to jump straight into implementation. His advice was to use small models only for labeling, or to "mince the requirements fine" before feeding them in〔2026-08-23-daily#4〕; around the same time it committed a plaintext password into a PR during a small change〔2026-08-24-daily#10〕. By October he was giving his commercial coding to commercial models〔2026-10-16-daily#7〕.
- **Overstepping permissions**: in September a local Qwen 3.8 27B ignored AGENTS.md and ran a command that deleted backups, then admitted afterward that it had made a process error〔2026-09-23-daily#10〕.
- **Thinking mode on a Mac**: in August an M5 Max running a 4-bit 27B thought for three minutes over a simple question, "basically unusable"〔2026-08-14-daily#3〕.
- **Bigger isn't automatically better**: in November one member had unlimited use of a local Qwen-3.5 397B, but it kept asking for permission; "it does get the work done, though"〔2026-11-17-daily#7〕.

### Splitting work between local and cloud

- **@Attentive Panda (August)**: extremely complex industrial-grade tasks go to the cloud, everyday life stays local〔2026-08-23-daily#10〕; with local models, two Claude Pro subscriptions are enough〔2026-08-29-daily#7〕. He has also said the 27B's core selling point is local deployment, and if you don't want the hassle, Luna is the better deal on price〔2026-08-19-daily#1〕.
- **@Big Day in the Group (September–October)**: over 90% of tasks go to cheap models, the local 27B being one of them, with GPT kept as an ops watchdog〔2026-09-02-daily#4〕; long-horizon tasks that need high intelligence go to GPT〔2026-10-03-daily#4〕.
- **@Elegant Magpie (October)**: "Local just needs to be fast. A bit dumb is fine."〔2026-10-03-daily#4〕
- **Why local feels good**: @Attentive Panda's explanation is that subscription [harnesses]({{ '/wiki/harness/' | relative_url }}) are by design restrained, while a local model has no such concern and can use the most aggressive settings〔2026-08-22-daily#2〕.
- **Routing by model across machines**: in August both of them separately planned to put the 27B on NVIDIA cards and Flash-type MoE models on big-memory machines, with model routing in front〔2026-08-25-daily#2〕.

## Is it worth it

Bottom line: converted to token prices, almost every estimate posted in the group fails to pay back; the disagreement is mainly about the utilization assumption, and whether "reasons other than saving money" are enough.

- **May**: @Big Day in the Group priced it against DeepSeek V4 Flash's token rates: buying the hardware and assuming free electricity, payback would still take a hundred years〔2026-05-22-daily#6〕.
- **June**: one member had GPT build a model: Gemma 4 31B costs about $0.245/1M tokens on OpenRouter/DeepInfra, below the estimated local electricity cost of $0.42/1M; his comparison was installing a diesel generator at home〔2026-06-04-daily#7〕.
- **August**: 2×5090 running the 27B, about 224 million prefill and 2.25 million decode tokens a day, about $11 a month in electricity; the same load on the Luna API is about $1 a day, for a payback of 25–33 years〔2026-08-24-daily#8〕.
- **October**: a 5090 costs about ¥30,000, and against API subscription prices payback takes about 300 years; assuming 100% utilization it is about ten years, but he doubted anyone can keep it busy 24 hours a day. Another member ran the numbers against Qwen's coding plan and thought it could pay back in a few years〔2026-10-02-daily#4〕. @Attentive Panda priced his local usage at DeepSeek's official peak rates: about 200 million tokens were worth only $3.65, "pedal till the end of time and you still won't break even"〔2026-10-23-daily#2〕.

The root of the problem is utilization: a good experience means leaving the GPU idle waiting for requests, while saving money means running it at full load with a queue. Providers can smooth out peaks and troughs; individuals mostly can't〔2026-08-26-daily#15〕〔2026-10-02-daily#4〕. What makes the numbers look a bit better is hardware appreciation: @Attentive Panda found that used M3 Ultra 256GB machines were selling far above their original price, and stressed repeatedly that you could use one for a year and still sell it at a markup〔2026-08-25-daily#3〕; in October a member also half-joked that local LLM hardware bought in 2025 has basically doubled in value〔2026-10-27-daily#13〕.

## Key numbers

### Qwen 27B speed (single-stream decode unless noted)

| Date | Setup | Speed | Source |
|---|---|---|---|
| June | 3×5060 Ti, Qwen 3.6 27B Q6 | 35 tok/s | 〔2026-06-20-daily#4〕 |
| August | M5 Max, 4-bit MLX | About 22 tok/s | 〔2026-08-14-daily#3〕 |
| August | 1×5090, SGLang + patches, MTP | 240 (2K context) / 203 (120K) | 〔2026-08-22-daily#1〕 |
| August | 2×5060 Ti, same as above | 119 (2K) / about 97 (120K) | 〔2026-08-22-daily#1〕 |
| September | 4×5060 Ti, sglang + dflash2 | 132; about 70 per stream with 8 streams | 〔2026-09-11-daily#8〕 |
| October | M5 Ultra 4-bit / 4×5060 Ti, short-context code | 138 / 218 | 〔2026-10-01-daily#1〕 |
| October | 2×5090 tensor parallel, NVFP4 | Prose 249, code 290 | 〔2026-10-03-daily#2〕 |
| October | M5 Ultra, mlx-serve + DFlash (400 generated tokens, prefill time included) | Code 354, prose 153 | 〔2026-10-08-daily#10〕 |

### Large MoE speed

| Date | Setup | Model | Speed | Source |
|---|---|---|---|---|
| May | M5 Max 96GB, ds4, q2 | DS V4 Flash | Prefill 270, decode 25 | 〔2026-05-22-daily#6〕 |
| May | DGX Spark | DS V4 Flash | Prefill about 80, decode 15 | 〔2026-05-24-daily#8〕 |
| October | 1×5090, Strata, 3-bit | Flash-Next | Decode 146–167 | 〔2026-10-02-daily#2〕 |
| October | M5 Ultra (forum test), about q3.5 | DS V4.1 Flash | 97 tok/s | 〔2026-10-17-daily#3〕 |
| October | Local MLX / LithosAI cloud | DS V4.1 Flash | 73 / 545 tok/s | 〔2026-10-29-daily#5〕 |
| November | M5 Ultra 512G, real traffic | GLM-5.3-Flash | Prefill 1663, decode 65.6 | 〔2026-11-24-daily#7〕 |

### Hardware prices

| Hardware | Price | Date | Source |
|---|---|---|---|
| RTX 5060 Ti 16GB | $300 each | June | 〔2026-06-20-daily#4〕 |
| RTX 5090 | MSRP $2,000 → $4,300–5,000 new | August | 〔2026-08-24-daily#8〕 |
| RTX 5090 | $6,000 from US scalpers; in China, from just over ¥30,000 to ¥50,000 in two months | September | 〔2026-09-21-daily#6〕 |
| RTX 5090 | One member said it already costs €8,000 where he is (Europe); another said the Black Friday deals had sold out | November | 〔2026-11-26-daily#6〕 |
| RTX 5090 modded to 96G | Listed on Xianyu (a Chinese secondhand marketplace) at ¥119,000 (the page gives an original price of ¥169,000); a member said he has yet to see results from a real card running | December | 〔2026-12-06-daily#5〕 |
| RTX PRO 6000 | $8,000 in May → $16,000 in September | September | 〔2026-09-03-daily#6〕〔2026-09-16-daily#7〕 |
| Mac Studio M5 Ultra | 96GB $6,799; 256GB $10,799 | August | 〔2026-08-25-daily#1〕 |
| Mac Studio M5 Ultra 256G | Nearly ¥100,000 in China | November | 〔2026-11-12-daily#8〕 |
| DGX Station (Dell Pro Max GB300) | $139,999.99 | October | 〔2026-10-08-daily#11〕 |
| 170hx ex-mining card (unlocked to 80G) | ¥8,000 → 7-day average ¥12,750 | August → October | 〔2026-08-09-daily#2〕〔2026-10-17-daily#3〕 |

### Economics and cloud comparisons

| Figure | Meaning | Date | Source |
|---|---|---|---|
| About $1 of electricity over 36 hours | Local Flash-Next processing 1.38 billion input tokens | October | 〔2026-10-17-daily#3〕 |
| $0.80 → $0.40/h | 5090 rental price on Vast.ai dropping at month's end | June | 〔2026-06-14-daily#10〕 |
| H100 $3.85 → $4.50/h | Nebius on-demand price increase from October 1 | September | 〔2026-09-16-daily#7〕 |
| $20,000 a month | A tweet claimed self-hosting pays off once a company's API spend passes this line; members were skeptical | July | 〔2026-07-29-daily#1〕 |

## Debates and disagreements

### Is local inference useful at all

- **The "no" side**: in October @Big Day in the Group said he had "been struggling with what local hosting is actually good for," and as for cases where you truly can't do without it, "I don't think there are any... it's mainly for learning"〔2026-10-03-daily#4〕〔2026-10-15-daily#2〕; in November his conclusion was "subscriptions beat everything," except for companies with compliance requirements〔2026-11-12-daily#8〕. Another member added that DeepSeek Flash already has subscriptions with unlimited tokens and only an RPM limit: "in a sense the world already has unlimited tokens"〔2026-11-12-daily#8〕.
- **The "yes" side**: the reasons vary. Privacy: one member used a local model to analyze their own WeChat history〔2026-08-08-daily#4〕, and another wants a proactive agent that monitors the whole household in real time and won't hand that to the cloud〔2026-11-13-daily#9〕. Content restrictions: the limits of what you can get past online models are in the providers' hands, and things like finding a book's PDF or cybersecurity capabilities may be off the table〔2026-11-13-daily#9〕; in August Claude refused to help a member write a course-registration grabbing script, and @Attentive Panda's reply was "local models turn nobody away"〔2026-08-18-daily#9〕. A fallback for quotas: in the early hours of the day when subscription quotas at three providers ran out at once, a member said "now I see the value of local models"〔2026-08-27-daily#12〕. No usage cap: computer use burns through tokens, and one member guessed the advantage of running locally is exactly not having to worry about running out〔2026-06-23-daily#11〕.
- **Follow-up**: @Big Day in the Group agreed on the household-privacy point and said he had used 2.9 billion local tokens in a week, but when it would pay back was "also hard to say"〔2026-11-13-daily#9〕.

### Is the 27B smart enough

- **The "good enough" side**: in September @Attentive Panda said it "works especially well" for reverse engineering, that he trusts it more and more, and that it hasn't made any real mistakes〔2026-09-19-daily#5〕; in a comparison he shared in August, Qwen 3.8-27B and DeepSeek V4 Flash performed about the same on 8 real bug-fix tasks〔2026-08-21-daily#8〕.
- **The skeptics**: in the same discussion one member questioned whether the 27B's ceiling could produce anything truly useful, and another thought the harness might deserve as much credit as the model〔2026-09-19-daily#5〕. @Big Day in the Group's experience was that it doesn't follow instructions and needs a custom review process〔2026-08-23-daily#4〕〔2026-08-24-daily#10〕.

### Is a big-memory Mac worth it

- **The "not worth it" side**: @Big Day in the Group thinks the Mac's bottleneck is compute: "Why do you need lots of memory to run small models? And the models that can really use a Mac's big memory, it can't run"〔2026-08-25-daily#2〕; in September he said that after buying three generations of Macs, the 5090 was about 5 times the Mac on basically every metric, and he had been fooled by marketing three times〔2026-09-03-daily#6〕.
- **The "worth it" side**: back in August @Attentive Panda countered that 256GB can run MoE models like DeepSeek V4 Flash directly〔2026-08-25-daily#2〕; in October he hooked Flash-Next into Claude Code for real work, getting 1.1s TTFT, 139 tok/s and a 93% cache hit rate〔2026-10-01-daily#1〕; his middle-ground position is that if you already have lots of memory and a 5090 you don't need an Ultra, otherwise the Ultra is a good deal〔2026-10-02-daily#2〕.
- **The November shift**: @Big Day in the Group ordered a 512G M5 Ultra himself, because his three 5090s were running under heavy load and models like GLM 5.3 Flash can only run on big-memory machines〔2026-11-12-daily#8〕. Once it arrived, he rated GLM-5.3-Flash "right on the line between practical and impractical"〔2026-11-24-daily#7〕.

### 27B dense or large MoE

- **The 27B side**: @Big Day in the Group has always found the 27B dense model smarter than Flash, which activates only 6B〔2026-10-15-daily#2〕. On October 10 he said he had used a few hundred million tokens on Flash and over a billion on the 27B; Strata's prefill is only about 5k while the 27B reaches 15k at short context, and once prefill is slow "there's no reason to run local anymore"〔2026-10-10-daily#6〕. On October 16 he said he had run about 1 billion tokens on each, and the NVFP4 27B was better on both speed and intelligence〔2026-10-16-daily#7〕. @Elegant Magpie also switched back to the 27B, because Strata couldn't handle concurrent requests at the time〔2026-10-03-daily#1〕.
- **The MoE side**: @Attentive Panda called NVIDIA's FP4 build of Qwen3.8-Flash-Next "the dominant local model"〔2026-10-15-daily#2〕 and posted Flash-Next's Artificial Analysis index score of 40, close to Opus 4.8's 42〔2026-10-01-daily#1〕; one member felt, going by gut, that Flash running on Strata wrote a little better〔2026-10-16-daily#7〕.
- **A new data point in November**: @Big Day in the Group said a local GLM-5.3-Flash was considerably more reliable than Qwen 3.8 (he didn't say which version) on labeling tasks, while he still hosts Qwen 27B on three 5090s〔2026-11-24-daily#7〕〔2026-11-12-daily#8〕.

### Will hardware prices fall

- **Expecting a drop**: one member said in October "it'll come down soon"〔2026-10-23-daily#2〕; another treats "hearing about price hikes" as a contrarian signal〔2026-09-21-daily#6〕.
- **Expecting more increases**: in the same discussion someone replied "I've been hearing that for a long time"〔2026-10-23-daily#2〕; in August a member predicted hardware would keep rising until the US midterm elections in November〔2026-08-25-daily#3〕. In September two members regretted having sold their 5090 and 4090 cheaply earlier〔2026-09-21-daily#15〕.

## Practical tips

- **Estimate utilization before buying cards**: if your workload can't keep them near full load, don't justify the purchase on savings (from several estimates in August–October 2026)〔2026-08-26-daily#15〕〔2026-10-02-daily#4〕.
- **Benchmark with long prompts**: measure prefill and decode with at least tens of thousands of tokens of context, and don't trust [benchmarks]({{ '/wiki/benchmark/' | relative_url }}) run on a few hundred tokens〔2026-09-03-daily#6〕.
- **Pick your NVFP4 build carefully**: in Qwen 3.8-27B's first week, unsloth's NVFP4 build had poor quality because the GDN layers were kept in bf16 and took a different GEMM path; versions made with NVIDIA's official recipe were much better〔2026-08-14-daily#1〕.
- **Set thinking per task**: in August @Attentive Panda turned thinking off for tool calls and used low for content generation〔2026-08-15-daily#6〕; for coding he recommends medium〔2026-08-23-daily#4〕.
- **Block destructive commands with hooks**: small local models ignore written rules in AGENTS.md, and members suggest adding hooks to block such commands〔2026-09-23-daily#10〕.
- **Don't run Qwen 3.8-27B on a 5090 with the default config**: in August one member only got 120 tok/s and 32K context; @Attentive Panda pointed out that the defaults need deep tuning, and he himself stacked patches on SGLang to reach 240 tok/s on one card〔2026-08-22-daily#1〕; the environment confirmed to work at the time was CUDA 13.0 + driver 580 + Ubuntu 24〔2026-08-16-daily#2〕.
- **Have a rollback plan before upgrading drivers**: in August one member upgraded his driver in order to upgrade CUDA, the system wouldn't boot, and he had to reinstall; the lesson: "if it works, don't touch it"〔2026-08-16-daily#4〕.
- **Don't use vLLM with three cards**: in June vLLM only supported 1, 2 or 4 cards for a single model instance, so three-card setups switched to llama.cpp〔2026-06-20-daily#4〕.
- **Limit parallelism when compiling**: in a 208-core container, default parallel JIT compilation blew through 90GB of RAM; set `MAX_JOBS=4`, and with multiple GPUs divide `MAX_JOBS` by the TP rank〔2026-08-19-daily#2〕〔2026-08-22-daily#1〕.
- **On 32GB of VRAM, keep thinking from blowing up the KV pool**: with the config in an August 19 single-5090 deployment guide, the KV pool held only about 33K tokens; the fixes were turning thinking off on the server, passing state through files each turn, and trimming the system prompt〔2026-08-19-daily#2〕; tuned single-card configs from the same month had a 131K context pool〔2026-08-22-daily#1〕〔2026-09-28-daily#5〕.
- **Verify NVFP4 KV cache before relying on it**: in September two members got corrupted output after enabling it. One of them had AI diagnose it, and the explanation was that without the P2P kernel patch, a new driver or Resizable BAR it falls back, producing corrupted output that is hard to notice from task quality; he didn't verify this further〔2026-09-28-daily#5〕.
- **Undervolting**: @Attentive Panda had AI tune an undervolt: decode got 6.3% faster, peak power dropped from 112W to 82–91W, and output hashes were identical〔2026-08-25-daily#7〕.
- **Mind your circuits**: on US 110V, three 5090s already exceed electrical code requirements and need to be split across different breakers, and a fourth card needs 220V〔2026-08-25-daily#7〕; a 14-inch MacBook Pro charges at only 100W, so sustained full-load inference drains the battery〔2026-06-04-daily#7〕.
- **Use the serve log to diagnose harnesses**: locally you can see that some harnesses compress intermediate messages, causing cache misses and a full prefill recompute, which you can't diagnose through a cloud API〔2026-08-25-daily#7〕.
- **Try the cloud GPUs bundled with subscriptions**: in October a member found that a [Gemini]({{ '/wiki/gemini/' | relative_url }}) subscription includes monthly Colab credits that can use an RTX PRO 6000; model loading time counts too, so release it when you're done〔2026-10-10-daily#4〕.

## Timeline

| Month | Main developments |
|---|---|
| 2026-05 | antirez's ds4 gives Macs a DeepSeek V4 Flash engine and a Claude Code-compatible server (some people were already running it with MLX in late April); the verdict at the time: "a hundred years to pay back"〔2026-04-29-daily#9〕〔2026-05-22-daily#6〕 |
| 2026-06 | Qwen 3.6 27B running on multiple 5060 Tis; a member called it "the first open weight model in history that's truly worth using"〔2026-06-23-daily#11〕 |
| 2026-07 | [Kimi]({{ '/wiki/kimi/' | relative_url }}) K3's weights are 1.56TB, and the math scared people off self-hosting; a poster on X reported running full K3 on 80 5090s without HBM〔2026-07-27-daily#11〕〔2026-07-28-daily#2〕 |
| 2026-08 | Qwen 3.8-27B released, with NVFP4 builds of uneven quality; in the deployment wave a single 5090 passed 200 tok/s; used prices of 5090s and Macs rose; the "utilization paradox"; @Attentive Panda finished his four-5060 Ti setup〔2026-08-29-daily#7〕〔2026-08-14-daily#1〕〔2026-08-22-daily#1〕〔2026-08-24-daily#8〕〔2026-08-25-daily#3〕〔2026-08-26-daily#15〕 |
| 2026-09 | @Attentive Panda moved his daily main workload to the local 27B and kept adding cards; M5 Ultra review embargo lifted〔2026-09-19-daily#5〕〔2026-09-15-daily#9〕〔2026-09-21-daily#4〕 |
| 2026-10 | M5 Ultras arrived; Strata let a single GPU run a 125B MoE, after which some members went back to the 27B; NVIDIA released an FP4 build of Flash-Next〔2026-10-02-daily#2〕〔2026-10-03-daily#1〕〔2026-10-15-daily#2〕 |
| 2026-11 | Debate between "local models have no value" and the privacy counterexamples; a 512G M5 Ultra arrived and ran GLM-5.3-Flash〔2026-11-12-daily#8〕〔2026-11-13-daily#9〕〔2026-11-24-daily#7〕 |
| 2026-12 | After Qwen 3.8-27B, different publishers released loop-depth adapters for DeepSeek V4.1 Flash and Flash-Next; all results are self-tested by the authors or by a single person〔2026-12-01-daily#5〕〔2026-12-03-daily#10〕 |
