---
layout: wiki
title: AI Writing
wiki_id: ai-writing
kind: concept
updated: 2026-12-25
permalink: /wiki/ai-writing/
---

When the group talks about "AI writing," it means using models to write articles, documents, emails and fiction, and how to get rid of the "AI flavor" in what they produce. The topic comes up almost every month: several heavy users write a lot of their articles with AI, are very sensitive to style, and re-rank "which model writes most like a human" every time a new generation ships〔2026-05-13-daily#8〕〔2026-07-30-daily#4〕〔2026-10-15-daily#4〕. As of December 2026: in October two heavy users reached for Gemini 4 Argon first when writing articles, in November another member said Gemini's phrasing is the closest to how people actually talk〔2026-10-25-daily#4〕〔2026-11-16-daily#9〕, and in December one member felt the later Neon and Helium had regressed from Carbon on pure writing〔2026-12-20-daily#10〕. DeepSeek, which several members used for the actual drafting from April to June, fell out of favor after September〔2026-09-12-daily#15〕〔2026-10-06-daily#8〕. One member puts Claude and GPT at the end of the spectrum with strong logic but a heavy AI flavor〔2026-09-29-daily#10〕. For removing the AI flavor there are several routes, writing rules, fine-tuning a model on your personal style, and rewriting with a different model, and members have tested each of them〔2026-05-31-daily#1〕〔2026-10-17-daily#9〕〔2026-11-03-daily#7〕.

| Item | Details |
|---|---|
| First choice for articles (since October) | Gemini 4 Argon, which one member's blind test ranked ahead of Opus 5.5〔2026-10-15-daily#4〕; members mostly use it through [Antigravity]({{ '/wiki/antigravity/' | relative_url }}), where the quota is thin〔2026-10-15-daily#4〕〔2026-10-25-daily#4〕 |
| Most commonly cited AI tells | The "not X, but Y" construction, em dashes, flat parallel lists, going around in circles, mixing English words into Chinese〔2026-07-05-daily#17〕〔2026-09-16-daily#12〕〔2026-10-29-daily#6〕 |
| Removing the AI flavor | Rules and prompts only suppress verbal tics; what works is a rewriting model fine-tuned on the author's own writing, or having a different model rewrite the text〔2026-11-03-daily#8〕〔2026-11-03-daily#7〕 |
| Common division of labor | A model with strong logic does the research, outline and fact-checking, a model with a good style does the drafting, and a human edits at the end〔2026-06-16-daily#3〕〔2026-07-11-daily#5〕 |
| Main disagreements | Whether writing ability and logic trade off against each other; what harm the AI flavor actually does; whether writing with AI stops people from learning anything |

## Core questions

### Each model's Chinese writing, by period

Bottom line: opinions shift a lot from version to version, and no vendor has stayed on top. In April several members complained that Opus 4.7 had gone backwards; from April to June DeepSeek V4 was the main writing model for several members; at the end of July one member ranked Gemini the best writer; in October Gemini 4 Argon came first in one member's blind test and became the first choice of two heavy users〔2026-04-18-daily#5〕〔2026-06-05-daily#6〕〔2026-07-30-daily#4〕〔2026-10-15-daily#4〕〔2026-10-25-daily#4〕.

| Model and version | Period | What the group said |
|---|---|---|
| [Claude Opus]({{ '/wiki/claude-opus/' | relative_url }}) 4.6 | Before April | Remembered again and again as the benchmark for writing; the style of the web app version in particular stuck with people〔2026-04-18-daily#5〕〔2026-07-16-daily#4〕 |
| Opus 4.7 | April | Several members said its Chinese got much worse, full of words like "pierce through" (击穿), "razor-sharp" (锐利) and "break down" (拆解)〔2026-04-17-daily#3〕〔2026-04-18-daily#5〕 |
| Claude 4.8 | May–July | Coined odd Chinese along the lines of "nail down the spine, then lay on the flesh"; project documents read less and less like human writing〔2026-06-02-daily#11〕〔2026-06-15-daily#15〕〔2026-06-16-daily#3〕 |
| Opus 5.5 | October | One member: slightly better than the previous few generations, but the patterns are still recognizable at a glance〔2026-10-06-daily#8〕; second place in the blind test〔2026-10-15-daily#4〕 |
| [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) | June–July | A letter it wrote after reading more than a thousand of one member's old articles was praised as reading "like Sanlian Lifeweek" (a respected Chinese news magazine)〔2026-06-12-daily#5〕; someone else said it sounds like GPT right from the start〔2026-07-06-daily#13〕 |
| [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) V4 Pro / Flash | April–June | In April one member said it was fluent but didn't follow instructions〔2026-04-24-daily#6〕; in June one member's tests found V4 Pro wrote better Chinese than GPT-5.5 and followed instructions reliably〔2026-06-03-daily#5〕〔2026-06-05-daily#6〕 |
| DeepSeek V4 Flash 0731 | July–August | One member's check: the writing improved and the verbal tics dropped sharply〔2026-07-31-daily#3〕〔2026-08-01-daily#13〕 |
| DeepSeek V4.1 Flash | September | One member found the AI flavor too strong; another said Chinese used to be DeepSeek's strength〔2026-09-12-daily#15〕 |
| DeepSeek generations in hindsight | October | One member: V3.1/V3.2 were balanced, R1 had almost no AI flavor but was melodramatic and edgy, and V4 "all went to hell"〔2026-10-06-daily#8〕 |
| [GPT Sol]({{ '/wiki/gpt-sol/' | relative_url }}) 5.6 | July–August | On substance it is "actually analyzing," but the form still has "not X, but Y"〔2026-07-11-daily#5〕; others said its Chinese still has the AI flavor〔2026-08-28-daily#4〕 |
| GPT-6.1 Terra | November | One experiment rewriting a passage to remove the AI flavor worked well, and two readers approved〔2026-11-03-daily#7〕 |
| [Gemini]({{ '/wiki/gemini/' | relative_url }}) 2.5 Pro–3.x | April–September | One member: 2.5 was the peak, 3.0 was fine, 3.1 went off track〔2026-06-29-daily#7〕; in July another member ranked it the best writer〔2026-07-30-daily#4〕 |
| Gemini 4 Argon / Carbon | October–November | First choice for articles for two members〔2026-10-25-daily#4〕; "makes me feel like reading it on my knees" (in awe). One member said that apart from a slight domineering-CEO streak it is already great; another found it a bit sycophantic〔2026-11-16-daily#9〕 |
| Gemini Helium / Neon | December | One member using Helium for text work found it fast and said it talks like a normal person; another, after testing in depth, thought both had regressed from Carbon on pure writing, with word choice that often needs correcting; a third said Helium's Chinese word choice leans archaic and dialect often slips in〔2026-12-20-daily#10〕 |
| GPT-6.3 Astra | December | Year-end letters: one member felt its writing was every bit as good as Neon's, and more moving; another also rated it "the most moving," but gave the deepest insight to Opus 5.6〔2026-12-22-daily#8〕 |
| Doubao (ByteDance's chatbot app) | August–November | Two members said it writes good Chinese, with "a real short-video feel"〔2026-08-28-daily#4〕〔2026-11-09-daily#8〕 |

Other models that got mentioned:

- **[Kimi]({{ '/wiki/kimi/' | relative_url }})**: in April one member used Kimi to remove the AI flavor〔2026-04-18-daily#5〕; in July one member felt K2.5 and K2.6 had "a whiff of Claude," and another said K3 forces in conversational particles to cut the AI flavor〔2026-07-16-daily#4〕.
- **[GLM 5.2]({{ '/wiki/glm/' | relative_url }})**: once the context gets long it goes around in circles more, and style instructions wear off after a round or two (August, one member)〔2026-08-01-daily#13〕.
- **[Qwen 3.8]({{ '/wiki/qwen/' | relative_url }})**: in August a few of one member's friends self-hosted it to write essays and its Chinese was so bad they uninstalled it in disgust; yet a chat bot another member deployed on the same model was never spotted as an AI〔2026-08-17-daily#2〕.
- **Sonnet**: in July one member said its writing is decent as long as the context isn't long〔2026-07-06-daily#13〕.
- **[GPT-6 Astra]({{ '/wiki/gpt-6-astra/' | relative_url }})**: in November one member had it write a song; it invented an entire fictional world, but "it still can't write a plot"〔2026-11-17-daily#12〕.

### What "AI flavor" is

Bottom line: the group's descriptions of the AI flavor have grown from "translationese" into several layers: sentence patterns, punctuation, word frequency and structure. By November one member pointed out that an article can have "no AI phrases, yet be full of AI flavor"〔2026-04-18-daily#5〕〔2026-11-15-daily#12〕.

| Layer | Typical examples |
|---|---|
| Verbs | "steadily catch you" (稳稳接住你), "demolish the argument" (击穿论证), "fully digest" (吃透), "compress it into one sentence" (压成一句话)〔2026-04-20-daily#14〕〔2026-05-31-daily#1〕〔2026-10-29-daily#6〕 |
| Sentence patterns | "Not X, but Y"; opening with an adjective plus a colon; flat parallel lists〔2026-05-10-daily#8〕〔2026-05-31-daily#1〕〔2026-06-15-daily#15〕 |
| Rhythm | Sentences of similar length, short parallel runs, saying the same thing over and over〔2026-06-15-daily#15〕〔2026-09-16-daily#12〕 |
| Word choice | A narrow vocabulary ("it's solid," "nothing out of place"), adverbs piled up in front of verbs〔2026-06-15-daily#15〕〔2026-11-03-daily#7〕 |
| Punctuation | Em dashes, colons〔2026-04-18-daily#5〕〔2026-10-29-daily#6〕 |
| Mixing in English | Half-English phrases such as "near 乎羞耻" ("near-ly shameful") and "let 我看看" ("let me take a look")〔2026-07-05-daily#17〕〔2026-08-14-daily#14〕 |
| Structure | Openings like "One takeout order, one paper," merging two storylines, splitting a piece into "Act One" and so on〔2026-09-16-daily#12〕〔2026-11-15-daily#12〕; sentences like "there was one morning that stayed with me" recurring across several AI year-end letters〔2026-12-22-daily#8〕 |
| Tone | GPT hedges every sentence it says, and "always wants my article to be seen"〔2026-10-25-daily#4〕 |

The causes offered in the group, each the view of one or two members:

- **Skewed word frequencies from training**: models favor a small set of words that people rarely use day to day, while everyday words get low output probability〔2026-05-10-daily#6〕.
- **Alignment and training data**: one article argued that "catch you" (接住) reflects users' wish for someone to have their back, and that the thumbs-up mechanism used by raters during alignment makes models too fawning〔2026-04-20-daily#14〕; one member blamed scraped training data polluted by AI content〔2026-06-15-daily#15〕, and another guessed too much synthetic data had been pulled in〔2026-07-31-daily#3〕.
- **The more post-training, the less human the language**: one member's view in November〔2026-11-03-daily#7〕; in September another suspected the data mix〔2026-09-29-daily#10〕.
- **Thinking in English, then translating**: one member saw words like "sense of spectacle" (奇观感) and guessed GPT thinks internally in English and then translates; but the original author said that passage was first dictated by [voice input]({{ '/wiki/voice-input/' | relative_url }}) and then adjusted by Opus 5.5〔2026-11-03-daily#7〕.

### Do writing and logic trade off against each other

Bottom line: several members have made similar judgments, but they disagree on which end particular models belong to; see "Disagreements" below. In May one member said DeepSeek "can't think deeply, can't follow instructions... but its writing has no AI flavor"〔2026-05-04-daily#3〕; in June another said "you can't have agentic and multimodal ability plus good article writing at the same time"〔2026-06-29-daily#7〕; in July one member summed it up as an "impossible triangle" for writing models: the ones that write well don't follow instructions, and the ones that follow instructions and reason well can't write articles〔2026-07-05-daily#17〕.

- **Splitting models into two camps**: in September, the member who proposed the "impossible triangle" put DeepSeek and Gemini in the camp that writes well but is mediocre at instruction following and coding, and Claude and GPT in the camp with strong logic and a heavy AI flavor〔2026-09-29-daily#10〕.
- **Those who agreed**: "The humanities kids don't listen, the science kids don't talk like people"〔2026-07-06-daily#13〕; another member said in August that "the stronger the agentic ability, the more AI the writing," and in September that "the better it works, the heavier the AI flavor"〔2026-08-28-daily#4〕〔2026-09-12-daily#15〕; in October yet another member agreed that "the ones bad at science write well"〔2026-10-29-daily#6〕.

### Removing the AI flavor: rules, fine-tuning, or switching models

Bottom line: writing rules, fine-tuning and switching models have always coexisted. Back in April one member found that switching to Composer 2 or Kimi worked well for removing the AI flavor, and by May someone had already shared a LoRA built from reverse-synthesized data〔2026-04-18-daily#5〕〔2026-05-10-daily#6〕. The table below lists the approaches on each route that someone actually tested.

| Route | Method | Test results |
|---|---|---|
| Rule-based [skill]({{ '/wiki/skill/' | relative_url }}) | A public Chinese writing-style Skill: checks for four kinds of translationese, covers up the original sentence and re-expresses it in natural Chinese | One member tried it and said it works〔2026-05-31-daily#1〕 |
| Ban moves, not words | Version 1.1 of [human-writing](https://github.com/KKKKhazix/human-writing) bans the move of "setting up a misconception and then knocking it down" | Version 1.0's literal word bans were dodged by the model in a new disguise〔2026-09-29-daily#7〕 |
| Personal-style LoRA | A detector plus a rewriting model shared by one member〔2026-10-29-daily#6〕 | In blind review, the rewritten text couldn't be told apart from the original, but used alone it drifts in meaning〔2026-11-03-daily#8〕 |
| Rewrite with another model | Hand the passage to GPT-6.1 Terra with "rewrite this without the ai flavor" | Draft back in 9 seconds; readers could "barely smell it"〔2026-11-03-daily#7〕 |
| LoRA of your own voice | Another member filtered training data out of their own Codex conversations and document comments, and trained one LoRA each for Chinese and English〔2026-12-24-daily#5〕 | In a blind test on themselves, they got 40 of 80 passages right, the same as random guessing: they took almost every passage for their own〔2026-12-24-daily#5〕 |
| Learn from the author's own writing | Have Fable read the author's old articles while the author restates them paragraph by paragraph, so it learns how they express things | "Can't say it's fully solved, but it's a lot better"〔2026-07-16-daily#21〕 |

Details of that personal-style LoRA tool (October–November):

- **Building data with reverse pairs**: have AI rewrite 185 of the author's blog posts into AI-speak, then train the model on the reverse direction, "change it back to how the author writes." The AI-speak was first generated by a local 27B model, and Gemini and DeepSeek were added later so the model wouldn't learn only one vendor's voice〔2026-11-03-daily#8〕.
- **Training**: a LoRA on Qwen3.5-9B with Unsloth on a single RTX 5090, with the whole pipeline run by Opus 5.5〔2026-10-17-daily#9〕〔2026-11-03-daily#8〕.
- **Drift**: checking 7 expository articles turned up about 70 places where the meaning drifted. The most dangerous were getting the subject wrong ("the team chose 4 GPUs" became "we chose 4 GPUs") and reversing the direction ("worsens latency" became "reduces latency")〔2026-10-17-daily#9〕.
- **Limits of the detector**: it measures how far a text is from the author's own way of writing; scores for a single paragraph are noisy and can be gamed, so it is only used to compare checkpoints〔2026-11-03-daily#8〕.

The member who trained the LoRAs of their own voice in December used Gemma 4 12B for English and Qwen3.5 9B for Chinese. The method was to have Codex call Qwen to pick out things the member had said themselves from the past 60 days of records, then manually check 1,000 of them〔2026-12-24-daily#5〕. This member's conclusion: a LoRA only changes the writing style, content and memory still have to come from the big model, and for an article's logic and its "backbone" a skill is enough〔2026-12-24-daily#5〕.

### How writing with AI affects the writer

Bottom line: several members find that once AI writes for them, they "can't remember" their own articles and nothing gets consolidated; but the group has no shared practice on whether to go back to "old-school writing" (writing by hand, without AI)〔2026-04-19-daily#8〕〔2026-06-18-daily#5〕.

- **Can't remember it**: one member said he "can't remember at all" articles he didn't write the old-school way, even ones he read word by word〔2026-06-18-daily#5〕. Another explained that writing by hand forces you to straighten out the logic sentence by sentence until it convinces you, and that is how writing teaches you〔2026-06-18-daily#5〕.
- **Pulled back to the mean**: using AI for research plus expansion easily drags an article back to the "industry average"〔2026-04-29-daily#12〕.
- **Readers' taste gets skewed**: in June one member said articles others found heavy with AI flavor read "pretty smoothly" to him; another member suggested reading more human-written articles to recalibrate his taste〔2026-06-16-daily#3〕.
- **Can't take in the output**: in July a member who does research said he can't get through the heaps of text agents write, and when he asks for something simpler it becomes vague〔2026-07-25-daily#12〕.
- **Worry about losing the ability**: in December one member had AI adjust the tone of a paragraph, then worried that the corresponding ability would wither. One member argued for keeping up some "old-school training" on the things that matter, while another said flatly, "I don't maintain it"〔2026-12-25-daily#9〕.

## Key numbers

| Number | Meaning | Date | Source |
|---|---|---|---|
| ¥10–20 a day | Daily writing cost when DeepSeek Flash does only the drafting | 2026-05 | 〔2026-05-04-daily#3〕 |
| 250K | One member's writing material package; he couldn't find a model that writes reliably with it | 2026-06 | 〔2026-06-16-daily#3〕 |
| 37% vs 76% | Qwen 3.8 MTP (multi-token prediction) acceptance rate: creative writing vs code | 2026-08 | 〔2026-08-17-daily#2〕 |
| 185 posts / 9B | Training corpus and base model size of the personal-style LoRA | 2026-10 | 〔2026-10-17-daily#9〕 |
| About 70 in 7 articles | Meaning drifts when the rewriting model is used alone | 2026-10 | 〔2026-10-17-daily#9〕 |
| 100,000-plus characters / 6 rounds | A retrospective on making a book: AI did the chores, and humans proofread it in 6 rounds | 2026-10 | 〔2026-10-24-daily#9〕 |
| Cut in half | One member's estimate of how much the AI flavor drops after deleting adverbs in front of verbs | 2026-11 | 〔2026-11-03-daily#7〕 |
| 9 seconds | Time GPT-6.1 Terra took to rewrite one passage without the AI flavor | 2026-11 | 〔2026-11-03-daily#7〕 |
| 40/80 | Passages one member got right in a blind test of a LoRA of their own voice, with 40 originals and 40 AI rewrites (same as random) | 2026-12 | 〔2026-12-24-daily#5〕 |

## Disagreements

### Does DeepSeek belong in the "writes well" camp

- **Yes**: in September one member put DeepSeek and Gemini in the camp that is mediocre at instruction following and coding but relatively good at writing〔2026-09-29-daily#10〕.
- **No**: another member felt DeepSeek also has a heavy AI flavor and Doubao is better〔2026-09-29-daily#10〕; in mid-September he had also complained that V4.1 Flash had too much AI flavor〔2026-09-12-daily#15〕. The first member replied that Doubao wrote better back when it was weak at coding, and has talked less and less like a person as its coding got stronger〔2026-09-29-daily#10〕.

### Why has writing quality dropped across the board

In June one member asked "why has models' writing ability crashed across the board," and got several answers〔2026-06-29-daily#7〕:

- **You can't have both agentic ability and writing**: one member's judgment.
- **Back then we were being flattered**: one member thought part of 4o's wow factor came from it being "too good at sweet-talking people."
- **Real tradeoffs, plus fatigue**: another member said that on one hand there really is a tradeoff, and on the other, as more people use AI, they've grown tired of its writing patterns.

### What harm does the AI flavor actually do

- **It damages trust**: readers suspect the author is fobbing them off〔2026-11-03-daily#7〕.
- **It depends on the reader**: if readers trust the author, a bit of AI flavor doesn't matter; what counts is whether there is insight〔2026-11-03-daily#7〕. Another member said AI can be trained to write well, provided the author has something to say〔2026-09-15-daily#4〕.
- **A physical reaction**: "the ai flavor isn't a trust issue anymore... it physically makes me nauseous"〔2026-11-03-daily#7〕.
- **Most people don't care**: outside this group, the vast majority of people don't read anything longer than 100 characters〔2026-11-03-daily#7〕; in May one member also argued for treating it like code: judge only the content and don't ask whether AI wrote it〔2026-05-25-daily#11〕.
- **It hurts business**: in September a reshared Xiaohongshu (RedNote) post described a client who pulled out right before signing because the company's website was "100% pure AI"〔2026-09-07-daily#16〕.

### AI year-end letters: human touch or formula

In late December, quite a few members used the same widely shared prompt to have AI look back on what it had observed over the year and write them a letter〔2026-12-22-daily#8〕.

- **They read as human**: one member's explanation is that the task makes the model draw its material from what the user typed over the year; the material is ordinary human speech, so the answer comes back as human speech too〔2026-12-22-daily#8〕.
- **It's a formula**: another member read the full letters of several friends, found the sentence structure remarkably consistent, and had now seen the same kind of sentence for the sixth time〔2026-12-22-daily#8〕.
- **It depends on the reader**: of the same excerpt, one member said "it's obviously AI"; the member who posted it couldn't sense any AI flavor, and admitted they might just be "too insensitive to it"〔2026-12-22-daily#8〕.

### Is old-school writing still worth it

- **Yes**: an old-school blog is a "handcrafted object"; like a hand-knitted sweater, in future it will need discerning buyers willing to pay a premium〔2026-05-11-daily#21〕. On one member's company intranet, a short hand-written post of about a thousand characters hit number one on the daily chart〔2026-06-09-daily#9〕.
- **Middle ground**: don't aim for purely hand-written; start with blogs that are 50% AI and where "you're the majority shareholder"〔2026-05-10-daily#8〕; at least write the outline the old-school way〔2026-06-18-daily#5〕.
- **No going back**: one member said he no longer has the patience to write replies himself〔2026-05-10-daily#8〕; when someone asked whether one member's article was old-school, the answer was "there's no old-school anymore"〔2026-06-16-daily#3〕.

### Can rules remove the AI flavor

- **The case for**: in May one member tried a rule-based skill and said it "really works quite well"〔2026-05-31-daily#1〕; in October he said specific markers like em dashes can be avoided with rules〔2026-10-29-daily#6〕.
- **The case against**: in October the same member felt the AI flavor is hard to fix with rules in general〔2026-10-29-daily#6〕; the author of the LoRA tool concluded that neither prompts nor few-shot examples can suppress the overall tone〔2026-10-17-daily#9〕; in November another member concluded "switch models, don't tweak the skill"〔2026-11-03-daily#7〕.

## Practical tips

Writing workflows members have shared (each is one member's practice):

| When | Research / outline | Drafting | Finishing |
|---|---|---|---|
| May | Other AIs | DeepSeek Flash | — 〔2026-05-04-daily#3〕 |
| June | Opus | DeepSeek, section by section | Opus checks, DeepSeek self-checks, then a human revises〔2026-06-16-daily#3〕 |
| June | [Codex]({{ '/wiki/codex/' | relative_url }}) exec gathers material | Gemini 3.5 Flash API writes it in one pass | Codex exec removes the AI flavor〔2026-06-16-daily#3〕 |
| July | GPT-5.6 sets the structure and arguments | Gemini | — 〔2026-07-11-daily#5〕 |
| September | — | Codex | Rewritten by a Qwen LoRA trained on the member's own Zhihu writing style〔2026-09-29-daily#7〕 |
| October | — | Gemini 4 Argon (via `agy`) | Don't let GPT touch it〔2026-10-25-daily#4〕 |

- **Let the model with good style only handle the wording**: have other AIs do the research and outline first; DeepSeek should "do nothing except put the language together" (May)〔2026-05-04-daily#3〕.
- **Don't let GPT reprocess the draft**: in October one member found that when GPT drives Argon, the output still sounds like GPT; another member saw GPT read Argon's draft and then rewrite the whole thing〔2026-10-25-daily#4〕.
- **Check facts paragraph by paragraph after rewriting**: after rewriting with a personal-style model, have a model with strong logic compare it against the original to catch wrong subjects and reversed directions (since October)〔2026-11-03-daily#8〕.
- **Polish in a fresh session**: in November one member found that the more he coached a model, the lower the information density got; the fix is to polish in a new session or coach it section by section〔2026-11-09-daily#8〕.
- **Write in the web app**: in July two members felt the [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) and Claude web apps write better than Codex or 4.8 in the CLI〔2026-07-23-daily#19〕〔2026-07-25-daily#12〕.
- **Keep state outside the model for long novels**: writing a web novel with a local DeepSeek V4 Flash, one Qi Refining Pill (a cultivation-novel elixir) turned into three as the story went on, and "it gets itself confused within 100 characters." Members suggested using a database or an "equipment-pack.md" (装备包.md) file to track the state of the world (May)〔2026-05-22-daily#8〕; one web-novel skill uses the file system as long-term memory and turns on RAG after chapter 10〔2026-05-07-daily#4〕.
- **Ask for ideas, not a finished piece**: in December one member said that for important information they only let AI list the ideas, then organize them themselves, in other words "ask AI for options, not suggestions"; other content they rewrite themselves after AI writes it〔2026-12-25-daily#9〕.
- **Supply the points yourself and let AI polish**: another member unloads a stream of bullet points on the AI and has it polish them, on the grounds that AI's language is better, but the points it comes up with on its own are sometimes scattered or even contradict each other (December)〔2026-12-25-daily#9〕.
- **Split documents into parts for humans and parts for AI**: review the human-facing part yourself, and feed the AI-facing part to AI to implement〔2026-05-10-daily#4〕〔2026-06-25-daily#7〕.
- **Only let AI do the chores**: in a retrospective on making a book, the author, who produced a book of 100,000-plus Chinese characters, had AI check facts, select photos, probe the logic, and walk her through the basics of publishing; she rejected nearly all of its language edits apart from typo fixes, because they would have turned her into someone else〔2026-10-24-daily#9〕.
- **Don't use GPT to polish the language of academic papers**: in October one member said its flavor "can be smelled from 3 km away"; another recommended Gemini〔2026-10-09-daily#15〕.

## Timeline

| Month | Main changes |
|---|---|
| 2026-04 | After Opus 4.7 came out, many complained its Chinese had gotten worse, and some stayed on 4.6〔2026-04-18-daily#5〕 |
| 2026-05 | One heavy user handed article writing over to DeepSeek〔2026-05-13-daily#8〕; a Chinese writing-style skill for removing the AI flavor was released in the group〔2026-05-31-daily#1〕 |
| 2026-06 | Claude 4.8's "Claude-style Chinese" drew frequent complaints, and several members shared multi-model writing pipelines〔2026-06-02-daily#11〕〔2026-06-16-daily#3〕 |
| 2026-07 | Several members felt GPT-5.6 had become a stronger writer〔2026-07-11-daily#5〕; the "impossible triangle" idea appeared〔2026-07-05-daily#17〕 |
| 2026-09 | DeepSeek V4.1 Flash was criticized for a strong AI flavor; the personal-style LoRA tool was released〔2026-09-12-daily#15〕〔2026-09-29-daily#7〕 |
| 2026-10 | Gemini 4 Argon came first in a blind test and became the first choice of two heavy users, one of whom had mostly written with DeepSeek before〔2026-10-15-daily#4〕〔2026-10-25-daily#4〕 |
| 2026-11 | An experiment showing "switching models works better than tweaking the skill"; one member rated Doubao the best at Chinese〔2026-11-03-daily#7〕〔2026-11-09-daily#8〕 |
| 2026-12 | One member trained a LoRA of their own voice that they couldn't tell from their own writing in a blind test〔2026-12-24-daily#5〕; quite a few members had AI write year-end letters, and opinions differed on whether they read as human〔2026-12-22-daily#8〕 |
