---
layout: wiki
title: AI Video
wiki_id: ai-video
kind: concept
updated: 2027-01-01
permalink: /wiki/ai-video/
---

When the group talks about "AI video", there are three routes: a video model generates the footage directly, an LLM writes code that renders animation, or an agent finds material and edits it together. That breakdown comes from one member in September 2026〔2026-09-26-daily#7〕. The digests have covered the topic since April 2026, and in April and May members were already trying out short films with Seedance 2, Kling and Google Flow〔2026-04-21-daily#9〕〔2026-04-22-daily#13〕〔2026-05-24-daily#9〕. In August, after Seedance 2.5 and the open-source MiniMax H3 came out one after the other, members started running models locally and working out costs〔2026-08-03-daily#5〕〔2026-08-04-daily#1〕〔2026-08-05-daily#4〕. In late September, promo videos made with code by [Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}) went viral, setting off a round of hands-on testing in the group〔2026-09-24-daily#1〕. As of January 2027, the work recorded in the digests falls into two kinds. In one, Opus or Manus orchestrates and calls models such as Seedance, H3 and the [Grok]({{ '/wiki/grok/' | relative_url }}) CLI to produce the shots〔2026-10-01-daily#2〕〔2026-11-02-daily#1〕〔2026-11-05-daily#5〕〔2026-12-31-daily#5〕. In the other, demo videos are made with code (a video PRD, for example), or Opus handles the entire edit〔2026-11-02-daily#2〕〔2026-11-05-daily#6〕. Opinions on agent-driven editing vary: in November 2026 one member who tested it said the transitions between shots still weren't good enough, while in December, after GPT-6.3 Astra launched, another felt it had reached the top level of human editors in their industry〔2026-11-25-daily#3〕〔2026-12-12-daily#3〕.

| Item | Details |
|---|---|
| Top tier for image quality | In a blind test in the group in August, Seedance 2.5 was clearly ahead, and H3 roughly matched Seedance 2.0〔2026-08-04-daily#1〕 |
| Real-person likenesses | One member found H3 can generate real-person likenesses while Seedance 2.5 refuses; another said Seedance can be gotten around with simple tricks〔2026-11-02-daily#1〕 |
| Budget route | Use subscriptions rather than the API: the Grok CLI for images and video, Meta's Muse coding plan, which can also make video, and a [Gemini]({{ '/wiki/gemini/' | relative_url }}) subscription that comes with Veo quota and Colab GPUs〔2026-10-11-daily#12〕〔2026-10-19-daily#8〕〔2026-12-30-daily#5〕 |
| Code route | With a single prompt, one member had [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) coordinate and Opus 5.5 do the animation and music, producing a promo video with a soundtrack; the two models used about 50 million tokens combined〔2026-09-24-daily#1〕 |
| Main pitfalls | Keeping characters consistent across shots, platform moderation, and the cost of rerolling generations〔2026-05-24-daily#9〕〔2026-08-23-daily#2〕 |
| Main disagreements | How many rerolls video models still need〔2026-10-08-daily#12〕; whether pure AI output is professional enough〔2026-09-24-daily#1〕; making video on a subscription is cheap, but some doubt the visual quality〔2026-12-30-daily#5〕; whether to use a digital avatar in place of yourself〔2026-11-03-daily#12〕 |

## Models and tools

As of November, the tools members mentioned most when making videos were Seedance, MiniMax H3 and the Grok CLI; on the code route, Opus 5.5 is the main one. Each verdict below comes from hands-on testing by one or two members, not a consensus of the whole group.

### Video generation models

| Model (period) | The group's verdict | Price / requirements |
|---|---|---|
| Seedance 2 (April) | Generated an animated version straight from a member's poster and got an enthusiastic response; API already available〔2026-04-21-daily#9〕 | — |
| Seedance 2.5 (from August) | Native 30-second clips, reference from untextured blockout models〔2026-08-03-daily#5〕; top tier in the blind test〔2026-08-04-daily#1〕; won't do real-person likenesses〔2026-11-02-daily#1〕 | API via Volcano Engine Ark (ByteDance's model platform)〔2026-10-01-daily#4〕 |
| HappyHorse-1.0 (May) | Made by Alibaba's Taotian Group, it topped Video Arena; one member said "I thought only Seedance was this good, turns out [Qwen]({{ '/wiki/qwen/' | relative_url }}) has caught up too, and Veo feels like it's fallen behind"〔2026-05-08-daily#9〕 | 720p $0.14 per second, 1080p $0.28 per second〔2026-05-08-daily#9〕 |
| Google Flow (May) | At most 10 seconds per clip, poor character consistency across clips, and moderation errors about 30% of the time〔2026-05-24-daily#9〕 | — |
| Gemini Omni Flash (June) | Officially claimed SOTA on three benchmarks, with the API not yet open at the time; one member griped in general terms that "every release is SOTA, and every time you use it you end up cursing"〔2026-06-11-daily#12〕 | — |
| MiniMax H3 (open-sourced in August) | One member said "it's so bad they could only open-source it", though NSFW support changes the picture; the blind test the same day put it roughly level with Seedance 2.0〔2026-08-04-daily#1〕; almost no content moderation〔2026-08-23-daily#7〕; physically correct hands〔2026-08-04-daily#1〕 | Running locally needs at least 2×4090/5090 + 384GB RAM〔2026-08-04-daily#1〕 |
| MiniMax H3 Max (late August) | Produces a 5-second 768p clip in under 3 seconds; someone used it for real-time AI livestreaming〔2026-08-31-daily#10〕 | Livestreaming reportedly costs about $4,000 per day〔2026-08-31-daily#10〕 |
| Wan 2.2 (August) | One member tried it and found it worse than H3〔2026-08-23-daily#7〕 | — |
| Grok CLI (from August) | One member's take: its images are no better than Image 2.5's, but it was (as of November) the only subscription that included image-to-video〔2026-11-05-daily#5〕; in October a member said it was the only subscription they had found that can generate video in large volumes〔2026-10-19-daily#8〕; another member said it has content restrictions and the videos are a bit odd〔2026-10-11-daily#12〕 | Grok subscription, "generous quotas, all you can eat"〔2026-10-19-daily#8〕 |
| Meta Muse (late December) | One member who tried it said it is very good value for video, on par with Grok's plan〔2026-12-28-daily#5〕; another doubts the visual quality of both it and Grok〔2026-12-30-daily#5〕 | Muse coding plan〔2026-12-28-daily#5〕 |

### Digital avatars and lip sync

| Tool | Use and verdict |
|---|---|
| HeyGen | Produces video from a single photo, with the model filling in small movements; one member said you can't tell the visuals are fake but you can hear it in the voice〔2026-11-02-daily#1〕; one member worked out the cost at ¥6–7 per minute〔2026-11-03-daily#12〕 |
| LTX (open source) | One member used Colab + LTX to batch-produce two-host shows running an hour or more〔2026-11-03-daily#12〕; a separate music video used LTX 2.5 for lip sync〔2026-11-05-daily#5〕 |
| OmniHuman 1.5 | Used on fal for lip sync in a music video〔2026-09-13-daily#3〕 |
| Higgs Avatar v1 | BosonAI's real-time digital avatar, with lip movements synced to speech as it talks〔2026-05-17-daily#6〕 |

### Orchestration and code rendering

| Tool | Approach |
|---|---|
| Opus 5.5 (from September) | Writes code that renders the visuals frame by frame, with a MIDI soundtrack〔2026-09-26-daily#7〕; or plans the script and then dispatches generation models and TTS. One member called it "the first one fully qualified to be an executive director"〔2026-09-29-daily#9〕 |
| Manus 2.0 (from October) | Makes a music video from one sentence, picks the models itself, and switches to MiniMax automatically when Seedance refuses〔2026-10-01-daily#2〕 |
| Remotion | As early as April a member recommended pairing it with [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) for photo transition effects〔2026-04-20-daily#18〕; in September a member used it to make a company promo video〔2026-09-24-daily#1〕 |
| Blender | Blockout models to set poses for the video model〔2026-11-05-daily#4〕 and as camera-movement references〔2026-08-03-daily#5〕〔2026-09-13-daily#3〕; [Fable 5.2]({{ '/wiki/fable-5/' | relative_url }}) wrote Python to drive Blender and make a video from scratch〔2026-11-10-daily#2〕 |
| Manim | One member built a demo-level tool for generating math videos〔2026-09-28-daily#9〕 |

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| About 50 million tokens | Astra + Opus 5.5 making a 53-second promo video from a single prompt | September | 〔2026-09-24-daily#1〕 |
| 6,000–6,500 credits (about $30) | Manus 2.0 making one music video | October | 〔2026-10-01-daily#2〕 |
| About 12,000 credits (about $60) | Manus + H3 imitating a 10-minute episode of an explainer video channel | November | 〔2026-11-02-daily#1〕 |
| ¥0.19 / ¥0.29 per second | Price of H3 on Metaso (a Chinese AI search company) at 768P / 2K, vs. ¥0.5–0.8 per second officially | August | 〔2026-08-05-daily#4〕 |
| 15 seconds of video in half an hour on a 5090 | H3 generating locally, drawing about 600W | August | 〔2026-08-05-daily#4〕 |
| About 1 minute per second of video | H3's generation speed on a cloud GPU | August | 〔2026-08-23-daily#7〕 |
| About two hours on the $200 tier | Time it took to burn through the Astra quota making a music video | October | 〔2026-10-30-daily#11〕 |
| Several thousand to tens of thousands / over a hundred thousand | Token costs (in yuan) for an AI short drama / a medium-length drama | August | 〔2026-08-23-daily#2〕 |
| Over a hundred thousand to three to five hundred thousand | Total cost (in yuan) of a "pretty decent" AI short drama | October | 〔2026-10-08-daily#12〕 |

## Members' work and workflows

Each item below is one member's approach, not a standard workflow.

- **Code-made promo video (September)**: before going to bed, one member gave Astra a single prompt; Astra coordinated gathering material and signing off on it, Opus 5.5 did the animation and music, and by morning there was a finished 53-second video〔2026-09-24-daily#1〕.
- **Intro video for a personal website (September)**: got two community [Skills]({{ '/wiki/skill/' | relative_url }}) working end to end; Opus 5.5 rendered 1,717 frames, Gemini 3.8 Flash cloned a voice for the narration, and a MIDI soundtrack followed the narration timeline〔2026-09-27-daily#5〕.
- **AI music video (September)**: Suno makes the song → a [local model]({{ '/wiki/local-inference/' | relative_url }}) produces SRT lyrics → storyboard → Grok CLI image-to-video (one video often needs 50–100 clips) → Blender blockout models as camera-movement references → OmniHuman for lip sync → upscaling → upload via [Computer Use]({{ '/wiki/computer-use/' | relative_url }})〔2026-09-13-daily#3〕.
- **4-minute music video (November)**: Suno v6 for the composition, Opus 5.5 coordinating, the Grok CLI for images and video, LTX 2.5 for lip sync, ByteDance Video Upscaler for upscaling; the creator said all he did was "talk at the CLI through a few versions"〔2026-11-05-daily#5〕.
- **Imitating an explainer creator (November)**: with two prompts, Manus learned the style of Xiao Lin Shuo (小Lin说, a popular Chinese explainer video creator) and H3 generated the presenter; a 10-minute video came out in about an hour, and three longtime fans who watched it all said it was scary〔2026-11-02-daily#1〕.
- **Just read the script, leave the rest to Opus (November)**: @Big Day in the Group appears on camera reading the script, while Opus handles the editing, music, subtitles, animation and uploading, using a video skill he put together himself〔2026-11-05-daily#6〕.
- **Social-media channel about crowdfunded hardware (November)**: a member who can't code used Gemini to produce scripts and visuals; by day 4 views passed 10,000, and at the time of posting her 5 videos had over 16,000 views in total (self-reported, not yet monetized)〔2026-11-26-daily#5〕.
- **One-shot retro ads (late December)**: one member had Opus 5.6 one-shot several video ads in the style of old American commercials. Opus 5.6 orchestrated and called each tool on its own: the images were probably Gemini (the author wasn't certain), image-to-video was Grok, and the music was Suno〔2026-12-31-daily#5〕.
- **Recreating a dance (January 2027)**: a member using a video model for the first time collected footage of the same dance from three angles to remake it, and felt that what Astra produced was only so-so; several members who saw the result said "pretty close" and "really captures it"〔2027-01-01-daily#8〕.

## AI editing

Several members advise letting the agent call ffmpeg directly to do the editing, with no need to hook up an editing app's [MCP]({{ '/wiki/mcp/' | relative_url }}) server〔2026-11-25-daily#3〕. On how good the edits are, the November and December tests reached different conclusions.

- **No MCP, no YOLO**: one member pointed out that models can look at images themselves and editing software is ffmpeg underneath anyway, so you can just hand the footage and your ideas to the agent〔2026-11-25-daily#3〕〔2026-09-27-daily#5〕.
- **Editing depends on storytelling ability** (October): one member said that using the same skill framework, Opus 5.5 edits better than GPT-6; another explained that editing "is essentially directing"〔2026-10-13-daily#11〕.
- **Have the AI study others' work first**: one member had AI edit an unboxing video; after studying other people's unboxings, the AI reminded him to shoot an additional flat-lay shot of the product〔2026-11-08-daily#5〕.
- **Those who think transitions are still weak** (November): in one member's testing, the agent could join shots by spatial relationship and cut on the BGM beat, but its cut points and momentum were "really bad"; it worked very well, though, for aligning two go-kart videos to compare racing lines〔2026-11-25-daily#3〕.
- **Those who think it has caught up with humans** (December, GPT-6.3 Astra): after testing it, one member felt it had reached the top level of human editors in their industry; another said rough cuts basically don't need tweaking anymore, and cutting on the music's beat is now usable〔2026-12-12-daily#3〕.
- **Cutting to the beat**: in September one member had GPT-6 find papers on its own, capture the motion, and adjust each clip's length to line up with the music's beat〔2026-09-07-daily#18〕.

## Disputes and disagreements

### How many rerolls do video models still need?

- **Those who think rerolls are now few**: one member said 2.5 or H3 won't need 100 tries; another said that in an industrial pipeline with fixed assets it's basically 1 keeper out of 5〔2026-10-08-daily#12〕.
- **Those who think heavy rerolling is still needed**: one member relayed a documentary in which video models making a short drama needed "100 tries per shot", stressing that this was for stricter detail-consistency requirements〔2026-10-08-daily#12〕; in August one member said token costs for a medium-length drama reach over a hundred thousand yuan, mainly because of repeated rerolls in [image generation]({{ '/wiki/image-generation/' | relative_url }}) and video〔2026-08-23-daily#2〕.

### Is making video on a subscription good value?

- **Those who think it is** (late December): a member who makes short dramas with Grok said the only subscriptions that include image-to-video are Grok and Muse's coding plan, and that Grok costs roughly a tenth of the API price (by their own account)〔2026-12-30-daily#5〕.
- **Those who doubt the visual quality** (late December): another member said "Grok and Muse can't even get a Transformers video right"〔2026-12-30-daily#5〕.

### Is pure AI output good enough?

- **The zero-human-input side**: a video from a single prompt; one member thought product white papers could all be turned into videos from now on〔2026-09-24-daily#1〕.
- **The side that wants a human controlling the aesthetics**: one member brought in a colleague with editing experience to rework the promo video, and the pure AI version came across as "rather flat and plodding"; the member who made the original zero-human version also admitted after comparing them that "it still takes a professional"〔2026-09-24-daily#1〕.
- **Reference images or descriptions for the visuals**: one member thought giving sample images directly works best; another argued that supplying a sample image for every shot means doing most of the design yourself〔2026-10-30-daily#11〕.

### Using a digital avatar in place of yourself

- **Against**: one member called it something that "makes sense for the next six months, but not beyond that"; using someone else's likeness is fine, but don't use your own face. Another thought a digital avatar standing in for the person would ruin their brand, though a dedicated digital teaching assistant wouldn't〔2026-11-03-daily#12〕.
- **What one member actually chose**: @Big Day in the Group first tried a HeyGen avatar, then switched to appearing on camera himself; asked whether the person on camera was a digital avatar, he said "digital avatars are too expensive, I'm cheaper than AI"〔2026-11-03-daily#12〕〔2026-11-05-daily#6〕.

## Practical tips

- **Use first/last frames and reference images to keep shots consistent** (May): characters' faces change from shot to shot, and members suggested adding reference images and first/last frames, or adjusting the prompt incrementally and using the last frame to bridge into the next shot〔2026-05-24-daily#9〕.
- **When moderation throws an error, check the reference images first** (May, Google Flow): one member reworked the prompt over and over, only to find that what tripped moderation was the character design sheet〔2026-05-24-daily#9〕.
- **Set up blockout models in Blender first** (November, H3): LLMs are cheap and video models are expensive, so using blockout models instead of complicated prompts cuts down on rerolls〔2026-11-05-daily#4〕.
- **Don't rent your own GPUs for H3** (August): renting a 5090 at ¥5–6 per hour looks like it leaves a margin, but third-party API prices are lower, so self-hosting isn't cost-effective〔2026-08-05-daily#4〕.
- **Use subscription quotas for volume** (October): a Grok subscription for images and video, and the Colab GPUs that come with a Gemini subscription for voice, music, lip sync and upscaling〔2026-10-11-daily#12〕.
- **Give Suno a section-by-section arrangement** (October–November): without strong direction it easily comes out "canned"〔2026-10-30-daily#11〕; one music video's style prompt spelled out the instrumentation and BPM for each section〔2026-11-05-daily#5〕.
- **If Opus's video results are poor, check the skills first** (October): one member got worse results through the API than what was shown online, and another member pointed out that skills and accompanying materials can make a big difference〔2026-10-08-daily#12〕.
- **A video PRD should only cover the "why" and "what"** (November): requirements for edge cases, permissions and analytics tracking don't fit in a video and still need to be written down〔2026-11-02-daily#2〕.
- **To recreate movement, extract the skeleton first** (January 2027): the member recreating the dance felt that AI can't watch video, only look at screenshots (a December digest recorded that GPT-6.3 Astra can read audio and video natively〔2026-12-12-daily#3〕), and didn't know how to get it to understand the power in the movement; another member suggested doing skeleton detection first, extracting the motion paths as a benchmark, then having the model adjust against it〔2027-01-01-daily#8〕.

## Timeline

| Month | Main changes |
|---|---|
| April 2026 | Seedance 2 opened its API; members started using GPT-Image-2 + video models to build MVPs of interactive film games〔2026-04-21-daily#9〕〔2026-04-22-daily#13〕 |
| May 2026 | A research article: AI short dramas already make up the vast majority of newly released series, with profits flowing to the distribution channels〔2026-05-29-daily#7〕 |
| August 2026 | Seedance 2.5, the open-source MiniMax H3 and H3 Max were released one after another〔2026-08-03-daily#5〕〔2026-08-04-daily#1〕〔2026-08-31-daily#10〕; members started running H3 locally〔2026-08-05-daily#4〕〔2026-08-23-daily#7〕 |
| September 2026 | Opus 5.5's code-made promo videos went viral; the group shared outside video Skills, and one member released a programmatic video Skill of their own〔2026-09-24-daily#1〕〔2026-09-26-daily#7〕 |
| October 2026 | Manus 2.0 makes a music video from one sentence; a Grok CLI subscription became a frequently mentioned way to produce video in the group〔2026-10-01-daily#2〕〔2026-10-19-daily#8〕 |
| November 2026 | Imitations of real explainer creators and lip-synced shows went into batch production; agent-driven editing got hands-on testing〔2026-11-02-daily#1〕〔2026-11-03-daily#12〕〔2026-11-25-daily#3〕 |
| December 2026 | After GPT-6.3 Astra launched, one member felt agent-driven editing had caught up with human editors〔2026-12-12-daily#3〕; one member tried the Muse coding plan for video and called its value on par with Grok's plan〔2026-12-28-daily#5〕 |
