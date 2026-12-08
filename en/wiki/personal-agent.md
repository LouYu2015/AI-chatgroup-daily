---
layout: wiki
title: Personal Agents
wiki_id: personal-agent
kind: concept
updated: 2026-11-27
permalink: /wiki/personal-agent/
---

In the group, a personal agent (also called a PA, a personal assistant, or a "board secretary") means an agent that handles one person's everyday affairs: email, calendar, travel, shopping, bookkeeping, health data and the like. That covers both setups members built themselves on [Codex]({{ '/wiki/codex/' | relative_url }}), [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) or [OpenCode]({{ '/wiki/opencode/' | relative_url }}), and ready-made products such as Muse, dots, Instinct, [Grok]({{ '/wiki/grok/' | relative_url }}) Bot and Claude Duet. In an April digest, one member argued that Xiaolongxia (小龙虾, "crayfish", a viral AI agent product) was the first time an agent became a private thing you could "own"; another added that it was not simple to install and had plenty of friction, but some non-programmers really could use it, and it had scheduled tasks and proactive push notifications〔2026-04-29-daily#2〕. From August on, products like Instinct, Muse, dots and Claude Duet entered the discussion one after another〔2026-08-31-daily#9〕〔2026-09-22-daily#15〕〔2026-09-29-daily#3〕〔2026-10-22-daily#1〕, and the conversation shifted from "what can it do" to "build your own or use a product" and "how proactive should it be". From late September to early October, several members who had built their own felt the ready-made products gave them no new use cases〔2026-09-30-daily#10〕〔2026-10-01-daily#6〕; by November, one member had switched to using Grok Bot as a "board secretary" that hands out work to agents on their own machine〔2026-11-03-daily#1〕. As of November 2026, training a board secretary that proactively dispatches work is still an open problem: either it does nothing unprompted, or it sends so many notifications that they get ignored〔2026-11-18-daily#7〕〔2026-11-27-daily#5〕.

| Item | Details |
|---|---|
| What the group uses it for | Replying to email, watching itineraries, price-hunting for deals, bookkeeping, linking health data with the calendar, handing work to coding agents; see the use-case table below |
| Base for self-built setups | A computer left on 24 hours a day + Codex / Claude Code / OpenCode + scheduled tasks and a context repository〔2026-09-30-daily#10〕〔2026-10-24-daily#2〕〔2026-09-09-daily#8〕〔2026-11-03-daily#1〕 |
| Ready-made products | From late September to early October several members found dots unpolished, while Muse felt smoother〔2026-09-30-daily#10〕〔2026-10-01-daily#6〕 |
| Main problems | Proactivity fails in both directions; context pollution〔2026-10-27-daily#2〕; one article argued that agents can't see what happens offline or on your phone〔2026-11-22-daily#4〕 |
| Privacy and security | Anything that can read your inbox can intercept 2FA codes; no agreement on how much personal information should go into memory〔2026-09-26-daily#2〕〔2026-11-18-daily#6〕 |

## Core questions

### What members' personal assistants actually do

Bottom line: the uses are all concrete, and most are one or two members' personal setups. What they share is "scheduled scans + drafts or reminders, with the human doing only the last step".

| Scenario | How it works (one member each) | Tools |
|---|---|---|
| Handling notification emails | For emails about changes to user agreements, the AI researches, writes a draft and saves it in Outlook, and the member clicks send. Less hassle than six months earlier, when they pasted things into Manus by hand〔2026-06-01-daily#20〕 | Not stated |
| Health × calendar | Wearable data hooked up to Google Calendar, pulled automatically every day into daily and weekly reports that analyze which calendar events cause physiological stress; connecting it took only five minutes〔2026-06-14-daily#6〕 | Garmin data + [Lao Ya Tang]({{ '/wiki/lao-ya-tang/' | relative_url }}) |
| Travel checks | Itineraries live in a folder; as departure approaches, a full scan runs every day or even every half day. It once spotted a typhoon in advance and found the airline's rebooking policy〔2026-08-14-daily#9〕 | OpenCode [skill]({{ '/wiki/skill/' | relative_url }}) + a background-process-management skill |
| Stock trading, email, buying clothes | Codex is the main entry point; a skill has Claude Code search for this season's clothes and compile them into an HTML page〔2026-09-09-daily#8〕 | Codex, Claude Code |
| Bookkeeping, going out | Claude Code automatically downloads bank statements and enters them into a bookkeeping app; the heartbeat message includes traffic conditions and restaurant suggestions for the next calendar event. The cost is keeping the computer on all the time〔2026-09-09-daily#8〕 | Claude Code + Google Maps API |
| Price-hunting for deals | Had Muse comb the major e-commerce sites for discounted pre-built computers, planning to add a scheduled task to keep hunting〔2026-10-07-daily#6〕 | Muse |
| Rescuing missed emails | A dot fished a real customer's after-sales email out of the spam folder and flagged it for follow-up〔2026-10-08-daily#3〕 | dots |
| Daily to-dos | 10 scheduled tasks a day: a visual diary, a health briefing, AI news research sent by email, reminder emails waiting for his go-ahead, and so on; it also writes his daily report〔2026-10-24-daily#2〕 | OpenCode + a background-process-management skill |
| Handing work to coding agents | Grok Bot only takes in and assigns tasks; sub-agents bound to the local CLI and repository directory do the work〔2026-11-03-daily#1〕 | Grok Bot + Codex / [Cursor]({{ '/wiki/cursor/' | relative_url }}) / [Gemini]({{ '/wiki/gemini/' | relative_url }}) / [Opus]({{ '/wiki/claude-opus/' | relative_url }}) |

Writing tasks are the exception: one member said Codex is stuffed with so much tool context that its prose comes out sounding technical, so drafts still have to go back to [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) for polishing〔2026-09-09-daily#8〕.

### Build your own or use a ready-made product

Bottom line: in the discussions from late September to early October, several heavy users felt the ready-made products offered them nothing new, and that their value lies in lowering the barrier for ordinary users〔2026-09-30-daily#10〕〔2026-10-01-daily#6〕. In November, a member who had previously not seen the point of such products ended up using Grok Bot as a board secretary〔2026-11-03-daily#1〕.

- **The case for building your own**: one member said their Mac stays on 24 hours a day and they operate Codex remotely, which does "exactly the same thing" as a dot; another agreed, saying they already have persistent specs and evals locally〔2026-09-30-daily#10〕. Another member argued that these products' value is bringing the capability to a wider audience, and that this audience is "a million people worldwide at most"〔2026-10-01-daily#6〕.
- **Products win on experience**: one member found that the tools they had hacked together couldn't match Muse on ease of use: both the asynchronous mailbox they built and a separate app they wrote were called slow and hard to use by the people around them〔2026-09-22-daily#15〕〔2026-10-01-daily#6〕.
- **The board-secretary compromise**: in November @Calm Elk had Grok Bot act only as a "board secretary", while sub-agents run on his own machine with his own tokens and read his context repository before each job. A week in, his verdict was "it's just so good". Asked how this differed from running a machine himself, he answered that it "gives me a board secretary I like"〔2026-11-03-daily#1〕.

How each product was rated in the group (all personal impressions at the time):

| Product | What the group said | When |
|---|---|---|
| Muse | Smooth experience, broad permissions, can add skills, comes with a free VPS, but gives less control than building your own〔2026-10-01-daily#6〕〔2026-10-07-daily#6〕 | October |
| dots ([OpenAI]({{ '/wiki/openai/' | relative_url }})) | Good with spoken Chinese; can only attach to one computer, and its cloud computer can't connect to WeChat〔2026-09-29-daily#3〕; several members found it unpolished, and two called it outright the worst〔2026-09-30-daily#10〕〔2026-10-01-daily#6〕 | Late September–October |
| Instinct | In a pure calendar setting it handles complex matters and can catch double-bookings; overly sensitive, asking follow-up questions about a single bank transfer〔2026-09-05-daily#12〕 | September |
| Grok Bot | Works well as a board secretary〔2026-11-03-daily#1〕; one member warned that it burns through tokens fast〔2026-11-18-daily#7〕 | November |
| Claude Duet | Newly announced in late October, still behind a waitlist; the group's first reaction was fear of account bans〔2026-10-22-daily#1〕 | October |
| WorkBuddy | In July three members recommended it for elderly relatives' everyday tasks〔2026-07-08-daily#11〕 | July |

### Proactivity: does nothing unless nudged, ignored when it nudges too much

Bottom line: members want an assistant that follows up on its own, but what they build swings between the two extremes, and as of November there was no agreed solution.

- **Wanting proactivity**: @80-HD argued that the difference between Grok Bot and remotely connecting to his own computer lies exactly in the entry point and proactivity: "just make a supersession with a resident process"〔2026-10-24-daily#2〕. Scenarios members suggested included nagging you to book hotels and flights, sending training material every day for check-ins, and a daily review〔2026-10-24-daily#2〕.
- **Once built, it gets out of hand**: on October 26 @80-HD built a local secretary that could see and take over real sessions〔2026-10-26-daily#3〕; the very next day, because of context pollution and the secretary "doing random work", he was ready to fall back to a daemon that only nags〔2026-10-27-daily#2〕. In November his board secretary sent over a hundred notifications a day, misclassified emails, and used his API key to run gpt-4 mini, spending ¥10〔2026-11-03-daily#3〕; later, every time he opened it there were 20-plus items waiting for his sign-off, and there were so many push notifications that he learned to ignore them〔2026-11-18-daily#7〕.
- **Products are no different**: in late September one member's dot never spoke up on its own and admitted it had been "too conservative"〔2026-09-30-daily#13〕; in late November another member said his dot "isn't proactive where it should be, and is ridiculously eager where it shouldn't be". It had pushed him a paid side gig〔2026-11-27-daily#5〕.
- **It can't see how things end**: an article @80-HD shared in November argued that personal agents can't see web receipts, text messages on your phone, or what happens offline, so users end up reporting to them every day; the problem is that the agent insists on driving every item through to "done"〔2026-11-22-daily#4〕.

### For non-technical family members

Bottom line: handing a self-built system to family gets stuck on observability, rollback and ease of use; members' advice is to just use a simple entry point.

- **Automatic updates need to be reviewable**: one member pointed out that Lao Ya Tang uses cron to update memory, rules and skills automatically. For your own use you can skip checking them, but for a team, clients or family you need review, observability and rollback〔2026-07-26-daily#8〕.
- **The bar for handling it**: one member said using Lao Ya Tang feels like "buying two pounds of loose Lego by weight". When asked, they recommend Codex, whose setup is simpler than Hermes's〔2026-07-26-daily#8〕.
- **Hosted options**: one member built a hosted setup for non-technical users, who only need to enter an IP address and port〔2026-07-26-daily#8〕.
- **WeChat as the entry point**: one member was already thinking in July about connecting his elderly relatives through WeChat〔2026-07-08-daily#11〕; in September, when someone's self-built app was called hard to use, his advice was a single word: WeChat〔2026-09-22-daily#15〕.

### Privacy and security

Bottom line: the most concrete risk is "it can read your inbox", followed by how much personal information goes into memory; the group clearly disagrees on letting the agent judge for itself what is private (see Debates below).

- **Reading email = intercepting verification codes**: a tweet in September said a heavy Muse user had linked his email and social accounts to Muse. After the Muse account was stolen, the attacker used it to read his email and intercept 2FA codes, compromised one platform after another, and ran up charges on his bank card. A member's comment: "if it can read your email, there really is no fix"〔2026-09-26-daily#2〕.
- **Products overstepping**: Instinct's early testers reported it sending emails without confirmation and continuing to read their inbox after permissions were revoked〔2026-08-31-daily#9〕.
- **Uploading screenshots**: screen-watching agents upload screenshots to remote models. One open-source project recommends connecting only to a local LLM and restricting the agent to reading and writing a designated folder〔2026-09-17-daily#4〕. By watching the screen alone, such agents may also piece together a user's account IDs across different apps〔2026-09-15-daily#14〕.
- **Local storage is not local processing**: an open-source set of skills for picking games and books stores preferences in readable local files and asks for no passwords or cookies, but its README explicitly notes that the data still passes through the model provider〔2026-11-27-daily#7〕.
- **Approval boundaries**: Claude Duet is designed to read email and draft replies on its own, while payments, signing documents and deletions need human approval, and it can't see passwords or login tokens〔2026-10-22-daily#1〕. One member's testing found that a dot refused to compare prices and buy wine or fill in government forms, while Instinct just went ahead and did them〔2026-09-30-daily#10〕.
- **Account region risk**: on the day Duet launched, one member worried that after moving their business onto it, a single trip to China could get the whole account banned〔2026-10-22-daily#1〕; see [Claude account bans]({{ '/wiki/claude-ban/' | relative_url }}).

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| $250M / $2.5B | Instinct's Series B raise / valuation; still invite-only | August | 〔2026-08-31-daily#9〕 |
| 4,000+ | Number of apps dots can connect to; according to OpenAI's Tibo, a dot's own work doesn't count against usage | Late September | 〔2026-09-29-daily#3〕 |
| 6,000+ | Number of connectors and plugins available to Claude Duet; it checks the account every few hours | October | 〔2026-10-22-daily#1〕 |
| At least $5–10/month | One member's estimate of the monthly VM cost for this kind of agent; another argued the products must be oversold | October | 〔2026-10-01-daily#6〕 |
| Over a hundred a day | Notification volume from one member's board secretary under the instruction "tell me if anything comes up" | November | 〔2026-11-03-daily#3〕 |
| 3 a day | Another member only receives their board secretary's email reports | November | 〔2026-11-03-daily#3〕 |

## Debates and disagreements

### Can the agent decide for itself what is private

- **Hand it to the agent and fix the rules when it errs**: @Steady Dolphin's rules spell out what to redact, and transcripts automatically replace private matters with "time slot X: private, omitted". He argues for treating the agent as a project DRI: "you can't handhold this thing forever". Another member saw this as a skill-level matter: when it gets something wrong, let it fix its own skill〔2026-11-18-daily#6〕.
- **Not trusting the model**: @Open-minded Grizzly felt a personal agent is fine, but letting a team or business agent manage permissions itself is "still not quite there", and would rather have a CI/CD-style pipeline; @Big Fat Blue Fish argued that how far you can let go is capped by model capability: "it's not like you can let go just because you want to"〔2026-11-18-daily#6〕.

### Does personalizing health data mean anything

- **It does**: @Steady Dolphin argued the difference is in deep customization: only with complete personal context can you do meaningful analysis〔2026-06-14-daily#6〕.
- **Skeptics**: @Attentive Owl argued that one person's data is too noisy; even a lifetime of it can't tell you how a given habit affects you. And even when given advice, people may not follow it. Big companies all want to do this, but "nobody can do it well"〔2026-06-14-daily#6〕.

### Should personal agents talk to each other

- **Optimists**: one member imagined personal agents negotiating with merchants' agents and browsing websites on people's behalf; another laid out a path: first get the general public using agents, and agent requests will force apps to offer native interfaces〔2026-10-07-daily#6〕.
- **Skeptics**: one member felt having agents on both ends is somewhat inefficient and that the business case hasn't appeared yet; another argued that taking humans out is inherently at odds with commerce itself〔2026-10-07-daily#6〕. To the idea of dots collaborating with each other, @80-HD's response was "just have the bots email each other"〔2026-09-30-daily#10〕.

## Practical tips

- **The board secretary only assigns work; local sub-agents do it**: name sub-agents by "machine-tool-model-tier", explain the division of labor once, then dispatch by task type; bind sub-agents to the repository root so they inherit the context repository〔2026-11-03-daily#1〕.
- **Give it escalation rules**: try to solve things itself first, and only come to the human for what it can't solve, what is high-stakes, or what it hasn't handled before; bundle reports into a few emails a day〔2026-11-03-daily#3〕.
- **Report less, track less**: replace chat-style reports with one-click buttons, track only things with hard consequences, and let overdue items end by default and be archived silently〔2026-11-22-daily#4〕.
- **Summarize in documents, not a ticketing interface**: one member's notification center turned into Jira, and he felt documents are better, "like an emperor signing off on memorials"〔2026-11-22-daily#4〕; another member is building a scheduling tool centered on a Google Doc, where the pitfalls are unstable model switching and heavy usage〔2026-11-22-daily#4〕.
- **Use it as a session dispatcher**: have the agent find a session from a week ago, unarchive it and add new requirements, so you don't have to explain everything from scratch〔2026-10-24-daily#2〕.
- **Keep redundancy**: use Codex to fix the other agent setup's connections, and vice versa; "you must have redundancy"〔2026-10-08-daily#3〕.
- **Don't expect too much from automatic memory updates**: one member didn't find them especially useful and switched to updating only when needed; two others found the daily observations the most useful part〔2026-07-26-daily#8〕. See also [Agent memory]({{ '/wiki/agent-memory/' | relative_url }}) and [Context Infrastructure]({{ '/wiki/context-infrastructure/' | relative_url }}).

## Timeline

| Month | Main changes |
|---|---|
| 2026-04 | Xiaolongxia seen as the first time agents became "private"〔2026-04-29-daily#2〕 |
| 2026-06 | Members plug health data and calendars into their own context systems〔2026-06-14-daily#6〕 |
| 2026-07 | Discussion turns to deploying for family: reviewable, reversible, easy to use〔2026-07-08-daily#11〕〔2026-07-26-daily#8〕 |
| 2026-08 | Instinct valued at $2.5B while still in closed beta〔2026-08-31-daily#9〕 |
| 2026-09 | A Muse user's stolen account leads to a chain of compromises〔2026-09-26-daily#2〕; OpenAI releases dots〔2026-09-29-daily#3〕 |
| 2026-10 | The "build vs. buy" debate〔2026-10-01-daily#6〕; Claude Duet announced〔2026-10-22-daily#1〕; one member's self-built secretary is about to be rolled back over context pollution〔2026-10-27-daily#2〕 |
| 2026-11 | A member shares their setup using Grok Bot as a board secretary〔2026-11-03-daily#1〕; focus shifts to notification overload and handling private information〔2026-11-18-daily#6〕〔2026-11-18-daily#7〕 |
