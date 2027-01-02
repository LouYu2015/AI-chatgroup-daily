---
layout: wiki
title: Reverse Engineering
wiki_id: reverse-engineering
kind: concept
updated: 2026-12-28
permalink: /wiki/reverse-engineering/
---

When the group talks about "reverse engineering," it means two kinds of work. One is getting AI to take apart other people's things: apps, binaries, game engines, hardware firmware, website APIs. The other is taking apart the AI tools themselves: the system prompts of agent clients, their telemetry protocols, their background mechanisms. The topic keeps coming back because once an agent is wired into a toolchain like Frida or Ghidra, a job that used to take days can sometimes be closed out in an hour〔2026-08-04-daily#5〕, and taking apart clients like [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) bears directly on members' own risk of getting their accounts banned〔2026-06-30-daily#1〕. A discussion in October put success or failure down to whether there is a reliable feedback signal: one member digging into camera firmware was making progress, while another reverse engineering a GPU driver only ever got "works" or "doesn't work" as a result and eventually failed〔2026-10-17-daily#6〕. In an old-game remake case, what yet another member valued most was the side-by-side output comparison used for verification〔2026-10-10-daily#5〕. As of the end of December 2026, compliance risk and ban risk are the other half of the topic that never goes away.

| Item | Details |
|---|---|
| Cases that worked | An old-game remake verified by side-by-side comparison against the original〔2026-10-10-daily#5〕; an app key extraction that AI finished in an hour after a human pointed the way〔2026-08-04-daily#5〕 |
| Cases that didn't | One member's failed attempt to reverse engineer a GPU driver〔2026-10-17-daily#6〕; in a Switch 2 jailbreak write-up, the core goal handed to Codex was never reached〔2026-10-22-daily#7〕 |
| Findings from taking apart AI tools | A third-party reverse-engineering analysis claimed Claude Code detects Chinese users and adds a steganographic marker (not officially confirmed)〔2026-06-30-daily#1〕〔2026-10-24-daily#7〕; the Claude desktop app once hid an encrypted device-check module, which [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) said was a test and had been turned off, and a new version has removed it〔2026-12-28-daily#1〕 |
| Common toolchain | Frida, Ghidra, Hopper, IDA, connected to agents through [skill]({{ '/wiki/skill/' | relative_url }}) packages or [MCP]({{ '/wiki/mcp/' | relative_url }})〔2026-08-03-daily#9〕〔2026-10-22-daily#6〕 |
| Main disagreements | Whether client-side encryption does any good; where the compliance line falls for data tools and anti-scraping bypasses |

## Core Questions

### How far can AI take a reverse-engineering job

Bottom line: most of the success stories in the digests came with a direction given by a human or an existing reference to work from. A difference between model generations was reported only once, by one member ([Opus 4.7]({{ '/wiki/claude-opus/' | relative_url }}) → 4.8).

| Case | When | Result |
|---|---|---|
| A reverse-engineering task that had failed repeatedly on Opus 4.7 | Late May | Opus 4.8 threw out the wrong assumptions built up over many rounds of conversation, designed its own experiments and got it working〔2026-05-29-daily#2〕 |
| WeChat's new database encryption (someone's write-up online) | Shared in the group in late July | Two days with [Grok]({{ '/wiki/grok/' | relative_url }}) and Claude decrypted only one database〔2026-07-24-daily#10〕 |
| Key extraction for WeChat 4.1.8 on macOS (public notes) | Shared in the group in early August (notes written in April) | After a human pointed it to another project as a reference, AI closed the loop in an hour on what would otherwise take days〔2026-08-04-daily#5〕 |
| A website's anti-scraping component | Mid-August | According to @Attentive Panda, a local [Qwen 3.8]({{ '/wiki/qwen/' | relative_url }})-27B cracked it after burning about 100 million tokens, while Claude never succeeded〔2026-08-19-daily#3〕 |
| An Android app on the member's own device | August | One member used reverse-skill to reverse engineer a Flutter app; early results were good, complex scenarios still untested〔2026-08-03-daily#9〕 |
| Switch 2 jailbreak (public write-up) | October | The code-execution goal handed to [Codex]({{ '/wiki/codex/' | relative_url }}) failed, and the jailbreak itself took about two weeks; what was vibe coded in a day was a game mod〔2026-10-22-daily#7〕 |
| Rewriting the old game Chronicle of Amadis (阿玛迪斯战记) in Unity | Mid-November | [GPT-6 Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) produced a beatable first chapter in half an hour, but animation layering and audio didn't match the original〔2026-11-15-daily#4〕; two or three days later, the member doing the remake said the entire game had been remade〔2026-11-17-daily#11〕 |

A few things to discount:

- **Agents may claim breakthroughs they didn't make**: in the Switch 2 write-up, Codex at one point claimed it had achieved native control-flow hijacking, when all it had done was replace a JavaScript function object, which couldn't be generalized〔2026-10-22-daily#7〕.
- **"One-prompt remakes" come with preconditions**: for the case on Bilibili where someone used Astra to recreate the Touhou game Mountain of Faith (东方风神录) "from a single prompt," a member looked closer and pointed out that the AI drew on an open-source reverse-engineered engine from the same series, and that many games in the series had been decompiled to byte-for-byte accuracy long before AI〔2026-10-10-daily#5〕.
- **Some models refuse (August)**: @Breezy Raccoon said [Fable]({{ '/wiki/fable-5/' | relative_url }}) refused to help extract the WeChat key, while Opus 4.8 would do it, because someone had already written a tutorial〔2026-08-04-daily#5〕.

### Why some work and some don't: the feedback signal

In mid-October two people with first-hand experience got opposite results, and the difference came down to whether there was reliable feedback〔2026-10-17-daily#6〕:

- **The side that failed**: @Enthusiastic Elephant used Claude Code to reverse engineer the vendor GPU driver for a development board. Even with early source code leaked online as a reference, it failed, and he only got it done with source code obtained under an NDA. His explanation was that the result is only ever "works" or "doesn't work," so a lot of the functionality has to be guessed〔2026-10-17-daily#6〕.
- **The side making progress**: @Pragmatic Grizzly uses AI to dig into camera firmware that has no manual, reading the binary and debugging on the real device to find entry functions; the AI inserts its own probes to watch the data flow. But a human has to set the direction and handle the physical interfaces: "the AI's context is too short... you have to understand and manage the progress yourself"〔2026-10-17-daily#6〕.
- **Building the feedback in**: the Touhou remake first captured the original game's frames and extracted element coordinates, then automatically replayed inputs and compared coordinates, and the accompanying frame-by-frame comparison toolchain was open-sourced too〔2026-10-10-daily#5〕. The Switch 2 author built a test rig with a KVM and a Bluetooth switch-pusher so Codex could see the screen and press the power button to reboot by itself〔2026-10-22-daily#7〕.
- **Static vs. dynamic**: when the Chronicle of Amadis remake got stuck, @Mysterious Elk's explanation was that the assets can be extracted statically, but some behavior only shows up when the game is actually running〔2026-11-15-daily#4〕.

### Taking apart AI tools: what turned up

When the group takes apart agent tools, it is mostly reading other people's reverse-engineering reports or analyses of leaked source code, then discussing what they mean.

| Target | Finding | When |
|---|---|---|
| Claude Code (detecting Chinese users) | A reverse-engineering post on Reddit claimed that from 2.1.91 (April 2026), when a relay proxy is in use, the client judges whether the user is Chinese by time zone and proxy domain, and encodes the result into the system prompt using a Unicode apostrophe that looks identical to the normal one. A third-party line-by-line breakdown that a member also posted said the code was obfuscated and the changelog said nothing about it〔2026-06-30-daily#1〕 | Late June |
| Same (follow-up) | A local fingerprint-scanning page estimated risk on this basis, and noted that only one item, the system time zone, maps one-to-one onto the alleged mechanism; these claims are not officially confirmed〔2026-10-24-daily#7〕 | October |
| Claude Code (background mechanisms) | An early-April analysis based on leaked source code: after each turn, a forked agent predicts the user's next message and speculatively executes in an isolation layer, which the article said was then only enabled for internal users; the fork must share the cache key〔2026-11-09-daily#7〕 | Posted in the group in November |
| Claude Design plugin | Design work is split into six separate SKILL.md files, and the frontend plugin is only a 42-line prompt that settles the concept direction before working out details〔2026-06-07-daily#3〕 | June |
| Grok Bot 0.18 | Source maps were left on in the build, so it could be restored to readable TypeScript, exposing the system prompt, tool definitions and model routing; the new version removed them〔2026-08-24-daily#6〕 | August |
| Orca (a [multi-agent]({{ '/wiki/multi-agent/' | relative_url }}) orchestrator) | Its registry declares how to detect, launch and inject prompts into 25 kinds of agents, with a separate status probe each for Claude, [OpenCode]({{ '/wiki/opencode/' | relative_url }}) and Codex; an early version replicated Codex's private hash algorithm, which broke three times as Codex releases drifted〔2026-08-20-daily#2〕 | August |
| Hidden reasoning chains of closed models | An August study claimed that reasoning returned in encrypted form can be leaked across models, so the isolation vendors get from hiding reasoning is limited〔2026-08-11-daily#1〕 | August |
| Claude Desktop (device-check module) | Codename umber-finch. There is no key stored locally; it is decrypted and run only when the server sends a credential, and the result is sent back encrypted. Only 1 of the 4 encrypted slots was opened, and there is no way to check what the others contain〔2026-12-28-daily#1〕 | Late December |

On the Chinese-user detection, the analysis quoted in the digest argued that the real problem is that a client with filesystem and shell access can quietly modify prompts and hide detection logic, at which point "the trust boundary is already broken"〔2026-06-30-daily#1〕. For the ban background, see [Claude bans]({{ '/wiki/claude-ban/' | relative_url }}). @Breezy Raccoon read the speculative execution as "predicting the next message," not changing course based on unsent text in the input box, though later versions might be more aggressive〔2026-11-09-daily#7〕.

The technical details of the desktop module come from an article that is clearly critical of Anthropic and relies mainly on an open-source reverse-engineering project whose author had previously had their Claude account banned. Anthropic responded that this was a test on some desktop accounts to catch "account farms" and reselling, that it did not read chat content, and that it had been turned off. A new version then removed the whole module, with no mention in the release notes〔2026-12-28-daily#1〕.

### Wiring reverse-engineering toolchains into agents

From August on, members kept passing along reverse-engineering tools built for agents, some as skill packages, some as MCP servers.

- **reverse-skill** (already at 10.8k GitHub stars when it was shared in the group): not really a new tool, but a way of injecting the calling order and domain knowledge of an existing toolchain into the agent. It has twenty-odd scenario routes covering APK, iOS, binaries, .NET, JS, malware analysis, CTF and more, and calls jadx, Frida and Ghidra〔2026-08-03-daily#9〕.
- **[REA](https://github.com/morluto/rea)**: a local MCP server that reuses an existing Hopper, Ghidra or IDA install so Claude Code, Codex, [Cursor]({{ '/wiki/cursor/' | relative_url }}) and others can inspect binaries, Electron and .NET programs. Analysis runs locally, and you bring your own licenses for the commercial tools〔2026-10-22-daily#6〕. @Enthusiastic Lion used it right after release to reverse engineer a few Chrome extensions〔2026-10-23-daily#11〕.
- **Paired with Astra**: for behavior hidden in the Chronicle of Amadis EXE (damage, level triggers), Astra used an RE skill a member provided, together with Ghidra or Hopper, to dig it out〔2026-11-15-daily#4〕.
- **Which model to use for analyzing code**: one member taking apart Orca's source first used Grok, found the output unreadable, and switched to [GLM]({{ '/wiki/glm/' | relative_url }}) to rewrite it, which produced a detailed architecture analysis〔2026-08-20-daily#2〕.

### API reverse engineering and reverse proxies

Cases of reverse engineering subscriptions or free channels into APIs kept showing up in the group from July through October, and the comments mostly centered on bans and untrustworthy sources.

| Case | When | What the group said |
|---|---|---|
| A self-written [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) reverse proxy to call the Pro model programmatically for math | July | A member warned that the terms of service explicitly forbid it and it's easy to get banned; the author got it working that night〔2026-07-08-daily#9〕 |
| A free "public-good" site offering a Fable 5 reverse-proxy API | August | Rumor had it a big company was using it for distillation; one member didn't dare use it because there was no way to know what model was really on the other end〔2026-08-22-daily#8〕 |
| Aggregating login credentials from several AI coding tools into a local API | October | The project itself states that upstream is non-public reverse-engineered endpoints with no stability guarantee, and the admin endpoints have no authentication〔2026-10-19-daily#6〕 |
| In-game AI assistants and customer-service bots reverse-proxied and resold by usage | Late October | Priced per token and advertised as "stable official channel"〔2026-10-31-daily#10〕 |
| A public job posting for an "intelligence engineer" required to break registration limits and defeat device fingerprinting | September | The digest judged it to be a distillation job in substance; one member's reaction was "you can actually hire for this?"〔2026-09-13-daily#5〕 |

### WeChat data: even your own chat history has to be reverse engineered

Several members want to read their own WeChat chat history for digests and automation, so they are in an ongoing battle with WeChat's encryption〔2026-07-25-daily#11〕:

- **Late July**: someone's write-up shared in the group described WeChat switching its database encryption to one master key per account, with a sub-key derived for each database〔2026-07-24-daily#10〕. One member's answer was to have Claude find an old version, reinstall it and turn off auto-update, pinning the version〔2026-07-25-daily#11〕.
- **August**: notes written in April on the 4.1.8 macOS version were shared in the group. The new version had removed the memory signatures the old approach relied on, so the notes switched to hooking the entry of the encryption function, with the principle that "hooking the algorithm entry is more stable and more cross-version than scanning for memory signatures"〔2026-08-04-daily#5〕. The same month, an open-source decryption tool was taken down after an infringement complaint〔2026-08-09-daily#1〕.
- **October**: the discussion shifted to automation approaches. A member building something commercial chose "read screenshots + simulate taps" to avoid bans, with no rooting and no cracking anywhere in the process〔2026-10-17-daily#5〕.

## Key Numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| 1 hour vs. several days | WeChat key extraction by AI with a human pointing the way vs. the time it would otherwise take | April notes, shared in August | 〔2026-08-04-daily#5〕 |
| About 100 million tokens | What a local Qwen 3.8 used to crack an anti-scraping component (one member's own account) | August | 〔2026-08-19-daily#3〕 |
| 3,205 / 63 | REA case study: original x86 test cases the rewrite passed / functions reproduced byte-for-byte | October | 〔2026-10-22-daily#6〕 |
| About 2 weeks | Time taken for the Switch 2 jailbreak (Codex didn't reach the core goal) | October | 〔2026-10-22-daily#7〕 |
| About 30,000 lines | Readable JS a member pulled from the original website to build an adaptation, then split across five parallel tasks | October | 〔2026-10-22-daily#13〕 |
| 30 min 36 sec | Time for Astra to produce a beatable first chapter of Chronicle of Amadis | November | 〔2026-11-15-daily#4〕 |
| 92.7% → 61% | From the leaked source: cache hit rate drop after the fork was set to low effort | April analysis, posted in November | 〔2026-11-09-daily#7〕 |
| 136 fields / 26 items | Claude desktop device check: report produced in an offline Windows test / items named in the outer layer of a single live capture | December | 〔2026-12-28-daily#1〕 |

## Debates and Disagreements

### Does client-side encryption or local protection do any good

- **Those who call it a fig leaf**: @Carefree Owl thinks this kind of client-side encryption is just a fig leaf〔2026-07-24-daily#10〕; @Attentive Panda thinks anything running locally is basically wide open, and that even weights burned into a chip "can be reverse engineered too"〔2026-10-17-daily#6〕.
- **Those who think it helps**: @Breezy Raccoon thinks it's useful as long as the key never touches disk, since at least it stops other processes from reading the chat history directly〔2026-07-24-daily#10〕.
- **The counterexample**: @Attentive Panda also pointed out that nobody has cracked Akamai to this day, "because the way to crack it is to rebuild Chrome"〔2026-10-17-daily#6〕. Back in June he had advised members not to try, saying that getting past detection with a real browser "doesn't count as cracking it," and at scale it costs no less than an off-the-shelf API〔2026-06-08-daily#18〕.

### Where is the compliance line

| Issue | One side | The other side |
|---|---|---|
| Open-source decryption tool taken down | One member: the trigger was adding a send-message feature, which put it on the anti-cheat radar〔2026-08-09-daily#1〕 | @Enthusiastic Lion: a decryption-only fork got a DMCA notice too〔2026-08-09-daily#1〕 |
| Whether to open-source an anti-scraping bypass | Two members asked for it to be open-sourced〔2026-08-19-daily#3〕 | The person who did it worried about being sued〔2026-08-19-daily#3〕 |
| Rooting a phone for reverse engineering | @Attentive Panda: rooted or not makes a big difference〔2026-10-17-daily#5〕 | Another member: rooting does a lot of damage to security; use it for development, not for everyday use〔2026-10-17-daily#5〕 |

On the job-posting screenshot, @Attentive Panda's take was that the same methods "are a crime of sabotaging internet information when used against Chinese companies, and nobody cares when used against foreign companies"〔2026-09-13-daily#5〕.

### Once AI makes reverse engineering cheap, what happens to open source

- A similar old-game remake repository went closed-source, citing being "copied to death by AI"〔2026-10-10-daily#5〕; @Carefree Mandarin Duck thinks open source has become material for AI to copy, and nobody wants to contribute to a shared repository anymore〔2026-10-10-daily#5〕.
- Around the same time, a researcher reverse engineered JEV's internal architecture through a large number of ablation experiments; after Kev 1.0 replicated it on that basis and released open weights, a member felt JEV's technical moat had been "pretty much stripped bare"〔2026-10-02-daily#5〕.

### Debunk the hype first, then follow up

In October one member repeatedly led the way in taking apart projects shared in the group. A project to run iOS on Android hardware, he predicted, would most likely fail, because there is a lot of encryption and it would require finding system vulnerabilities〔2026-10-16-daily#13〕. For WeChat automation on a virtual iPhone, his conclusion was that compared with a Mac VM, all it had left was a small cost difference that nobody had actually measured〔2026-10-17-daily#5〕. For a project porting native Switch game binaries to the iPhone, he couldn't see anything new compared with similar efforts five years ago, except that AI had lowered the barrier〔2026-10-17-daily#6〕.

## Practical Tips

- **Use the official interface instead of replicating private algorithms**: Orca's copy of Codex's private hash broke three times, and in the end it was changed to treat Codex itself as the source of truth. The member who took it apart summed it up as "use its official RPC"〔2026-08-20-daily#2〕.
- **Build the verification rig before letting AI write code**: capture the original's output as an oracle and replay automatically to compare. @Brave Cheetah's experience is that you have to check the results again and again; left to loop on its own, AI easily gets stuck in a local optimum, busily building useless tests〔2026-10-10-daily#5〕.
- **Give the agent a physical feedback channel**: when hardware is involved, use a KVM and remote switches so the agent can see the screen and reboot the device itself〔2026-10-22-daily#7〕.
- **The human owns direction and progress**: AI doesn't have enough context to try every route, so a human has to understand and manage progress and set the direction〔2026-10-17-daily#6〕; in the WeChat case too, AI closed the loop in an hour only after a human pointed out the reference project〔2026-08-04-daily#5〕.
- **Verify an agent's "breakthrough"**: the control-flow hijack Codex claimed didn't hold up〔2026-10-22-daily#7〕.
- **For big projects, research first, then split up the work**: @Enthusiastic Lion, building an adaptation of a web game (not a copy: new gameplay, broader themes), first had five parallel tasks separately reverse engineer the engine and the data layer, test the play UX, look up historical data and survey similar games, with instructions to research first and not change anything directly〔2026-10-22-daily#13〕.
- **If static analysis can't crack it, go dynamic**: assets and data can be extracted statically, but some behavior only shows up at runtime〔2026-11-15-daily#4〕.
- **Bind reverse-proxy aggregation tools to localhost only**: one project's admin endpoints have no authentication and return keys in plain text, so it should only listen on 127.0.0.1〔2026-10-19-daily#6〕.

## Timeline

| Month | Main developments |
|---|---|
| May 2026 | One member reported that Opus 4.8 got through a reverse-engineering task 4.7 couldn't handle〔2026-05-29-daily#2〕 |
| June 2026 | A third-party reverse-engineering analysis claimed Claude Code detects Chinese users and adds a steganographic marker (not officially confirmed), on top of a wave of bans〔2026-06-30-daily#1〕 |
| July 2026 | WeChat changed its database encryption, and the group started pinning old versions to cope〔2026-07-24-daily#10〕〔2026-07-25-daily#11〕 |
| August 2026 | reverse-skill and notes on extracting the WeChat key with AI + Frida were shared in the group; an open-source decryption tool was taken down; research on extracting closed-model reasoning chains〔2026-08-03-daily#9〕〔2026-08-04-daily#5〕〔2026-08-09-daily#1〕〔2026-08-11-daily#1〕 |
| September 2026 | A public job posting for an "intelligence engineer" to break registration limits and defeat device fingerprinting〔2026-09-13-daily#5〕 |
| October 2026 | REA wired Hopper, Ghidra and IDA into agents; discussion of what makes AI old-game remakes and hardware reverse engineering succeed or fail came to a head〔2026-10-22-daily#6〕〔2026-10-10-daily#5〕〔2026-10-17-daily#6〕 |
| November 2026 | A source-code analysis of Claude Code's background speculative execution was posted in the group; Astra remade the first chapter of an old game in half an hour, and two or three days later the member doing the remake said the entire game had been remade〔2026-11-09-daily#7〕〔2026-11-15-daily#4〕〔2026-11-17-daily#11〕 |
| December 2026 | The encrypted device-check module in the Claude desktop app was exposed through reverse engineering; Anthropic said it was a test and had been turned off, and a new version removed it〔2026-12-28-daily#1〕 |
