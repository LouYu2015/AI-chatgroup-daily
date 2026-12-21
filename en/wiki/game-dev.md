---
layout: wiki
title: AI Game Development
wiki_id: game-dev
kind: concept
updated: 2026-12-17
permalink: /wiki/game-dev/
---

When the group talks about "AI game development", it mostly means using coding agents to write the game code and image models to produce the art, with the occasional discussion of video world models that generate gameplay frames directly. As early as April 2026, members were showing off game demos they had built with [Codex]({{ '/wiki/codex/' | relative_url }})〔2026-04-22-daily#13〕〔2026-04-24-daily#3〕. After [Kimi]({{ '/wiki/kimi/' | relative_url }}) K3 launched in July, a round of "one-prompt game" comparisons followed〔2026-07-17-daily#6〕. In November a single-file 3D game called Ji Mao (几猫, "a few cats") circulated in the group and one member had Fable 5.2 build a game the same way, while another member used [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) to remake a tactics game from more than twenty years ago, which set off another wave〔2026-11-10-daily#1〕〔2026-11-12-daily#11〕〔2026-11-17-daily#11〕. In December members used Astra 6.3 in persistent mode to produce entire games from a single prompt, and ran single sessions of 12–24 hours to build 3D scenes and characters〔2026-12-12-daily#5〕〔2026-12-16-daily#3〕. As of December 2026 there are plenty of examples of AI producing playable 2D and browser mini-games and remaking old games, and 3D scenes and faces have made progress, but rigging, the "last step" of sculpting faces, and judging whether a game is actually fun still need a human〔2026-12-15-daily#5〕〔2026-12-17-daily#2〕〔2026-05-05-daily#1〕〔2026-12-12-daily#7〕.

| Item | Details |
|---|---|
| Combinations members have used | Codex / Astra, Kimi K3, and Fable 5.2 for code; GPT-Image-2 and other image models for art; from December, Astra 6.3 + Unity / Blender for 3D〔2026-04-22-daily#13〕〔2026-04-24-daily#3〕〔2026-07-17-daily#6〕〔2026-11-12-daily#11〕〔2026-11-15-daily#4〕〔2026-12-15-daily#5〕 |
| What works well | Browser mini-games, procedurally generated single-file 3D demos, and remakes of old games where the original assets are available〔2026-11-10-daily#1〕〔2026-11-16-daily#12〕 |
| Main pitfalls | 3D characters, clipping, and animation poses; models can grind on these for days without fixing them; in December, 12 straight hours of rigging work only got to "barely acceptable"〔2026-10-17-daily#10〕〔2026-11-05-daily#3〕〔2026-12-15-daily#5〕 |
| What humans still have to do | Judge whether it's fun, the game feel, the balance numbers, and sign off on the play experience〔2026-05-05-daily#1〕〔2026-11-01-daily#10〕 |
| Cost reference | From ¥0.5 for a Flappy Bird clone to about $550 for a single-file 3D shooter; one 10 km² 3D map took 0.7B tokens〔2026-07-16-daily#15〕〔2026-11-12-daily#11〕〔2026-12-16-daily#3〕 |

For general lessons on getting a demo out of one prompt, see [Vibe Coding]({{ '/wiki/vibe-coding/' | relative_url }}); for the art and video models themselves, see [Image Generation]({{ '/wiki/image-generation/' | relative_url }}) and [AI Video]({{ '/wiki/ai-video/' | relative_url }}).

## Cases

### Members' projects

| What was built | Models / tools | Time / cost | Result |
|---|---|---|---|
| Otome game MVP (April) | Codex〔2026-04-22-daily#13〕 | — | Plans to add video at the opening and ending to make it more immersive〔2026-04-22-daily#13〕 |
| Interactive film game MVP (April) | GPT-Image-2 + Kling〔2026-04-22-daily#13〕 | — | — |
| Godot game project (April) | Godot + Codex + GPT, with only Godot-MCP installed so Codex could debug on its own〔2026-04-24-daily#3〕 | Demo in one week, aiming to launch in six weeks〔2026-04-24-daily#3〕 | — |
| 5 game mods (May) | Mostly Codex〔2026-05-05-daily#1〕 | One day of a holiday〔2026-05-05-daily#1〕 | Came out of it with a workflow of reading existing mods before building; see "Practical tips" |
| Metroidvania-style 2D pixel side-scroller with Path of Exile 2 elements (July) | Kimi K3〔2026-07-17-daily#6〕 | 5 rounds used up the entire monthly quota of the 199 plan, taking a full day〔2026-07-17-daily#6〕 | Tasteful title screen, dreadful in-game visuals; extremely hardcore progression and balance〔2026-07-17-daily#6〕 |
| Same-prompt comparison (July) | K3 / K2.7-Highspeed / 5.6〔2026-07-17-daily#6〕 | K2.7-Highspeed is fast: "by the time the others finish one round, I've already iterated three or four times"〔2026-07-17-daily#6〕 | This member's conclusion was that K3 is clearly much stronger〔2026-07-17-daily#6〕 |
| 3D fishing game (October–November) | Astra + Godot〔2026-10-17-daily#10〕〔2026-11-05-daily#3〕 | A full day spent fixing 0.01 mm of clipping〔2026-11-05-daily#3〕 | The character looked "unwatchable" once turned into 3D; fingers got twisted into a pretzel〔2026-10-17-daily#10〕〔2026-11-05-daily#3〕 |
| Browser roguelike (November) | Vibe coding〔2026-11-07-daily#6〕 | Two days〔2026-11-07-daily#6〕 | Members who tried it found it fun, but the bullets were hard to tell apart from the background〔2026-11-07-daily#6〕 |
| Cyberpunk-themed single-file 3D game (November) | Fable 5.2, using `/goal` to tell it not to call [Opus]({{ '/wiki/claude-opus/' | relative_url }}) and write everything itself〔2026-11-10-daily#1〕 | Result came the next day〔2026-11-12-daily#11〕 | Deployed and playable〔2026-11-12-daily#11〕 |
| A ski game that's actually fun (November) | — | — | The author felt AI-made ski games tend to look good but play badly, and wanted to make the gameplay fun〔2026-11-14-daily#13〕 |
| Unity remake of Chronicle of Amadis (阿玛迪斯战记) (November) | Astra (Codex) + an RE (reverse-engineering) [skill]({{ '/wiki/skill/' | relative_url }}) + Ghidra/Hopper〔2026-11-15-daily#4〕 | Chapter 1 playable in half an hour; per the November 15–17 digests, the whole game was rebuilt over two or three days〔2026-11-15-daily#4〕〔2026-11-17-daily#11〕 | Numbers checked down to the 200 HP retreat threshold; the agent plays through levels itself to iterate〔2026-11-16-daily#12〕〔2026-11-17-daily#11〕 |
| Mecha RTS (December) | Astra 6.3 in persistent mode, straight from a single prompt, no reverse engineering〔2026-12-12-daily#5〕 | — | One member at first took it for Armored Core; the model also cut its own trailer〔2026-12-12-daily#5〕 |
| Remake of the RTS above from its demo video (December) | Codex〔2026-12-12-daily#5〕 | Generated in one go〔2026-12-12-daily#5〕 | Looked the part, with less detail than the original〔2026-12-12-daily#5〕 |
| Fighting game (December) | Astra 6.3〔2026-12-12-daily#5〕 | Two rounds; the model found its first version ugly and rewrote it〔2026-12-12-daily#5〕 | Playable; only tested on Windows, stuck on loading in Chrome on Mac〔2026-12-12-daily#5〕 |
| Monster-themed open-world survival sandbox (December) | Codex read the original design doc in Google Docs and built the Unity framework in persistent mode〔2026-12-12-daily#6〕 | Playable in a few hours〔2026-12-12-daily#6〕 | By the next day NPCs had memory, built their own nests, and avoided predators〔2026-12-13-daily#5〕 |
| Unity 3D scenes, characters, and a 10 km² map (December) | Astra 6.3 + Unity + Blender〔2026-12-15-daily#5〕〔2026-12-16-daily#3〕 | The map ran for 24 straight hours on 0.7B tokens, with over a hundred steers along the way〔2026-12-16-daily#3〕 | Only "walking" works; after another 12-hour run the graphics had "made it to 2004"〔2026-12-16-daily#3〕〔2026-12-17-daily#2〕 |

### Outside examples

| Work | Models / tools | Time / cost | What the group thought |
|---|---|---|---|
| Hands-on tests of what may be the official [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) release: Flappy Bird and Rhythm Heaven clones (July, videos shared by a member) | DeepSeek〔2026-07-16-daily#15〕 | Flappy Bird from one prompt in 5 minutes, cost down from ¥3.5 on the preview version to ¥0.5〔2026-07-16-daily#15〕 | Beat-timing judgment fully implemented, and the soundtrack was extended into a three-minute suite〔2026-07-16-daily#15〕 |
| AgenTank AI tank battles (June) | Players write prompts to have AI write Python that controls their tanks〔2026-06-07-daily#10〕 | Built by an indie developer in two days, running costs under ¥100 a month〔2026-06-07-daily#10〕 | One member wanted to build one himself to drive traffic〔2026-06-07-daily#10〕 |
| Liu Xiaopai's Slay the Warlords (杀戮三国) (July) | Kimi K3; K3 can't generate images, and a member identified the art as GPT image 2〔2026-07-18-daily#7〕 | The tweet claimed 8 hours and 1,830 art assets, with balance tuned by K3 playing 10,000 runs itself〔2026-07-18-daily#7〕 | One member noted that with every model generation, someone builds something in one go〔2026-07-18-daily#7〕 |
| Qunxia Zhuan: Survivors (群侠传：幸存者), a free Steam game (November) | AI wrote the code, image models made the art, and some animation, music, and voice acting also used AI〔2026-11-01-daily#10〕 | — | One member played it for 19.2 hours: "actually pretty fun"〔2026-11-01-daily#10〕 |
| Ji Mao (the Chinese localization of Saltline), a single-file 3D shooter (November) | Claude; a teardown suggested [multiple agents]({{ '/wiki/multi-agent/' | relative_url }}) splitting the work by file〔2026-11-10-daily#1〕〔2026-11-12-daily#11〕 | The original took 8 hours and about $550 in API costs〔2026-11-12-daily#11〕 | 1.4 MB with zero asset files; some called it "not bad", others thought the hype went too far〔2026-11-10-daily#1〕 |
| Building an "Honor of Kings" clone by hand with Fable 5.2 (November) | [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) 5.2〔2026-11-12-daily#11〕 | The first night produced 5 heroes, 21 items, and a three-lane map, and ran 200 simulated matches〔2026-11-12-daily#11〕 | Few heroes in the first version because tokens are too expensive, no online multiplayer for now; no finished product as of November 12〔2026-11-12-daily#11〕 |

## Core issues

### AI can write the code, but only humans can judge whether it's fun

Several members made the same point from different angles: AI can write code and run automated acceptance tests, but fun and game feel have to be decided by people. "AI can't 'find it fun' on the user's behalf"〔2026-04-23-daily#13〕〔2026-05-05-daily#1〕.

- **Layered testing**: One member splits acceptance into three layers: the semantic layer relies on humans, the config and conventions layer can be automated, and the gameplay experience layer can only be judged by humans〔2026-05-05-daily#1〕.
- **Graphical interaction is hard to test**: One member said pure code-level testing is doable, but anything involving graphical interaction gets messy, and the hardest part is tuning for fun〔2026-04-23-daily#13〕. Another member mentioned that some teams already use VLMs for smoke tests and black-box testing, at a fairly high cost〔2026-04-23-daily#13〕.
- **Game feel**: One member wanted AI to make a KartRider-style game, to see how it would handle "something like game feel that can't be tokenized"〔2026-11-12-daily#11〕.
- **Confirmed by a shipped game**: The producer of Qunxia Zhuan: Survivors said he settled the gameplay, balance, and feel over hundreds or thousands of playtests〔2026-11-01-daily#10〕.
- **The barrel metaphor** (December): One member thinks basic engineering is now "no problem at all", but polishing a demo until it's "great" still takes a lot of human decisions. Picture a barrel with a dozen or so staves: tokens can lengthen most of them, but a few still depend on people〔2026-12-12-daily#7〕. Another member added that fun comes from polish and from trade-offs shaped by personal taste, that is, the game's identity〔2026-12-12-daily#7〕.

### 3D art, rigging, and animation are the worst-hit areas

As of November, members had more than one failure with 3D characters and animation. The advice from members who know games was to use skeletons, IK, or off-the-shelf solutions, rather than making the model brute-force the problem from physics and math〔2026-11-05-daily#3〕.

- **Character modeling**: Astra's 2D concept art was very good, but once rendered as 3D in Godot the face came out flat, and several rounds of fixes didn't help. Another member tried [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) instead, using Blender for procedural modeling on top of CC0 base meshes, with GLB export; two members called it "really strong"〔2026-10-17-daily#10〕. A car that yet another member had AI build came out crude〔2026-10-17-daily#10〕.
- **Clipping and poses**: Astra spent a full day fixing clipping on a fishing reel and twisted the character's fingers into a pretzel. Another member asked for a character climbing stairs to look "a bit more natural", and the model got stuck correcting poses for days. Yet another member's 3D model ran for several hours before the AI said it couldn't fix it〔2026-11-05-daily#3〕.
- **Steps that still depend on an artist's experience**: One member thinks the grunt work can already be handed to AI, but checking for deformation glitches when rigging, triangle distribution, and topology optimization still depend on experience, and even after watching tutorials he didn't know how to explain them to the AI〔2026-10-28-daily#12〕.
- **Astra 6.3's progress and sticking points in December**: One member used it to draw his own assets in Blender and build scenes in Unity, getting faces to what he called "World of Warcraft quality"; given the same demo and prompt, [Gemini 4]({{ '/wiki/gemini/' | relative_url }}) Neon's graphics "dropped from 2000 to 1990"〔2026-12-15-daily#5〕. But 12 hours of nonstop rigging optimization only reached "barely acceptable", "much harder than sculpting the face"〔2026-12-15-daily#5〕. The face it sculpted at first looked like a certain male celebrity, and it took him laying out the methods one by one to correct it: "it's often just one step short, and the person behind it has to point it out"〔2026-12-17-daily#2〕. He estimates each batch of characters needs at least 8 hours of continuous running, about the speed of a skilled 3D artist: good enough for games with a distant camera, but nowhere near enough for close-ups〔2026-12-16-daily#3〕.
- **The graphics hurdle**: After another 12-hour run adding materials and effects, the same member said the scene had "finally made it to 2004". He sees Crysis (2007) as the dividing line, and thinks reaching that level may only be possible with Unreal Engine〔2026-12-17-daily#2〕.

### Remaking old games: assets can be extracted, behavior needs dynamic reverse engineering

One member had Astra rewrite Chronicle of Amadis, a 2002 tactics RPG, in Unity: maps, character portraits, and dialogue came from the original game, the logic was rewritten in C#, and damage numbers and enemy AI were rebuilt from scratch〔2026-11-15-daily#4〕.

- **The fast part**: The first validation step took 9 minutes 49 seconds, and both routes of Chapter 1 could be played to the end after 30 minutes 36 seconds, with save/load and fail conditions self-tested〔2026-11-15-daily#4〕.
- **Where it got stuck**: Layered animation compositing and audio sync had problems. Another member explained that some behavior only shows up through dynamic reverse engineering〔2026-11-15-daily#4〕.
- **Result**: By the next day it was playable through Chapter 5, the 200 HP retreat threshold had been checked against the original Windows program, and dialogue triggers were restored following the original game's flags〔2026-11-16-daily#12〕. On the third day he said the whole game had been rebuilt, with the agent playing through levels itself to iterate〔2026-11-17-daily#11〕.

### Video world models: they handle rendering, not rules

Both approaches shared in the group separate game logic from frame generation〔2026-05-23-daily#11〕〔2026-10-16-daily#8〕.

| Approach | How it works | Limitations |
|---|---|---|
| Roblox Game Cartridge (May) | A 14-billion-parameter video world model produces frames at 24fps, a Luau state machine handles logic, and a VLM handles visual triggers〔2026-05-23-daily#11〕 | Pure generation has no health, quests, or win/lose conditions: "a beautiful wilderness, not a game"〔2026-05-23-daily#11〕 |
| Matrix-Game 4.0 (open-sourced in October) | The engine holds state and physics, and the video model renders low-poly frames into detailed ones; about 5 billion parameters per scene〔2026-10-16-daily#8〕 | Only works with its bundled scenes, and long sessions drift; the README doesn't give frame rates on a 5090〔2026-10-16-daily#8〕 |

An LLM tabletop RPG design that one member worked out with [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) in July follows the same idea: the AI interprets player input and breaks it into standardized actions, a rules engine runs the d20 checks, and only validated changes are written into the world state〔2026-07-11-daily#19〕.

## Debates and disagreements

### Is AI game-making something new, or just smoke and mirrors?

- **The critics**: One member argued that these people aren't using advanced models to do things that were impossible before; instead they spend all day building follower accounts, "running worse graphics than Half-Life 2 on a 5090 and feeling smug about it"〔2026-11-12-daily#11〕. He also shared a Weibo post saying indie developers who use AI to copy games either get no players or can't copy them convincingly〔2026-11-06-daily#9〕.
- **The response**: "The people using advanced models to do things that were impossible before are already busy with their startups"〔2026-11-12-daily#11〕. Another member cited Qunxia Zhuan: Survivors as a counterexample, saying its creator made it alone with AI and it's a lot of fun〔2026-11-06-daily#9〕.

### Once the barrier is gone, will small games get buried? (December)

- **Worried about being buried**: One member worries that low-budget games will be buried under "countless games that seem to look better (but aren't necessarily more fun)", making positioning "more important than ever"; at the same time he looks forward to projects that once couldn't raise the money or team now becoming possible〔2026-12-12-daily#7〕.
- **Indie was always hard for other reasons**: Another member thinks every carefully polished game has its own small community; the hard part of indie games was never development, and the gap in quality is very obvious〔2026-12-12-daily#7〕.
- **AAA costs won't come down**: The same member thinks having a model sculpt models bit by bit burns a huge number of tokens, "better to just outsource it to the guys in Eastern Europe", and the manpower for repeated playthroughs and polish late in development can't be saved either〔2026-12-12-daily#7〕. Another member thinks a stable small PvP game beats volume-driven PvE, and AAA will become true works of art〔2026-12-12-daily#7〕.
- **Why [OpenAI]({{ '/wiki/openai/' | relative_url }}) is betting on games**: One member's explanation is that in the future the only software made for people will be games; most other software will be used by agents, and model vendors can build all of it themselves〔2026-12-12-daily#7〕.

### Do "images + video" count as a game?

- **A demo, not a game**: In April, an article about making a "3D game" with GPT-Image-2 plus a video model was called clickbait by members: "being able to make a gameplay demo doesn't make it a game"〔2026-04-22-daily#13〕.
- **A different framing**: Another member called it a "3D visual interactive novel" and saw no need to jump straight to a 3D game〔2026-04-22-daily#13〕.

### Do people still need to learn 3D art?

- **Worry about a skills gap**: One member worried that some mistakes will no longer get made, so the abilities that come from making them won't develop〔2026-10-28-daily#12〕.
- **Separate learning, doing, and using**: Another member broke the question into whether to learn it, whether to do it, and whether to use it, and pointed out that rigging and topology optimization still rely on an artist's experience; the more precise the requirements, the more review and intervention are needed〔2026-10-28-daily#12〕.
- **No need to learn everything**: A third member thinks AI already handles graphics performance optimization well; artists need to know which questions to ask, and the human value lies in setting the problem〔2026-10-28-daily#12〕.

## Practical tips

- **Feed examples before making mods**: Before starting, download 2–3 existing mods and have the AI analyze them; after finishing each mod, refresh AGENTS.md and the mistakes log layer by layer (May, one member)〔2026-05-05-daily#1〕.
- **Turn acceptance scenarios into reusable test cases**: Automate building the setup and wrap-up scenarios, and consolidate the test cases so they can be reused〔2026-05-05-daily#1〕.
- **Give the agent a loop where it can see the screen itself**: Ji Mao has built-in ready/error flags and a performance test mode that flies a fixed route; the teardown concluded these are acceptance hooks for the agent to run on its own in a headless browser〔2026-11-10-daily#1〕. For Godot projects, you can hook up Godot-MCP so Codex can debug by itself〔2026-04-24-daily#3〕.
- **Have the model find open-source asset libraries**: K3 and Fable both found the same open-source asset library, and members were pleasantly surprised by the results〔2026-07-17-daily#6〕.
- **Use existing solutions for animation problems instead of making a wish**: For things like climbing stairs or hands clipping, members suggested skeletons + IK, Unreal's ready-made neural networks for poses on different terrain, or having an artist hand-tune the animation〔2026-11-05-daily#3〕.
- **Go procedural for 3D characters**: Claude Code + Blender + CC0 base meshes proved more usable than asking a model to output 3D directly (October, one case)〔2026-10-17-daily#10〕.
- **Write down the errors your domain can't tolerate**: One member's conclusion was that every domain has its own list of tolerable and intolerable errors, and writing that list out for the model is the most effective approach〔2026-11-05-daily#3〕.
- **Persistent mode plus quality demands only**: In December, one member's prompt for the mecha RTS listed no specific features; it only asked the model to check its own work, raise its quality bar, and not stop until done, with persistent mode turned on〔2026-12-12-daily#5〕.
- **Consolidate what you taught it into a skill**: The member building 3D characters saved the methods he had given along the way as a skill, aiming to get finished characters from just a few screenshots, and had it build another character following the skill to test whether the process works end to end (December)〔2026-12-16-daily#3〕〔2026-12-17-daily#2〕.
- **Use existing pipelines for realistic faces**: One member thinks there's no need for Astra to sculpt faces from scratch, since Unreal Engine already has facial muscle models and Astra only needs to assemble the pipeline; another member first generates the character with MetaHuman, adjusts it against three-view drawings, then does keyframes (December)〔2026-12-17-daily#3〕. For motion reference, you can also generate clips with Kling first, then have Astra do the skeleton and rigging〔2026-12-15-daily#5〕.
- **Unity WebGL has a low ceiling**: On December 16 one member was still recommending compiling Unity straight to the web; the next day, after playing with it for a few days, he changed his mind, said WebGL is "just for fun", and switched to native rendering and HDRP〔2026-12-16-daily#3〕〔2026-12-17-daily#2〕.
- **Remakes of copyrighted works get turned into originals**: Asked to make an SLG following the plot of JoJo's Bizarre Adventure Part 3, Astra said it couldn't directly copy the characters and story without original material provided by the user, and designed a campaign with original characters instead (December)〔2026-12-12-daily#5〕.

## Timeline

| Month | Key developments |
|---|---|
| 2026-04 | Members show game MVPs built with Codex and with GPT-Image-2 + Kling〔2026-04-22-daily#13〕 |
| 2026-05 | Roblox publishes its Game Cartridge architecture〔2026-05-23-daily#11〕 |
| 2026-07 | Kimi K3 sets off "one-prompt game" comparisons and Slay the Warlords〔2026-07-17-daily#6〕〔2026-07-18-daily#7〕 |
| 2026-09 | Meta releases Horizon Create / Studio, which generates games with levels and online multiplayer from text; Unity's stock fell as much as 6.9% at one point〔2026-09-25-daily#5〕 |
| 2026-10 | Matrix-Game 4.0 open-sourced; 3D character modeling failures and the Blender route〔2026-10-16-daily#8〕〔2026-10-17-daily#10〕 |
| 2026-11 | Ji Mao single-file 3D game; full remake of Chronicle of Amadis〔2026-11-10-daily#1〕〔2026-11-17-daily#11〕 |
| 2026-12 | Members focus on making games with Astra 6.3: a mecha RTS straight from a single prompt, and single runs of 12–24 hours to build 3D maps and characters〔2026-12-12-daily#5〕〔2026-12-16-daily#3〕 |
