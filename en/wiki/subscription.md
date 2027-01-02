---
layout: wiki
title: Subscriptions and Quotas
wiki_id: subscription
kind: concept
updated: 2027-01-01
permalink: /wiki/subscription/
---

When the group talks about "subscriptions and quotas", it means the tiers, usage limits and reset rules of monthly plans from Claude, [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }})/Codex, [Gemini]({{ '/wiki/gemini/' | relative_url }}), [Grok]({{ '/wiki/grok/' | relative_url }}) and the Chinese Coding Plans. The heavy users in the group mostly work on subscriptions: the same usage billed at API list prices would cost far more, so every limit change and every global reset sets off a round of discussion 〔2026-06-22-daily#8〕〔2026-09-26-daily#3〕. As of December 2026, [OpenAI]({{ '/wiki/openai/' | relative_url }}) has dropped the 5-hour limit on all Pro tiers and Claude Ultra has dropped it too (rolled out in batches), so the weekly quota is now the main constraint 〔2026-10-30-daily#1〕〔2026-11-08-daily#1〕. In the first few days after GPT-6.3 Astra launched in December, several members felt they couldn't use up their Codex quota; a week later they were arguing over whether the quota had been cut in half 〔2026-12-12-daily#1〕〔2026-12-20-daily#1〕. On December 21, 2026 Claude announced a limited-time holiday promotion with up to double quota, ending January 3, 2027 〔2026-12-21-daily#1〕. Resets have gone from an occasional compensation to a routine operating tool for several vendors 〔2026-07-15-daily#1〕〔2026-11-26-daily#2〕. The Chinese Coding Plans are cheap, but hard to get, and their limits are tightening too 〔2026-06-26-daily#2〕〔2026-07-10-daily#14〕.

| Item | Details |
|---|---|
| The group's main subscriptions | Claude and OpenAI; one article ranking Coding Plans said only the $200 tiers of these two count as first-tier 〔2026-07-17-daily#22〕 |
| How limits work | Two gates: a 5-hour window plus a weekly quota. Claude Ultra began dropping the 5-hour limit in batches on October 30; on November 7 OpenAI clarified that no Pro tier has a 5-hour limit 〔2026-10-30-daily#1〕〔2026-11-08-daily#1〕 |
| Resets | From July to October OpenAI ran frequent global resets and handed out reset cards; [Anthropic]({{ '/wiki/anthropic/' | relative_url }}), xAI and [Google]({{ '/wiki/google/' | relative_url }}) all followed 〔2026-07-15-daily#1〕〔2026-07-15-daily#3〕〔2026-11-23-daily#4〕; from December 25 to 29 Codex reset almost every day 〔2026-12-25-daily#1〕〔2026-12-26-daily#1〕〔2026-12-27-daily#3〕〔2026-12-28-daily#2〕〔2026-12-29-daily#1〕, skipped the 30th, and reset again on the 31st 〔2026-12-30-daily#1〕〔2026-12-31-daily#3〕; on the afternoon of January 1, 2027 a member found it had reset yet again 〔2027-01-01-daily#5〕 |
| Which lasts longer | A calculation forwarded in October put the API-equivalent value of the $200 Claude tier at about 2x that of Codex at the same price; several members switched to Claude 〔2026-10-05-daily#3〕; after GPT-6.3 Astra launched in December, the Codex quota briefly seemed impossible to use up again 〔2026-12-12-daily#1〕 |
| Chinese Coding Plans | [GLM]({{ '/wiki/glm/' | relative_url }}) added a weekly limit in April and has been sold out and hard to get since June; [Kimi]({{ '/wiki/kimi/' | relative_url }}) briefly paused new subscriptions after K3 launched 〔2026-04-22-daily#3〕〔2026-06-13-daily#6〕〔2026-07-19-daily#5〕 |
| Main disagreements | Whether a 5-hour limit should exist; global resets vs reset cards; how long subscription subsidies can last; whether the 6.3 Astra quota was cut in half |

For Codex quota and reset details see [Codex]({{ '/wiki/codex/' | relative_url }}); for the price gap between subscriptions and the API see [Token Economics]({{ '/wiki/token-economics/' | relative_url }}). This page covers only the conclusions and cross-vendor comparisons.

## Core Questions

### How tiers and prices have changed

Bottom line: Anthropic first tightened its lower tiers in April and May, loosened limits under competition from May to July, and at the end of October renamed its tiers and dropped the 5-hour limit on the top one. OpenAI announced linear pricing at the end of September, then on October 29 doubled usage on every Pro tier (which is how the old Pro 200 kept its 20x); since then it has been Pro 100 at 10x, Pro 200 at 20x and Pro 500 at 50x 〔2026-10-29-daily#1〕〔2026-11-08-daily#1〕. Among Chinese vendors, GLM raised prices and added a weekly limit in April; the others mainly suffer from plans that are hard to buy and limits that aren't transparent.

**Claude**

| Date | Change |
|---|---|
| April 21 | News forwarded by a member: the $20 Pro plan no longer includes [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) (for new users) 〔2026-04-21-daily#6〕 |
| April 27 | One member said Pro could no longer use [Opus]({{ '/wiki/claude-opus/' | relative_url }}) and you had to upgrade to Max 〔2026-04-27-daily#1〕 |
| May 6 | Claude Code's 5-hour limit doubled (Pro/Max/Team/Enterprise) and the peak-hour reduction was removed; the weekly total stayed the same 〔2026-05-06-daily#1〕 |
| May 13 – July 19 | Weekly quota raised by 50%, originally until July 13, later extended to July 19 〔2026-05-13-daily#1〕〔2026-07-12-daily#1〕〔2026-07-18-daily#1〕 |
| From July 20 | [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) included in Max and Team Premium, usable for 50% of the limit; Pro and Team Standard use usage credits, with a one-time $100 grant 〔2026-07-17-daily#1〕 |
| October 30 | Max 5x renamed Max ($100), Max 20x renamed Ultra ($200); prices and weekly quotas unchanged, and Ultra drops the 5-hour limit in batches 〔2026-10-30-daily#1〕 |
| December 21, 2026 – January 3, 2027 | Holiday promotion: up to double usage for Pro/Max/Ultra/Team, until 4 p.m. Pacific on January 3, 2027 〔2026-12-21-daily#1〕; it was announced on the afternoon of the 21st, and one member found it only took effect that evening 〔2026-12-22-daily#2〕 |

The renaming email explained that the old "20x" referred to the 5-hour quota, while the weekly quota added in August 2025 was 10 times Pro's 〔2026-10-30-daily#1〕. At the end of September one member said the weekly token total of Claude's $200 tier equals two $100 plans; the only difference is the 5-hour multiplier 〔2026-09-30-daily#2〕.

**ChatGPT / Codex**

| Date | Tiers and multipliers (relative to Plus) |
|---|---|
| September 10 | Demand for [GPT-6 Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) was so high that new $200 Pro subscriptions and upgrades were paused; on the 13th a member said new accounts seemed able to sign up again 〔2026-09-10-daily#4〕〔2026-09-13-daily#1〕 |
| September 29 | DevDay announced linear pricing: Pro 100 5x, Pro 200 10x, Pro 500 25x (doubled a month later, see below) 〔2026-09-29-daily#1〕 |
| September 30 | Compensation email: existing Pro 200 subscribers were originally to keep 20x until October 29, plus an extra 62,500 credits, expiring December 31, 2026 (now past) 〔2026-09-30-daily#2〕 |
| October 29 | Usage limits doubled on every Pro tier, and Pro 200 will no longer be cut 〔2026-10-29-daily#1〕; on November 7 Tibo clarified: Pro 100 10x, Pro 200 20x, Pro 500 50x, none with a 5-hour limit 〔2026-11-08-daily#1〕 |
| Early November | According to Xinzhiyuan (a Chinese AI news outlet) relaying an OpenAI support page: individual plans now limit how many devices can log in 〔2026-11-01-daily#2〕 |
| From December | ChatGPT and Codex on Plus/Pro/Business share one quota pool, metered by tokens (as stated in early November) 〔2026-11-01-daily#2〕; on December 25 one member's Pro 500 usage page already showed the two merged 〔2026-12-25-daily#1〕 |
| December | One member, relaying the official docs: on Plus/Pro at Standard speed, GPT-6.3 Astra gets about 3 times the usage of 6.2 Astra; when paying with purchased credits, the two cost the same per unit 〔2026-12-20-daily#1〕 |

The DevDay plan ended the wholesale deal of the old Pro 200, where 10 times the monthly fee bought 20 times the usage, and people in the group immediately said they would switch to Claude 〔2026-09-29-daily#1〕; a month later Pro 200 got to keep its 20x 〔2026-10-29-daily#1〕.

**Chinese and other vendors**

| Product | Date | Price and tiers | Limit changes |
|---|---|---|---|
| GLM Coding Plan | April | One member said the monthly price went from 30 to 72 | Old plans can no longer be renewed; new plans have a weekly limit 〔2026-04-22-daily#3〕 |
| GLM Coding Plan | June | China Max ¥375/month; US Max $1,920/year | Sold out in China; one member measured Max at about 0.8–1B tokens/week 〔2026-06-13-daily#6〕 |
| Kimi | July | Tiers including ¥199 and ¥699 | New subscriptions paused after K3 launched, back on sale the next day; 1M context is exclusive to the ¥699 tier 〔2026-07-19-daily#5〕〔2026-07-20-daily#3〕 |
| Alibaba Cloud Bailian | July | Token Plan, metered uniformly in Credits | Usable in Claude Code and [Cursor]({{ '/wiki/cursor/' | relative_url }}); the old Coding Plan is being phased out 〔2026-07-18-daily#6〕 |
| Doubao | June | Premium plan at 500 yuan/month | 10 times the quota of the standard plan 〔2026-06-24-daily#4〕 |
| Grok | July–October | SuperGrok Heavy $300 ($99 for the first three months); in October, three tiers at $30/$100/$200 | In October the three tiers were labeled 4x/15x/50x of Plus 〔2026-07-30-daily#1〕〔2026-10-12-daily#2〕 |
| Google AI | October–November | $20 Pro; in October a member mentioned Ultra has $100 and $200 tiers 〔2026-10-28-daily#2〕 | From November 23, the $20 Pro plan can use Carbon in Antigravity too; before that you needed the roughly $99 tier 〔2026-11-23-daily#4〕 |
| Cursor | July | Tiers including $60 and $200 | Gives a 30-day quota outright, with no 5-hour or weekly limit 〔2026-07-11-daily#16〕〔2026-07-29-daily#8〕 |

### The 5-hour window and the weekly quota

Bottom line: what annoys people most about two stacked gates is not knowing how much is left, and getting cut off mid-task. In the second half of the year the vendors' top tiers dropped the 5-hour limit one after another, making the weekly quota the main constraint. A weekly-only quota has its own cost: you can burn a week's worth in a few hours.

- **Two stacked gates**: A news report forwarded in June said users had filed a class action against Anthropic over this, alleging that Max 20x actually gives only 6–8 times Pro's usage and Max 5x about 3.5 times, precisely because the 5-hour window is stacked on top of the weekly cap 〔2026-06-16-daily#7〕. The same month one member calculated that a week of Claude Max is worth about 8 five-hour windows; another said GPT's is about 5 〔2026-06-15-daily#21〕.
- **Invisible limits**: In May one member found that ordinary Claude accounts also have an org-level monthly cap 〔2026-05-04-daily#7〕. On GLM's new plans, one member said good models are charged at triple rate during peak hours and the quota for the individual plan isn't transparent 〔2026-06-13-daily#6〕.
- **When you hit the limit**: Claude used to stop dead at the limit; on July 12 a member saw Fable showing "-7% left" and still running 〔2026-07-12-daily#3〕. In September a member reported that Codex used to run about 10% further after reaching 0%, but now stops hard at 0% 〔2026-09-04-daily#3〕.
- **Auto-resume**: In May Claude Code added automatic continuation after the quota resets 〔2026-05-04-daily#7〕, and in September Codex added auto-resume when the window rolls over 〔2026-09-09-daily#6〕.
- **The 5-hour limit on Plus**: On July 12 OpenAI temporarily removed the 5-hour limit for Plus/Business/Pro 〔2026-07-12-daily#2〕; on August 24 it announced the limit would return for Plus the next day, to smooth out load and keep casual users from using up a whole week at once 〔2026-08-24-daily#4〕.
- **The cost of a weekly-only quota**: Grok's $30 tier has no 5-hour limit, and one member used up a week's quota in 5 hours 〔2026-07-30-daily#2〕; when Claude Ultra dropped the 5-hour limit, members worried about burning through a week in a day 〔2026-10-30-daily#1〕.

### Resets: from compensation to operating tool

Bottom line: the reasons for resets vary widely: bug fixes, compensation for outages, celebrating milestones. OpenAI already did a celebratory reset for hitting 5 million users at the end of May, introduced bankable reset cards in June, and reset more and more often from July on; the other vendors followed 〔2026-05-30-daily#11〕〔2026-06-17-daily#4〕. The biggest headache for card holders: the vendor may do a global reset at any moment, wasting the card they just used.

Global or wide-scale Claude resets:

| Date | Scope and reason |
|---|---|
| May 15 | 5-hour and weekly quotas for everyone; existing reset times unchanged 〔2026-05-15-daily#2〕 |
| June 1 | Pro/Max; fixed a bug where too many subagents ran in parallel and burned tokens too fast 〔2026-06-01-daily#10〕 |
| Mid-June | Weekly quota for everyone, as compensation for the Fable 5 outage 〔2026-06-12-daily#2〕 |
| June 19 | All plans; usage limits were displayed incorrectly for about 3% of users 〔2026-06-19-daily#6〕 |
| July 15 | 5-hour and weekly quotas for everyone, almost at the same time as Codex 〔2026-07-15-daily#1〕 |
| Early September | All Max users reset, citing the Fable 5.1 release plus a long weekend 〔2026-09-04-daily#3〕 |
| September 22 | Raised the 5-hour limit for Pro/Max/Team and began offering bankable resets 〔2026-09-22-daily#12〕 |
| November 10 | One full reset each for Pro/Max/Ultra/Team; accounts at least a year old got 3 extra Fable resets 〔2026-11-10-daily#3〕 |
| December 21 | One free reset each for most existing users, handed out with the holiday promotion 〔2026-12-21-daily#1〕; it had to be claimed manually, and the window closed on December 24 〔2026-12-22-daily#2〕 |

For OpenAI, only the rhythm is listed here; for each individual reset see [Codex]({{ '/wiki/codex/' | relative_url }}):

- **June–July**: Bankable reset cards appeared in June 〔2026-06-17-daily#4〕; in July it reset repeatedly on user-count milestones, and one member counted 8 resets in 6 days 〔2026-07-15-daily#1〕.
- **From August 18**: You can pay for an instant reset, $80 on the $200 tier and $8 on the $20 tier 〔2026-08-18-daily#2〕.
- **October–November**: By one member's count on October 21, resets came every 2.6 days on average during the "28-day challenge" 〔2026-10-21-daily#2〕; in early November one member said it hadn't reset in a long time 〔2026-11-08-daily#1〕.
- **December**: Resets became frequent again; for the rounds on the 1st, 11th, 19th and others see the Codex page 〔2026-12-02-daily#2〕〔2026-12-11-daily#1〕〔2026-12-19-daily#6〕. On the 14th and 15th there were two in a row with uneven coverage: one member's entire team seats were reset, while another had four accounts and none of them got either one 〔2026-12-15-daily#6〕. After the Christmas reset on the 25th, there were resets almost every day through the 29th 〔2026-12-25-daily#1〕〔2026-12-26-daily#1〕〔2026-12-27-daily#3〕〔2026-12-28-daily#2〕, when Tibo called that one the "last one for a bit" 〔2026-12-29-daily#1〕. The 30th was skipped, and another reset came on the afternoon of the 31st 〔2026-12-30-daily#1〕〔2026-12-31-daily#3〕. On the afternoon of January 1, 2027, a member found it had reset yet again 〔2027-01-01-daily#5〕.

Other vendors: xAI reset all users' usage when it open-sourced Grok Build in July 〔2026-07-15-daily#3〕; in October Kimi apologized for K3.1's rate limiting and unnecessary quota consumption and credited 25% of the monthly quota 〔2026-10-25-daily#3〕; Google's [Antigravity]({{ '/wiki/antigravity/' | relative_url }}) reset Gemini quotas on November 18, 23 and 25 in a row 〔2026-11-26-daily#2〕, and once more on December 24 〔2026-12-24-daily#8〕. One member said they hadn't planned to renew GPT, but kept it after seeing they still had three reset cards 〔2026-09-09-daily#18〕.

Reset rules differ by vendor, so check them before using one:

- **Using a Codex card restarts the cycle**: One article calculated that after you use a card, a fresh seven days starts from that moment, so the net gain from a single card is less than 20% of a weekly quota 〔2026-07-06-daily#12〕; in September another member found that the $80 paid reset also resets the start of the weekly clock 〔2026-09-16-daily#4〕. Official global resets push the clock back too: one member used a card just before a global reset, and their next natural reset moved from August 4 to August 7 〔2026-07-31-daily#10〕.
- **Claude resets don't touch the clock**: In both the May and June global resets, the scheduled reset times stayed the same 〔2026-05-15-daily#2〕〔2026-06-01-daily#10〕; in September one member said the resets Claude Code hands out genuinely top up the quota, while another suspected it was a bug 〔2026-09-27-daily#4〕.
- **Antigravity's December 24 reset didn't touch the clock**: The dashboard one member posted showed both the 5-hour and weekly quotas back at zero used, with the weekly reset time unchanged, "basically a free extra week"; two others were unlucky, as their natural resets were only an hour away 〔2026-12-24-daily#8〕.
- **Fable resets only refill half**: The usage page says the reset refills the Fable quota and returns what Fable used of the weekly limit 〔2026-11-10-daily#3〕; on November 18 a member found one reset only refilled half the bar, and two members explained that Fable only takes up half the quota to begin with 〔2026-11-18-daily#13〕.

### Which lasts longer

Bottom line: the answer flipped over time. From May to July several members said Codex was generous with usage; from October several members switched to Claude; in November a billing bug in GPT-6.2 briefly made Codex impossible to use up; in December, for the first few days after GPT-6.3 Astra launched, the quota seemed impossible to use up, and a week later members disagreed over whether it had been cut in half.

| Date | What was said |
|---|---|
| May | During the double-usage promotion Codex was "generous and filling"; one member said the same work used half of Claude Code's quota while barely scratching Codex's 〔2026-05-04-daily#7〕〔2026-05-05-daily#6〕 |
| July | One member said Codex that month was "almost a 100X subsidy"; another calculated that maxing out the weekly quota was cheaper than K3 〔2026-07-11-daily#9〕〔2026-07-21-daily#9〕 |
| Early October | Forwarded calculation: the $200 Claude plan is worth about $3,400/week and the $200 Codex plan about $1,700/week (API equivalent); it put the cost of GPT-6 Astra at the time at about 5 times that of Opus 5.5, so with that factored in, the real gap in how long they last is 10x 〔2026-10-05-daily#3〕 |
| October 10 | One member, switching only the model inside Claude Code, also found the Codex subscription ran out faster 〔2026-10-10-daily#1〕 |
| November 20 | One member said the Opus usage in Gemini's $100 tier is less than in Claude's $20 tier 〔2026-11-20-daily#7〕 |
| November 25 | After GPT-6.2 launched, billing applied the wrong discount; once fixed, Astra hit the limit 40% faster and [Sol]({{ '/wiki/gpt-sol/' | relative_url }}) 25% faster 〔2026-11-25-daily#1〕 |
| December 12 | In the first few days after GPT-6.3 Astra launched, several members ran it for hours straight and their weekly quota dropped only 1%–4%; one member later noticed consumption speeding up and suspected a billing bug tied to the reset 〔2026-12-12-daily#1〕 |
| December 20 | Members argued over whether the 6.3 Astra quota had been cut in half; see "Debates and Disagreements" 〔2026-12-20-daily#1〕 |
| December 24 | During Claude's double-quota period, one member said "I already can't use up Claude's 2x"; the same day, two other members were running low on Codex quota or had run out 〔2026-12-24-daily#8〕 |
| December 26–28 | During Codex's daily resets, impressions went to both extremes. Slow burn: one member on the $200 tier ran nonstop for 24 hours and used only 35%, and another hadn't used even 1% after a reset. Fast burn: one on the $100 tier hit the bottom quickly and suspected the quota had shrunk, and another felt it had been losing value over the past two weeks, with the $200 tier now getting less done than the $100 tier used to 〔2026-12-26-daily#1〕〔2026-12-27-daily#3〕. On the 28th a Pro 200 member said it was "used up in half a day" 〔2026-12-28-daily#2〕 |

### Third-party tools, multiple accounts and relays

Bottom line: every vendor wants subscription quota used only inside its official clients. Anthropic's plan to strip `claude -p` from subscriptions was eventually withdrawn; on GLM, a member who tried to bypass the client check got their IP banned, and on Antigravity a member who turned their subscription into an API got their account banned. Rotating multiple accounts is common in the group, though some advise against it.

- **The `claude -p` saga**: A May 13 email said that from June 15, Max 5x would get a $100 monthly Agent SDK credit, `-p` and third-party tools would fall back to extra usage once that ran out, and subscription quota would be reserved for interactive use 〔2026-05-13-daily#2〕; on June 15 Anthropic sent an email cancelling this and everything stayed as before 〔2026-06-15-daily#8〕. That day there was a [comparison of two workarounds, PTY emulation and ACP](https://yage.ai/share/claude-p-subscription-workarounds-20260615.html) 〔2026-06-15-daily#8〕.
- **Chinese plans check the client**: One member's GLM Coding Plan worked fine with curl but returned 429 through [OpenCode]({{ '/wiki/opencode/' | relative_url }}); after having ZCode analyze a workaround, their IP was banned. Another member explained that these plans check the system prompt 〔2026-06-23-daily#10〕.
- **OpenAI went from lenient to strict**: In June one member said Codex was the most lenient, as long as you didn't resell 〔2026-06-23-daily#10〕; in October another said GPT is good at detecting relays and "rate-limits you as soon as you hook one up" 〔2026-10-12-daily#2〕; from November, individual plans limit the number of devices, closing off the trick of running multiple Plus accounts to get around quotas 〔2026-11-01-daily#2〕.
- **Google tightens up**: From Antigravity CLI 1.5.17, adding `--agent` charges quota at 4x; Google first said this was intentional, then said it had been reverted 〔2026-11-29-daily#3〕; one member who used magpie to turn their subscription into an API got their account banned 〔2026-11-30-daily#1〕.
- **Rotating accounts**: One member wrote their own credential pool that switches accounts and keeps running when one hits its limit 〔2026-06-22-daily#8〕〔2026-07-03-daily#14〕; another member open-sourced a menu-bar rotation tool, and codex-subscription-router was open-sourced as well 〔2026-07-08-daily#7〕〔2026-08-23-daily#5〕. In December a member wanted to build a pool of high-tier Claude accounts for their team: one member uses a rotation tool to cycle through 6 Max accounts; another warned that Claude has been wrongly banning a lot of accounts lately, and their approach is to host the accounts on a VPS and forward requests from their local machine through a man-in-the-middle proxy, so requests go out with the subscription token on the VPS 〔2026-12-17-daily#6〕. On whether having multiple accounts is itself a violation, one member cited a public reply from Anthropic employee Thariq in February 2026: having multiple Max accounts is not against the terms of service. As the digest explained it, what gets cracked down on is reselling tokens, sharing accounts and letting other people use them; buying several for your own use is not a violation 〔2026-12-27-daily#7〕. The Coding Plan ranking article, on the other hand, advised against multiple accounts and API relays, arguing that trading away code security and stability isn't worth it 〔2026-07-17-daily#22〕.

### Regional price gaps and where to buy

Bottom line: the same plan varies a lot in price across regions and channels, and the gray market for accounts in China is busy, but third-party top-up services require handing over your session token, which risks fraudulent charges 〔2026-10-10-daily#15〕.

| Channel | Price | Date |
|---|---|---|
| ChatGPT Plus, Argentina region | $4.99 ($20 in the US) 〔2026-05-07-daily#10〕 | May |
| Claude Pro, Nigeria Apple Store | 88 yuan (140-odd yuan in the US store) 〔2026-05-07-daily#10〕 | May |
| ChatGPT Pro 20x, Bolivia Google Play | About 805 yuan/month; the loophole is closed, but existing subscriptions renew at the old price 〔2026-09-08-daily#12〕 | September |
| Claude Max on iOS | $124.99 / $249.99; the extra is Apple's cut 〔2026-09-25-daily#1〕 | September |
| Plus one-day throwaway accounts on Xianyu (a Chinese second-hand marketplace) | Rose from under 10 yuan to 20 yuan within a week 〔2026-07-30-daily#7〕 | July |
| A night-market street stall | Plus 130 yuan, 5x 680 yuan, 20x 1,200 yuan 〔2026-09-09-daily#15〕 | September |
| GLM Max, US vs China | $1,920/year vs ¥4,502/year, about a 2.5x difference 〔2026-06-13-daily#6〕 | June |

## Key Numbers

| Number | Meaning | Date | Source |
|---|---|---|---|
| $25 | Single instant reset on US Pro 100 | October 3 | 〔2026-10-03-daily#5〕 |
| 69 resets, typical interval about 2.3 days | Global Codex resets tracked by the third-party site tiboreset.com (since September 17, 2025; another 16 banked resets are counted separately). The typical interval is the site's own measure, not an average; dividing the total number of days gives an average of about 6.8 days | As of late December | 〔2026-12-27-daily#3〕 |
| $640–840 vs $820–1,370 | One member's own measurement of the weekly quota's API equivalent on the Claude Code $100 tier and the Codex $500 tier | October 8 | 〔2026-10-08-daily#4〕 |
| ¥11.65 vs ¥9.95 | Price per 1x of quota on Kimi's ¥699 tier vs its ¥199 tier; the pricier tier is actually more expensive per unit | July | 〔2026-07-18-daily#8〕 |
| About 80M tokens/week | Weekly quota of Grok's $30 tier, worth $42.56 at official prices | July | 〔2026-07-30-daily#2〕 |
| 11.5× / 23× / 23.7× | From an AI-estimated table: ratio of full-quota API equivalent to annual fee for Plus / Pro 100 / Pro 200 (estimates) | December 13 | 〔2026-12-13-daily#2〕 |
| $1,492–2,659 | One member's day-by-day API-price conversion of a full Pro 200 weekly quota (6.3 Astra) | December 12–20 | 〔2026-12-20-daily#1〕 |

## Disagreements

### Should there be a 5-hour limit

- **Against it**: During OpenAI's poll in October, one member calculated that the 5-hour window is only 16% of the weekly total, not enough even for a single thread; another said it breaks your flow when you're working in a focused stretch 〔2026-10-11-daily#1〕.
- **Total quota matters more**: One member said the total is what counts, since you can schedule jobs; another's approach is to switch accounts when they hit the 5-hour limit 〔2026-10-11-daily#1〕.
- **Happy to be interrupted**: In June one member thought being forced to stop for three hours after 5 hours wasn't bad, since it's a good time to watch videos and learn 〔2026-06-22-daily#8〕.
- One member's summary: people with multiple accounts prefer a bigger total, people with one account prefer dropping the 5-hour limit 〔2026-10-11-daily#1〕. Poll details are in [Codex]({{ '/wiki/codex/' | relative_url }}).

### Global resets or reset cards

- **For cards**: A global reset upsets the plans of people holding cards. One member said a straight reset "shows no sincerity", and another also asked for banked resets 〔2026-07-15-daily#1〕; someone else said "better to hand out cards, what's the point of random resets" 〔2026-07-12-daily#2〕.
- **Why vendors prefer global resets**: One member's analysis was that very few people can fully use up a global reset, so it costs the vendor far less than handing out cards 〔2026-07-15-daily#1〕.
- **Is it friendly to ordinary users**: In October one member said people who don't follow Tibo on Twitter just think the quota keeps glitching; another said just use it when you need it and don't worry about resets 〔2026-10-07-daily#4〕.

### Is an $80 reset worth it

- **Too expensive**: One member thought it should sell for $50 〔2026-09-10-daily#4〕; another said you'd be better off opening another $100 account 〔2026-09-08-daily#12〕.
- **Reasonable**: One member said the $80 price implies the subscription's real value is about $320 〔2026-09-10-daily#4〕; another, comparing it to spending $60 a day on the API, thought $80 was a fair deal 〔2026-08-18-daily#2〕.
- One of the members who found it too pricey pushed back: a lot of demand comes in bursts rather than steadily, so you can't do the math that way 〔2026-09-10-daily#14〕.

### How long can subscription subsidies last

- **They will tighten**: After the `-p` stripping was cancelled in June, one member already felt "they can't let people milk them like this forever" 〔2026-06-15-daily#8〕; in September a member said the window for individual subscribers to milk subsidies worth dozens of times the price is closing 〔2026-09-26-daily#3〕; on DevDay someone also said the subsidy era was ending 〔2026-09-29-daily#1〕.
- **Subscriptions are a funnel anyway**: In November one member said subscriptions "make money as long as people don't use them up", and the real money is enterprises that can only buy the API 〔2026-11-19-daily#3〕.
- **The "gym" theory**: In September one member argued that anyone selling subscriptions wants you to sign up and never show up, so they quietly limit how hard you can use it; another didn't believe Codex would weaken itself 〔2026-09-01-daily#2〕. More discussion in [Token Economics]({{ '/wiki/token-economics/' | relative_url }}).

### Was the GPT-6.3 Astra quota cut in half

On December 20, two members both on Pro 200 disagreed over what to use as the baseline 〔2026-12-20-daily#1〕:

- **Those who say it was halved**: One member, converting at API prices, said the 6.3 Astra weekly quota was worth about $3,000 in the first two days and about $1,500 now; Sol and Terra come to about $1,000–1,100, so Astra went from three times that down to 1.5 times. They said many people's counts on X also showed a halving, and that only Astra was affected 〔2026-12-20-daily#1〕. Several other members also felt consumption had gone up 〔2026-12-20-daily#1〕. On the 29th another member asked "Isn't Astra 3x, or was it 2x?", while two others thought the quota accounting had a bug 〔2026-12-29-daily#1〕.
- **Those who say nothing changed**: Another member pointed out that the "3 times" in the official docs is relative to 6.2 Astra, not Sol; 6.2 Astra converts to about $500, so $1,500 is exactly three times that. Comparing against their local records from December 1 with a token monitor, they also got three times, and said only the first day after launch had "some problems with the quota calculation" 〔2026-12-20-daily#1〕. One member on the $100 tier who had suspected on the 26th that the quota had shrunk said on the 31st that they had also used about 1.9 billion tokens on the day Astra launched, and that "the numbers don't show any shrinkage" 〔2026-12-26-daily#1〕〔2026-12-31-daily#3〕.

### Is Pro 500 worth it

- **Those who upgraded**: One member used up the $200 tier in three days and upgraded to $500, saying the bold designs they did that day surpassed the whole past year; their rule is that if you only just use up the $200 tier, there's no need to upgrade 〔2026-12-20-daily#2〕. A member who has always been on the $500 tier runs a lot of automation and has been using Astra heavily lately, and finds even that not quite enough 〔2026-12-20-daily#2〕.
- **Those who can't use it up or backed out**: One member has the $200 tier plus Google and can't quite use it all; another subscribed to $500, asked Apple for a refund the next day, switched to Google's plan, and from now on will only have GPT review code 〔2026-12-20-daily#2〕.

### Is the $200 tier a new kind of unfairness

On December 21 an interview piece described a student who paid for the $200 Pro plan and used Astra to finish 8 weeks of coursework in one day, which set off an argument in the group 〔2026-12-21-daily#9〕:

- **Those who say the gap has always existed**: One member said that in the past some people's parents could order their subordinates to help, and that was the truly unbridgeable chasm; tokens are actually equalizing, and you don't have to buy them every month 〔2026-12-21-daily#9〕.
- **Those who say it's a heavy burden**: One member said $200 is roughly 1,400 yuan, a month's living expenses for many students 〔2026-12-21-daily#9〕.
- **Would a cheaper tier do**: One member asked why not buy the $30 tier instead; another thought the hard part is that output scales almost linearly with tokens, so if you put up $200, someone else can put up $400 〔2026-12-21-daily#9〕.
- **Those who say the problem is the teacher**: Three members thought the fault lies in the course design or the grading, and that an assignment judged only on the result is flawed to begin with 〔2026-12-21-daily#9〕.

## Practical Tips

- **Time your cards**: One member's analysis: save up work and use the card when you've burned through the quota two or three days into a new cycle, which effectively doubles your usage; using a card at the end of a cycle is only for emergencies 〔2026-09-16-daily#4〕.
- **Watch card expiry**: The expiry date on a Codex reset card means midnight at the start of that day 〔2026-07-11-daily#9〕; a card worth $80 on Pro is only worth $8 after downgrading to Plus, so use it before you downgrade 〔2026-09-13-daily#7〕.
- **Don't bet on an official reset**: One member gambled on a Christmas reset and used up their reset card for the 26th early; by the evening of December 24 it still hadn't come, with 4 days to go until their natural reset 〔2026-12-24-daily#8〕. The Christmas reset only arrived the next day 〔2026-12-25-daily#1〕.
- **Leave always-on agents a fallback**: In December one member ran out of quota on every account and couldn't do anything after that. Another member sets a model order for each session, so when one quota runs out it switches to the next automatically and only stops once every subscription is used up; another suggested falling back to an API plus [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) Flash 〔2026-12-26-daily#6〕.
- **Letting Codex use resets for you has a threshold**: Once you allow Codex to use a card for you within a conversation, it only kicks in when 10% or less of your quota is left 〔2026-10-22-daily#2〕.
- **Follow official announcements**: One member built an email alert service that watches Tibo's tweets 〔2026-09-12-daily#13〕, and codex-resets.com 〔2026-09-22-daily#12〕 and tiboreset.com 〔2026-12-27-daily#3〕 track historical resets.
- **Use the renewal rules**: ChatGPT auto-renewal doesn't reset the quota, but paying again after the plan expires does, though unused quota is forfeited at expiry 〔2026-11-09-daily#11〕; in September one member found that upgrading to $200 triggers a reset immediately 〔2026-09-04-daily#3〕.
- **Claude reset cards may trigger KYC**: In November one member warned that using an Anthropic reset card can also bring up identity verification, and another confirmed it happens 〔2026-11-15-daily#7〕; for account risks see [Claude Account Bans]({{ '/wiki/claude-ban/' | relative_url }}).
- **Set a cap on extra usage**: In April one member hit the 5-hour limit and burned through $200 of extra usage, luckily with a cap set 〔2026-04-17-daily#13〕; the API credit bundled with a ChatGPT subscription can also be driven negative by a single Pro model task 〔2026-11-24-daily#5〕.
- **Don't turn a subscription into an API, and don't bypass client checks**: One member each on Antigravity and the GLM Coding Plan got banned for this, the first by account and the second by IP; see above for what happened 〔2026-11-30-daily#1〕〔2026-06-23-daily#10〕.
- **Before using Persistent mode, ask whether you have a verifier**: The description on GPT-6.3 Astra's Persistent mode toggle itself says you'll hit usage limits faster; third-party data cited in one article showed that on an aggregate leaderboard with no automatic verifier, it spent three times as much and scored lower rather than higher 〔2026-12-13-daily#2〕.
- **Burning a week's quota in one day may get you logged out**: In December one member found that every time they used up a week's quota in a single day, OpenAI would log that computer out the next day for "detecting unusual activity" 〔2026-12-13-daily#2〕.
- **Keep company and personal accounts separate**: When paying for ChatGPT Business with an Amex offer, one member warned never to merge it with your personal account 〔2026-05-14-daily#5〕.

## Timeline

| Month | Main changes |
|---|---|
| 2026-04 | Zhipu stopped selling its old plans and added a weekly limit 〔2026-04-22-daily#3〕; [Copilot]({{ '/wiki/copilot/' | relative_url }}) announced a move to per-token billing 〔2026-04-27-daily#1〕 |
| 2026-05 | Anthropic loosened limits after partnering with SpaceX; the same month it announced separate billing for the Agent SDK 〔2026-05-06-daily#1〕〔2026-05-13-daily#2〕 |
| 2026-06 | The `-p` stripping was cancelled on the day it was due to take effect 〔2026-06-15-daily#8〕; GLM-5.2 caused Coding Plan shortages across all platforms 〔2026-06-26-daily#2〕 |
| 2026-07 | OpenAI ran repeated global resets around the GPT-5.6 launch and user-count milestones, and Anthropic followed 〔2026-07-09-daily#4〕〔2026-07-15-daily#1〕 |
| 2026-08 | Codex introduced paid resets 〔2026-08-18-daily#2〕; a SuperGrok Heavy discount had members working out how to milk it 〔2026-08-16-daily#1〕 |
| 2026-09 | GPT-6 Astra demand was so high that new Pro 20x subscriptions were paused 〔2026-09-10-daily#4〕; DevDay moved to linear pricing and several members considered switching to Claude 〔2026-09-29-daily#1〕 |
| 2026-10 | A forwarded calculation said the $200 Claude tier lasts much longer than Codex at the same price, and several members switched to Claude 〔2026-10-05-daily#3〕; OpenAI doubled usage on every Pro tier, and the $200 tier would no longer be cut 〔2026-10-29-daily#1〕; Claude Max 20x was renamed Ultra 〔2026-10-30-daily#1〕 |
| 2026-11 | OpenAI reportedly limited device counts on individual plans, with ChatGPT and Codex to share a pool from December 〔2026-11-01-daily#2〕; Anthropic gave everyone a full reset 〔2026-11-10-daily#3〕; Antigravity CLI charged quota at 4x for `--agent`, which Google later said had been reverted 〔2026-11-29-daily#3〕 |
| 2026-12 | For the first few days after GPT-6.3 Astra launched, the quota seemed impossible to use up 〔2026-12-12-daily#1〕; on the 20th members argued over whether the Astra quota had been cut in half 〔2026-12-20-daily#1〕; on the 21st Claude announced a limited-time quota boost of up to double 〔2026-12-21-daily#1〕; on the 25th Codex had its Christmas reset, then reset almost every day through the 29th and once more on the 31st 〔2026-12-25-daily#1〕〔2026-12-26-daily#1〕〔2026-12-27-daily#3〕〔2026-12-28-daily#2〕〔2026-12-29-daily#1〕〔2026-12-31-daily#3〕 |
| 2027-01 | On the afternoon of the 1st a member found Codex had reset again 〔2027-01-01-daily#5〕 |
