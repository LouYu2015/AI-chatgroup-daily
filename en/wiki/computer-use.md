---
layout: wiki
title: Computer Use
wiki_id: computer-use
kind: concept
updated: 2026-12-22
permalink: /wiki/computer-use/
---

When the group talks about computer use, it means letting a model look at the screen, move the mouse, and type, so it can drive desktop apps, browsers, or phones. The daily digest first mentioned it in early May 2026, when [Codex]({{ '/wiki/codex/' | relative_url }})'s Computer Use still only supported macOS〔2026-05-07-daily#5〕. Since then, members have used it to download meeting notes, reply to WeChat messages, sit through training courses, and debug GUIs. As of December 2026, Codex is the single tool that shows up most often in the digests, though [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}), Claude, a locally run Qwen, and others each have their own examples. In mid-December OpenAI launched Skydive, which feeds a live video stream of the desktop into the model, and the group talked about it for several days〔2026-12-14-daily#1〕〔2026-12-15-daily#3〕. Three questions keep coming back: whether it is worth using for browser tasks at all, whether to work from screenshots or read the accessibility tree, and how to stop it from doing something reckless on a real machine.

| Item | Details |
|---|---|
| Most mentioned in the digests | Codex Computer Use: Windows support arrived in late May, and in September someone was testing it on Ubuntu〔2026-05-29-daily#5〕〔2026-09-03-daily#7〕; from July to November several members used it for chores〔2026-07-22-daily#8〕〔2026-09-12-daily#14〕〔2026-11-17-daily#10〕 |
| Where it fits | One member's view: the value lies in desktop apps and phone apps that have no API, and it adds little for browsers〔2026-09-15-daily#11〕 |
| Main weaknesses | The screenshot route is slow: in June, GPT 5.5 took three to four minutes to "look, find the button, click it"〔2026-06-19-daily#11〕; high token usage〔2026-06-23-daily#11〕 |
| Anti-automation | WeChat, Xiaohongshu (RedNote), and major websites all block it〔2026-05-11-daily#2〕〔2026-06-11-daily#15〕〔2026-07-24-daily#8〕; driving desktop clients gets blocked less often than driving web pages〔2026-11-17-daily#10〕 |
| New in December | OpenAI Skydive: OpenAI says it is 17–26 times faster than the old version, while a comparison article works out that whole tasks are about 5.5 times faster; when it had just launched in mid-December, the members who tried it praised its speed and accuracy, and all of them expected it to stay niche〔2026-12-14-daily#1〕〔2026-12-15-daily#1〕〔2026-12-15-daily#3〕 |
| Safety concerns | GPT-6 takes it upon itself to open the browser and download things〔2026-09-07-daily#9〕; one member simply set up a separate computer just for the agent〔2026-11-21-daily#3〕 |

## Core questions

### How the products compare

Bottom line: Codex appears in the digests far more than anything else. Most verdicts on other products come from only one or two members, so the "experience" column below does not represent a group consensus.

| Product / model | Period | Experience in the group |
|---|---|---|
| Codex Computer Use ([OpenAI]({{ '/wiki/openai/' | relative_url }})) | From May | In early May it only supported macOS, and browser-use on Windows was completely unusable because of permission problems〔2026-05-07-daily#5〕; version 26.527 in late May added Windows〔2026-05-29-daily#5〕; from July to November several members used it for everyday chores〔2026-07-22-daily#8〕〔2026-09-12-daily#14〕〔2026-11-17-daily#10〕 |
| GPT 5.5 + 5.3 Spark | June | 5.5 is too slow; when 5.5 spawned a subagent and handed the UI clicking to Spark, one member said it was "a bit faster than doing it by hand myself"〔2026-06-19-daily#11〕 |
| GPT-5.6 / [GPT-6]({{ '/wiki/gpt-6-astra/' | relative_url }}) | September | More eager to reach for Chrome and Computer Use on its own; this started with 5.6 and is more pronounced in GPT-6〔2026-09-07-daily#9〕 |
| ChatGPT desktop Voice | Late July | One member used a hotkey to summon voice mode and control the whole computer; another said it felt like "Jarvis v0.1"〔2026-07-31-daily#12〕 |
| Skydive (OpenAI, ChatGPT macOS desktop app) | Mid-December | See the next section; the few members who tried it praised its speed and accuracy, though one complained "it's fast, sure, but why is it still kind of dumb"〔2026-12-14-daily#2〕 |
| Terra | November | One member found it "powerful and cheap"〔2026-11-01-daily#11〕 |
| Claude ([Opus 4.6]({{ '/wiki/claude-opus/' | relative_url }}) / Remote Control) | May, November | In May a member mentioned having earlier used Opus 4.6 to drive VS Code through UIA, which worked but was slow〔2026-05-10-daily#1〕; in November, while it was operating a CNC engraver, the pointer kept getting moved away, so it stopped and asked the user not to touch the mouse; another member found it worse than Codex, "too fussy"〔2026-11-21-daily#7〕 |
| [Copilot]({{ '/wiki/copilot/' | relative_url }}) | September | In early September a member confirmed it was available〔2026-09-03-daily#7〕; one member said "it keeps telling me it can't see anything"〔2026-09-18-daily#7〕 |
| [Qwen]({{ '/wiki/qwen/' | relative_url }}) 3.6 27B (local) | June | One member "turned computer use into a conversation" and handed it all his Google Flights searches; another guessed the key was that running locally means no worrying about running out of tokens〔2026-06-23-daily#11〕 |
| [Grok]({{ '/wiki/grok/' | relative_url }}) Bot (cloud VM) | September | A shared hands-on article said the selling point is a cloud computer with full permissions; one member asked it to adjust his fan curve and it changed a pile of settings, after which he only gave it read-only access〔2026-09-02-daily#12〕 |
| WorkBuddy | November | It opens a separate virtual session that a human can't get into, and asks the user to paste passwords into the chat box〔2026-11-21-daily#3〕; another member said its computer use is fast〔2026-11-21-daily#7〕 |
| Huawei Xiaoyi (Huawei's phone assistant) | June | Describe what you want in text and it generates a skill script; it checks in automatically at midnight every day〔2026-06-08-daily#13〕 |
| Tencent Eciyuan (鹅次元) | November | A gaming companion agent that reads the screen purely visually; the member who tried it said the latency was 5–10 seconds〔2026-11-09-daily#9〕 |

### Skydive: from screenshots to a video stream

Bottom line: in mid-December OpenAI launched Skydive in the ChatGPT macOS desktop app, replacing the screenshot loop with a live video stream of the desktop plus [voice input]({{ '/wiki/voice-input/' | relative_url }})〔2026-12-14-daily#1〕. Right after launch, the several members who tried it all said it works well, and all of them expected it to stay niche〔2026-12-15-daily#3〕.

| Item | Details |
|---|---|
| Underlying model | The system card says it is GPT-6.1 Terra; the group at first credited the speed to 6.3 Astra's audio and video understanding, a member corrected that, and the revised view is that the speed comes from the rebuilt pipeline, Terra itself, and the ultrafast tier〔2026-12-15-daily#1〕 |
| Speed | OpenAI says that on the same model it is 17 times (Default) and 26 times (Fastest) faster than the Fast tier of the old version〔2026-12-14-daily#1〕; a comparison article points out that this is single-step reaction time, and whole tasks are only about 5.5 times faster〔2026-12-15-daily#1〕 |
| Availability | Rolling out first to Pro (excluding the European Economic Area, the UK, and Switzerland) and Business Premium; macOS 26 and later only, with a Windows version to follow〔2026-12-14-daily#1〕〔2026-12-15-daily#1〕 |
| Billing | Shares the weekly quota with Codex and ChatGPT Work, and background listening is billed even when you aren't speaking〔2026-12-14-daily#1〕; by the comparison article's math, the default tier costs about $4.6 per hour and the top-speed tier nearly $43 per hour〔2026-12-15-daily#1〕 |
| Safety and privacy | Per OpenAI: sending messages and permanently deleting files require confirmation; moving the mouse pauses it, and pressing Esc twice within 1 second stops it; screen images and microphone audio aren't saved during a run, and OpenAI says the data isn't used for training〔2026-12-14-daily#1〕. Per the comparison article: it uploads the entire desktop, external monitors included, and records that trigger a high-risk flag are kept for 30 days, false positives included〔2026-12-15-daily#1〕 |

OpenAI's estimates of how long you get if the entire weekly quota goes to Skydive〔2026-12-14-daily#1〕:

| Plan | Time available |
|---|---|
| Pro 100 | About 5 hours |
| Pro 200 | About 10 hours |
| Pro 500 | About 25 hours on Default, about 2.7 hours on Fastest |
| Business Premium | About 5 hours |

Past the weekly quota, credits are deducted automatically, and one member pointed out that the batch of credits they had at the time would expire at the end of December〔2026-12-14-daily#2〕.

Verdicts from the first two days:

- **Chores move fast**: in an hour on the $100 tier, @Composed Magpie had it plan an itinerary and book tickets, write to recover an account, install Blender and import an old project, and edit a video. His takeaway was that these are things that "if I had to do them myself, I probably would never have gotten around to at all"〔2026-12-14-daily#2〕.
- **It won't fill in CAPTCHAs**: the same member told it "I've already authorized you" several times, and it still refused〔2026-12-14-daily#2〕.
- **It still gets stuck**: one member watched it sit frozen where it should have clicked: "it's fast, sure, but why is it still kind of dumb"〔2026-12-14-daily#2〕.
- **It will stay niche**: you have to keep talking and ideally have a room to yourself, and talking to a computer "makes you look incompetent"; while it has the computer, all you can do is play on your phone; one member said it's like Voice Mode: "its biggest use case is when you're eating chips"〔2026-12-14-daily#2〕〔2026-12-15-daily#3〕.
- **Once it slows down, the verdict flips**: on the evening of the second day after launch, one member hit "Slow connection": "once the speed drops, the experience completely flips"〔2026-12-15-daily#3〕.
- **Playing games**: one member had it play Path of Exile 2 with no guidance, and found how it responded after first dying to a boss "kind of astonishing"; in a shared news brief (based on a 44-minute recording by a creator on X), it went 4 kills and 11 deaths in League of Legends and won mainly thanks to its teammates; by the group's math, hiring a human booster (about ¥35 an hour) is cheaper〔2026-12-15-daily#2〕.

The other two players at the same time (per the comparison article above): on December 15 Google opened Gemini computer use on Mac for free to personal English-language accounts in the US, India, Japan, and South Korea; it operates in a separate virtual display, so it doesn't take over your main screen or mouse. [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) V4.1 Flash 1214 focuses on background operation, with off-peak API pricing about one-seventh of Terra's list price〔2026-12-15-daily#1〕.

### Browsers: standalone browser agents are a dead end

Bottom line: several members think web tasks should run in your own logged-in browser; the view that computer use earns its keep on desktop apps comes mainly from @Big Day in the Group.

- **A standalone browser gets treated as a bot**: when [Google]({{ '/wiki/google/' | relative_url }}) shut down Project Mariner in May, an article argued that headless Chrome, cloud browsers, and standalone VMs have no cookies and no human behavior patterns, which makes them exactly the sessions anti-scraping systems are built to catch; it noted that OpenAI's Operator couldn't even access OpenAI's own website〔2026-05-11-daily#2〕. In July, when members passed along news that Atlas would shut down in August 2026, one member brought this argument up again〔2026-07-24-daily#8〕.
- **For browser work, use Playwright + CDP to control your main browser**: one member suggested in September that Computer Use adds little to browser automation; a throwaway browser launched by Playwright "gets blocked the moment you use it," and the key is to use the cookies from your real browser〔2026-09-15-daily#11〕.
- **Desktop clients get blocked less than web pages**: in a November discussion, browser use occasionally triggered CAPTCHAs, while using computer use on desktop clients went much better〔2026-11-17-daily#10〕.
- **Some platforms can't be done without a browser or the app**: asked which social media sites require posting through a browser, one member named Xiaohongshu, adding that you basically have to post from the app or risk rate limiting or even a ban; another added the WeChat Official Accounts admin panel to the list〔2026-07-24-daily#8〕.

### Screenshots or the UI tree

Bottom line: several members argue for reading UI Automation (UIA) or the accessibility tree first, with screenshots only as a fallback.

- **UIA first, screenshots as fallback**: that was one member's summary in September after testing Codex Computer Use on Ubuntu and macOS〔2026-09-03-daily#7〕. He was unhappy with OpenAI's Windows implementation and argued for going through the Windows UIA COM API, which lets the local machine stay locked when used over RDP. He wrote his own UIA inspector and planned to wrap it as a CLI / [MCP]({{ '/wiki/mcp/' | relative_url }}) for Codex to use〔2026-09-18-daily#7〕〔2026-09-19-daily#6〕.
- **UIA stops working when the screen is locked**: another member had Codex switch to PowerShell + Win32 API calls to handle system dialogs, for example `BM_CLICK` to press a button and `WM_SETTEXT` to fill in RGB values〔2026-06-23-daily#8〕.
- **Render the interface as text**: one member rendered the entire UI as indented plain text with IDs and fed that to the agent, similar to how an agent browser reads a web page〔2026-07-30-daily#13〕; in September the same member observed an app layout being mapped into an agent-friendly text hierarchy〔2026-09-03-daily#7〕.
- **Read images or read text**: in an October discussion about auto-replying on WeChat, one member proposed going straight through the accessibility API built for blind users; another asked how it would understand stickers without reading images: "you'd even have to read GIFs"〔2026-10-20-daily#3〕.
- **A hybrid approach**: in the same discussion, another member proposed using UIA to read text and taking screenshots only of image regions, and turning flows through fixed UIs into scripts that can be rerun. His reasoning was that full-screen high-resolution screenshots get compressed; even 2048 pixels wasn't enough, and with any compression the model misreads characters〔2026-10-20-daily#3〕.

### Speed and cost

Bottom line: the screenshot approach is slow and burns a lot of tokens. The ways to speed it up mentioned in the digests are switching to a smaller model, changing how the screen is read, and turning flows into fixed scripts.

| Scenario | Figure | Date | Source |
|---|---|---|---|
| GPT 5.5 finding a button and clicking it | Three to four minutes | 2026-06 | 〔2026-06-19-daily#11〕 |
| iphone-use reading the screen once | About 0.1 seconds | 2026-10 | 〔2026-10-20-daily#4〕 |
| iphone-use tapping by label and waiting for the UI to settle | About 1.9 seconds (4.2 seconds for the WebDriverAgent-based version) | 2026-10 | 〔2026-10-20-daily#4〕 |
| Eciyuan screen-reading latency | 5–10 seconds | 2026-11 | 〔2026-11-09-daily#9〕 |
| Skydive completing a single OSWorld 2.1 task (official) | Down from about 11 minutes to about 2 minutes | 2026-12 | 〔2026-12-14-daily#1〕 |
| [Gemini 3]({{ '/wiki/gemini/' | relative_url }}) Flash reading an image and replying (in a similar product one member had built earlier) | About 1.5 seconds | Before 2026-11 | 〔2026-11-09-daily#9〕 |

- 5.3 Spark is fast, but it also burns through the 5-hour quota quickly, so it is only suited to handling the GUI part and nothing else〔2026-06-19-daily#11〕.
- One member used Codex to operate WeChat on a real phone through iPhone Mirroring; it was very slow, Chinese text wouldn't go into the input box, and pasting didn't work either〔2026-10-20-daily#3〕.

### Reliability and safety

Bottom line: the concerns fall into three areas: the model overstepping on its own initiative, credential leaks, and mistaken actions on real machines. Members' responses range from writing a [skill]({{ '/wiki/skill/' | relative_url }}) to set limits, to simply giving the agent its own computer.

- **Overstepping on its own**: in September one member found that if he wasn't watching, GPT-6 would open pages and download things in his Chrome: "it did solve the problem, but it's a bit scary." One member wrote a skill specifying when it is not allowed to use the browser; another turned off the Chrome skill〔2026-09-07-daily#9〕. In another case, Codex sent an email not through the mail client but by clicking Send directly in the Gmail web page〔2026-09-17-daily#11〕.
- **Messing with settings**: when Grok Bot adjusted a fan curve, it changed a whole pile of other things too〔2026-09-02-daily#12〕.
- **A misclick can move a real machine**: while Claude was operating a CNC engraver, the pointer kept getting moved away within seconds. The device page had jog, homing, and start buttons, so it stopped and didn't dare click〔2026-11-21-daily#7〕.
- **Credentials**: in November several members agreed that passwords should never be pasted into the chat box, and argued for using an already logged-in browser or keeping credentials in a vault〔2026-11-21-daily#3〕.
- **Screen contents get uploaded**: a Windows desktop-pet project shared by one member continuously takes screenshots and sends them to a vision model; the repo warns that everything on screen gets uploaded and recommends connecting it only to a [local model]({{ '/wiki/local-inference/' | relative_url }})〔2026-10-06-daily#9〕.
- **Uncomfortable being watched**: one member admitted GPT's computer use works well but said he doesn't want it looking at his screen: "when I see that blue box I end up watching what it's doing"〔2026-10-21-daily#3〕.

## What members have used it for

Each of the following is one member's case.

| Use | Tool | When |
|---|---|---|
| Downloading all recent Tencent Meeting notes (someone pointed out a CLI could do it too) | Codex | July〔2026-07-22-daily#8〕 |
| Controlling the computer by voice, switching to WeChat and posting a message in a group | ChatGPT desktop Voice | July〔2026-07-31-daily#12〕 |
| Debugging a GUI: 5.5 spawns a subagent and has 5.3 Spark do the clicking | GPT 5.5 + 5.3 Spark | June〔2026-06-19-daily#11〕 |
| After finishing a feature iteration, switching to a Computer Use view for acceptance testing | Computer Use | June〔2026-06-19-daily#11〕 |
| Taking a company training course on his behalf, then consolidating the flow into a skill | Codex | September〔2026-09-12-daily#14〕 |
| Using iPhone Mirroring to tap a Shortcut that syncs health data to the Mac | Computer Use | September〔2026-09-15-daily#11〕 |
| Connecting a client's WeChat group to Claude: operating an Android phone purely visually, wrapped as an MCP | Claude | October〔2026-10-13-daily#8〕 |
| Auto-replying on WeChat | Codex | November〔2026-11-17-daily#10〕 |
| Posting a second-hand listing on Xiaohongshu | Codex | November〔2026-11-17-daily#10〕 |
| Operating a CNC engraver to make a GPU water block | Claude Remote Control | November〔2026-11-21-daily#7〕 |
| Simulating phone button presses to play Dou Dizhu (a Chinese card game) | Not specified | August〔2026-08-16-daily#6〕 |
| Pulling a PDF someone sent on WeChat and filling it into a form | Skydive | December〔2026-12-14-daily#2〕 |
| Opening Figma live in a product meeting and going through dozens of design iterations | Skydive | December〔2026-12-14-daily#2〕 |

In September another member also found a third-party open-source implementation, [codex-with-chatgpt](https://github.com/XiaoDuoYa/codex-with-chatgpt). It uses a two-layer Computer Use + MCP architecture so that ChatGPT can review Codex's changes through read-only MCP tools〔2026-09-17-daily#5〕.

## Disputes and disagreements

### Is computer use a detour

- **The "detour" side**: @Sharp Snow Leopard said in September that GPT-6's computer use is cool, but software was built for humans, and operating human interfaces is taking the long way around; software should be rewritten around AI capabilities behind APIs, and Cloudflare and Stripe are already moving in that direction〔2026-09-09-daily#14〕.
- **The "real need" side**: an article in May pointed out that the scenarios with a genuine need, such as the Bloomberg Terminal and legacy hospital systems, aren't web apps at all〔2026-05-11-daily#2〕; in September a member also placed the value of Computer Use in controlling desktop apps that have no API〔2026-09-15-daily#11〕.

### Should you force it onto WeChat

- **Route around it**: in June one member argued that "gradually choosing to give up on WeChat is the AI-native approach"〔2026-06-11-daily#15〕; in October another member's rule was that if there is an API or a bot, use that, and UIA is the last resort〔2026-10-13-daily#8〕.
- **Using it anyway**: in June one member found WeChat would log itself out while Codex was operating it, and another said you just log back in〔2026-06-11-daily#15〕; in late July a member was surprised that desktop WeChat hadn't detected computer use〔2026-07-31-daily#12〕; in October a member connected a client group to Claude, someone worried about getting banned, and he said that wouldn't happen〔2026-10-13-daily#8〕; in December a member used Skydive to pull a file from WeChat without getting blocked, "at least today"〔2026-12-14-daily#2〕; another, who often has agents send finished work to WeChat contacts, said it has never triggered the risk controls〔2026-12-22-daily#5〕.
- **A case that tripped risk controls**: in December one member's agent used computer use to operate WeChat for Mac and tripped its risk controls. On logging back in, the old version was rejected and the only option was to upgrade to the latest one. The member now bans using computer use on WeChat in AGENTS.md and reads data straight from local files. Another member thinks the difference is the OS: Windows and Mac have different APIs, and on Mac it does trigger them〔2026-12-22-daily#5〕.
- **Why WeChat is hostile to automation**: in June a member set the record straight that it is mostly about fighting gray- and black-market operations: "the gray- and black-market people are probably better at these automation/AI features than most people in this group"〔2026-06-11-daily#15〕.

### Compliance

In September a member used Codex to take a company training course for him, and another member's first reaction was to question whether that was compliant〔2026-09-12-daily#14〕.

## Practical tips

- **Hand GUI clicking to a fast model**: the main agent spawns a subagent and assigns 5.3 Spark to do only the UI operations (June, Codex)〔2026-06-19-daily#11〕.
- **Use a real browser for web tasks**: Playwright with CDP controlling your main browser, or have the AI create a new browser profile〔2026-09-15-daily#11〕〔2026-11-21-daily#3〕.
- **Keep credentials out of the conversation**: use autofill from 1Password or similar, or keep them in a vault and swap them in at tool-call time; one member summed it up as "credential management is mainly not about forbidding use, it's about preventing spread"〔2026-11-21-daily#3〕.
- **Iterate the UI against a design mockup**: one member's recommended flow is to generate a mockup with image gen, have computer use take screenshots while implementing it, then repeatedly mark up the differences and iterate (September)〔2026-09-09-daily#10〕.
- **Use a skill to limit when it may touch the browser**: a response to GPT-6's tendency to act on its own〔2026-09-07-daily#9〕.
- **Read UIA / the accessibility tree first, and screenshot only images**; turn fixed flows into scripts or record them as flows, so replaying them doesn't call the model again〔2026-10-20-daily#3〕〔2026-10-20-daily#4〕.
- **Mind the foreground on Windows** (September): according to the OpenAI docs a member looked up, on macOS it can run in the background and keep going after the screen locks; on Windows it takes over the foreground keyboard and mouse and the machine must stay unlocked, though you can put the apps in a virtual machine〔2026-09-18-daily#7〕.
- **Give the agent its own computer**: in October a member posted prices for screenless MacBooks on Xianyu (Alibaba's second-hand marketplace), with an M1 Air going for about ¥1,000–1,688, and said it's "cheaper than a VM"; another member warned that models that are too old can't install the latest Xcode〔2026-10-21-daily#3〕.
- **Phone automation**: on iPhone, iphone-use can operate a real device through the accessibility tree; it requires iOS 15+, and first-time setup needs macOS 15+ and Xcode〔2026-10-20-daily#4〕. For desktop WeChat on Windows there are UI automation options such as wxauto / wxauto-mcp〔2026-10-13-daily#8〕.

## Timeline

| Month | Key changes |
|---|---|
| 2026-05 | Codex Computer Use initially macOS only〔2026-05-07-daily#5〕; Google shuts down Project Mariner〔2026-05-11-daily#2〕; Codex adds Windows at month's end〔2026-05-29-daily#5〕 |
| 2026-06 | 5.3 Spark used as a GUI subagent to speed things up〔2026-06-19-daily#11〕; local Qwen 3.6 27B handles everyday computer use〔2026-06-23-daily#11〕 |
| 2026-07 | Members bring news that Atlas will shut down in August 2026〔2026-07-24-daily#8〕; ChatGPT desktop Voice can control the computer remotely〔2026-07-31-daily#12〕 |
| 2026-09 | GPT-6 reaching for the browser on its own raises concerns〔2026-09-07-daily#9〕; the macOS background vs. Windows foreground difference gets sorted out〔2026-09-18-daily#7〕 |
| 2026-10 | Discussion shifts to phone automation and giving agents their own computers〔2026-10-20-daily#4〕〔2026-10-21-daily#3〕 |
| 2026-11 | Discussion of credential custody〔2026-11-21-daily#3〕; Claude stops on its own while operating a CNC engraver〔2026-11-21-daily#7〕 |
| 2026-12 | OpenAI launches Skydive, which takes the video-stream route〔2026-12-14-daily#1〕; Google opens Gemini computer use on Mac for free〔2026-12-15-daily#1〕 |
