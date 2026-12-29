---
layout: wiki
title: Image Generation
wiki_id: image-generation
kind: concept
updated: 2026-12-20
permalink: /wiki/image-generation/
---

When the group talks about "image generation," it mostly means creating and editing images with models such as GPT Image, the [Gemini]({{ '/wiki/gemini/' | relative_url }}) image models (Nano Banana), [Grok]({{ '/wiki/grok/' | relative_url }}) Imagine, Seedream and Qwen-Image, plus wiring image generation into agent tools like [Codex]({{ '/wiki/codex/' | relative_url }}) and [Cursor]({{ '/wiki/cursor/' | relative_url }}). The discussion took off on April 21, 2026, when GPT-Image-2 rolled out to everyone and its API was released〔2026-04-21-daily#4〕〔2026-04-22-daily#1〕. Since then the GPT family has come up most often in the digests, and GPT Image 2.5 arrived in September〔2026-09-08-daily#6〕. As of December 2026, the topics in the past two months of digests have been character consistency〔2026-10-28-daily#7〕, running open-source models locally〔2026-10-28-daily#8〕〔2026-11-10-daily#10〕, and how image generation fits into agent workflows〔2026-11-07-daily#4〕〔2026-11-15-daily#6〕. In December, one member had an agent produce an entire comic book〔2026-12-14-daily#11〕. For video generation, see [AI Video]({{ '/wiki/ai-video/' | relative_url }}).

| Item | Details |
|---|---|
| Group's main tool | The GPT Image family (Image-2 in April, 2.5 in September, and 2.6 already mentioned in the December digests〔2026-12-08-daily#6〕); one member said that after Image-2 came out he hadn't used Gemini for images in a long time〔2026-05-13-daily#12〕 |
| Most praised for | Precise edits that follow instructions, and accurate text; at launch, members said its edits were more reliable than Nano Banana's〔2026-04-21-daily#4〕〔2026-04-22-daily#1〕 |
| Price reference | In May, GPT-Image-2 at the low tier: about ¥0.01 per 4K image; in July, Seedream 5.0 Pro: ¥0.3–0.6 per image〔2026-05-10-daily#7〕〔2026-07-08-daily#5〕 |
| Main pain points | Characters stop looking like themselves after a change of scene or pose; copyrighted characters such as Elsa get refused; spatial layouts come out wrong〔2026-10-28-daily#7〕〔2026-05-13-daily#13〕〔2026-10-08-daily#13〕 |
| Loosest moderation | In May, Grok: it produced an Elsa line drawing on the first try after both GPT and Gemini refused〔2026-05-14-daily#10〕 |

## What the group says about each model

Bottom line: the GPT Image family is the default choice; some members use Grok to get around strict moderation; there has been little Gemini-specific feedback since May, with a comparison of Nano Banana 3 only arriving in December; on the open-source side, Qwen-Image-2.1 has been discussed since September, and MiniMax H3 showed up in November. Most of the opinions below come from a single member, and the "When" column is the date of that discussion.

| Model | When | What the group said |
|---|---|---|
| GPT-Image-2 | April | Follows precise edit instructions well; one member said that unlike "Little Banana" (Nano Banana), it doesn't make you "give up after a few edits"〔2026-04-21-daily#4〕〔2026-04-22-daily#1〕 |
| GPT-Image-2 | April | One member's tests put it behind Nano Banana 2; the digest noted Image-2 was more reliable with complex text〔2026-04-21-daily#4〕 |
| GPT-Image-2 | May | One member said it had recently become oversensitive across the board and often needed "reassuring"〔2026-05-13-daily#13〕 |
| GPT Image 2.5 | September | Officially pitched as faster with consistent multi-turn edits; one member found it kept things consistent when layering UI elements onto a photo〔2026-09-08-daily#6〕 |
| GPT image generation | October | Far better than Grok at keeping a character consistent across outfit changes; still drew an optical layout diagram crooked〔2026-10-28-daily#7〕〔2026-10-08-daily#13〕 |
| Nano Banana 2 | April–May | Tends to fall apart over multiple rounds of edits; for slides, results were close to Image-2 at the low tier, at ¥0.15 vs. ¥0.01 per image〔2026-04-22-daily#1〕〔2026-05-10-daily#7〕 |
| Nano Banana 3 | December | Compared with version 2 on the same prompt: one member found the text clearer but still not as good as Image 2.6; another counted the typos and found there were actually more of them〔2026-12-08-daily#6〕. On December 20, another member said that for 3D reference images, 2.6 is slightly behind it at filling in unseen parts and keeping structure plausible〔2026-12-20-daily#5〕 |
| Gemini Image Flash | May | While using it for labeling, one member caught it quietly altering images instead of following the prompt〔2026-05-13-daily#12〕 |
| Grok (SuperGrok) | May | Loose moderation; strict on real people, easygoing on anime-style art〔2026-05-14-daily#10〕 |
| Grok Imagine Image2 | August | Reports ranked it second only to GPT-Image-2; one member said its approach borrowed from Reve 2.0〔2026-08-11-daily#4〕 |
| Grok | October | One member tried outfit changes on a fixed character and found it not good enough〔2026-10-28-daily#7〕 |
| Seedream 5.0 Pro | July | Pitched on layer separation plus coordinate and color-code control; the member who posted the news said it "seems kind of awesome"〔2026-07-08-daily#5〕 |
| Qwen-Image-2.1 (open source) | September–November | Runs locally; in one community comparison it was better suited as an upscaling and refinement tool〔2026-09-20-daily#11〕〔2026-10-28-daily#8〕〔2026-11-10-daily#10〕 |
| MiniMax H3-Image | November | Teased as "4K in 10 seconds"; in a community comparison it beat [Qwen]({{ '/wiki/qwen/' | relative_url }}) at character-consistent editing〔2026-11-10-daily#10〕 |
| MiniMax H3 | December | One member runs images made by GPT through it a second time and said this completely wipes out the AI look〔2026-12-14-daily#11〕 |

## Core questions

### Why the GPT Image family became the default

Bottom line: at the April launch, members were won over by its editing and text rendering; in May, one member's tests also showed the low tier was very cheap.

- **Edits do what you ask**: at launch, one member said Image-2 follows fine-grained edit instructions far better than competitors and is "addictive to play with"; another said "its edit following is really strong"〔2026-04-21-daily#4〕〔2026-04-22-daily#1〕. In an example shared in June, it changed the word "frontend" to "backend" in a meme and swapped in a beefier cat as asked, without changing the style; the member who shared it praised how accurately it understood the request〔2026-06-23-daily#15〕.
- **Texture detail**: images in the style of handwritten textbook notes were detailed down to the paper texture; members guessed that photos people upload when asking for homework help had been used as training data〔2026-04-22-daily#12〕.
- **Cheap**: in May, one member found that a 4K image at the low tier cost only about ¥0.01, and it failed less often than Gemini Flash; whether the quality is good enough is disputed (see below)〔2026-05-10-daily#7〕.
- **Built into tools**: at the end of April, Codex plans started including image generation, which can be called directly during a task at no extra charge〔2026-04-26-daily#9〕.

### Character consistency is still unsolved

Bottom line: one member's experience in October was that changing only the outfit is mostly stable, but changing the scene or pose, or giving several edit instructions at once, easily makes the character stop looking like themselves. Other members' experience points to the same problem.

- **Changing only the outfit works almost 100% of the time**: this was one member's experience doing outfit changes on a fixed character; changing scene and pose, or sending several instructions at once, is what most often goes wrong〔2026-10-28-daily#7〕.
- **Profile pictures drift toward someone else**: in May, one member said that changing either the hairstyle or the resolution turned the face into someone else's. The workaround was to generate the head and body separately and then combine them, but with more steps the face gradually got "beautified"〔2026-05-10-daily#7〕.
- **Open-source side**: a community post said that Qwen-Image-2.1 duplicates the character when given multiple reference images, and gets locked into the original angle when given just one; MiniMax H3 clearly won on this. The post had only one set of samples, and some people objected that the comparison was unfair〔2026-11-10-daily#10〕.

### Moderation and copyright

Bottom line: in an Elsa test in May, both GPT and Gemini refused while Grok let it through, though Grok has its own odd refusals.

- **GPT refuses Elsa**: in May, a member wanted an Elsa image for a kid's stamp carving. GPT wouldn't generate it, and asking for "a similar original character" was also blocked for similarity to third-party content. At the end, the digest says that what did get generated didn't look like Elsa either, more like an original character the AI had made by deliberately steering around her, but it doesn't say which model produced it or how the block was avoided〔2026-05-13-daily#13〕.
- **Gemini refuses too**: given the same request, Gemini first tried to call a nonexistent `dalle.text2im` tool, and after being pushed it returned "Prohibited content"〔2026-05-13-daily#13〕.
- **Grok succeeds on the first try**: the next day, SuperGrok produced a black-and-white Elsa line drawing right away. When he tested Chinese prompts that evening, though, a lot of images were still blocked by moderation; he guessed the keywords were too explicit or violent〔2026-05-14-daily#10〕. In August, one member said Grok can generate explicit images, but refuses once even a little scene context is added〔2026-08-11-daily#4〕.

### Where image generation fits in development workflows

Bottom line: members use image generation as a "draw it first, then build it" design-mockup tool, not just for illustrations.

- **Mock up the visuals before coding**: in May, one member said this was his most common use of GPT Image 2: get the component details right first, then start writing code〔2026-05-25-daily#9〕.
- **Mockup-driven UI**: in September, a member recommended this flow: image gen produces a design mockup → [computer use]({{ '/wiki/computer-use/' | relative_url }}) takes screenshots while implementing it → mark up the differences and iterate〔2026-09-09-daily#10〕.
- **Images straight from the agent**: Codex's imagegen [skill]({{ '/wiki/skill/' | relative_url }}) and Cursor 2.4's GenerateImage tool can both produce images mid-task; see "Practical tips" below〔2026-04-26-daily#9〕〔2026-11-07-daily#4〕.
- **Image model vs. text only**: in a "fill this room" challenge in November, GPT called a separate image model and delivered a rendered image, while Claude chat ([Fable 5.2]({{ '/wiki/fable-5/' | relative_url }})) worked for five minutes and delivered a flat wall of labels; one member pointed out it clearly hadn't called an image model〔2026-11-15-daily#6〕.
- **An agent makes a whole comic book**: in December, one member used [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) to turn a friend's novel into a comic. Astra first produced a concept art book, then drew the storyboards, and delivered the original artwork, the prompts, editable project files and a preview video〔2026-12-14-daily#11〕.

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| low / med / high | Image-2 API quality tiers: low is basically unusable, med is OK, high is good | April | 〔2026-04-21-daily#4〕〔2026-04-22-daily#1〕 |
| About ¥0.01 | One 4K image from Image-2 at the low tier (for slides) | May | 〔2026-05-10-daily#7〕 |
| 2–5 minutes | Time for Codex imagegen to produce one image | April | 〔2026-04-26-daily#9〕 |
| ¥0.3 / ¥0.6 | Seedream 5.0 Pro per image (1K and below / 2K and above) | July | 〔2026-07-08-daily#5〕 |
| $30 | The SuperGrok tier that includes Grok Imagine Image2 | August | 〔2026-08-11-daily#4〕 |
| 50% | Speedup of Flare, the mid-tier option in the GPT Image 2.5 API | September | 〔2026-09-08-daily#6〕 |

Eight local Qwen 2.1 test runs ("fa" means flash attention on; M5 Max with a 40-core GPU and 128GB unified memory, stable-diffusion.cpp + Metal; times include startup and model loading)〔2026-10-28-daily#8〕:

| Configuration | Total time |
|---|---:|
| turbo bf16 fa, 768, 8 steps | 24.0 s |
| q4 fa, 768, 12 steps | 36.3 s |
| turbo bf16 fa, 1024, 8 steps | 41.9 s |
| turbo bf16 edit, 1024, 8 steps | 62.2 s |
| q4 fa + easycache, 1024, 20 steps | 65.1 s |
| q4, 1024, 20 steps | 106.6 s |
| q4 fa, 1024, 20 steps | 110.1 s |
| bf16 fa, 1024, 20 steps | 111.1 s |

## Debates and disagreements

### Is GPT-Image-2's low tier good enough?

- **Good enough**: for slides with charts and text, the low tier is almost the same as Nano Banana 2, at ¥0.01 vs. ¥0.15 (he called it "10 times cheaper")〔2026-05-10-daily#7〕.
- **Not good enough**: at launch, one member's tests found the low tier's quality too poor to be usable〔2026-04-22-daily#1〕. In May, the same member reported that for design mockups the gap between low and medium was large, and the member who had tested slides also guessed that design work "really does need more brains"〔2026-05-10-daily#7〕.

### Specialized methods or just a newer model for consistency?

- **Use a specialized method**: an AI's suggestion was FaceID / Identity Adapter, PhotoMaker V2, PuLID and the like, using an identity adapter to make identity a condition at inference time, which avoids a LoRA also learning the hairstyle, clothing and lighting〔2026-10-28-daily#7〕.
- **Just use GPT**: one member argued there's no need to train a LoRA: try a single reference image first, since the latest models are specifically optimized for consistency, and the promo video showed the same person against constantly changing backgrounds〔2026-10-28-daily#7〕.

### Do generated images crowd out imagination?

In November, one member compared GPT's rendering of Hogwarts with the white sketch he had imagined in his head, and felt the finished image left "less to imagine than my white sketch"; another said that once you've seen a film adaptation or visited the real place, your mental image gets fixed〔2026-11-07-daily#5〕. On the other side, someone pointed out that light novels come with illustrations to begin with〔2026-11-07-daily#5〕. One member argued both sides: he added illustrations to a web novel and felt the reading experience was "dozens of levels better," but also said that for novels, "filling it in with your own imagination is the real joy of reading"〔2026-11-07-daily#4〕〔2026-11-07-daily#5〕.

### How far have AI comics come?

The December digests recorded two attempts at AI-made comics, with mixed reviews: the first two points below are about that Astra comic book〔2026-12-14-daily#11〕, and the third is about a separate four-panel comic modeled on a meme〔2026-12-18-daily#11〕.

- **Storyboarding**: one member felt it lacked real storyboard design; the member who made the comic said the storyboarding already went beyond their own expectations of AI; another pointed out that it was already a ready-made storyboard plus script that could go straight into a comic-drama production pipeline〔2026-12-14-daily#11〕.
- **Art**: one member said "every single page is cover-worthy"; another felt it was so polished that it looked AI-made, and that rougher brushwork would feel more like a comic; a third also found the AI images too crowded with high-frequency detail〔2026-12-14-daily#11〕.
- **Humor**: a few days later, a member had AI imitate a statistics meme to make a four-panel geometry-pun comic. The member who had posted the meme said it "lacks that sense of humor," and the person who made it agreed: "you can tell it tried really hard to imitate it"〔2026-12-18-daily#11〕.

## Practical tips

- **Avoid the "oil-painting poster look"**: in April, one member noted that [OpenAI]({{ '/wiki/openai/' | relative_url }}) image generation has always had an oil-painting poster feel; another suggested asking for images in a phone-photo style (GPT-Image-2)〔2026-04-21-daily#4〕.
- **Reverse-engineer the prompt to fix text**: have the AI write a prompt from an image it already generated, change a few words in that prompt and regenerate. This lets you precisely change specific characters of text in the image (May, GPT Image 2)〔2026-05-25-daily#9〕.
- **Change one thing at a time for outfit swaps**: changing only the clothes is most reliable; sending several edit instructions at once is most likely to go wrong (October)〔2026-10-28-daily#7〕.
- **Use the imagegen skill in Codex**: the official skill lives under `~/.codex/skills/.system/`, costs nothing extra on a plan, and takes 2–5 minutes per image (April)〔2026-04-26-daily#9〕. When GPT Image 2.5 had just launched, Codex couldn't use the new capabilities yet, so you had to go through the web app〔2026-09-08-daily#6〕.
- **Lock style and characters when illustrating in Cursor**: when one member illustrated a web novel, he generated one image at a time, wrote the description as "style lock + character lock + the scene from the original text," set aspect_ratio to 3:4, and picked character reference images for reference_image_paths to keep the characters consistent (November, Cursor 2.4)〔2026-11-07-daily#4〕.
- **Doubts about Cursor's built-in image quality**: the same member found the quota usage suspiciously low and suspected the model behind it was not Nano Banana Pro as the changelog says; switching to agy (the Antigravity CLI) gave noticeably better images〔2026-11-07-daily#4〕.
- **Run GPT images through H3 to remove the AI look**: this is one member's approach from December; he said it completely wipes out the AI look〔2026-12-14-daily#11〕.
- **Design the characters before creating**: the general workflow recorded in the digest is to first build a full set of character designs in Midjourney before starting to draw, but a face that is "distinctive" really tests your taste and experience (December)〔2026-12-14-daily#11〕.
- **Open-source pipeline**: a community post suggested this approach: an LLM expands the prompt → H3 generates → Qwen 2.1 upscales and refines〔2026-11-10-daily#10〕.
- **Check details to spot AI images**: a tank with two turrets, a plane with three propellers, bulletin boards and door locks, extra people, several identical faces: these are all giveaways members have caught〔2026-04-24-daily#11〕〔2026-04-24-daily#22〕〔2026-07-14-daily#14〕.

**Known pitfalls**:

- **Codex errors when editing with a reference image**: in July, after "this round of 5.6 updates," editing with a reference image in Codex imagegen kept failing with network upload errors. Plain generation in automated runs hadn't hit the problem, and there was no fix at the time〔2026-07-12-daily#16〕.
- **Spatial structure comes out wrong**: in October, a member gave GPT a layout sketch with optical fiber, a coupler and a filter wheel; in the generated image the filter wheel was still crooked and the layout wasn't compact〔2026-10-08-daily#13〕.
- **Keyframes and multiple views are unreliable**: in December, one member making a 3D character used imagegen to generate keyframes as a guide for posing the rig, and only when they were played back in sequence did it become clear the poses were very unnatural; another member added that generating multiple views directly with imagegen doesn't work either〔2026-12-19-daily#7〕.

## Timeline

| Month | Main changes |
|---|---|
| 2026-04 | GPT-Image-2 rolls out to everyone with an API; the whole group starts making otome-game posters〔2026-04-21-daily#4〕〔2026-04-21-daily#13〕; at month's end, Codex plans add image generation〔2026-04-26-daily#9〕 |
| 2026-05 | GPT and Gemini refuse a copyrighted character, Grok lets it through〔2026-05-13-daily#13〕〔2026-05-14-daily#10〕 |
| 2026-06 | DeepMind's Vision Banana paper: a pure image-generation model beats specialist models at segmentation and depth estimation〔2026-06-08-daily#5〕 |
| 2026-07 | Seedream 5.0 Pro opens for API use〔2026-07-08-daily#5〕; an AI photo wins first prize in a local photography contest and is then publicly called out〔2026-07-14-daily#14〕 |
| 2026-08 | Grok Imagine Image2 launches; Grok subscriptions can generate images through the CLI〔2026-08-11-daily#4〕〔2026-08-10-daily#7〕 |
| 2026-09 | GPT Image 2.5 launches; the API comes in Flare / Sunburst tiers with native transparent backgrounds〔2026-09-08-daily#6〕; Qwen-Image-2.1 is open-sourced〔2026-09-20-daily#11〕 |
| 2026-11 | MiniMax H3-Image is teased; one member finds GPT can now make GIFs, with one looping GIF taking 1 minute 25 seconds to process〔2026-11-10-daily#10〕〔2026-11-07-daily#5〕 |
| 2026-12 | A member uses Astra to turn a novel into a full comic book, with divided reviews〔2026-12-14-daily#11〕 |
