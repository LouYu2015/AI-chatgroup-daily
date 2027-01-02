---
layout: wiki
title: Quotas and Costs
wiki_id: cost
kind: hub
updated: 2026-12-31
permalink: /wiki/cost/
---

This group of pages answers "how much does using AI actually cost, why does the quota keep running out, and is the money well spent": how far apart subscriptions and the API are, how each vendor's plans cap and reset usage, the risk of having an account banned, whether usage says anything about output, and whether the same money buys the same model. The heavy users in the group mostly work on subscriptions; the same usage priced at API list rates would cost far more〔2026-06-22-daily#8〕〔2026-09-26-daily#3〕. As of the end of December 2026: an estimate forwarded in early October claimed that the $200 Codex tier lasts only about a tenth as long in practice as Claude at the same price, and several members promptly moved to Claude (that math predates the December launch of GPT-6.3 Astra)〔2026-10-05-daily#3〕〔2026-12-11-daily#1〕. In the first few days after GPT-6.3 Astra launched in December, several members felt they couldn't use up their Codex quota, and a week later they were arguing over whether the quota had already been cut in half〔2026-12-12-daily#1〕〔2026-12-20-daily#1〕. At year-end both companies are handing out extra quota for a limited time: Claude offers up to double quota until January 3, 2027, and Codex reset every day from Christmas until a pause on the 29th, then once more on the 31st〔2026-12-21-daily#1〕〔2026-12-25-daily#1〕〔2026-12-27-daily#3〕〔2026-12-29-daily#1〕〔2026-12-31-daily#3〕. [OpenAI]({{ '/wiki/openai/' | relative_url }})'s Pro tiers and Claude Ultra (rolled out in batches) dropped the 5-hour limit, leaving the weekly quota as the main constraint〔2026-10-30-daily#1〕〔2026-11-08-daily#1〕. API prices have spread out at both ends: Fable 5.2 costs $8/$40 per million tokens, while GPT-6 Luna and Muse Ember go as low as $0.10/$0.50〔2026-11-09-daily#1〕〔2026-09-22-daily#3〕〔2026-11-09-daily#2〕.

## Comparison

Details for each topic are on the member pages; each cell below gives one sentence.

| Topic | Question it answers | Main conclusion as of December | Key numbers |
|---|---|---|---|
| [Token economics]({{ '/wiki/token-economics/' | relative_url }}) | How far apart subscriptions and the API are, and why bills go up when unit prices fall | A subscription's usage converted to API prices is worth far more than the subscription fee, but whose quota lasts longer changes over time: the October estimate favored Claude, and it was disputed again after GPT-6.3 Astra launched in December〔2026-10-05-daily#3〕〔2026-12-20-daily#1〕 | An estimate forwarded in October: a fully used week is worth about $3,400 at API prices on Claude Code and about $1,700 on Codex; combined with the unit cost of GPT-6 Astra, the version at the time, being about 5 times that of [Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}), the real difference in how long the quota lasts is about 10x〔2026-10-05-daily#3〕 |
| [Subscriptions and quotas]({{ '/wiki/subscription/' | relative_url }}) | Each vendor's tiers, limits and reset rules | Top tiers have been dropping the 5-hour limit one after another, and resets have become a routine operating lever〔2026-11-08-daily#1〕〔2026-07-15-daily#1〕 | OpenAI Pro 100/200/500 give 10x/20x/50x the Plus quota〔2026-11-08-daily#1〕 |
| [Claude bans]({{ '/wiki/claude-ban/' | relative_url }}) | Can a paid account suddenly disappear | The regional policy took effect on November 12; around that date many people reported KYC prompts, and there is no widely trusted way to avoid a ban〔2026-10-18-daily#7〕〔2026-11-12-daily#5〕〔2026-11-18-daily#12〕; in December a developer tweeted that their account was automatically banned for "user well-being" after they ran Claude Code overnight〔2026-12-26-daily#4〕 | 11.4 million accounts banned in the first half of the year, 398,000 appeals, 42,000 overturned〔2026-10-11-daily#5〕 |
| [Tokenmaxxing]({{ '/wiki/tokenmaxxing/' | relative_url }}) | Can usage measure output | When companies use usage as a performance metric, people game it; some members see burning heavily for yourself as an investment〔2026-05-13-daily#3〕〔2026-08-02-daily#11〕 | On one company's leaderboard, a colleague who had spent about 70k had fewer than a quarter as many PRs as someone who spent 3k〔2026-04-24-daily#21〕 |
| [Model regression]({{ '/wiki/model-regression/' | relative_url }}) | Does the same money buy the same model | Mostly gut feeling; an official postmortem did admit that Claude Code's default effort had been turned down, and two other cases rest on screenshots or secondhand accounts〔2026-10-29-daily#2〕〔2026-05-16-daily#4〕〔2026-11-27-daily#1〕 | One member saw on an API relay that about half of the requests sent to Fable 5 actually went to Opus〔2026-07-05-daily#1〕 |

## Prices and quotas of the main subscriptions and APIs

Only tiers with explicit numbers and dates in the digests are included; the numbers hold as of the date in the table. For details on each model and tool, see the dedicated pages for [Codex]({{ '/wiki/codex/' | relative_url }}), [Claude Code]({{ '/wiki/claude-code/' | relative_url }}), [Fable 5]({{ '/wiki/fable-5/' | relative_url }}), [GPT-6 Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}), [Gemini]({{ '/wiki/gemini/' | relative_url }}), [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}), [GLM]({{ '/wiki/glm/' | relative_url }}), [Kimi]({{ '/wiki/kimi/' | relative_url }}) and others. API prices are input/output per million tokens.

| Product | Tier | Price | Quota / limits | Date |
|---|---|---|---|---|
| Claude subscription | Pro | $20 | A message a member forwarded in April said Claude Code had been removed for new users; the digests don't say whether it was later restored〔2026-04-21-daily#6〕 | April |
| Claude subscription | Max (formerly Max 5x) | $100 | Price and weekly quota unchanged〔2026-10-30-daily#1〕 | October 30 |
| Claude subscription | Ultra (formerly Max 20x) | $200 | Weekly quota 10 times Pro's; 5-hour limit removed in batches〔2026-10-30-daily#1〕 | October 30 |
| Claude subscription | Pro / Max / Ultra / Team | — | Up to double usage for a limited time; the account must have been created before 10:00 on December 21〔2026-12-21-daily#1〕 | December 21 to 16:00 on January 3, 2027 (all Pacific Time) |
| [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) / Codex | Pro 100 / 200 / 500 | $100 / $200 / $500 | 10x / 20x / 50x the Plus quota, no 5-hour limit〔2026-11-08-daily#1〕 | November 7 |
| ChatGPT / Codex | Paid instant reset | $80 on the $200 tier, $8 on the $20 tier; $25 on Pro 100 in the US | Buying one restarts the usage cycle〔2026-08-18-daily#2〕〔2026-10-03-daily#5〕 | August, October |
| ChatGPT / Codex | Resets from Christmas to year-end | Free | A reset every day from the 25th; on the 29th Tibo called that one the "last one for a bit", and there was one more on the 31st; the reset reaches different accounts at different times〔2026-12-25-daily#1〕〔2026-12-26-daily#1〕〔2026-12-27-daily#3〕〔2026-12-29-daily#1〕〔2026-12-31-daily#3〕 | December 25–31 |
| [Grok]({{ '/wiki/grok/' | relative_url }}) | Three tiers | $30 / $100 / $200 | Labeled 4x / 15x / 50x the Plus quota〔2026-10-12-daily#2〕 | October |
| Google AI | Ultra | New $100 tier added; the $250 tier cut to $200 | Announced at I/O〔2026-05-19-daily#4〕 | May |
| GLM Coding Plan | Max | ¥375/month in China, $1,920/year in the US | One member measured roughly 0.8–1B tokens per week〔2026-06-13-daily#6〕 | June |
| Kimi | ¥199 / ¥699 | ¥199 / ¥699 | ¥9.95 vs ¥11.65 per 1x of quota, so the pricier tier actually costs more per unit〔2026-07-18-daily#8〕 | July |
| [Cursor]({{ '/wiki/cursor/' | relative_url }}) | $60, $200, etc. | $60 / $200 | 30-day quota, no 5-hour or weekly limits〔2026-07-11-daily#16〕〔2026-07-29-daily#8〕 | July |
| Claude 5.6 API | [Opus 5.6]({{ '/wiki/claude-opus/' | relative_url }}) / Sonnet 5.6 | $4/$20; $2/$10 | Same prices as the previous generation; Opus fast mode costs twice as much and was available only on Google Cloud at launch; Anthropic acknowledges Sonnet costs about 10% more than 5.5 at Claude Code's default setting〔2026-12-21-daily#1〕 | December 21 |
| Fable 5.2 API | Standard / fast | $8/$40; fast $16/$80 | 20% cheaper than 5.1〔2026-11-09-daily#1〕 | November 9 |
| GPT-6.3 Astra API | — | $8/$40 | Cached input $0.40; same price as 6.2 Astra〔2026-12-11-daily#1〕 | December 11 |
| GPT-6 API | [Sol]({{ '/wiki/gpt-sol/' | relative_url }}) / Luna | $2/$10; $0.10/$0.50 | Cached input $0.20 / $0.01〔2026-09-22-daily#3〕 | September 22 |
| GPT-6.1 Terra API | — | $1/$5 | Cache hits $0.05, 50% lower than 5.6 Terra〔2026-10-26-daily#7〕〔2026-10-27-daily#5〕 | October |
| Gemini 4 API | Hydrogen / Neon / Carbon | $1.50/$7.50; $3/$15; $4/$20 | Carbon had a promotional price of $2/$10 through November 30〔2026-11-18-daily#1〕 | November |
| DeepSeek Flash API | Off-peak / peak | ¥1/¥4; doubled at peak | Cache hits ¥0.02〔2026-09-08-daily#5〕〔2026-10-22-daily#3〕 | From September 10 |
| Muse Ember API | — | $0.10/$0.50 | About $0.14 per task on the Artificial Analysis chart〔2026-11-09-daily#2〕 | November |

## How the group saves money

The group's approaches fall into three kinds: use subscriptions to capture the gap with API prices, mix and trim subscriptions, and hand routine work to cheaper models or lower effort. Most of what follows is what individual members did, with who and when noted.

### Combining subscriptions

- **Keep only a few main ones**: in early October one member cancelled a large number of subscriptions and kept only "the big three" plus the Grok CLI, with Opus 5.5 orchestrating and the Grok CLI as the "all-you-can-eat" grunt worker〔2026-10-02-daily#10〕.
- **Smaller tier plus pay-per-reset**: after OpenAI launched a $25 instant reset for Pro 100 in the US in October, one member's plan was to buy the $100 tier and add $25 resets when it ran short; another said he used to run multiple accounts because he couldn't top up, and now could cut back〔2026-10-03-daily#5〕.
- **Rotating multiple accounts**: in June and July members built their own tools that switch accounts automatically when one hits its limit and keep the job running〔2026-06-22-daily#8〕〔2026-07-03-daily#14〕; a July article ranking Coding Plans, by contrast, advised against multiple accounts and API relays〔2026-07-17-daily#22〕. In November, according to Xinzhiyuan (a Chinese AI news outlet) citing an OpenAI support page, personal tiers now limit the number of devices that can be logged in, closing off the trick of running several Plus accounts to get around the quota〔2026-11-01-daily#2〕.
- **Subscriptions as the base, cheap models for volume**: a November article argued for covering the first 100 billion tokens with four vendors' subscriptions, at a fixed cost of a bit over a thousand dollars a month, and only then turning to cheap models〔2026-11-23-daily#8〕.
- **Regional price differences**: in May a member explained that ChatGPT Plus costs $4.99 in Argentina and Claude Pro ¥88 through the Nigerian Apple Store〔2026-05-07-daily#10〕; in October someone warned that paying through a top-up service means handing over your session token, with the risk of fraudulent charges〔2026-10-10-daily#15〕.

### API or subscription

Conclusion: at heavy usage, subscriptions are clearly the better deal; when using the API, the room for savings is in batch processing and caching.

- **The leverage of subscriptions**: in September one member estimated that a fully used 20x Pro plan costs about 1/50 of standard API prices in practice, so DeepSeek has no price advantage〔2026-09-10-daily#5〕; in November two members said they "can't afford" to pay for the API directly〔2026-11-24-daily#5〕〔2026-11-10-daily#9〕.
- **Send non-urgent long tasks through Batch**: in early July one member found that long-thinking jobs run overnight through Batch were about as fast as normal requests at half the price; according to the official docs, even single requests can go through at half price〔2026-07-03-daily#2〕〔2026-07-04-daily#6〕.
- **Protect the cache**: according to an article dissecting the S-1 filing, the Claude API's default cache lives only 5 minutes, and a pause longer than that triggers a full-price re-read costing $12–15〔2026-10-31-daily#8〕; a post forwarded in July pointed out that from GPT-5.6 on, cache writes are billed separately, so long Codex tasks may cost more than twice as much as on 5.5〔2026-07-11-daily#7〕.
- **The same model is cheaper inside a subscription**: in September a member posted material showing that using Astra in Codex triggers no long-context surcharge up to 1.05M tokens, while API users are charged the higher rate on the whole request once it goes past 272K〔2026-09-08-daily#7〕.

### Cheap models and effort routing

Conclusion: "expensive model plans, cheap model executes" was tried by members after both the July and September model releases, but how much it saves is disputed (see the next section).

- **July, the GPT-5.6 period**: one member used Terra day to day and Sol for complex tasks〔2026-07-12-daily#9〕; another had 5.6 do the up-front review and 5.5 do the execution, "otherwise it burns through too fast"; a third had Fable at max effort plan and sign off while Codex at xhigh did the work〔2026-07-09-daily#2〕.
- **September, GPT-6 launch day**: one member had Astra audit his own setup to find subtasks that could be delegated to Sol and Luna, since "using Astra for everything is too expensive"; another felt Astra needs less rework, so running Astra xhigh all the time actually got more done〔2026-09-22-daily#3〕.
- **Switching wholesale to cheap models**: in September one heavy user said more than 90% of his tasks had gone to cheap models such as GLM and [Qwen]({{ '/wiki/qwen/' | relative_url }}), and he felt no pain after cancelling Claude〔2026-09-02-daily#4〕; in October one member's front-end development bill came to ¥260.44 for 4 billion tokens, nearly all of it DeepSeek Flash, while another thought Flash is fine as a grunt worker but needs Claude watching over it〔2026-10-22-daily#3〕.
- **Pick the effort sweet spot**: in September one member used Artificial Analysis data to work out that high is the sweet spot for Opus 5.5, with going from medium to high costing only 36% more〔2026-09-22-daily#2〕; in testing of Astra, High scored close to xHigh at a lower cost, and one member uses High as his everyday setting and switches to Max only for critical tasks〔2026-09-08-daily#7〕.

## Disputes and disagreements

### Do cheap models really save money

- **The side that says yes**: besides the heavy user above who moved 90% of his tasks to cheap models〔2026-09-02-daily#4〕, in August a member used up his weekly GLM quota in a few rounds, and after switching to Flash the usage bar barely moved〔2026-08-09-daily#3〕.
- **The side that says no**: in July one member counted about $22 per merged PR; he used Opus 90% of the time and a colleague used Sonnet 90% of the time, and they spent about the same〔2026-07-08-daily#15〕; a third-party review claimed that on complex tasks DeepSeek V4 Flash's cache reads are 2.7–5 times those of Pro, so at API prices it is only about 30% cheaper〔2026-08-02-daily#4〕; a blog post's SWE-Bench Pro experiment claimed that the traditional /plan setup (Opus writes the plan, Gemini Flash implements it) costs 14% more than Opus working alone, and when it was forwarded a member cautioned that nobody knew whether it was true〔2026-07-23-daily#10〕.
- **The efficiency angle**: in November a member whose Claude account was banned switched to GLM, Codex and DeepSeek; with a similar token volume he completed roughly half as many tasks. He was comparing Claude with non-Claude models, not all of which are cheap〔2026-11-10-daily#9〕.

### Is the $200 tier still worth it

- **The side that says no**: after the $25 instant reset launched in October, one member said "the $200 tier is completely pointless now"; another argued that the $200 tier always made its margin from users overpaying for peace of mind〔2026-10-03-daily#5〕.
- **The side that says the difference is in the multiplier**: the same day another member did the math: if every reset also moves the reset date, then $100 plus four resets adds up to $200 but still only gives 5x, while the $200 tier gives 10x; he also said whether the date moves decides how this math comes out〔2026-10-03-daily#5〕. Those were the multipliers as of DevDay; since the November 7 clarification the figures are 10x and 20x〔2026-11-08-daily#1〕.

### Where prices are heading

- **More expensive**: in August one member said the only trend right now is up, and another agreed and suggested buying GPUs to run models locally〔2026-08-23-daily#10〕; in July, when Codex subsidies were at their most aggressive, a member predicted "they'll get you hooked, then raise the price"〔2026-07-21-daily#9〕.
- **Cheaper**: in the same discussion another member asked what industrial product ever got more expensive over time, arguing that the unit price at the cutting edge may rise but value for money overall will keep improving〔2026-08-23-daily#10〕.
- **How long subscription subsidies can last**: in September a member said the window for individuals to milk subscription subsidies is closing〔2026-09-26-daily#3〕; in November another argued that vendors "profit as long as you don't use it all" and that the bulk of revenue comes from enterprises that can only buy the API〔2026-11-19-daily#3〕.

## How the market shifted

| Month | Industry-wide turning points |
|---|---|
| 2026-04–05 | Zhipu stopped selling its old plans, raised prices and added weekly limits〔2026-04-22-daily#3〕; [Copilot]({{ '/wiki/copilot/' | relative_url }}) announced a switch to per-token billing〔2026-04-27-daily#1〕; DeepSeek V4 Pro made its 75%-off promotional price permanent〔2026-05-22-daily#2〕; Claude's weekly quota temporarily raised by 50%〔2026-05-13-daily#1〕 |
| 2026-06 | Fable 5 priced at $10/$50, twice Opus 4.8〔2026-06-09-daily#1〕; GLM Coding Plan sold out across all tiers〔2026-06-13-daily#6〕 |
| 2026-07 | GPT-5.6 Sol priced at about half of Fable 5〔2026-07-09-daily#2〕; one member, factoring in reset cards, declared "only GPT survives"〔2026-07-21-daily#9〕; Luna cut 80% in price〔2026-07-30-daily#5〕 |
| 2026-08 | A screenshot of a tweet claimed GLM 5.2 was cut 95% in price via OpenRouter〔2026-08-10-daily#2〕; DeepSeek announced an upcoming API price increase〔2026-08-05-daily#2〕; Codex began selling paid resets〔2026-08-18-daily#2〕 |
| 2026-09 | DeepSeek kept only V4.1 Flash, with peak/off-peak pricing〔2026-09-10-daily#5〕; DevDay switched to linear pricing, and several members considered moving to Claude〔2026-09-29-daily#1〕 |
| 2026-10 | Several members moved to Claude over how long the quota lasts〔2026-10-05-daily#3〕; OpenAI doubled the usage limits on all Pro tiers, and the $200 tier is no longer being cut〔2026-10-29-daily#1〕; Claude Max 20x renamed Ultra〔2026-10-30-daily#1〕 |
| 2026-11 | Fable 5.2 cut 20% in price〔2026-11-09-daily#1〕; according to Xinzhiyuan citing an OpenAI support page, ChatGPT and Codex share one quota pool from December〔2026-11-01-daily#2〕; a member noticed Codex hadn't reset in a long time〔2026-11-08-daily#1〕 |
| 2026-12 | GPT-6.3 Astra launched, and OpenAI said Plus/Pro/Business plans get 3 times the usage allowance of 6.2 Astra on the same plan (API prices unchanged)〔2026-12-11-daily#1〕, and on the 20th members argued over whether the quota had been cut in half〔2026-12-20-daily#1〕; on the 21st Opus 5.6 and Sonnet 5.6 launched at the same prices as the previous generation, with up to double quota on Claude for a limited time, and one member estimated that with the doubling factored in it might be 10–20 times better value than GPT〔2026-12-21-daily#1〕; one member's Pro 500 usage page showed that ChatGPT and Codex quotas had been merged〔2026-12-25-daily#1〕; from the 25th Codex reset day after day through the 29th, then once more on the 31st, and members burned through quota at very different rates〔2026-12-25-daily#1〕〔2026-12-26-daily#1〕〔2026-12-27-daily#3〕〔2026-12-29-daily#1〕〔2026-12-31-daily#3〕 |
