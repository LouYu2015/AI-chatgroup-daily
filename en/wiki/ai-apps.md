---
layout: wiki
title: Multimodal and Applications
wiki_id: ai-apps
kind: hub
updated: 2026-12-25
permalink: /wiki/ai-apps/
---

This page looks across the eight things group members use AI for besides programming: voice input, video, images, writing, math, computer use, personal agents, and ChatGPT as a chat product. Progress varies a lot between them. Speech transcription already had a comparison of options on the very first day of the digest archive (April 15)〔2026-04-15-daily#8〕, and image generation became a steady topic from April 21, when GPT-Image-2 launched〔2026-04-21-daily#4〕. Some members were already trying video in April〔2026-04-21-daily#9〕〔2026-04-22-daily#13〕; after H3 was open-sourced in August, people started rendering clips locally and working out the cost〔2026-08-05-daily#4〕. Personal agents, as of November, were still stuck on "proactiveness"〔2026-11-18-daily#7〕. As of December 2026, the more interesting development is that these directions are getting chained together: you dictate to an agent by voice, and the agent calls image or video models or computer use to finish the job〔2026-07-18-daily#13〕〔2026-11-05-daily#5〕〔2026-11-17-daily#10〕.

## Comparison

The digests behind each member page run up to different months, so each cell notes the month.

| Area | What the group mainly uses | How far it gets (latest) | Main weaknesses |
|---|---|---|---|
| [Voice input]({{ '/wiki/voice-input/' | relative_url }}) | In October and November several members switched to the free WeChat keyboard (WeChat Input Method)〔2026-10-30-daily#9〕〔2026-11-02-daily#5〕; for local recognition, [Qwen]({{ '/wiki/qwen/' | relative_url }})3-ASR is the usual pick〔2026-10-10-daily#8〕 | In October one member said the WeChat keyboard is accurate for both Chinese and mixed Chinese-English〔2026-10-30-daily#9〕; the same month a member posted a transcription [skill]({{ '/wiki/skill/' | relative_url }}) that does local speaker diarization plus recognition〔2026-10-10-daily#8〕 | In November a member still had other people's speech leaking into the transcript〔2026-11-22-daily#10〕; in July and September members said they can't bring themselves to talk to their computer in the office〔2026-07-22-daily#12〕〔2026-09-23-daily#4〕 |
| [AI video]({{ '/wiki/ai-video/' | relative_url }}) | For generating clips in November, the names that came up most were Seedance, MiniMax H3 and the [Grok]({{ '/wiki/grok/' | relative_url }}) CLI〔2026-11-02-daily#1〕〔2026-11-05-daily#5〕; the code-based route has used [Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}) since September〔2026-09-24-daily#1〕 | In November one member produced a 10-minute video imitating an explainer-style creator in about an hour〔2026-11-02-daily#1〕 | May and August: keeping characters consistent across shots, and the cost of rerolling generations until one works〔2026-05-24-daily#9〕〔2026-08-23-daily#2〕; opinions differ on agent editing: in November one member's test found it put cuts in bad places, while in December another felt GPT-6.3 Astra had reached the top level of human editors in their industry〔2026-11-25-daily#3〕〔2026-12-12-daily#3〕 |
| [Image generation]({{ '/wiki/image-generation/' | relative_url }}) | The GPT Image line is the default (Image-2 in April, 2.5 in September, with 2.6 already mentioned in December)〔2026-04-21-daily#4〕〔2026-09-08-daily#6〕〔2026-12-08-daily#6〕; in May a member used Grok to get around content moderation〔2026-05-14-daily#10〕 | Fine-grained edits follow instructions; from May a member has used it to make visual mockups before development〔2026-04-22-daily#1〕〔2026-05-25-daily#9〕 | October: characters stop looking like themselves after a change of scene or pose, and spatial layout comes out wrong〔2026-10-28-daily#7〕〔2026-10-08-daily#13〕 |
| [AI writing]({{ '/wiki/ai-writing/' | relative_url }}) | In October [Gemini 4]({{ '/wiki/gemini/' | relative_url }}) Argon was two heavy users' first choice for writing articles〔2026-10-25-daily#4〕 | In a November experiment that rewrote a piece with a different model, readers said they could "barely smell" any AI〔2026-11-03-daily#7〕 | The AI sound is hard to remove: in November a public toolkit took the view that rules and prompts can only suppress verbal tics〔2026-11-03-daily#8〕; members disagree on whether rules work, see the topic page |
| [AI math]({{ '/wiki/ai-math/' | relative_url }}) | In July a researcher used [GPT-5.6 Sol]({{ '/wiki/gpt-sol/' | relative_url }}) ultra to search for proofs and [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) to verify them〔2026-07-18-daily#15〕; in December several members ran GPT-6.3 Astra's persistent mode for long stretches on an open problem, and the original problem remains unsolved〔2026-12-13-daily#1〕〔2026-12-16-daily#1〕 | In November Alpöge and Claude announced a proof of the Riemann Hypothesis, which has reportedly passed both Lean checking and independent review; as of the end of the month there was still no human-readable paper〔2026-11-20-daily#1〕〔2026-11-29-daily#7〕 | Most proofs discussed in the group are beyond anyone there to read; all they can check is whether the Lean statement is faithful (October–November)〔2026-10-06-daily#2〕〔2026-11-20-daily#2〕 |
| [Computer Use]({{ '/wiki/computer-use/' | relative_url }}) | [Codex]({{ '/wiki/codex/' | relative_url }}) Computer Use, which added Windows at the end of May〔2026-05-29-daily#5〕; in December OpenAI launched Skydive, which works from a video stream〔2026-12-14-daily#1〕 | From July to November several members used it to download meeting minutes, sit through training courses on their behalf, and reply on WeChat〔2026-07-22-daily#8〕〔2026-09-12-daily#14〕〔2026-11-17-daily#10〕 | June: slow and token-hungry〔2026-06-19-daily#11〕〔2026-06-23-daily#11〕; December: Skydive finishes whole tasks about 5.5 times faster (according to a comparison article), and when it had just launched in mid-December, the several members who tried it all expected it to stay niche〔2026-12-15-daily#1〕〔2026-12-15-daily#3〕; WeChat and other platforms block automation (June)〔2026-06-11-daily#15〕, and in December a member still tripped risk controls on WeChat for Mac〔2026-12-22-daily#5〕 |
| [Personal agents]({{ '/wiki/personal-agent/' | relative_url }}) | In September and October some members built their own (an always-on computer running Codex / [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) / [OpenCode]({{ '/wiki/opencode/' | relative_url }}) plus scheduled tasks) and others used ready-made products (dots, Muse)〔2026-09-30-daily#10〕〔2026-10-24-daily#2〕〔2026-10-01-daily#6〕; in November a member used Grok Bot as a "board secretary"〔2026-11-03-daily#1〕 | Watching travel itineraries, bookkeeping, catching missed emails, with the human doing only the last step (August–October)〔2026-08-14-daily#9〕〔2026-09-09-daily#8〕〔2026-10-08-daily#3〕 | November: either not proactive at all, or so many notifications that they get ignored〔2026-11-18-daily#7〕〔2026-11-27-daily#5〕 |
| [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) | Since May the Pro web app has been used for research, and in November for reviewing plans; in July two members used voice mode to practice spoken English〔2026-05-09-daily#4〕〔2026-11-15-daily#2〕〔2026-07-11-daily#18〕 | In November one member said the Pro web app was a good deal stronger than [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) inside Codex at the time, and another used it to review plans written by a local agent〔2026-11-15-daily#2〕 | October: confusing entry points〔2026-10-07-daily#1〕; Pro silently swapped for mini, with reports increasing in July and August〔2026-07-28-daily#7〕〔2026-08-07-daily#8〕; under the rules published in early November, it shares one quota pool with Codex from December〔2026-11-01-daily#2〕, and on December 25 one member's Pro 500 usage page already showed the two merged〔2026-12-25-daily#1〕 |

## How members chain these together

Each item below notes how many people and when; none of it represents the whole group. What they share: the human only states the need and checks the result, and the transcription, tool calls and uploads in between are left to the agent.

### Voice input + agents

Usage has gradually shifted from "dictating instead of typing" to "directing agents by voice".

| Practice | Who and when |
|---|---|
| Dictating four or five minutes of requirements in one go, with the model coming back on its own to ask about contradictions〔2026-07-18-daily#13〕 | One member, since July |
| Directing Claude and Codex by voice, building in two days two small tools that sync exercise and sleep data, plus a one-tap trigger on a watch〔2026-05-18-daily#12〕 | One member, May |
| Running one Codex voice session as orchestrator, managing three or four working sessions〔2026-08-08-daily#3〕 | One member, August |
| ChatGPT desktop Voice plus computer use, switching to WeChat to send messages〔2026-07-31-daily#12〕 | One member, late July |
| A keychain-sized button that records audio, transcribes it, and sends it to an agent to open a new session〔2026-08-03-daily#8〕 | One member, August |
| Rambling several versions at a CLI and getting a complete music video out of it〔2026-10-13-daily#11〕〔2026-11-05-daily#5〕 | One case each in October and November |

The audio-recording pipeline took shape earlier. In April one member looked back on a year of evolution: an average of 12 hours of recordings a day, going from an hour of manual transcription and summarizing every day to fully automatic download, transcription, summarizing and distilling, made possible by a Mac Mini that never shuts down and more reliable browser tools〔2026-04-15-daily#4〕. In June another member's voice recorder uploads to the cloud as soon as it sits on its charging dock; the next day a script downloads the audio, sends it to Tencent Meeting for transcription, and files the summary into Obsidian〔2026-06-17-daily#6〕.

### Personal agents + scheduled tasks

Bottom line: what works is mostly "scan on a schedule + draft or remind, with the human clicking the last button". The hard part is making it proactive without overdoing it.

- **Filling in forms**: In June one member spent half a minute saying a doctor's name, and the AI used search, calendar and docx skills to fill in a whole registration form〔2026-06-05-daily#7〕.
- **Travel checks**: In August the same member put the trip itinerary in a folder; as departure approached, it was fully rescanned every day or even every half day, which caught an incoming typhoon early and found the rebooking policy〔2026-08-14-daily#9〕.
- **Reconciling accounts**: In August one member used a ChatGPT scheduled task to check credit card transactions every week, cross-checking in-person spending against check-in records〔2026-08-18-daily#6〕.
- **School emails into the calendar**: In October one member found that keyword filters in Make and Apps Script let a pile of junk through, so the member switched to an SOP that the model applies to each email one by one, with a script only making sure every email gets processed; another member said they do basically the same. Two members auto-forward all their mailboxes to one inbox dedicated to their PA (personal assistant agent)〔2026-10-14-daily#5〕.
- **Handing work to coding agents**: In October a member wanted to pass tasks from Slack to a resident Claude session; the group's suggestion was SendInput on Windows and `tmux send-keys` on Mac〔2026-10-28-daily#4〕. In November one member had Grok Bot act as a secretary, creating sub-agents on the desktop computer to do the work〔2026-11-03-daily#1〕〔2026-11-09-daily#5〕.
- **Checking work by patrol**: In November one member found that delegated sessions don't report back when done and the secretary doesn't check their work, so for now a check every half hour serves as the safety net〔2026-11-09-daily#4〕〔2026-11-09-daily#5〕.

### Computer use + automation

Bottom line: where there is an API or local data, use the API or read the data first; computer use is the fallback when there is no interface. WeChat is the most-discussed target.

| WeChat automation route | When, and verdict |
|---|---|
| Reading the local message database that desktop WeChat syncs to | April: one member concluded after looking into it that this is the most practical; another confirmed having tried it and it works〔2026-04-22-daily#11〕 |
| A secondary Android account, ADB screenshots + OCR, operated by a local Qwen 3.6 27B | August: one member's setup; he believes human-like operation is the ultimate way out〔2026-08-04-daily#6〕 |
| Connecting to a real phone with pure simulated keyboard input | August: the same member said it had been running stably for months〔2026-08-28-daily#9〕 |
| Screenshotting an iPhone simulator on a Mac and having the model read the image, no rooting or jailbreaking | October: one member doing this commercially, where a single client account carries a large volume of business〔2026-10-17-daily#5〕 |
| Codex + the system's "iPhone Mirroring" to operate a real phone | October: one member tested it: very slow, and Chinese text won't go into input fields〔2026-10-20-daily#3〕 |
| Reading the screen via the accessibility tree, recording repeated actions as flows to replay | October: an open-source tool a member recommended; reading the screen takes about 0.1 seconds〔2026-10-20-daily#4〕 |

Beyond WeChat: in June one member and two friends ran a Shopify store as a side project with agents, and their entire AI cost was one $200 GPT subscription〔2026-06-18-daily#8〕; in November one member hooked temperature control, power supply and oscilloscope up to Gemini 3.8 Flash, and when results were poor it tuned the parameters within three rounds at most〔2026-11-06-daily#2〕.

### Creative chains for writing, images and video

Bottom line: members rarely finish a piece with a single model. The common pattern is "a model strong at reasoning coordinates, specialized models produce the assets, and an agent wraps it up".

- **Writing**: A model strong at reasoning does the research and outline, a model with a good prose style writes the draft, and a human edits at the end. In June and July several members showed off their pipelines〔2026-06-16-daily#3〕〔2026-07-11-daily#5〕; in October one member switched the drafting step to Gemini 4 Argon and warned against letting GPT do a second pass〔2026-10-25-daily#4〕.
- **Images into development**: In September a member recommended using image gen for design mockups, then computer use to screenshot the implementation, marking the differences and iterating〔2026-09-09-daily#10〕; in November one member illustrated a web novel image by image inside [Cursor]({{ '/wiki/cursor/' | relative_url }})〔2026-11-07-daily#4〕.
- **Video**: In September one member used a single prompt to have Astra coordinate while Opus 5.5 did the animation and music〔2026-09-24-daily#1〕; another member's music-video workflow was Suno for the song, Grok CLI for image-to-video, untextured Blender models as camera-movement references, OmniHuman for lip sync, and finally Computer Use to upload〔2026-09-13-daily#3〕.
- **Editing**: In July one member dictated the requirements, and Codex worked for 29 minutes, cutting out filler words with 47 cuts; the process was written up as a skill〔2026-07-20-daily#11〕. In an article on real-world practice shared in October, the author had Codex edit 105 short videos over two and a half months directly with FFmpeg; the least reliable step was uploading〔2026-10-31-daily#2〕.

## Debates and disagreements

### Let the model decide on the spot, or lock it into scripts

- **Leave it to the model**: The member from April with the fully automatic recording pipeline listed among the key breakthroughs a shift in thinking to "AI at the core rather than an engineering solution" and meta skills written around goals〔2026-04-15-daily#4〕. In October the member handling school emails said this workflow would have been impossible in the GPT-4 and Claude 3.5 era, because there was no way to know how many emails had been missed〔2026-10-14-daily#5〕.
- **Lock it into scripts**: In September, in a conversation about having AI play games and grind levels for you, the digest records that the discussion concluded writing automation scripts is more reliable than having AI make real-time decisions〔2026-09-20-daily#16〕. In October the hybrid WeChat screen-reading approach argued for writing fixed-interface flows as dedicated scripts, so the LLM doesn't need to be involved every round〔2026-10-20-daily#3〕. Even the member handling emails, when a workflow is going into production, has the agent write a Make workflow and call that, at the cost of much less flexibility〔2026-10-14-daily#5〕.

### Should you force it on WeChat and Chinese platforms

- **Don't touch it**: In August a member warned that automating a personal WeChat account will get it banned, and another said not to do any automation at all in the simplified-Chinese internet〔2026-08-28-daily#9〕. In October one member logged into WeChat in a virtual machine and was barred from QR-code scanning for a week〔2026-10-14-daily#7〕. The same month a member argued that everyday affairs in China all live inside apps and mini-programs, with real-name verification and SMS codes on top, so in the end only WeChat's and Alipay's own agents can do it〔2026-10-24-daily#3〕. In December one member's agent tripped risk controls while operating WeChat for Mac, and the member has since banned this in AGENTS.md〔2026-12-22-daily#5〕.
- **Do it anyway**: In October two members both relied mainly on vision-based approaches, on the grounds that vision "can't be blocked by anti-scraping"; another pointed out that vision costs more and has higher latency〔2026-10-17-daily#5〕. In December one member, who often has agents send finished work to WeChat contacts, said it had never triggered the risk controls; another thinks the difference is that Windows and Mac have different APIs〔2026-12-22-daily#5〕.

### Is a fully AI-made result good enough

The examples below are from July to October; for newer opinions on editing since GPT-6.3 Astra launched, see the comparison table above.

- **Good enough**: The member who cut out filler words said handing it all to AI was "actually pretty usable"〔2026-07-20-daily#11〕. The author of the short-video article does only three things: drop the recordings into a shared album, say "edit them and post them", and check the list to approve the batch〔2026-10-31-daily#2〕.
- **Still needs a human**: The same article records that the AI couldn't tell "flubbed it, starting over" from "deliberate emphasis", and 5 videos had to be re-edited〔2026-10-31-daily#2〕. In July another member still did their own music and illustrations, feeling AI doesn't get the emotion right〔2026-07-20-daily#11〕. In September, while making a promotional video, one member brought in a colleague with editing experience to handle the aesthetics; by comparison the pure-AI version was "rather flat", and the member who made the zero-human version also said after comparing them that "it still takes a professional"〔2026-09-24-daily#1〕.

## Shifts over time

Only turning points that cut across areas are listed here; changes within a single area are in each member page's timeline.

| Month | Main change |
|---|---|
| 2026-07 | Codex merged into the ChatGPT app, bringing the chat product and the agent together〔2026-07-09-daily#1〕; ChatGPT desktop Voice can remote-control the computer〔2026-07-31-daily#12〕 |
| 2026-08 | Voice becomes the orchestration entry point for agents: a voice session as orchestrator, a button that records and opens a session〔2026-08-08-daily#3〕〔2026-08-03-daily#8〕 |
| 2026-09 | Opus 5.5 went viral for making a promotional video in code, bringing coding models into video〔2026-09-24-daily#1〕; [OpenAI]({{ '/wiki/openai/' | relative_url }}) released dots〔2026-09-29-daily#3〕 |
| 2026-10 | WeChat automation routes discussed in depth: vision, real-phone mirroring, the accessibility tree〔2026-10-17-daily#5〕〔2026-10-20-daily#3〕〔2026-10-20-daily#4〕; a real-world case of an agent fully automatically editing and uploading short videos〔2026-10-31-daily#2〕 |
| 2026-11 | A member used Grok Bot as a "board secretary", dispatching work to sub-agents on their own machine〔2026-11-03-daily#1〕 |
| 2026-12 | OpenAI launched Skydive: voice input plus a live video stream of the desktop to operate the computer〔2026-12-14-daily#1〕 |
