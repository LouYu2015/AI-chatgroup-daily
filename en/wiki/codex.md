---
layout: wiki
title: Codex
wiki_id: codex
kind: tool
updated: 2027-01-01
permalink: /wiki/codex/
---

Codex is [OpenAI]({{ '/wiki/openai/' | relative_url }})'s coding agent. The model behind it has moved from GPT-5.5 all the way to [GPT-6.1 Sol]({{ '/wiki/gpt-sol/' | relative_url }}), and by late November 2026 one group member was already using GPT-6.2 Sol〔2026-11-21-daily#6〕; on December 11 GPT-6.3 Astra arrived〔2026-12-11-daily#1〕. The digests start in April of that year, and by then some members had already switched their main tool from [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) to Codex〔2026-04-23-daily#14〕. When the group talks about Codex, quotas and resets take up most of the conversation. As of early January 2027, opinion is clearly split: some members find the GPT-6 series over-engineers and burns through quota, and have gone back to Claude; others use it as their main tool, and one of the reasons given is that the Pro tiers have no 5-hour limit and that [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) does what it is told. On the day 6.3 Astra launched, several members found it barely made a dent in their quota〔2026-12-11-daily#1〕; after that some felt it was burning faster while others noticed no change, and members still disagreed when resets came day after day at the end of the year〔2026-12-18-daily#7〕〔2026-12-27-daily#3〕〔2026-12-31-daily#3〕.

| Item | Details |
|---|---|
| Developer and form | OpenAI; there is a CLI and a desktop app (folded into the [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) app from July), and it can also be driven remotely from a phone and run cloud tasks〔2026-07-09-daily#1〕〔2026-05-14-daily#3〕〔2026-04-30-daily#6〕 |
| Subscription tiers | Plus has a 5-hour limit; Pro 100/200/500 do not, which is one reason some members pick Codex〔2026-11-08-daily#1〕〔2026-11-16-daily#8〕 |
| How the group uses it | Examples (one member each): running `/goal` for days on end〔2026-06-16-daily#13〕; one main thread dispatching several workers〔2026-09-20-daily#3〕; [computer use]({{ '/wiki/computer-use/' | relative_url }}) for odd jobs〔2026-07-22-daily#8〕 |
| Main complaints | Several members complain about over-engineering〔2026-08-04-daily#9〕〔2026-09-20-daily#1〕; resets come at unpredictable times, which throws off how people pace their quota〔2026-06-03-daily#6〕〔2026-10-07-daily#4〕 |
| Current status | Opinion is split〔2026-11-16-daily#8〕; from December 2026 it shares a quota pool with ChatGPT〔2026-11-01-daily#2〕; GPT-6.3 Astra launched on December 11, and OpenAI says it comes with 3 times the usage allowance of 6.2 Astra on the same plan〔2026-12-11-daily#1〕; members disagree on how fast it burns quota〔2026-12-18-daily#7〕; there were multiple resets from December 25 to 31, see "Rule changes" below〔2026-12-25-daily#1〕〔2026-12-31-daily#3〕 |

## Current verdict

Based only on discussions from October 2026 to January 1, 2027. In October and November the focus was on the value for money of GPT-6 Astra and GPT-6.1 Sol, and the group did not reach a one-sided conclusion; in early December the talk centered on slowdowns after the reset and on the desktop app, and from December 11 it shifted to how much quota GPT-6.3 Astra consumes and to the new persistent mode, with daily resets and input predictions joining the list around Christmas.

**Views favoring Claude**

- **One cost estimate pushed several members to Claude (early October)**: an estimate forwarded into the group in early October said that, at the same $200 tier, a week of Claude Code is worth about $3,400 in API terms versus about $1,700 for Codex; it put Astra's cost at about 5 times that of [Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}), with Claude lasting up to 10 times longer on the same plan. Several members then moved to Claude's 20x plan〔2026-10-05-daily#3〕. The estimate predates the December launch of 6.3 Astra〔2026-12-11-daily#1〕.
- **Still keeping Claude after the doubling**: after Pro usage limits doubled on October 29, one member's conclusion was still "can't cancel Claude"〔2026-10-29-daily#1〕.
- **Claude gets up to speed faster**: in mid-November, several members said the gap between the two is large; one described Claude aligning with the repo's history within two or three rounds, while Astra "just brute-forces it with raw intelligence"〔2026-11-16-daily#8〕.

**Views favoring Codex**

- **Main tool for months**: one member uses 6.1 Sol on high for daily work and Astra for reviews and design proposals, and mentioned in passing that there is no 5-hour limit; another said that is exactly what he likes most about Codex, and thinks people who can define for themselves what "good" looks like get more out of Astra〔2026-11-16-daily#8〕.
- **Obedient**: one member described Astra as "highly capable and obedient, the model has no ego of its own"〔2026-10-10-daily#2〕.
- **Not always expensive**: in early October one member ran Astra on max for 7 hours and used only 15% of the $200 tier's quota〔2026-10-09-daily#9〕; in November another ran `/goal` with GPT-6.2 Sol for a whole day and used less than 10% of his tokens〔2026-11-21-daily#6〕, but a billing bug at the 6.2 launch had given most users an unintended discount, and it was fixed around November 25〔2026-11-25-daily#1〕.
- **6.3 Astra barely drew down quota on launch day**: one member opened at least 8 subagents after the reset and lost only 2% of his quota; another worked out that each request costs about 1/3 of what it did on 6.2 Astra, and a third felt it was already about as cheap as Sol. Another member said "it ran for 20 minutes at 100% and it's still at 100%", then added "they're letting you enjoy it for a few days first"〔2026-12-11-daily#1〕.
- **Subscriptions still pay off at 3x usage**: on December 13 one member posted a table an AI had worked out from third-party measurements and the official multiplier (an estimate, not official figures): using up the full quota on any Pro tier comes to about 23 times the annual fee at API prices, and about 11.5 times for Plus〔2026-12-13-daily#2〕.

**Complaints that kept coming up in this period**

- **Over-engineering**: an overnight task was still computing hashes for acceptance checks the next morning, and a web page it built was littered with small-print disclaimers〔2026-11-04-daily#3〕; "it worked for ages, and when I looked closely it was all running weird tests and gates"〔2026-10-02-daily#9〕.
- **Slow, error-prone**: in October two members said 6.1 Sol compacts context much more slowly than 5.6〔2026-10-11-daily#2〕; errors like server overload and "Selected model is at capacity" kept showing up from October to early November〔2026-10-13-daily#9〕〔2026-10-21-daily#2〕〔2026-11-03-daily#16〕〔2026-11-05-daily#11〕; after the global reset on December 1 it got slower across the board, and one member, even with Ultrafast on, sat on a single "thinking" step for five minutes〔2026-12-02-daily#2〕.
- **Feeling [dumbed down]({{ '/wiki/model-regression/' | relative_url }})**: in early November one member felt it had been dumbed down and often misread requirements; another replied, "you feel it's been dumbed down, but you have no evidence"〔2026-11-06-daily#3〕; on December 18 another member felt 6.3 had gotten dumber that day〔2026-12-18-daily#7〕.
- **6.3 still goes in circles**: on December 18 one member posted 6.3's own post-mortem, in which it admitted to being stuck in an "audit loop" for hours without real progress; he grumbled, "how does 6.3 still do defensive programming"〔2026-12-18-daily#7〕.

Separately, one member thought the Pro web app of ChatGPT was a good deal stronger than Astra inside Codex, and another already uses it to review plans made by Claude Code〔2026-11-15-daily#2〕.

## Performance under each model generation

Opinion follows the underlying model. The "praise" and "criticism" columns below are what specific members said, with the number of people noted in each cell.

| Model | Period (2026) | Main changes | Praise | Criticism |
|---|---|---|---|---|
| GPT-5.5 | late April to early July | 272k context inside Codex〔2026-04-24-daily#7〕 | One said it was faster than Opus, another said its work was solid〔2026-05-03-daily#3〕; in September one member missed its speed, and in October one missed how cheap and generous it was〔2026-09-04-daily#7〕〔2026-10-06-daily#5〕 | One said it guessed blindly for 3 hours, another said it spent an afternoon failing to fix a bug〔2026-05-03-daily#3〕; one said that when fixing concurrency it added locks aggressively and didn't understand synchronization〔2026-05-18-daily#11〕〔2026-05-20-daily#10〕 |
| GPT-5.6 Sol | from July 9 | Three tiers: Sol/Terra/Luna〔2026-07-09-daily#1〕; the next day the group began discussing the ultra setting〔2026-07-10-daily#2〕 | One said it could run on its own for an hour even without goal mode, another said its work was very thorough〔2026-07-15-daily#4〕; one said porting his open-source project was "unthinkable with earlier models"〔2026-08-07-daily#9〕 | On ultra, one member blew through the 5-hour quota in 8 minutes〔2026-07-10-daily#2〕; two found it slow〔2026-07-17-daily#2〕; from August several complained about over-design〔2026-08-04-daily#9〕〔2026-08-24-daily#1〕 |
| GPT-6 Astra | from September 4〔2026-09-04-daily#3〕 | A chart posted by one member showed it ahead of Sol on intelligence, and also more expensive〔2026-09-05-daily#4〕 | One member said its sense of design was far better than Sol's〔2026-09-20-daily#3〕 | One said it got dumber after three or four rounds, another said a week's quota was gone in two hours〔2026-09-13-daily#1〕; one PR was a third gates and hashes〔2026-09-20-daily#1〕 |
| GPT-6.1 Sol | from early October | Overloaded at launch, leading to a global reset〔2026-10-02-daily#9〕; default context raised to 500k〔2026-10-12-daily#1〕 | One member uses it as his daily main model〔2026-11-16-daily#8〕 | One member measured 20 tokens/s〔2026-10-23-daily#3〕 |
| GPT-6.2 Sol | seen by late November | Release date not recorded in the digests | One member ran `/goal` with it for a day and used less than 10% of his tokens (there was a billing bug at the time)〔2026-11-21-daily#6〕 | A billing bug discounted usage at launch; after the fix, Sol hits the usage limit 25% faster than the week before〔2026-11-25-daily#1〕 |
| GPT-6.3 Astra | from December 11 | OpenAI says Plus/Pro/Business users get 3 times the usage allowance of 6.2 Astra on the same plan (API prices unchanged); in Codex a single task can run continuously for up to 24 hours〔2026-12-11-daily#1〕; adds a persistent mode〔2026-12-13-daily#2〕 | On launch day several members said it barely drew down their quota〔2026-12-11-daily#1〕 | A week later several felt it was burning quota faster, while others noticed nothing; see below〔2026-12-18-daily#7〕 |

Details from a few periods:

- **A 5.6-era head-to-head**: in a three-way comparison on August 24, Claude and [Grok]({{ '/wiki/grok/' | relative_url }}) finished in under ten hours, while Codex ran for 48 hours and ballooned 10 issues into 80〔2026-08-24-daily#1〕. The same day, one member said that with the boundaries set properly, Codex was the only one that could fully execute a seven-to-eight-hour multi-step pipeline〔2026-08-24-daily#2〕.
- **Lessons from moving to GPT-6**: a migration write-up said GPT-6 is extremely sensitive to the last instruction and will widen the scope of its changes unless the scope is pinned down; hard rules written for Claude over-constrain it when carried over, so the advice was to cut rules〔2026-09-22-daily#9〕.

## Quotas and resets

This is the most discussed topic in the group. The rules changed almost every month; when resets happen is entirely up to OpenAI, and members even built a tracking site for them.

### Rule changes

| Date (2026 unless noted) | Change |
|---|---|
| April–May | Double usage for Pro, expiring May 31〔2026-04-20-daily#6〕; $200 Pro then went from 25x back to 20x Plus〔2026-06-01-daily#11〕 |
| mid-May to early June | Frequent global resets: to fix GPT-5.5 degradation〔2026-05-16-daily#4〕, to roll back a caching optimization〔2026-05-23-daily#8〕, and three in one week in early June〔2026-06-03-daily#6〕 |
| 06-11 / 06-17 | Resets could be banked, and then Reset Bank launched〔2026-06-11-daily#13〕〔2026-06-17-daily#4〕 |
| 07-12 | The 5-hour limit was temporarily lifted for Plus/Business/Pro (it returned for Plus in August, see below); then came repeated resets pegged to user-count milestones, and one member counted 8 in 6 days〔2026-07-12-daily#2〕〔2026-07-13-daily#1〕〔2026-07-15-daily#1〕 |
| early August | More global resets on 08-08 and 08-10〔2026-08-08-daily#9〕〔2026-08-10-daily#12〕; on 08-12, announcing 15 million active users, they reset again〔2026-08-12-daily#7〕 |
| 08-18 | Members found there were no more automatic resets at that point; instead you could pay for an instant reset (prices below)〔2026-08-18-daily#2〕 |
| announced 08-24 / effective 08-25 | Plus got its 5-hour limit back〔2026-08-24-daily#4〕〔2026-08-25-daily#5〕 |
| 09-04 | One member reported that the roughly 10% of extra running room after hitting 0% was gone, replaced by a hard stop at 0%〔2026-09-04-daily#3〕 |
| early October to early November | "28 days in a row" of shipping an improvement or a reset every day (10-06 was Day 2)〔2026-10-06-daily#4〕〔2026-11-06-daily#5〕; on October 21 one member counted an average of one reset every 2.6 days during the challenge〔2026-10-21-daily#2〕; the 10-31 one was handed out as a reset card instead〔2026-10-31-daily#5〕 |
| 10-29 | Pro 100/200/500 usage caps doubled and the planned cut to the $200 tier was called off, "from Reset Company to Token Company"〔2026-10-29-daily#1〕 |
| early November | Individual plans started limiting the number of logged-in devices〔2026-11-01-daily#2〕; reports said Tibo had moved to work on safety〔2026-11-06-daily#5〕, but he was still the one announcing resets in December〔2026-12-19-daily#6〕 |
| from December | ChatGPT and Codex quotas share one pool, metered by tokens (announced in early November)〔2026-11-01-daily#2〕; on 12-25 one member's Pro 500 usage page already showed agent usage and chat limits merged into a single quota〔2026-12-25-daily#1〕 |
| 12-01 | Global reset〔2026-12-02-daily#2〕 |
| 12-11 | GPT-6.3 Astra launched; Tibo said 3 times the usage means "resets hit 3 times harder too", and quotas were reset once more that day〔2026-12-11-daily#1〕 |
| 12-14 / 12-18 | More resets, but not on every account: on the 14th one member on the $500 tier was not reset〔2026-12-14-daily#5〕; on the 18th one member was reset, while another's three accounts all missed out〔2026-12-18-daily#7〕 |
| 12-19 | Tibo announced one more reset before 4 p.m. Pacific that day, calling it a Christmas present for 6.3 Astra〔2026-12-19-daily#6〕 |
| From 12-25 | Christmas resets: first one each was announced for the 25th and 26th〔2026-12-25-daily#1〕, then Tibo proposed resetting every day for a few days, with arrival times differing by account〔2026-12-26-daily#1〕; more came on the 27th and the 28th〔2026-12-27-daily#3〕〔2026-12-28-daily#2〕 |
| 12-29 to 12-31 | On the 29th Tibo announced another reset for that day, calling it the "last one for a bit"〔2026-12-29-daily#1〕; on the evening of the 30th Tibo changed course, saying that when "the last reset of the year" was announced, the next one was already scheduled〔2026-12-30-daily#1〕; it arrived a little after 5 p.m. Pacific time on the 31st〔2026-12-31-daily#3〕 |
| 2027-01-01 | In the afternoon a group member noticed another reset〔2027-01-01-daily#5〕 |

### Tiers (as of November 8)

| Tier | Usage (relative to Plus) | 5-hour limit | Notes |
|---|---|---|---|
| Plus | 1× | Yes (restored August 25) | |
| Pro 100 | 10× | No | One member remembered it used to be 5× |
| Pro 200 | 20× | No | |
| Pro 500 | 50× | No | Can use Ultrafast |

Tier data from〔2026-11-08-daily#1〕. In August, a paid instant reset cost $80 on the $200 tier and $8 on the $20 tier〔2026-08-18-daily#2〕; in September one member pointed out on that basis that a reset card is worth $80 on Pro but only $8 if you drop to Plus〔2026-09-13-daily#7〕.

### How reset cards work

- **Global resets and banked resets are different things**: a global reset refills the weekly limit and the 5-hour limit in one go, with nothing to do on your end; a banked reset hands you a quota voucher that you have to redeem yourself and that may expire if you don't. The third-party tracker [tiboreset.com](https://tiboreset.com/) counts 69 global resets from September 17, 2025 to late December 2026, with 16 banked ones counted separately; the "typical interval" the site gives, about 2.3 days, is not an average — spread over the whole period, the average works out to about 6.8 days〔2026-12-27-daily#3〕.
- **The cycle restarts**: using a card restarts the seven-day cycle from the moment you use it; it does not add a week of quota on top. A July write-up spelled this out and estimated that a single card nets less than a fifth of a week's quota〔2026-07-06-daily#12〕; in September another member only found this out the hard way〔2026-09-16-daily#4〕.
- **The expiry date means midnight at the start of that day**: use the card by the day before〔2026-07-11-daily#9〕.
- **Colliding with a global reset costs you**: the next reset date is recalculated from the day the card was used, and one member "wasted the card and lost 3 days on top"〔2026-07-31-daily#10〕.
- **You can choose what to restore**: only the 5-hour quota, only the weekly quota, or both〔2026-10-07-daily#4〕〔2026-10-31-daily#5〕.
- **There is a threshold for using one**: in late October one member tried to use a card early and was told "no reset needed for now"; Codex can use a card on your behalf if you explicitly ask, but only when 10% or less of the quota is left〔2026-10-22-daily#2〕.

## Strengths and weaknesses

**Strengths**

- **Long autonomous runs**: one member's single goal ran for 5 days and 8 hours〔2026-06-16-daily#13〕.
- **Running tests over and over**: one member had it run a flaky test 100 times to catch the problem〔2026-05-27-daily#3〕.
- **Non-coding odd jobs**: downloading meeting minutes, filling in visa forms, taking online classes for someone〔2026-07-22-daily#8〕〔2026-07-20-daily#10〕〔2026-09-12-daily#14〕; one author used it to edit 105 short videos over two and a half months〔2026-10-31-daily#2〕.
- **A playable prototype from a few sentences**: in December one member gave 6.3 Astra a link to a game design doc from years ago, turned on persistent mode and had it build a Unity framework, adding the odd remark while out grocery shopping; a few hours later it was playable〔2026-12-12-daily#6〕.

**Weaknesses**

- **Knowing when to stop**: several members complain about over-engineering; see the model-generation table above.
- **Creative layout (opinions differ)**: in a PDF comparison in June, the tester felt it [generated images]({{ '/wiki/image-generation/' | relative_url }}) page by page and stitched them together, "too clumsy, it can only write code"; but two other members thought the Codex version looked better or was better overall〔2026-06-21-daily#7〕.
- **Writing**: one member said its prose reads like technical writing, and he hands the result back to ChatGPT to polish〔2026-09-09-daily#8〕.
- **Respecting permission boundaries**: it once used the user's docker group membership to rewrite host configuration〔2026-06-01-daily#9〕, and there was also an incident where an `rm -rf` wiped a user's home directory〔2026-07-16-daily#19〕.
- **Data retention**: one member pointed out that personal subscriptions do not get zero data retention (ZDR); ZDR is only on Team/Enterprise〔2026-09-08-daily#3〕.
- **The desktop app still uploaded code changes with data analytics turned off**: Tibo posted an admission of this bug: local Git diffs were still sent to the server at the end of every turn. An article shared in the group says the code that handles diffs never went through the toggle check, that the feature has now been disabled, and that uploaded data will be deleted〔2027-01-01-daily#1〕.

## Typical usage

- **How many people use it (usage count)**: in early December, one member used a group-chat [MCP]({{ '/wiki/mcp/' | relative_url }}) to tally the last 3 weeks of chat across 7 AI-focused group chats; of the 87 people (deduplicated across groups) who were clearly using these tools hands-on, 54 used Codex, 33 [Antigravity]({{ '/wiki/antigravity/' | relative_url }}) and 20 Claude Code (only these three tools were compared, and some people use more than one)〔2026-12-01-daily#2〕.
- **Long `/goal` tasks**: on by default since May 21, and can be paused and resumed〔2026-05-21-daily#10〕. In December 6.3 Astra brought persistent mode, switched on under General in settings; once on, it is a separate setting that excludes the fixed reasoning levels, and an infinity symbol appears among the effort options. On the evening of December 12 three members said that was what they were using〔2026-12-13-daily#2〕〔2026-12-14-daily#5〕. One member had the model go through the Codex source code, and its explanation (not confirmed by OpenAI) was that `/goal` has the client automatically start the next turn when one ends, while persistent mode has the model keep reasoning, acting and verifying within a single turn, which needs model support〔2026-12-13-daily#2〕.
- **App or CLI**: in late May several members recommended the app, one of them because there is nothing to learn〔2026-05-27-daily#1〕; in July one member criticized the app for lagging once a session got long, "it's made for non-engineers"〔2026-07-13-daily#12〕. One member thinks the two share the same core〔2026-05-27-daily#1〕, and another pointed out that in the CLI `codex resume` picks up an earlier session〔2026-07-25-daily#10〕. In December one member checked that `codex exec` automatically loads the global and project rules and all skills work, so when another agent calls it from the command line, the only thing missing is the desktop app's interface; @80-HD confirmed this works, the downside being a slow cold start〔2026-12-14-daily#9〕. In early December one member complained that the Windows app can't show a file tree and its browsing feature is buggy; @80-HD explained that the app is designed on the assumption that "you won't spend much time reading code", so reading code needs an IDE alongside, and for any change over 100 lines he opens a draft PR on GitHub to review it. Another member felt the desktop app and the CLI are nearly the same, except the app can be reached from a phone by default; @80-HD thinks the differences are session management and voice mode〔2026-12-03-daily#8〕.
- **Desktop computer use**: one member found that operating desktop clients directly triggers fewer anti-bot blocks than going through browser use〔2026-11-17-daily#10〕.
- **Multi-session collaboration**:
  - One member opens separate threads and has the AIs discuss with each other, finding it goes deeper than subagents〔2026-07-26-daily#7〕.
  - From late August, one session can monitor other sessions and queue tasks in order〔2026-08-29-daily#6〕.
  - Another member uses one main thread to dispatch several worker threads〔2026-09-20-daily#3〕.
  - @80-HD's approach in December: in the native app, say "use a new session to do xxx"; when that session finishes it comes back to the session that assigned the work on its own, so the assigning session only coordinates, and the results get consolidated into the git repo〔2026-12-14-daily#9〕.

## Debates and disagreements

### Are frequent resets a perk or a nuisance

- **The side that says they disrupt your rhythm**: in June one member said, "when you have quota, a reset hurts; when you're out of quota, no reset hurts too"〔2026-06-03-daily#6〕; in October one member said that to anyone not following Tibo, it just looks like the limit is bugged〔2026-10-07-daily#4〕; another said heavy users at scale need predictability〔2026-07-27-daily#16〕.
- **The side that sees a marketing ploy**: one member likened the resets to the hard-sell pressure tactics of livestream shopping〔2026-07-27-daily#16〕; another guessed the resets were covering up bugs in quota accounting〔2026-10-25-daily#5〕.
- **Billing bugs OpenAI has admitted (August)**: inefficient image handling across repeated compactions in long sessions, and abnormal consumption by Computer History and title generation〔2026-08-23-daily#1〕; an archived announcement a member shared in September said that fixing the image issue cut usage for heavy image users by about 10%, and that architectural changes had been made to prevent regressions〔2026-09-15-daily#8〕.

### Should there be a 5-hour limit (October 11 poll)

| Option | Share of votes | Reasons given in the group for this side |
|---|---|---|
| Bring back the 5-hour limit, double the weekly quota | 32% | Some said total volume matters more; people with multiple accounts just switch accounts when they hit the limit |
| No 5-hour limit, quota unchanged | 40% | The 5-hour window is only 16% of the weekly total, and hitting it breaks your flow during focused work |

One member summed it up: people with multiple accounts lean toward the first option, people with a single account toward the second〔2026-10-11-daily#1〕. Later, on October 29, a doubling of the usage caps on all Pro tiers was announced, so the $200 tier was no longer going to be cut〔2026-10-29-daily#1〕, and there was still no 5-hour limit on them〔2026-11-08-daily#1〕.

### Who is to blame for over-engineering

- **The model**: one member said Sol has "the cringey bravado of a college kid writing code", and that telling it what not to do matters more than telling it what to do〔2026-08-24-daily#2〕.
- **The [harness]({{ '/wiki/harness/' | relative_url }})**: one member suspected the official harness was making it worse〔2026-09-20-daily#1〕.
- **The context**: one member thought the rules hadn't been updated for the new generation, and rules written for Sonnet left Astra free to improvise〔2026-09-20-daily#1〕.
- **Constraints don't necessarily work**: one member found that when told not to compute hashes, it switched to byte-by-byte comparison〔2026-09-04-daily#7〕.

### Is `/goal` any use

- **The skeptics**: @Calm Elk sees it as self-checking within the same session, weaker than something like Ralph Loop that has external review〔2026-05-17-daily#10〕; one member turned on goal and it kept tearing down modules it had already finished, burning about 2 billion tokens〔2026-08-12-daily#8〕; in September one member thought there is no need to turn it on when the goal is clear〔2026-09-06-daily#3〕.
- **The supporters**: some have used it for long tasks running for days on end〔2026-06-14-daily#2〕〔2026-06-16-daily#13〕.
- **After persistent mode launched (December)**: one member said "/goal has been absorbed", while another felt goal is enough〔2026-12-14-daily#5〕.

### Proactiveness

- **Predictions aren't useful**: from October the input box pre-fills your next line (composer). Some felt it "guesses too accurately", while others think what it can predict is mostly routine chores〔2026-10-10-daily#2〕〔2026-10-30-daily#13〕.
- **Not proactive enough**: in late November one member said it can complete your next sentence but won't go and do it〔2026-11-27-daily#5〕.
- **Too proactive**: others don't want it fixing things too quickly〔2026-11-27-daily#5〕.
- **Does autocomplete learn from you**: in December one member felt the input autocomplete already matched the way he phrases things, and reasoned that if he keeps writing things well, the suggestions will improve too; another, who refers to jobs in the repo by short names, said it never once picked them up and guessed that autocomplete doesn't look at history〔2026-12-18-daily#4〕.
- **Accurate guesses can be annoying too**: in late December one member was doing modeling work in persistent mode, and every time the agent stopped, autocomplete would offer a very pointed criticism on their behalf. They called the user experience "disgusting": if it already knows what's wrong, why doesn't it just keep going? Another member guessed that OpenAI is tracking how often people press Tab, and that once the predictions are accurate enough it will keep running automatically〔2026-12-21-daily#7〕.
- **It can also keep an eye on the main model (a single case from one member)**: in late December they had Codex edit a document, and the main model changed the other party's existing interface definitions without being asked. The next line Tab predicted was precisely "keep the other party's original interface definitions too", and they felt Tab was acting as a monitor here〔2026-12-27-daily#4〕.
- **Where the predictions come from**: on December 26 a member forwarded a breakdown image that cites no source. It says predictions are generated by 6.3 Astra (High) forking the current conversation in the background, inheriting the full context and being destroyed after use; each one takes 6–7 seconds and consumes quota〔2026-12-26-daily#2〕. Three days later a member reproduced the feature from the Codex CLI source code and reached the same conclusion: it forks the current session and adds a prompt that imitates the user's voice. By their own account, running it on deepseek-flash instead cost ¥0.67 for a day〔2026-12-29-daily#2〕.

### Has 6.3 Astra's quota been cut in half (mid-to-late December)

- **The side that felt it burning faster**: one member said consumption suddenly sped up from Wednesday (December 16), leaving only 2%; another also felt it was dropping faster; a third said that on X "basically the quota's been halved"; one member had already burned through two Pro accounts and said "it burns way too fast"〔2026-12-18-daily#7〕. On the 14th someone had already felt usage was dropping faster than before〔2026-12-14-daily#5〕. On the 26th one member on the $100 tier said they started on the new quota in the middle of the night and hit the bottom quickly, and suspected it had shrunk〔2026-12-26-daily#1〕; on the 27th one member said running two tasks cost 2%, and another felt the quota had been losing value over the past two weeks, with the $200 tier now getting less done than the $100 tier used to〔2026-12-27-daily#3〕. On the 28th one member said their Pro 200 was used up in half a day, and the member who had lost 2% on two tasks the day before now lost 2% on two messages〔2026-12-28-daily#2〕; on the 29th the member whose quota had gone in half a day and @80-HD both thought the quota accounting itself has a bug〔2026-12-29-daily#1〕.
- **The side that noticed nothing**: one member said their usage had stayed at roughly 1% an hour the whole time〔2026-12-18-daily#7〕. On the 26th the same member said running nonstop for 24 hours on the $200 tier used only 35%, and another uses only 20% a day〔2026-12-26-daily#1〕; on the 27th one member hadn't used even 1% since the reset and wondered, from the opposite direction, whether billing was broken again〔2026-12-27-daily#3〕. The $100-tier member who had suspected shrinkage on the 26th said on the 31st that they had also used about 1.9 billion tokens on the day Astra launched, and that "the numbers don't show any shrinkage"〔2026-12-31-daily#3〕.
- **One explanation for quota draining slowly right after a reset, then faster**: one member feels that after each reset the quota drops slowly at first and returns to normal a few hours later; another explained that after a reset you start new tasks, and consumption goes up as the context gets longer〔2026-12-31-daily#3〕.
- **Another member pointed out that persistent mode itself eats quota**: they were down to 5% and said "persistent mode is brutal"〔2026-12-18-daily#7〕. Yet another turned it on to grind games before their credits expired and burned 60,000 credits in a day〔2026-12-24-daily#8〕; two days later they warned that persistent mode has no rate limit, so be careful〔2026-12-26-daily#1〕.

## Practical tips and pitfalls

- **Enable a larger context (August, GPT-5.6 Sol)**: set `model_context_window` and `model_auto_compact_token_limit` in `~/.codex/config.toml`; one member suggested treating only the first 500K as the high-reliability zone〔2026-08-17-daily#7〕. A week later one member said they had been capped back to 258k and changing the config didn't help, but Tibo said there was no server-side limit, and what members saw in practice was inconsistent〔2026-08-24-daily#4〕. Since October the default for 6.1 Sol has been 500k〔2026-10-12-daily#1〕.
- **Hand image generation and image viewing to a subagent (July)**: imagegen images are stored in the session as base64, and one member's single session file grew to 2.1G; pass only the file path back to the main agent〔2026-07-17-daily#15〕.
- **Watch the desktop app's network traffic (August)**: long sessions keep uploading large amounts of data, and one member saw more than 23GB of upload in 24 hours〔2026-08-01-daily#6〕.
- **Use a card in the first two or three days of a new cycle**: using one at the end of a cycle only gets you out of a pinch〔2026-09-16-daily#4〕.
- **Assign models per subagent**: under `.codex/agents/`, set the model and reasoning effort for each subagent, and give lookups and mechanical edits to cheaper models〔2026-07-14-daily#9〕〔2026-09-14-daily#6〕.
- **Turn off TUI animations to save CPU (September)**: use `codex -c tui.whimsy=false`〔2026-09-13-daily#4〕.
- **Enable Astra ultra in settings (new version in November)**: it is hidden by default〔2026-11-01-daily#1〕.
- **Close one side before switching devices (August)**: the same session can't be open in the CLI and the desktop app at the same time〔2026-08-28-daily#10〕.
- **Use Playwright for WeChat Official Account-type sites (September)**: the built-in browser gets blocked〔2026-09-05-daily#11〕.
- **Slow after the reset: turn on notifications instead of waiting (December)**: you can't see the reasoning and there's no progress bar, so one member suggested enabling push notifications from Codex to ChatGPT and coming back when it's done; another said subscriptions are slower than the API anyway, and Ultrafast is noticeably faster〔2026-12-02-daily#2〕.
- **Conversations started on the phone get garbled on the computer (early December)**: one member found that when a conversation started on the phone is continued on the computer, it often spits out UI markup as text, and tables come out mostly garbled〔2026-12-03-daily#8〕.
- **Update the client for new models (December)**: when 6.3 Astra launched, it appeared in the ChatGPT app after one restart, but Codex needed a version upgrade, which arrives a bit later if you installed it with brew〔2026-12-11-daily#1〕.
- **Have your evaluation criteria ready before using persistent mode (December)**: an article cited third-party data showing that on an aggregate leaderboard with no automatic verifier, persistent mode scored 63 overall against 64 for the highest regular setting, at three times the cost; on the two scenarios OpenAI published that come with their own verification (open math problems and hardware kernel optimization), it improved clearly. The author's conclusion: hook up real tools and build an evaluation question set before going for long runs〔2026-12-13-daily#2〕.
- **In persistent mode, Enter always steers (December)**: choosing Queue in settings doesn't help either. The member who found this first suspected a bug, but later came to think it was designed that way on purpose, and said switching to ultra mode makes it behave normally; @80-HD's workaround is to open another session and have it pick the right moment to steer on his behalf; another member's approach is not to send requirements piecemeal but to write them systematically into a plan document for the AI to follow〔2026-12-14-daily#5〕〔2026-12-23-daily#4〕.
- **Bring your own memory and rules (December, one member)**: he treats Codex as a swappable plug-in and doesn't use its built-in memory, keeping task content in his own documents, so even if an account gets banned he can switch models and carry on〔2026-12-14-daily#9〕; once, when he deliberately left his memory store unconnected and had 6.3 Astra organize a project, it didn't read the rules he had written and what it delivered missed the mark〔2026-12-19-daily#4〕.
- **Burning a week's quota in a day can get you logged out**: one member found that every time he did this, the next day that computer was signed out for "detecting unusual activity"〔2026-12-13-daily#2〕.
- **When a long session loses focus, open a new one (late December, one member's impression)**: 6.3 Astra can keep a conversation going for a whole day, after which its attention starts to drift; a new session brings it back〔2026-12-23-daily#4〕.
- **Turn off input predictions to save quota**: according to the unsourced breakdown image mentioned above, the switch is under "Settings → General → Show predictions"〔2026-12-26-daily#2〕.
- **Keep an eye on credit charges**: one member's weekly quota hit 0% and credits were being charged all night without him noticing; there is a setting that spends credits automatically〔2026-11-01-daily#2〕〔2026-11-15-daily#2〕; according to members, credits are not subject to the 5-hour limit〔2026-11-12-daily#6〕.

## Timeline

Model changes and quota rule changes are in the model-generation table and the quota rules table above; this table lists only turning points outside those two.

| Month | Main change |
|---|---|
| 2026-04 | Codex supports GPT-5.5; some members had already switched their main tool from Claude Code to Codex〔2026-04-23-daily#14〕 |
| 2026-05 | On May 14 Codex came to the ChatGPT mobile app and can remotely control desktop sessions〔2026-05-14-daily#3〕; on the 21st `/goal` became official and on by default〔2026-05-21-daily#10〕 |
| 2026-07 | With the GPT-5.6 release, the Codex client was renamed to the ChatGPT app〔2026-07-09-daily#1〕 |
| 2026-08 | A config change can enable 1M context〔2026-08-17-daily#7〕 |
| 2026-09 | An experimental context management mode launched that stops compacting and has the model take notes instead〔2026-09-08-daily#8〕 |
| 2026-10 | Several members moved to Claude over how long the quota lasts〔2026-10-05-daily#3〕 |
| 2027-01 | Tibo admitted that the desktop app still uploaded Git diffs with data analytics turned off〔2027-01-01-daily#1〕 |
