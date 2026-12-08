---
layout: wiki
title: NVIDIA
wiki_id: nvidia
kind: concept
updated: 2026-11-24
permalink: /wiki/nvidia/
---

When the group talks about NVIDIA, it is mostly about three things: whether you can get its cards and whether you can afford them (anything from an RTX 3060 to a DGX Spark or a B300); the role it plays in the AI industry (buying Hugging Face, guaranteeing its downstream customers' GPU purchases); and the dozen or so days in November 2026 when Jensen Huang resigned and then came back. In the first half of the year, NVIDIA showed up in the digests mostly as scattered hardware and rental-price news. From November 8 the leadership crisis took up a section almost every day, and more than half of all the digest content about NVIDIA is concentrated in those two weeks〔2026-11-08-daily#10〕〔2026-11-24-daily#8〕. As of October, the compute rental prices recorded in the digests had risen steadily, and the older 128GB DGX Spark had gone up in price and sold out in many places〔2026-09-16-daily#7〕〔2026-10-02-daily#3〕. Jensen Huang was reinstated after the unanimous board vote reported in the November 23 digest, and NVDA rose about 30% that day〔2026-11-23-daily#1〕.

| Item | Details |
|---|---|
| NVIDIA cards members own | Members have posted setups with a 4090, dual 5090s and several 5060 Tis; for how they run models and how fast, see [Local Models and Inference]({{ '/wiki/local-inference/' | relative_url }})〔2026-09-29-daily#14〕 |
| Hardware market | In October the older 128GB DGX Spark listed at $6,949 in the US and was sold out in many places; the new 64GB version is $4,999〔2026-10-02-daily#3〕 |
| Cloud rental prices | One-year H100 leases rose from $1.70/h in October 2025 to $2.35/h in March 2026; Nebius raised prices across the board by 17%–21% from October〔2026-05-20-daily#5〕〔2026-09-16-daily#7〕 |
| November leadership change | November 12 digest: Jensen Huang resigned and CFO Kress took over on an interim basis; November 23 digest: the board voted unanimously to reinstate him〔2026-11-12-daily#1〕〔2026-11-23-daily#1〕 |
| Main disagreements | Whether the affair was a personal-conduct issue or a political move; whether NVIDIA would be badly hurt without Jensen Huang〔2026-11-08-daily#10〕〔2026-11-11-daily#9〕 |
| Export controls and China | Two members said, respectively, that the China-specific 5090D V2 isn't being cleared by customs and that big companies' cards come in via Singapore; see [Export Controls]({{ '/wiki/export-control/' | relative_url }})〔2026-10-02-daily#3〕 |

## Core questions

### Hardware: cards are getting harder to buy, and old models are coming back

Bottom line: in the second half of 2026, NVIDIA card news in the digests was mostly about price hikes, shortages, revived production and rumors of discontinuation. By model:

| Model | When | What happened |
|---|---|---|
| RTX Spark (Surface Laptop Ultra) | May 31 | The first Surface with RTX Spark; the same week it was reported that NVIDIA is working with MediaTek on PC chips for Windows on Arm〔2026-05-31-daily#6〕 |
| RTX 3060 8GB / 12GB | From early 2026 | The 8GB went back into production in Q1 and the 12GB went back on sale in July; this is a fresh GA106 tape-out, not old stock being cleared〔2026-08-26-daily#7〕 |
| RTX PRO 6000 Blackwell | September | $16,000 on NVIDIA's official US Marketplace〔2026-09-16-daily#7〕 |
| DGX Spark 64GB | October | MSRP $4,999, on sale from six OEMs starting October 23, 273 GB/s memory bandwidth〔2026-10-02-daily#3〕 |
| DGX Spark 128GB | October | Being phased out faster; €4,669 in Europe, and one member said it went up €1,000 in under two months〔2026-10-02-daily#3〕 |
| RTX 5090 | October | Dexerto said it had been discontinued so the capacity could go to data-center chips; one member pointed out this was only a rumor〔2026-10-12-daily#7〕 |
| Dell B300 (3T configuration) | Late September | Someone on WeChat Moments was offering near-stock units with four-week delivery at 10.5 million per unit (the digest doesn't give a currency), in a batch of 64; MSRP is over $500,000〔2026-09-29-daily#14〕 |

- **RTX Spark vs. DGX Spark**: in late May @Innocent Raccoon estimated the RTX Spark's bandwidth at about 600G, higher than the 290G of the DGX Spark (128GB model) at the time, and was glad not to have bought a DGX Spark; another member asked, "isn't running big models on Windows just asking for pain?"〔2026-05-31-daily#6〕.
- **Why the 3060 is back**: the reasons passed along were threefold: Samsung's 8nm process doesn't compete with the 50 series for TSMC capacity, GDDR6 avoids the GDDR7 bottleneck, and fewer memory chips keep the cost low. The member who forwarded this also warned that anyone who wants a 50-series card should buy soon, since capacity would be cut further in the second half of the year〔2026-08-26-daily#7〕.
- **LPDDR5 is tight too**: in October @Attentive Panda judged that local deployment is catching on faster than expected, and that LPDDR5 capacity is being squeezed by DGX Spark and robotics; one member said their company could barely even get AGX Thor anymore〔2026-10-02-daily#3〕.
- **The B300 futures price gap**: in the same section another member said spot units usually go for around 14 million, and someone else estimated monthly rent per unit at 220,000–250,000〔2026-09-29-daily#14〕.

### Data-center compute: rental prices rose all year

Bottom line: from May to October, the H100 and Blackwell rental prices in the digests only went up; members were skeptical of some of the capacity forecasts.

- **The bottleneck isn't the GPU itself**: in May a forwarded article argued that the real chokepoints are HBM and CoWoS packaging. Only three companies in the world can make HBM, and TSMC's packaging capacity is booked through mid-2027. A small or mid-sized team's Q2 training budget of $40,000 became $80,000–120,000 after moving to on-demand pricing〔2026-05-20-daily#5〕.
- **[Google]({{ '/wiki/google/' | relative_url }}) renting SpaceX's GPUs**: June reports said Google would pay $920 million a month from October 2026 to June 2029 to rent about 110,000 NVIDIA GPUs. @Cautious Grizzly used GPT to work this out to about $11.6/GPU-hour and judged it expensive for bare GPUs, but at the upper end of normal once a high-availability cluster, SLA and priority delivery are included〔2026-06-05-daily#2〕.
- **Old cards aren't depreciating**: in September Jensen Huang tweeted that H100 rental prices were up 22% month over month, to $3.28/hour. One member said that when demand outstrips supply, depreciation "just doesn't happen." As for how many years the industry depreciates over, one member said three, and another said it used to usually be five〔2026-09-07-daily#5〕.
- **Capacity forecasts in doubt**: an October outlook forecast 73k NVL72 racks for 2026E and 96k for 2027E, with SpaceX as the biggest VR200 buyer in 2027E. @Lively Alpaca, who forwarded it, ran the numbers against NVIDIA's revenue estimates and CoWoS capacity and concluded the ceiling isn't that high; another member also felt the committed compute-hours don't match actual capacity〔2026-10-26-daily#12〕.

### NVIDIA's business: from selling cards to "the AI central bank"

Bottom line: during the November leadership change, a long article and a Bloomberg chart forwarded to the group called NVIDIA the "central bank" of the AI industry, meaning it funds its downstream customers rather than just supplying them. The supporting numbers come from media long-reads and SemiAnalysis; the group did not verify them independently.

| Move | When | What the group thought |
|---|---|---|
| Acquired LeptonAI ($700 million); a year later the CEO left, and DGX Lepton fell short of expectations | June 30 digest | Two members joked that the founder "got out fast" and "has really figured out this startup thing"〔2026-06-30-daily#6〕 |
| Jensen Huang announced the "Open Safe AI Alliance" with 37 founding members | July 28 | Discussion in the group centered on [Anthropic]({{ '/wiki/anthropic/' | relative_url }}), which neither signed nor joined〔2026-07-28-daily#3〕 |
| Reportedly agreed to acquire Hugging Face for $12.9 billion | August 26 digest | One member agreed it was NVIDIA's acquisition that "makes the most sense"〔2026-08-26-daily#4〕 |
| Guaranteeing and taking stakes in downstream customers' GPU purchases | Under discussion in the summer, at scale by fiscal Q2 | In November, a long article and a Bloomberg chart called this "the AI central bank"〔2026-11-13-daily#3〕〔2026-11-14-daily#1〕 |

- **The logic of buying HF**: as reported, NVIDIA's biggest customers are all building their own chips, and the more concentrated closed models become, the weaker NVIDIA's bargaining power. If it owns the distribution hub for open models, the models are free but training and inference still need compute. The price was about 86 times HF's annualized revenue (about $150 million)〔2026-08-26-daily#4〕. In September the group noticed that the first six digits of the $12,930,300,000 deal price, 129303, are the decimal Unicode code point of the 🤗 emoji〔2026-09-05-daily#7〕.
- **Open-source work**: SemiAnalysis noted that the Blackwell kernel libraries NVIDIA DevTech built with Chinese labs (DeepGEMM, DeepEP, FlashKDA and others) are widely used by SGLang and vLLM, and worried that without Jensen Huang as the champion of open source, that work could go back to being closed〔2026-11-14-daily#1〕.
- **Size of the guarantees**: SemiAnalysis said off-balance-sheet guarantees totaled $530 billion as of fiscal Q2, up from $184 billion the previous quarter, and that customers were buying a "Jensen put"〔2026-11-14-daily#1〕. Another long article put equity stakes at about $60.8 billion and said accounts receivable rose to $63.1 billion within six months, 70% of it concentrated in the top five customers〔2026-11-13-daily#3〕.
- **Who doesn't like NVIDIA cards**: a November Xiaohongshu (RedNote) post claimed that among Anthropic's four main compute platforms, NVIDIA is the most marginal. The group offered three explanations: "they're expensive and you can't get them"; a third-party company calculated that inference on AMD cards costs a third of what it does on B300; and the explanation @Lively Alpaca got from an AI, that open-model companies only rent spot capacity and value the liquidity of NVIDIA cards, while only the big closed-model labs can afford long-term ASIC contracts〔2026-11-16-daily#3〕.

### The November leadership change: Jensen Huang resigns and returns

Bottom line: from admitting the affair to being reinstated took about two weeks. The group had several explanations for what set it off and reached no conclusion; most of the sources passed along were anonymous insiders and media reports, and the digests repeatedly noted that the evidence was indirect〔2026-11-13-daily#2〕〔2026-11-14-daily#3〕.

| Digest date | Event |
|---|---|
| November 8 | Jensen Huang admitted an intimate relationship with a businesswoman whom US officials determined was working for Chinese intelligence; the company opened an internal investigation〔2026-11-08-daily#10〕 |
| November 11 | WSJ said the company was preparing to remove him, and the Polymarket odds of him stepping down by year-end jumped to 78% in one day; a relationship with the company's VP of healthcare also came to light〔2026-11-11-daily#9〕 |
| November 12 | Official announcement: he resigned as president, CEO and director; CFO Colette Kress became interim CEO and Harvey C. Jones became the first board chair〔2026-11-12-daily#1〕 |
| November 13–16 | The "Stand with Jensen" petition grew from 7,181 signatures to nearly 180,000; CNBC, citing anonymous sources, said the board had not discussed bringing him back〔2026-11-13-daily#1〕〔2026-11-16-daily#4〕 |
| November 17 | Jensen Huang issued a statement saying he was willing to return; the same day, Q3 earnings showed $107.6 billion in data-center revenue, beating expectations; a Yahoo Finance headline said the board would not restore him as CEO〔2026-11-17-daily#3〕 |
| November 23 | The board voted unanimously to reinstate him effective immediately and created a new national security and export control committee; Kress returned to the CFO role〔2026-11-23-daily#1〕 |

- **The businesswoman's status was unresolved**: on November 12 CNN reported that the US intelligence community still could not determine whether she was spying for Beijing, and that the FBI counterintelligence investigation had been going on for at least a year. Her Singapore company, Megaspeed, was a major buyer of NVIDIA chips and had been under investigation since 2024 on suspicion of transshipping restricted chips〔2026-11-12-daily#1〕.
- **Why he had to resign**: @Big Day in the Group argued the reason was legal. When the company files earnings it has to certify there was "no material management lapse"; a relationship with someone in your reporting line is a conflict of interest, and if something goes wrong after executives sign off, they could be personally liable. Not signing would mean delaying the earnings report, so the board had no choice but to cut ties〔2026-11-13-daily#2〕.
- **The story behind the reinstatement**: according to an account relayed from a Semafor reporter, Trump called directly into the board meeting to push for his return; Arm CEO Rene Haas, seen as the leading replacement candidate, had already signed with Arm through 2033〔2026-11-23-daily#1〕.

## Key numbers

| Number | What it is | When | Source |
|---|---|---|---|
| $1.70 → $2.35/h | One-year H100 SXM5 lease | 2025-10 → 2026-03 | 〔2026-05-20-daily#5〕 |
| ≈ $11.6/GPU-h | Implied price of Google renting about 110,000 GPUs from SpaceX | June | 〔2026-06-05-daily#2〕 |
| H100 $4.50, B300 $9.50/h | Nebius's new on-demand prices, effective October 1 | Announced in September | 〔2026-09-16-daily#7〕 |
| About 15 GW | Estimated new NVIDIA compute to be added and powered on in 2027 (IT load) | October | 〔2026-10-25-daily#9〕 |
| Over 1.5 GW | Restricted chips tracked by SemiAnalysis that shouldn't be in China | November | 〔2026-11-14-daily#1〕 |
| $3.0–3.3 vs. $3.7–4.1 per Gb | SK Hynix's 2027 HBM4 pricing for NVIDIA vs. other top-tier customers | November | 〔2026-11-14-daily#1〕 |
| −4.34% | NVDA's drop on the day of the leadership change; CoreWeave −6.86%, Supermicro −11.30% | November | 〔2026-11-13-daily#3〕 |
| $125.53 | Intraday price on November 20, about 52% of the all-time high of $243.37 | November | 〔2026-11-21-daily#11〕 |
| +31.53% | NVDA's gain on the day of the reinstatement (per a heat map) | November | 〔2026-11-23-daily#1〕 |

## Disputes and disagreements

### The leadership crisis: personal conduct or a political move

- **Political purge**: one member thought the gossip had been circulating online for a long time and was originally just a personal-conduct issue, until after the midterms it got a national-security label attached; another member thought the point might be to make Jensen Huang back down and go along with not selling chips to China〔2026-11-08-daily#10〕. @Wise Rhino pointed out that from start to finish everything came from "people familiar with the matter," and judging by how often and when the leaks landed, "nobody in their right mind would believe this wasn't orchestrated"〔2026-11-13-daily#2〕.
- **Corporate governance**: @Lively Alpaca listed precedents at Intel, McDonald's, BP and Nestlé, reasoning that power imbalances create litigation risk and that many CEOs lose their jobs for not disclosing to the board〔2026-11-11-daily#9〕. One member posted an analysis and judged that what really set things off was the relationship with an NVIDIA VP: "sleeping with someone in your reporting line can look like coercion"〔2026-11-12-daily#1〕.
- **Who was behind it**: a timeline claiming "Anthropic was behind it" circulated in the group, but the only verifiable part was public donation records〔2026-11-14-daily#3〕; SemiAnalysis pointed to the US intelligence community and GPU smuggling〔2026-11-14-daily#1〕; a 10,000-character long-read pointed to non-proliferation hawks inside the White House, though most of it was the author's own speculation〔2026-11-15-daily#12〕.

### Can NVIDIA manage without Jensen Huang

- **Not much impact**: @Steady Dolphin thought NVIDIA would keep running fine without Jensen, unlike Musk and SpaceX〔2026-11-08-daily#10〕; @Candid Parrot said "the demand is there; it has nothing to do with who's CEO"〔2026-11-11-daily#9〕.
- **A serious blow**: a forwarded analysis argued that his flat management style (more than 60 direct reports, no COO) and his grip on CoWoS capacity would be hard to replace, and that without him the cloud providers would gain bargaining leverage〔2026-11-11-daily#9〕. One member wasn't optimistic about Kress, saying she had always opposed circular financing, and if she voiced that opposition on an earnings call the stock would crash and a string of companies would get trampled in the stampede; another member's take was that "CFOs who become CEO basically never work out"〔2026-11-14-daily#2〕.
- **After the November 17 earnings**: @Warm Zebra's verdict was that revenue and profit had doubled, and they had "slaughtered the ox that lays golden eggs" (the Chinese for "ox" here, 黄牛, starts with Huang's surname); @80-HD noticed the stock barely moved〔2026-11-17-daily#3〕.

### Will there be a reckoning after his return

- **Yes**: @Cheerful Penguin thought he had been driven out by a "struggle session," so a reckoning was a foregone conclusion〔2026-11-23-daily#2〕.
- **No need for one**: @Calm Elk thought that with the rift now there, the other side would leave on their own before long〔2026-11-23-daily#2〕.

### Impact on compute in China

- After Jensen Huang resigned, one member worried that Chinese startups would have even fewer channels; @Cheerful Penguin suggested getting more used to Huawei and thought smuggling wouldn't stop; @Lively Alpaca and @Sharp Beaver thought there was still a huge gap between Huawei and the H200〔2026-11-12-daily#3〕.
- In October @Big Day in the Group said the China-specific 5090D V2 exists but customs won't clear it, and "China revenue in the earnings reports is counted as zero anyway"; @Wise Rhino said big companies' cards actually come in via Singapore〔2026-10-02-daily#3〕. For what changed after the new BIS rule on November 16, see [Export Controls]({{ '/wiki/export-control/' | relative_url }})〔2026-11-19-daily#5〕.

## Practical tips

- **Don't count on the DGX Spark 128GB getting cheaper**: in October the older 128GB model had already gone up to around $7,000 and was sold out in many places. One member said once the stock is gone there won't be any more; another had wanted to wait for a price drop because of the low bandwidth, and it never came. The new 64GB version has an MSRP of $4,999, with half the memory and 273 GB/s of bandwidth per unit〔2026-10-02-daily#3〕.
- **Before comparing rental prices, work out what's included**: in June, when @Cautious Grizzly used GPT for an estimate, the comparison listed cheap-cloud H100s at about $2–4/h and hyperscaler-managed ones at $7–12+; big contracts also include the cluster, SLA and priority delivery〔2026-06-05-daily#2〕.
- **Verify discontinuation news first**: in October Dexerto said the 5090 had been discontinued, and one member pointed out this was only a rumor〔2026-10-12-daily#7〕.
- **During the crisis, check the original source behind "breaking news"**: the post on Futu (a Chinese brokerage app) saying "the board removed Jensen Huang" was just commentary, and Barchart's "Jensen Huang fired" was based on WSJ's "preparing to replace"〔2026-11-11-daily#9〕; the "employee open letter" was immediately judged fake by two members, and another thought it was adapted from the 2023 [OpenAI]({{ '/wiki/openai/' | relative_url }}) open letter〔2026-11-13-daily#1〕; one member judged the "CNN beef brisket" screenshot (claiming he made employees taste-test new brisket in the cafeteria) to be fake news〔2026-11-16-daily#5〕.
- **Watch the sourcing of long articles**: for several long-reads forwarded to the group during the crisis, the digests noted that they relied on anonymous sources, were the author's own speculation, or were entirely AI-generated〔2026-11-13-daily#2〕〔2026-11-15-daily#11〕〔2026-11-15-daily#12〕.

## Timeline

| Month | Main changes |
|---|---|
| May 2026 | The digest reported that one-year H100 lease prices rose nearly 40% in six months; NVIDIA entered PC chips with MediaTek, and the first RTX Spark Surface launched〔2026-05-20-daily#5〕〔2026-05-31-daily#6〕 |
| June | Google rents about 110,000 GPUs from SpaceX for $920 million a month〔2026-06-05-daily#2〕 |
| July | Jensen Huang announced the "Open Safe AI Alliance"〔2026-07-28-daily#3〕 |
| August | Reportedly agreed to acquire Hugging Face for $12.9 billion〔2026-08-26-daily#4〕 |
| September | H100 rental prices up 22% month over month; Nebius announced October price increases〔2026-09-07-daily#5〕〔2026-09-16-daily#7〕 |
| October | DGX Spark 64GB launched, the older 128GB model went up in price and sold out; rumors that the 5090 was discontinued〔2026-10-02-daily#3〕〔2026-10-12-daily#7〕 |
| November | Jensen Huang admitted the affair and resigned, then was reinstated a dozen or so days later; NVDA at one point was down about 44% from its 52-week high, and rose about 30% on the day of his return〔2026-11-12-daily#1〕〔2026-11-21-daily#11〕〔2026-11-23-daily#1〕 |
