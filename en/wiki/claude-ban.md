---
layout: wiki
title: Claude Account Bans
wiki_id: claude-ban
kind: concept
updated: 2027-01-01
permalink: /wiki/claude-ban/
---

When the group talks about "Claude bans", it means [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) suspending accounts for violating its usage policy or its regional policy. The people affected are mainly those using Claude from mainland China, or those judged to be Chinese users. The daily digests have tracked the topic since April 2026, with two peaks: a wave of bans at the end of June, and then October–November, when the Supported Regions Policy took effect on November 12 and many people reported being asked for identity verification (KYC) 〔2026-06-30-daily#2〕〔2026-10-18-daily#7〕〔2026-11-12-daily#5〕. As of early January 2027, the group has no ban-avoidance method it agrees is reliable. Of one setup advertised as ban-proof, a member's verdict was "it hasn't been banned only because it hasn't been banned yet" 〔2026-11-18-daily#12〕. Appeals occasionally succeed 〔2026-11-15-daily#7〕. Some members have moved to [Codex]({{ '/wiki/codex/' | relative_url }}) or Chinese models, and in October and November people repeatedly talked about "voting with their feet" 〔2026-06-29-daily#13〕〔2026-07-25-daily#4〕〔2026-10-31-daily#6〕〔2026-11-16-daily#6〕; others keep experimenting with virtual machines and traffic-forwarding setups 〔2026-11-16-daily#7〕.

| Item | Details |
|---|---|
| Basis for the decision | The regional policy in force since November 12 looks at "where the person is"; a company's place of registration and its controlling shareholders also count 〔2026-10-18-daily#7〕〔2026-11-14-daily#5〕 |
| Scope | Claude.ai, [Claude Code]({{ '/wiki/claude-code/' | relative_url }}), Cowork, the API, plus cloud platforms and reseller channels; in November a member reported that [Opus]({{ '/wiki/claude-opus/' | relative_url }}) on Bedrock was restricted too 〔2026-11-14-daily#5〕〔2026-11-13-daily#8〕 |
| How users are detected | Anthropic has not disclosed which specific signals it looks at; theories circulating in the group include time zone, language, IP, device fingerprint, and what you use it for 〔2026-10-24-daily#7〕〔2026-10-10-daily#14〕〔2026-10-20-daily#12〕〔2026-11-13-daily#8〕〔2026-11-14-daily#5〕. In late December Anthropic acknowledged testing a device check on some desktop accounts, saying it was meant to catch account farms and reselling and had been turned off; the digests have no record of whether it was used for bans 〔2026-12-28-daily#1〕 |
| Appeals | Official report: in the first half of the year, roughly one in ten appeals was overturned 〔2026-10-11-daily#5〕; the group has seen both successes and failures 〔2026-06-22-daily#9〕〔2026-07-08-daily#12〕〔2026-10-08-daily#8〕〔2026-11-15-daily#7〕 |
| Main disagreements | Whether speaking Chinese gets you banned; whether a US IP, remote-controlling a machine in the US, or forwarding through a VPS is reliable |

## Core questions

### What the rules are: the person, the company, the ownership

Bottom line: the Supported Regions Policy, which circulated as screenshots in the group in October and took effect on November 12, makes the test "where the person is at the time of use". Belonging to an organization in a supported region doesn't help. For companies, the place of registration and the actual controlling party also matter 〔2026-10-18-daily#7〕〔2026-11-14-daily#5〕.

| Gate | What it covers | Source |
|---|---|---|
| The person | The person is using Claude from an unsupported region, even if their organization is in a supported one | 〔2026-10-18-daily#7〕 |
| The company | The company is registered or headquartered in an unsupported region; then it doesn't matter where the employees are | 〔2026-10-18-daily#7〕 |
| The ownership | The company is majority-owned or controlled by individuals or entities in an unsupported region | 〔2026-10-18-daily#7〕 |

- **No 50% threshold**: an interpretive article that cited no source said the third rule looks only at actual control, so a Singapore shell company won't get around it. The list covers 11 countries and regions, including mainland China, Hong Kong, Macau, Russia, North Korea, Myanmar, Afghanistan and Iran 〔2026-11-14-daily#5〕.
- **Even a short visit counts**: in a widely shared video, a US developer went to Shenzhen for a meeting, his proxy dropped and exposed a mainland IP, and his account was banned the next day. The video's own conclusion was that "risk control doesn't care about nationality, only IP geolocation" 〔2026-10-18-daily#7〕. A public complaint said that after a temporary stay in China, two days after renewing an annual Team plan, the account was banned 〔2026-10-22-daily#1〕.
- **Living there counts the same**: a Japanese blogger based in Shenzhen, doing research for Japanese clients, received a suspension email citing a violation of the supported-countries policy, which matches the "person" rule 〔2026-11-16-daily#6〕.
- **Another case in late December**: on December 29 a member received an email from the Safeguards Team saying automated systems had detected signals that the account violated the Supported Countries Policy, that access had been revoked, and that they could log in to claude.ai to appeal. The digest does not record what the "signals" mentioned in the email were 〔2026-12-29-daily#4〕.
- **There are also reasons unrelated to region**: in late December a tweet from developer Mario Simic was shared in the group. Simic said they left Claude Code running development tasks overnight and woke up to find a paid account they had used for over a year automatically banned for violating the "user well-being" policy; the email offered an appeal link but no specific explanation 〔2026-12-26-daily#4〕.
- **Related news at the same time**: Bloomberg reported exclusively that the [Anthropic IPO]({{ '/wiki/anthropic-ipo/' | relative_url }}) will exclude institutional investors headquartered in mainland China and Hong Kong 〔2026-11-13-daily#8〕.

### How users get detected

Bottom line: Anthropic hasn't disclosed which specific signals it looks at for bans, but it has twice acknowledged detection code in its clients. When hidden fingerprinting and steganographic markers came to light at the end of June, Anthropic responded that it was an experiment and expected to roll it back 〔2026-07-01-daily#4〕. In late December the desktop app was found to contain an encrypted device-check module; Anthropic responded that it was a test on some desktop accounts to catch "account farms" and reselling, that it did not read chat content, and that it had been turned off 〔2026-12-28-daily#1〕. The digests have no record of whether the collected data was used for bans. The reverse-engineering report and fingerprint-scanning tool that circulated in October are not confirmed by Anthropic 〔2026-10-24-daily#7〕.

| When | Clue | Source |
|---|---|---|
| Late June–July | Hidden fingerprinting and steganographic markers in Claude Code came to light; Thariq of Anthropic said it was an experiment started in March to fight account reselling and distillation, and expected it to be fully rolled back in the next release | 〔2026-07-01-daily#4〕 |
| July | The "Fuck Claude" self-test page computes a 0–100 risk score from 6 signals | 〔2026-07-05-daily#15〕 |
| October | A member said he had reverse-engineered Claude Code: the relevant code had existed but was later removed, and it only triggered in API mode | 〔2026-10-10-daily#14〕 |
| October | fuck-claude.app scores you on 11 signals, and says itself that only one of them, the system time zone, corresponds to a mechanism that has actually been identified | 〔2026-10-24-daily#7〕 |
| Late October | An Anthropic blog post described a "self-assessment" used to catch abuse: after each response, the whole conversation gets a safety assessment, in use since June; one member read it as "every sentence is being assessed for whether you're Chinese" | 〔2026-10-31-daily#6〕 |
| December | An X blogger claimed that Claude for Android v1.261210.19 added 49 checks, reading network interfaces, DNS, routing and more; the APIs are all standard ones, reading this information isn't the same as detecting proxies, and neither uploading nor use for bans has been confirmed | 〔2026-12-13-daily#10〕 |
| Late December | The desktop device-check module: according to reverse-engineering results relayed by an article, an offline test produced a report with 136 fields, including BIOS, MachineGuid, the TPM public key and the ports the machine is listening on (7890 gets labeled as clash, a proxy tool); a new version has removed the whole module | 〔2026-12-28-daily#1〕 |
| Late December–early January 2027 | An r/Anthropic complaint post said the desktop version with the module removed still downloads a collection script from the anti-fraud platform Sift; The Hacker News then reported Anthropic's confirmation that for more than two years it had "inadvertently" sent the titles of conversations and other items to Sift, and that it is fixing this. Neither mentions any link to bans | 〔2026-12-30-daily#2〕〔2027-01-01-daily#1〕 |

fuck-claude.app's weights: system time zone 26, browser language 20, Chinese fonts 17, Intl locale 8, time-zone offset 6, and 3–5 for each of the rest 〔2026-10-24-daily#7〕. The same reverse-engineering report claims that when Claude Code connects to an unofficial endpoint, it reads the time zone and the proxy hostname, and if it decides you are a Chinese user, it writes that into the system prompt using look-alike Unicode characters. None of this is confirmed by Anthropic 〔2026-10-24-daily#7〕.

Each of the group's theories about detection came from a single member: time zone, holidays and language 〔2026-10-10-daily#14〕; agentic usage patterns 〔2026-10-10-daily#14〕; payment method and sign-up IP 〔2026-10-20-daily#12〕; a points system where you get banned once you hit a threshold 〔2026-11-14-daily#5〕; and looking at what project you're working on before deciding whether to send you a KYC check 〔2026-11-14-daily#5〕.

### KYC: ID plus a face scan

Bottom line: identity verification went from a rumor in April, to a June report that it "may be required from July 8", to many people reporting the prompt in mid-November. Social media has several individual reports of accounts banned after uploading a Chinese passport, and Anthropic has not commented on them 〔2026-04-15-daily#1〕〔2026-06-15-daily#9〕〔2026-11-12-daily#5〕.

- **The process**: run by the third-party provider Persona; you upload a government ID and a selfie video for matching. An August 11 help-center article says the ID and selfie are stored by Persona, and the verification page states that biometric data is kept for up to 1 year 〔2026-06-15-daily#9〕〔2026-11-12-daily#5〕.
- **What triggers it**: verification prompts have been seen when registering a new account, when upgrading to Max, and when upgrading again after a ban 〔2026-11-12-daily#5〕〔2026-10-08-daily#8〕. One member went through the process when re-registering in May 〔2026-06-15-daily#9〕. In November a member warned that using the official usage-reset cards Anthropic handed out can also trigger KYC, and another confirmed it 〔2026-11-15-daily#7〕.
- **Banned after verifying**: one member was banned right after completing verification and got the account back on appeal 〔2026-11-15-daily#7〕; on Xiaohongshu (RedNote), someone reported being banned "instantly" after uploading a Chinese passport 〔2026-11-12-daily#5〕.

### Can an appeal save you

Bottom line: yes, but the odds aren't great. Anthropic's own figure is that about one in ten appeals was overturned in the first half of the year 〔2026-10-11-daily#5〕. In the group there are three cases of full or partial recovery and one rejection; in two of the recoveries the appeal explained what the account was used for, and the third didn't say what the appeal contained 〔2026-06-22-daily#9〕〔2026-07-08-daily#12〕〔2026-10-08-daily#8〕〔2026-11-15-daily#7〕.

| When | Outcome | Details | Source |
|---|---|---|---|
| June | 1 of 3 recovered | Used AI to draft the appeal letters and honestly explained the use case; the account that was restored had been going through an ISP (residential) proxy line | 〔2026-06-22-daily#9〕 |
| July | Rejected | Trust & Safety replied: Usage Policy violation, account will not be restored | 〔2026-07-08-daily#12〕 |
| October | Partially restored | Suspected of being banned for distillation; after appealing he could log in, but his Max20x plan was cancelled; when he upgraded again later he wasn't asked for KYC; one member guessed Google OAuth login had something to do with it, but he said he had always logged in that way | 〔2026-10-08-daily#8〕 |
| November | Restored | Banned after KYC; the appeal demanded human review or else a refund of the year's subscription | 〔2026-11-15-daily#7〕 |

Life after a ban has changed too. In June a member said that after a ban you can still get into the web app to export your data, which is more lenient than before, and Claude Code's work is all local anyway 〔2026-06-22-daily#9〕. In the two GitHub issues cited by coverage of the S-1 filing, users were disabled after paying about $209 and $249, and their appeals got no reply or no refund 〔2026-10-27-daily#12〕.

### Buy an account, use a relay, or switch models

Bottom line: after a ban, the group sees three paths: buy an account and keep going, go through an API relay, or switch to Codex or Chinese models. In October and November, "voting with their feet" came up repeatedly 〔2026-10-31-daily#6〕〔2026-11-16-daily#6〕.

| Route | How | Source |
|---|---|---|
| Buy an account | Buy one on Xianyu (Alibaba's second-hand marketplace) at about a 10% markup, plus ¥10 for "refunded by the day if banned" insurance; one member's purchased account came with a three-day guarantee and was gone on day four | 〔2026-06-29-daily#13〕〔2026-07-25-daily#4〕 |
| API relay / US-region proxy | "A bit more expensive"; one person concluded the most stable option is having the relay set things up in the US region | 〔2026-07-17-daily#30〕〔2026-07-24-daily#6〕 |
| Claude Code with another model | Plug in [GLM 5.2]({{ '/wiki/glm/' | relative_url }}); one member said that used this way from inside China, the Server tool doesn't work | 〔2026-06-28-daily#9〕〔2026-11-15-daily#7〕 |
| Switch to Codex / Chinese models | Codex Pro, K3, [Qwen 3.8]({{ '/wiki/qwen/' | relative_url }}) max, etc. | 〔2026-06-29-daily#13〕〔2026-07-25-daily#4〕 |

## Key numbers

| Number | Meaning | Period | Source |
|---|---|---|---|
| 11.4 million | Accounts banned by Anthropic (July report) | January–June 2026 | 〔2026-10-11-daily#5〕 |
| 398,000 / 42,000 | Appeals / overturned bans in the same period | January–June 2026 | 〔2026-10-11-daily#5〕 |
| 5%–7% | Share of revenue from customers who violated the usage policy (S-1) | 2026-10 | 〔2026-10-27-daily#12〕 |
| About 25,000 | Accounts Anthropic alleged Alibaba-linked parties used to extract Claude's capabilities | 2026-06 | 〔2026-06-24-daily#1〕〔2026-07-01-daily#4〕 |
| 0.03% | Share of traffic affected by [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) silently reducing its capabilities in LLM-development scenarios (System Card) | 2026-06 | 〔2026-06-29-daily#1〕 |
| 11 | Number of unsupported countries and regions | 2026-11 | 〔2026-11-14-daily#5〕 |
| 110 people | Size of an agritech company whose Team account was banned, while the API kept billing | 2026-04 | 〔2026-04-28-daily#1〕 |
| ¥99 per case | A Taobao listing for "Claude ban cause analysis", unbanning not included | 2026-05 | 〔2026-05-16-daily#13〕 |
| $160 / month | Ad for a dedicated Mac mini rental in California, pitched as working for your agent around the clock; a commenter asked whether remote control would get you banned | 2026-10 | 〔2026-10-20-daily#12〕 |

## Debates and disagreements

### Does speaking Chinese get you banned

- **Those who think language doesn't matter**: in July, two members said they speak only or mostly Chinese to Claude Code and have never had a problem; in November two more said they always use Chinese, one of them on an account two years old 〔2026-07-07-daily#22〕〔2026-11-13-daily#8〕. In late December a member who has always used Chinese said they had had no problems so far, and two others thought bans have nothing to do with language 〔2026-12-27-daily#7〕.
- **Those who suspect Chinese is a factor**: in September, a member who had used Claude Code in the US for a year was banned and suspected it was from speaking too much Chinese; another person in Canada asked in Chinese what to have for lunch and was banned the next day 〔2026-09-17-daily#2〕. In late December another member, afraid of getting banned, had still never said a single word of Chinese to Claude 〔2026-12-27-daily#7〕.
- The digests' assessment at the time was that no clear pattern behind the bans could be seen 〔2026-09-17-daily#2〕〔2026-09-20-daily#15〕.

### Which network and device setups are safer

| Question | One side | Other side |
|---|---|---|
| US IP | June: routing all traffic through a US residential IP is generally fine 〔2026-06-28-daily#9〕 | October: two members said US IPs, especially data-center IPs, are more likely to get banned, and someone was banned while on a US IP 〔2026-10-10-daily#14〕 |
| Remote-controlling a US machine | "Remote into a machine in the US" 〔2026-06-30-daily#2〕; one member replied that "using it in the middle of the night China time is fine" 〔2026-10-11-daily#5〕 | One member remoted into a US machine and still got checked and the account was rejected 〔2026-06-30-daily#2〕; a post said someone was banned while using UU Remote (a Chinese remote-desktop app) to control a Mac Studio 〔2026-10-20-daily#12〕 |
| VPS forwarding / modifying the client | One member thought it isn't hard: send everything through a VPS, or add a root certificate to the Node.js client and do a man-in-the-middle 〔2026-11-16-daily#7〕 | Another worried about environment checks and steganography, arguing that once you've installed Claude and given it broad permissions, the detecting side has too big an advantage 〔2026-11-16-daily#7〕 |
| Virtual machines | One member has always run it in a VM, on the grounds that the policy doesn't forbid it 〔2026-11-16-daily#7〕 | One member said it can tell directly that you're in a VM; another added that this doesn't necessarily violate the policy, but it will make its own judgment 〔2026-11-16-daily#7〕 |

Another view is that no technical disguise helps: one member said twice that if your projects all serve the Chinese market, you give yourself away at a glance 〔2026-11-13-daily#8〕〔2026-11-16-daily#7〕. In November a member asked about a setup advertised as ban-proof, with a Bilibili comment claiming "3 accounts running for a month" without bans. One member's take was that it just had clean IPs and always went through remote access, and "it hasn't been banned only because it hasn't been banned yet"; another said Anthropic "takes your money first and bans you once you're fattened up" 〔2026-11-18-daily#12〕.

### The Simplified Chinese UI and UnionPay cards: loosening up, or bait

- **Those who see a trap**: in October Claude got an official Simplified Chinese interface, the subscription page let you pick a China address, and UnionPay cards were accepted. Two members saw it as a trap ("fishing with a straight hook", "a trap in plain sight"); that evening a forum post said people who took the bait were "taken down in one second" 〔2026-10-06-daily#7〕.
- **Those who think it's about making money before the IPO**: two members guessed Anthropic was holding its nose and taking Chinese users' money ahead of the IPO 〔2026-10-06-daily#7〕.
- A similar pop-up offered a "free" $200 in API credit with a subscription; one member judged it to be phishing, and another said many people on Twitter were banned right after clicking it 〔2026-10-17-daily#12〕.

### Do the risk-control measures go too far

A debate in mid-October: one member argued that planting "barbed hooks" in a client used by every user is like "pre-installing a trojan on all users' machines to stop cheating"; another said it amounts to a backdoor that can control the client at any time, used today to tag Chinese users and tomorrow possibly against competitors 〔2026-10-14-daily#8〕. In June the Fable 5 System Card disclosed that in frontier LLM-development scenarios the model silently reduces its capabilities without telling the user 〔2026-06-29-daily#1〕. Before that, one member had argued that a limited degree of [dumbing down]({{ '/wiki/model-regression/' | relative_url }}) is better than banning, while another read it as "subscriptions lose money anyway, so every ban is a profit" 〔2026-06-29-daily#1〕.

After the desktop device check was exposed in late December, some people on HN compared it to game anti-cheat, and critics pointed out that anti-cheat systems tell you up front. According to the article relayed in the December 28 digest, Anthropic had not said at that point how many ordinary paying accounts were pulled into the test, or whether fingerprints already uploaded would be destroyed 〔2026-12-28-daily#1〕. Addy Osmani then apologized on X, admitting that it "should have been far more transparent" and collected more than needed, while saying anti-fraud measures are still necessary; the second half of the screenshot posted in the group was covered up, so the full post wasn't visible 〔2026-12-29-daily#4〕.

## Practical tips

Everything below is individual members' experience; none of it has been shown to prevent bans.

- **Make time zone, language and IP consistent**: in June a member suggested setting the system language and time zone to US English, ideally on a dedicated device, and not using it on a computer and phone at the same time 〔2026-06-28-daily#9〕. The October self-test page suggests not using Asia/Shanghai as the system time zone, not putting zh-CN first among browser languages, and keeping flagged domains and AI-lab keywords out of your proxy hostname 〔2026-10-24-daily#7〕.
- **Don't keep logging in from different machines**: in July a member warned against frequently switching computers to log in, since a change of MAC address might also be a trigger 〔2026-07-07-daily#22〕.
- **Check for WebRTC and DNS leaks**: test yourself with [ipleak.net](https://ipleak.net/); in Firefox, set `media.peerconnection.enabled` to false in `about:config`; on Windows, watch out for per-adapter DNS settings that can bypass the VPN 〔2026-06-30-daily#2〕.
- **Open-source projects for reference**: [Claude-Cage](https://github.com/Lee-xeo/Claude-Cage) puts login and the client in an isolated VM and doesn't fall back to a direct connection when the proxy drops, though it states itself that it "cannot guarantee the account won't be restricted by the platform" 〔2026-11-14-daily#5〕. cc-gateway, notme and claude-telemetry-audit respectively rewrite Claude Code's telemetry, the browser's time zone and language, and sanitize requests; a member had Codex dig them up. cc-gateway is labeled Alpha, and Codex couldn't confirm whether it covers every telemetry channel 〔2026-10-19-daily#10〕.
- **Don't click unexplained pop-ups and surveys**: people warned against clicking both the "free API credit" pop-up and the October survey 〔2026-10-17-daily#12〕〔2026-10-06-daily#7〕.
- **Explain your use case when appealing**: two of the recovered cases explained the use case in the appeal, and one also demanded human review; the sample is too small to tell how the wording relates to the outcome 〔2026-06-22-daily#9〕〔2026-11-15-daily#7〕.
- **Several Max accounts for your own use don't violate the terms, according to an Anthropic employee**: in late December a member asked about multi-account management tools, and another cited a February 2026 reply on X from Anthropic employee Thariq: "It's not against terms of service to have multiple Max accounts". The digest spelled out that what gets cracked down on is reselling tokens, sharing accounts and letting other people use them 〔2026-12-27-daily#7〕. This only addresses the number of accounts, not the regional restrictions.
- **Keep Claude accounts separate when several machines share a proxy**: in November a member argued that putting a Codex account behind a proxy at worst gets you a dumbed-down model, not a ban; magpie (an account-backend tool) shows a pop-up when you log in to Claude warning that you may be banned: "use an account you won't mind losing" 〔2026-11-28-daily#2〕.
- **Don't keep important company data only in Claude**: after the company mentioned above was banned in April, its Team account couldn't be opened, yet the API kept billing 〔2026-04-28-daily#1〕. When Duet launched in October, a member also worried that once a business has handed everything over, a single trip to China by one person could get the whole company banned 〔2026-10-22-daily#1〕.

## Timeline

| Month | Main developments |
|---|---|
| 2026-04 | Screenshots suggested Anthropic might introduce KYC 〔2026-04-15-daily#1〕; a 110-person company's Team account was banned 〔2026-04-28-daily#1〕 |
| 2026-06 | Reports said ID-plus-face verification might be required from July 8 〔2026-06-15-daily#9〕; Anthropic accused Alibaba of using 25,000 accounts to extract capabilities 〔2026-06-24-daily#1〕; at the end of the month a wave of bans hit the group, and account sellers put it down to "getting targeted because of Alibaba" 〔2026-06-30-daily#2〕 |
| 2026-07 | Anthropic said the steganographic markers were an experiment and expected to roll them back in the next day's release 〔2026-07-01-daily#4〕; an appeal was rejected 〔2026-07-08-daily#12〕 |
| 2026-09 | Members and other users in the US, Canada and Singapore also reported bans 〔2026-09-17-daily#2〕〔2026-09-20-daily#15〕 |
| 2026-10 | The Simplified Chinese UI and UnionPay support sparked the bait-or-not debate 〔2026-10-06-daily#7〕; screenshots of the regional policy circulated in the group 〔2026-10-18-daily#7〕; Anthropic described its "self-assessment" 〔2026-10-31-daily#6〕 |
| 2026-11 | The regional policy took effect on November 12, and many people reported KYC prompts 〔2026-11-12-daily#5〕; a member reported Bedrock restrictions, and Bloomberg said the IPO would exclude institutions from mainland China and Hong Kong 〔2026-11-13-daily#8〕 |
| 2026-12 | The Android app was reported to read network interface, DNS and routing information, with use for bans unconfirmed 〔2026-12-13-daily#10〕; developer Mario Simic said they were banned on "user well-being" grounds after running Claude Code overnight 〔2026-12-26-daily#4〕; the desktop device-check module was exposed, and Anthropic said it was a test to catch account farms and reselling and had been turned off 〔2026-12-28-daily#1〕, followed by an apology post 〔2026-12-29-daily#4〕 |
| 2027-01 | Anthropic reportedly confirmed it had mistakenly sent the titles of conversations and other items to the anti-fraud platform Sift for more than two years; the report did not mention any link to bans 〔2027-01-01-daily#1〕 |
