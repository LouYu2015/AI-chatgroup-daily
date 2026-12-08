---
layout: wiki
title: Voice Input
wiki_id: voice-input
kind: concept
updated: 2026-11-22
permalink: /wiki/voice-input/
---

When the group talks about "voice input" it means two things: speaking instead of typing to give instructions to AI and agents (the group's slang for this is "mouthing off" at the model, or a "voice dump"), and turning meetings, podcasts and pocket recordings into text for an agent to work on. The topic has come up steadily since the start of the digest archive in mid-April 2026. [Vibe coding]({{ '/wiki/vibe-coding/' | relative_url }}) keeps pushing prompts longer, and a review a member shared put speech at 200–350 Chinese characters per minute against 40–90 for typing〔2026-05-13-daily#11〕. As of November 2026, several members have moved to the free WeChat Input Method for input〔2026-10-30-daily#9〕〔2026-11-02-daily#5〕. The paid app Typeless cut its free quota in September〔2026-09-16-daily#10〕 and added a $200/month tier in November, which drew a round of mockery〔2026-11-17-daily#15〕. For local recognition, most people run [Qwen]({{ '/wiki/qwen/' | relative_url }})3-ASR on a Mac〔2026-10-10-daily#8〕〔2026-10-22-daily#9〕. Not being able to speak up in an office, and other people's voices getting picked up, were still problems members were working around in November〔2026-11-22-daily#10〕.

| Item | Details |
|---|---|
| What the group uses it for | Dictating long requirements to agents, driving [Codex]({{ '/wiki/codex/' | relative_url }})/OpenCode sessions by voice, transcribing recordings for an agent to organize |
| Current input tools | In October–November several members used the WeChat Input Method〔2026-11-02-daily#5〕〔2026-11-08-daily#4〕; others use Typeless or a voice tool built by a group member〔2026-11-22-daily#10〕 |
| Local recognition | Qwen3-ASR-1.7B (MLX) on Apple Silicon is the setup mentioned most often〔2026-05-26-daily#5〕〔2026-10-10-daily#8〕; two members consider Whisper outdated〔2026-04-15-daily#8〕〔2026-06-16-daily#11〕 |
| Hardest parts | Mixed Chinese-English speech, speaker separation, crosstalk in offices, and the awkwardness of talking out loud |
| Main disagreements | Paid dedicated apps vs. a free input method; thinking while talking vs. thinking first; whether voice is worth using as an orchestration layer |

## Core Questions

### Input tools: from Typeless to the WeChat Input Method

Bottom line: before May, the paid tool the group discussed most was Typeless, but from April on people kept complaining it had gotten worse. It went down once in May, cut its free quota in September and launched an expensive tier in November. In October–November more members mentioned the free WeChat Input Method, which wins on streaming display, though some are still unhappy with its stability. The table lists the tools members actually used, by period.

| Tool (version) | Where recognition runs | Period | What the group said |
|---|---|---|---|
| Typeless | Cloud | April–November | In April two members said recognition had gotten worse, and one hit over-summarization (regenerating fixed it)〔2026-04-26-daily#12〕; in May several people confirmed an outage〔2026-05-26-daily#7〕; in July one member reported a failure while another found it working fine〔2026-07-04-daily#12〕; it does not stream〔2026-11-02-daily#5〕 |
| Doubao Input Method (Mac beta v0.5.7, official release in May) | Cloud, with an offline/weak-network mode | April–May, October–November | Better at mixed Chinese-English than the WeChat Input Method was at the time〔2026-04-26-daily#11〕; the Mac version is free, streams with low latency〔2026-05-13-daily#11〕; drops out when you switch windows〔2026-11-02-daily#5〕 |
| WeChat Input Method voice | Cloud | July, October–November | One member said it is accurate for both Chinese and mixed Chinese-English, though punctuation is occasionally misplaced〔2026-10-30-daily#9〕; on desktop, switching pages pops up a floating window so the text keeps showing〔2026-11-02-daily#5〕; some found it cuts out easily and is unstable abroad over a VPN〔2026-11-02-daily#5〕〔2026-11-08-daily#4〕 |
| Voice tool built by a group member (iOS/Android) | Cloud API | From May | One member integrated its recognition into their own client and said it was "faster than even Typeless"〔2026-05-28-daily#10〕; it can pause〔2026-11-22-daily#10〕 |
| CapsWriter-Offline / handy / voxt | Local | April–May | Mixed Chinese-English was generally poor; handy was "barely usable"; voxt with a Qwen [local model]({{ '/wiki/local-inference/' | relative_url }}) was acceptable〔2026-04-26-daily#11〕 |
| Codex `/voice` | Cloud | July–October | One member called it the only usable speech recognition among the popular [harnesses]({{ '/wiki/harness/' | relative_url }})〔2026-07-30-daily#10〕; in October a new CLI release shipped `/voice` officially〔2026-10-06-daily#5〕 |
| Apple's built-in dictation | System | September | One member argued the model can fix recognition errors, so the built-in dictation is enough〔2026-09-16-daily#10〕 |

- **Typeless pricing changes**: from September 22 the free plan was capped at 2,000 words per week〔2026-09-16-daily#10〕. In October a member mentioned it costs $72 a year, with a discount for education email addresses〔2026-10-06-daily#5〕. In November macOS app v2.12.0 introduced an Ultra tier at $200 a month, while Pro billed annually works out to $12 a month. A member's reaction: "Apart from the adjectives, I can't see what's different about it."〔2026-11-17-daily#15〕
- **New WeChat Input Method feature**: in November a member found an "AI voice recorder" next to voice input (Ctrl+Win+Shift). They dictated some design ideas, and it not only produced structured notes but also generated a clickable interactive demo〔2026-11-08-daily#4〕. Another member said that after getting WeChat voice input they cancelled a pile of paid speech-to-text subscriptions〔2026-11-08-daily#4〕.

### Recognition models: local or cloud

Bottom line: people running locally have mostly settled on Qwen3-ASR, mainly because it handles Chinese well and doesn't loop on silent stretches the way Whisper does. On the cloud side, [Grok]({{ '/wiki/grok/' | relative_url }}) STT joined the options after July: cheap and fast, slightly less accurate than GPT. Nothing has satisfied the group on mixed Chinese-English plus speaker separation.

| Model/service | Local/cloud | Period | What the group said |
|---|---|---|---|
| Whisper large-v3 | Local | April–June | Repeats itself in a loop over long silences; the problem went away after switching to large-v3-turbo or Qwen-ASR〔2026-05-25-daily#5〕; two members consider it outdated〔2026-04-15-daily#8〕〔2026-06-16-daily#11〕 |
| Qwen3-ASR-1.7B (MLX) | Local, Apple Silicon | From April | Good with Chinese, few hallucinations〔2026-04-15-daily#8〕; about 20x real time on a Mac〔2026-10-22-daily#9〕; one member called it a "killer"〔2026-10-10-daily#8〕 |
| Qwen 3.7 ASR | Local, laptop with a 6GB RTX 3060 | July | One member uses it daily〔2026-07-30-daily#3〕 |
| Fun-ASR-Nano | Local | May | Good [benchmark]({{ '/wiki/benchmark/' | relative_url }}) scores, but on a Mac both quality and speed trail Qwen3-ASR-1.7B〔2026-05-26-daily#8〕 |
| SenseVoice | Local | October | Inaccurate on mixed Chinese-English〔2026-10-10-daily#8〕 |
| Parakeet TDT v3 (built into Orca) | Local, 670MB | October | Recommended by one member〔2026-10-05-daily#4〕 |
| GPT Realtime | Cloud | April–July | Only accepts uncompressed 24kHz PCM, so upload alone takes 10–20 seconds; heard "skill" as "scale"〔2026-07-30-daily#3〕 |
| Grok voice agent STT | Cloud | From July | July tests: slightly less accurate than GPT, about 10x cheaper, 3.3 seconds end to end for 5 minutes of audio, with speaker separation and timestamps〔2026-07-29-daily#7〕〔2026-07-30-daily#3〕; in October a member's first choice in the cloud was Grok STT v2〔2026-10-07-daily#7〕 |
| gpt-4o-mini-transcribe | Cloud | October | One member found its accuracy inconsistent〔2026-10-07-daily#7〕 |
| MAI Transcribe 2 | Cloud | October | One member had AI test the options one by one and picked this〔2026-10-07-daily#7〕 |

- **Why Whisper loops**: an analysis shared in the group in May blamed the training data. Whisper was trained on roughly 680,000 hours of YouTube subtitles, and the silence at the end of videos is often captioned "thanks for watching", so the model learned to emit a sign-off line when it hears silence. Its 30-second sliding window also feeds the previous window's output into the next one, so without VAD it falls into a loop〔2026-05-26-daily#5〕.
- **Why Qwen3-ASR doesn't**: the same analysis points out it has a built-in `<|nospeech|>` token, and recommends switching straight to Qwen3-ASR or FunASR for Chinese〔2026-05-26-daily#5〕.

### Microphones and environment: distance matters more than software

Bottom line: accuracy depends mostly on the distance between mouth and microphone. Desk mics are not recommended; lavalier mics and setups right at the mouth are more reliable. The really hard case is the office: speak loudly and you disturb people and pick up their conversations, speak quietly and recognition fails.

A microphone buying guide shared in the group in May gave these numbers: within 0.5 m of the mouth the word error rate is about 2.5%–5%, beyond 3 m it jumps to 15%–20%, and desk mics also pick up keyboard noise carried through the desk〔2026-05-17-daily#1〕. One member asked whether noise-suppression software like [NVIDIA]({{ '/wiki/nvidia/' | relative_url }}) Broadcast could compensate; the article's position is that this is a physics problem〔2026-05-17-daily#1〕.

| Device | Type | Period | Group experience |
|---|---|---|---|
| DJI Mic Mini (first gen, $79) | Lavalier mic | May | Two members use it〔2026-05-17-daily#1〕; needs the receiver attached to work at full quality〔2026-05-25-daily#6〕 |
| Insta360 Mic Pro | Lavalier mic | May–July | Without the receiver only a few apps can connect directly over BLE, and Bluetooth mode audio is "totally trashed"〔2026-05-25-daily#6〕; "surprisingly good" for vibe coding〔2026-06-10-daily#14〕 |
| mutalk, Stenomask + Talk Sock | Sound-dampening masks | May, July | mutalk is $139 and cuts about 20dB〔2026-05-17-daily#1〕; saliva builds up and the liner needs replacing〔2026-05-17-daily#2〕; Talk Sock is a sound-blocking cover that fits over the mic〔2026-07-19-daily#10〕 |
| MuteVox S1 (crowdfunded, ¥499) | Whisper mask | September | One member thinks holding the phone to your mouth and speaking softly, with a ¥12 wired headset, is enough〔2026-09-23-daily#4〕 |
| Mac built-in mic | Desktop | May | One member found it "okay" in a small meeting room〔2026-05-17-daily#1〕 |

- **Crosstalk**: one member repeatedly had a nearby colleague's meeting transcribed into their input, which left baffling milestones and version numbers in the AI's plans〔2026-06-09-daily#11〕〔2026-11-22-daily#10〕. Another found that YouTube playing on their phone got recorded too while using Typeless〔2026-11-22-daily#10〕.
- **The awkwardness of talking out loud**: one member waits until colleagues leave in the evening before speaking freely〔2026-07-05-daily#7〕; others said that as introverts they can't bring themselves to talk to their computer in the office or at Starbucks〔2026-07-22-daily#12〕〔2026-09-23-daily#4〕. Home isn't always better: two members said there are too many distractions, and it only works smoothly when they're home alone〔2026-07-30-daily#10〕.
- **Silent input is still early**: in July a member shared silent-speech research that reads tongue movement with ultrasound (open-vocabulary WER 15.6%)〔2026-07-11-daily#13〕; in October a member who tried the lip-reading tool Lipflow said it wasn't very accurate〔2026-10-07-daily#7〕; Subvocal claims 200-plus words per minute and has just raised funding and opened preorders〔2026-10-30-daily#10〕.

### Wiring voice into agents

Bottom line: the group's uses fall into three kinds: handing a long dictation straight to an agent, driving agent sessions by voice, and turning speech recognition into a skill or a hardware button. Codex and Claude can't process audio files themselves, so recordings have to go through a local model or an API to become text first〔2026-05-30-daily#6〕.

| Use | How | Period |
|---|---|---|
| Voice dump | Talk for four or five minutes in one go, circling back repeatedly; when there are contradictions, a frontier model will ask about them〔2026-07-18-daily#13〕 | From July |
| Voice orchestration layer | Open a Codex voice session as an orchestrator managing three or four working sessions, used while walking or eating〔2026-08-08-daily#3〕 | July–August |
| Desktop remote control | [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) desktop Voice plus [computer use]({{ '/wiki/computer-use/' | relative_url }}) to switch apps and send WeChat messages〔2026-07-31-daily#12〕 | July |
| Phone calls | One member phones an agent to assign tasks, and also has AI place calls on their behalf〔2026-07-08-daily#1〕〔2026-07-30-daily#10〕 | July |
| Transcription skill | Voice Memos sync to the Mac → local Qwen3-ASR → Codex organizes it into Markdown〔2026-05-16-daily#11〕〔2026-09-10-daily#8〕 | From May |
| Hardware button | One member built an ESP32 device that acts as a Bluetooth keyboard and types directly〔2026-07-26-daily#4〕; another made a keychain-sized button that records, transcribes and sends the text to an agent to start a new session〔2026-08-03-daily#8〕 | July–August |
| Physical trigger keys | Foot pedals, three-key mini keypads, 8BitDo controllers〔2026-06-09-daily#11〕; in October one member switched to a handheld remote button〔2026-10-22-daily#14〕 | June–October |

- **Why build your own hardware**: on iOS, third-party keyboards are barred from network access and the microphone, so voice tools have to work around it via the clipboard. A Bluetooth keyboard works across iPhone, Android, Mac and Windows out of the box〔2026-07-26-daily#4〕〔2026-07-30-daily#11〕. The cost is Chinese: the HID protocol can only send key presses, not strings, so as of late July a companion iOS app was still needed〔2026-07-27-daily#15〕〔2026-07-30-daily#11〕.
- **Distilling voice into your own client**: in May two members had AI read the repo of an open-source voice input tool and add speech recognition directly to their own modified [OpenCode]({{ '/wiki/opencode/' | relative_url }}) clients〔2026-05-28-daily#10〕; repos like this have started shipping integration notes written for agents〔2026-05-29-daily#4〕.
- **Remote development**: Microsoft Remote Desktop from a Mac to Windows maps the microphone automatically, so you can use the remote Codex's voice directly〔2026-10-05-daily#4〕; the other route is to recognize locally and paste the text over via the clipboard〔2026-10-05-daily#4〕.

### Long-recording transcription and speaker separation

Bottom line: recognition for a single speaker dictating has been good enough for a while. Speaker separation (diarization) for multi-person recordings kept coming up from April to September, and several members said they hadn't found anything really satisfying〔2026-04-15-daily#8〕〔2026-06-16-daily#11〕.

| Option | Verdict | Source |
|---|---|---|
| GPT-4o-diarization | Poor results; the member using it gave up and now has an LLM infer who is speaking | 〔2026-04-26-daily#21〕 |
| Recording at the source in meeting software | Teams recordings attribute speech to people automatically | 〔2026-04-26-daily#21〕 |
| Assembly AI | Good in English, still fails on mixed Chinese-English | 〔2026-06-16-daily#11〕 |
| pyannote / Senko | pyannote is very slow on a Mac; Senko is fast but labels badly | 〔2026-06-16-daily#11〕 |
| Volcano Engine Miaoji API | Most accurate in one member's comparison across five recordings; only accepts public URLs | 〔2026-06-17-daily#5〕 |
| Nemotron + Qwen3-ASR (local) | A member turned it into a transcription skill; it refuses any single file over 2 hours | 〔2026-10-07-daily#7〕〔2026-10-10-daily#8〕 |

- **Wearable recorders**: one member puts a Plaud NotePin on its charging dock so it uploads to the cloud automatically; the next day a script downloads the audio, sends it to Tencent Meeting for transcription and files a summary into Obsidian, but the overseas version doesn't offer this upload path〔2026-06-17-daily#6〕. Another member recommends the Apple Watch Ultra, saying it can record a full day without trouble; they only turn it on when needed and get three days out of it〔2026-06-30-daily#11〕. The China version of the Anker Soundcore Work requires the Feishu (ByteDance's workplace chat app) app and can't be used abroad〔2026-07-02-daily#14〕.
- **Free quotas are tightening**: at the end of June a member noticed Doubao (ByteDance's chatbot app) had started limiting free recording transcriptions〔2026-06-30-daily#11〕.

### Do recognition errors matter

Bottom line: some members think voice input for agents doesn't need to be word-perfect because the model can correct from context; others warn that an error in a key spot can send the task off course, so proper nouns and mixed Chinese-English are still worth configuring.

- **Doesn't matter**: one member said that even when more than half of their accented speech is misrecognized, GPT can correct it on its own when it has knowledge of the repo〔2026-07-18-daily#14〕; in September the same member also said the system's built-in dictation is enough〔2026-09-16-daily#10〕.
- **The limit**: another member added that most errors get corrected, but if the core point is corrected wrongly the content goes off track〔2026-07-18-daily#14〕.
- **Common errors**: "quota" recognized as the Chinese word for "brackets" (kuohao)〔2026-06-20-daily#14〕; WeChat voice turning "sio" into "silicon oxide"〔2026-07-07-daily#28〕; GPT Realtime hearing "skill" as "scale"〔2026-07-30-daily#3〕.
- **Custom vocabulary still helps**: in October one member said that for pure Chinese they find WeChat more accurate, while for mixed Chinese-English an API-based tool where you can add frequent terms works better〔2026-10-30-daily#9〕.

## Key Numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| 200–350 vs 40–90 characters/min | Speaking vs typing speed in Chinese characters (from an article a member shared) | May | 〔2026-05-13-daily#11〕 |
| 141 words/min, 148K words | One member's Typeless usage over 26 hours | May | 〔2026-05-12-daily#11〕 |
| 2.5%–5% vs 15%–20% | Word error rate within 0.5 m vs beyond 3 m | May | 〔2026-05-17-daily#1〕 |
| 3.3 seconds | Grok processing 5 minutes of audio (including upload) | July | 〔2026-07-30-daily#3〕 |
| 20x real time | Qwen ASR throughput on a Mac | October | 〔2026-10-22-daily#9〕 |
| 18.93% → 4.34% | Chinese whispered-speech character error rate before and after adaptation; adding lip reading only lowered it further to 4.13% | October | 〔2026-10-07-daily#7〕 |
| 2,000 words/week | Typeless free plan cap from September 22 | September | 〔2026-09-16-daily#10〕 |
| $200/month | Typeless Ultra; Pro billed annually works out to $12/month | November | 〔2026-11-17-daily#15〕 |

## Debates and Disagreements

### Is a dedicated voice app worth paying for

- **Willing to pay**: in May a member said the voice tool built by a group member was "worth a $20 monthly subscription"〔2026-05-26-daily#7〕; in November some members were still using Typeless〔2026-11-22-daily#10〕.
- **Switching to free tools**: one member argued that models can fix the errors in system dictation, so Typeless picked the wrong moment to start charging〔2026-09-16-daily#10〕; another cancelled their paid software after trying the WeChat Input Method〔2026-11-08-daily#4〕; and two members have said never to pay annually for AI products〔2026-04-26-daily#12〕〔2026-05-12-daily#11〕.

### Who does the cleanup

- **Structure it in the tool**: Typeless turns dictation into smooth text, but in April a member found it over-summarizing and losing the original meaning〔2026-04-26-daily#12〕.
- **Strip filler words only, let AI organize**: one member said the point of speaking is to keep your thinking raw, and structure is "easy to get by throwing the text into an AI"〔2026-05-26-daily#7〕. In July the same member said they now hand dictation straight to a frontier model and doesn't even need Typeless〔2026-07-18-daily#13〕.

### Think while talking, or think first

- **Think while talking**: voice lets you casually add details you wouldn't bother typing, so the AI has to guess less〔2026-07-22-daily#12〕; where your thinking isn't clear yet, use the grillme skill to have the AI question you〔2026-07-22-daily#12〕. In July Karpathy tweeted a recommendation of a similar approach, and members joked that he was "six months to a year behind the group"〔2026-07-21-daily#20〕.
- **Think first**: one member said thinking while talking doesn't work for them at all; they jot down key points as keywords, then expands them in one go into a prompt dozens of lines long〔2026-07-18-daily#14〕. Another pointed out that dictating ten or twenty instructions at once easily produces contradictions, and having the model repeat the task back before starting helps a lot〔2026-07-18-daily#13〕.

### Is voice worth it as an orchestration layer

- **Worth it**: one member said discussing design with the orchestrator by voice is immersive, but admitted it's less efficient than working directly in the windows〔2026-08-08-daily#3〕.
- **Unnecessary**: another member found it easier to just glance at the other sessions or have them report by email; a dedicated "manager" is like a middle manager who only relays messages〔2026-08-08-daily#3〕.

## Practical Tips

- **Keep the mic close to your mouth**: skip desk mics and shotgun mics for now; pick a lavalier, or use an iPhone as the Mac's microphone〔2026-05-17-daily#1〕. One member's experience is that in public, holding the phone to your mouth and speaking softly is enough〔2026-09-23-daily#4〕.
- **Replace Whisper for long local transcriptions**: use Qwen3-ASR for Chinese; if you stick with Whisper, cut silent stretches with Silero VAD first, then set a compression-ratio threshold to detect looping (May)〔2026-05-26-daily#5〕.
- **Speak in short bursts in the office**: turn other audio such as your phone down to zero while talking, or use a tool that can pause so you can think before continuing (November)〔2026-11-22-daily#10〕.
- **After a long dictation, have the model repeat the task back**: when you've covered many things at once, quiz it first and only start once you're sure it understood (July)〔2026-07-18-daily#13〕.
- **Hand speaker separation to a dedicated service**: don't pile chunk-and-stitch logic on top of a general model; the best one a member found in testing was Volcano Engine Miaoji (June)〔2026-06-17-daily#5〕.
- **Make speech recognition an agent capability**: write recording transcription as a skill and let the agent install it; to add voice to your own app, give the AI a link to an existing repo and let it do the integration (from May)〔2026-05-28-daily#10〕〔2026-05-30-daily#6〕.
- **Watch out for auto-lock on your phone**: one member's phone locked mid-dictation and five minutes of talking were lost, so now they pause every so often (July)〔2026-07-18-daily#13〕.
- **Add frequent proper nouns to the vocabulary in advance**: tools that let you add frequent terms are more reliable for mixed Chinese-English (October)〔2026-10-30-daily#9〕; CapsWriter-Offline also supports hotwords and regex replacement〔2026-05-26-daily#7〕.

## Timeline

| Month | Main changes |
|---|---|
| April 2026 | Several people complain Typeless recognition has gotten worse; Doubao Input Method Mac beta〔2026-04-26-daily#11〕〔2026-04-26-daily#12〕 |
| May 2026 | Doubao Input Method for Mac launches for free〔2026-05-13-daily#11〕; Whisper's looping problem gets dissected and Qwen3-ASR is seen as a strong replacement〔2026-05-25-daily#5〕〔2026-05-26-daily#5〕; Typeless outage〔2026-05-26-daily#7〕 |
| July 2026 | [OpenAI]({{ '/wiki/openai/' | relative_url }}) launches full-duplex GPT-Live〔2026-07-08-daily#1〕; "voice dump" becomes a focus of discussion〔2026-07-18-daily#13〕; Grok STT comes onto the group's radar; Codex voice starts being used to drive sessions〔2026-07-30-daily#3〕〔2026-07-30-daily#10〕 |
| August 2026 | A member uses a Codex voice session to orchestrate several sessions〔2026-08-08-daily#3〕 |
| September 2026 | Typeless announces a cut to its free quota〔2026-09-16-daily#10〕 |
| October 2026 | New Codex CLI ships `/voice`〔2026-10-06-daily#5〕; a member praises WeChat voice recognition as more accurate〔2026-10-30-daily#9〕 |
| November 2026 | Several members switch to the WeChat Input Method, and one finds it also has an AI voice recorder〔2026-11-08-daily#4〕; Typeless launches a $200/month Ultra tier〔2026-11-17-daily#15〕 |
