---
layout: wiki
title: AI Business Models and Startups
wiki_id: business-model
kind: concept
updated: 2026-12-31
permalink: /wiki/business-model/
---

When the group talks about "AI business models," it is asking a handful of questions: who is actually making money from AI; whether model vendors earn it through subscriptions, the API or ads; whether wrapper and application companies have any moat; whether agents will eat SaaS; and, for members' own side projects and startups built with AI, where the money comes from. Since the April discussion of how to monetize a [Skill]({{ '/wiki/skill/' | relative_url }}), the topic has come up almost every week, usually prompted by industry coverage, earnings reports and long-form articles, and sometimes by members' own post-mortems〔2026-04-24-daily#13〕〔2026-06-06-daily#1〕. As of December 2026, a few conclusions are fairly clear. [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) sells mainly to businesses and bills mainly by usage〔2026-11-22-daily#8〕, and turned an adjusted operating profit in H1 2026〔2026-10-26-daily#10〕. According to a pie chart from August, [OpenAI]({{ '/wiki/openai/' | relative_url }})'s revenue comes mainly from consumer subscriptions〔2026-08-29-daily#2〕, and it has started a separate ad business〔2026-08-31-daily#8〕. The idea that "models will become a commodity" has come up repeatedly, mostly from the bearish side; the only counterargument was one secondhand account in November〔2026-09-02-daily#3〕〔2026-11-19-daily#2〕. Building a product has become cheap, and distribution, trust and channels are now the bottleneck〔2026-05-16-daily#2〕〔2026-05-29-daily#7〕.

| Topic | Summary |
|---|---|
| Who is making money | In May one member said the only ones really making money are the chipmakers〔2026-05-21-daily#2〕; in October Anthropic's IPO prospectus showed its H1 adjusted operating profit had turned positive〔2026-10-26-daily#10〕 |
| Revenue mix of the two leaders | OpenAI: consumer subscriptions about 60% and API about 10% in a pie chart from August〔2026-08-29-daily#2〕; Anthropic: 79% usage-based billing〔2026-11-22-daily#8〕 |
| Where the application layer stands | In June SpaceX announced it was exercising its option to acquire [Cursor]({{ '/wiki/cursor/' | relative_url }})〔2026-06-16-daily#5〕; in August reports said Stripe was acquiring the model aggregator OpenRouter〔2026-08-19-daily#5〕; the group worries that apps will be absorbed by model labs and platforms〔2026-07-26-daily#3〕 |
| The fate of SaaS | What gets replaced is the interface and the manual glue between SaaS tools, not SaaS as a whole; the system-of-record layer becomes more valuable〔2026-05-11-daily#3〕〔2026-05-13-daily#4〕〔2026-07-26-daily#3〕 |
| The startup bottleneck | Building products is cheaper; acquiring customers and validating willingness to pay is harder〔2026-05-31-daily#3〕〔2026-08-21-daily#9〕 |
| Main disagreements | Whether models are a commodity; whether agents will eat search ads; whether to serve the top tier of customers or go for scale |

Related pages: [Token economics]({{ '/wiki/token-economics/' | relative_url }}), [Anthropic IPO]({{ '/wiki/anthropic-ipo/' | relative_url }}), [One-person companies]({{ '/wiki/opc/' | relative_url }}), [FDE]({{ '/wiki/fde/' | relative_url }}), [Tokenmaxxing]({{ '/wiki/tokenmaxxing/' | relative_url }}).

## Core questions

### How model vendors make money: subscriptions, API, ads

Bottom line: the two leaders have taken different paths. Anthropic relies mainly on enterprises and usage-based billing, and its revenue and margins improved quickly from 2026 on; OpenAI's revenue, in a pie chart from August, comes mainly from consumer subscriptions, and it has started a separate ad business. Some members have long questioned whether subscriptions themselves lose money.

| Vendor | Revenue sources | When | Source |
|---|---|---|---|
| OpenAI | Consumer subscriptions about 60% (~$15B), Business about 30% (~$7.5B), API about 10% (~$3.5B), from a pie chart a member posted; the shares only reflect that point in time | August | 〔2026-08-29-daily#2〕 |
| OpenAI | Annualized revenue of about $50 billion, almost unchanged over two months (a WSJ report, cited via an opinion piece) | End of November | 〔2026-12-09-daily#2〕 |
| OpenAI | Advertiser platform launched: $50,000 minimum spend, CPM up to $60, about 3 times Meta's; no ads shown to paying users | May | 〔2026-05-05-daily#10〕 |
| OpenAI | [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) Ads, annualized: $1 billion in August (less than 200 days after launch); the $3 billion the CFO later cited was, according to an opinion piece, extrapolated from a single day, Cyber Monday | August, December | 〔2026-08-31-daily#8〕〔2026-12-09-daily#2〕 |
| Anthropic | 79% of revenue is usage-based; the 11,900-plus customers paying over $100,000 a year bring in 74% of revenue | November | 〔2026-11-22-daily#8〕 |
| Anthropic | Coding at software companies makes up 40% of revenue, finance/insurance over 20%, legal, pharma and retail about 10% each (one member's analysis) | August | 〔2026-08-30-daily#5〕 |

- **OpenAI and Anthropic heading in opposite directions**: an article in May summed it up as OpenAI going for "entry point + ads" and evolving toward an "AI Douyin" (TikTok's Chinese sibling), while Anthropic goes for "tools + subscriptions" and evolves toward an "AI Office"〔2026-05-05-daily#10〕. From reports that Anthropic expected its first profitable quarter, one member concluded that "consumer is simply harder to make money from than enterprise"〔2026-05-21-daily#2〕.
- **Are subscriptions a loss-leading promotion?** In June one member argued that ChatGPT Pro and Claude Max are an "education benefit, for advertising," like IBM mainframe certifications, and that enterprise pricing is far above these plans〔2026-06-05-daily#4〕. In August a member shared an analysis saying OpenAI has about 25 million paying users and that the Coding Plan itself loses money or makes very little〔2026-08-30-daily#5〕. For how many times over subscriptions are subsidized when converted to API prices, see [Token economics]({{ '/wiki/token-economics/' | relative_url }}).
- **Subscriptions shape [harness]({{ '/wiki/harness/' | relative_url }}) design**: in August and September one member put forward a "gym theory": whoever sells subscriptions loves members who buy a card and never show up, so the harnesses of [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) and [Codex]({{ '/wiki/codex/' | relative_url }}) get designed to be restrained, whereas [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) charges by usage, earns more the harder you pedal, and so has a more aggressive harness〔2026-08-22-daily#2〕〔2026-09-01-daily#2〕. Another member didn't believe Codex would hobble itself, and a third pointed out that Codex already has a weekly limit, so the restriction is out in the open〔2026-09-01-daily#2〕.
- **How well the ads work**: in October a member running OpenAI ads said a click costs $2.50 to $5, results aren't great, the learning phase is long, and you basically need $20,000 to get a campaign going〔2026-10-29-daily#10〕.
- **How big ads can get**: an opinion piece shared in the group in December argued that advertising only becomes a business worth hundreds of billions of dollars when ads sit inside the content, and chat has no such slot; the banner ChatGPT places below its answers could plausibly reach the tens-of-billions scale, but not the hundreds of billions (the author discloses owning OpenAI shares)〔2026-12-09-daily#2〕.
- **No ad slots, but it sells products**: according to the same piece, Doubao's PR team said in August that it doesn't sell ad slots and merchants can't pay to influence recommendations or rankings; it only collects a channel service fee after a sale〔2026-12-09-daily#2〕. In December one member demonstrated with screenshots that if you ask Doubao about buying a fridge, it embeds product cards from Douyin Mall (Douyin's shopping platform) in its recommendations; another thought this model favors big brands and leaves no opening for small teams〔2026-12-10-daily#9〕.
- **Frontier models sold company by company**: in December OpenAI launched the Voyager program. Its first model, GPT-Ada, is not open to the public and is available only to vetted companies and research institutions. Axios reported that OpenAI and Anthropic are both selling access to unreleased models, with some deals worth over $100 million, and that some prospective customers find it coercive: if you don't buy, you face competitors who are using these models〔2026-12-21-daily#3〕. For the debate in the group, see "Disputes and disagreements" below.

### The leaders' books: fast growth, bigger bills

Bottom line: Anthropic's revenue grew by an order of magnitude within a year, and it reached an adjusted operating profit in 2026; but the group is equally focused on its compute contracts and on the pressure across the whole supply chain to earn the money back. For IPO details, see [Anthropic IPO]({{ '/wiki/anthropic-ipo/' | relative_url }}).

- **ARR**: the figure posted in the group in May was about $9 billion at the start of 2026〔2026-05-14-daily#2〕; according to an article from December, the prospectus shows annualized revenue of $81 billion at the end of October〔2026-12-09-daily#2〕. For the figures in between, see [Anthropic IPO]({{ '/wiki/anthropic-ipo/' | relative_url }}).
- **Where the profit comes from**: the prospectus shows an adjusted operating margin of 10% for H1 2026, versus −159% in the same period of 2025. In figures compiled by one member, compute costs fell from 160% to 55% of revenue, and the per-task cost of [Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}) is about 40% lower than Opus 5's〔2026-10-26-daily#10〕. One breakdown of the prospectus estimated gross margin at 85%, or about 70% after cloud channel fees〔2026-11-18-daily#11〕.
- **Bigger bills**: the same breakdown said the compute contracts total $900.9 billion, with $70.7 billion due over the next 12 months, twice the past year's revenue; the author's rough estimate is that annual revenue would need to reach around $200 billion to sustain this〔2026-11-18-daily#11〕.
- **Compared with OpenAI**: in Q3 Anthropic had $17 billion in revenue and $2.5 billion in adjusted operating profit; OpenAI had about $10 billion in revenue and an adjusted operating loss of about $10.9 billion (internal figures relayed by the media, unaudited, and measured differently)〔2026-11-18-daily#11〕〔2026-11-22-daily#8〕.
- **How the supply chain splits the money**: one member's example was a job seeker and an HR person each burning $100 of tokens with AI to get the same result as before; another corrected the split: [NVIDIA]({{ '/wiki/nvidia/' | relative_url }}) and its supply chain take $180, and Anthropic gets only $20〔2026-08-20-daily#14〕. In September a Bain report said that at the current pace of data center construction, the AI industry would need $6 trillion in annual revenue by 2031 to break even, 20 times global cloud revenue in 2025〔2026-09-30-daily#3〕.

### Will models become a commodity?

Bottom line: in the digests the bearish voices are the majority, citing price wars, low switching costs and independent model companies being absorbed. None of the discussions from July to October produced a counterargument; only on the day of Anthropic's IPO in November did someone raise moats like relationships and sales, and someone also relayed the opposing view (only whoever controls the strongest large model can train the best small models); see "Disputes and disagreements" below〔2026-11-19-daily#2〕.

- **What's left for independent model companies**: in May AI21 Labs cut 60% of its staff and stopped selling models on its own. One article said Inflection, Adept, Character.AI, Covariant and Windsurf were all absorbed by big companies through "reverse acqui-hires," and that GPT-4-class tokens fell from $30 to $0.30 per million input tokens within two years. The article argued that every independent model company that survives has at least one of the following: sovereign backing (Mistral), distribution channels (Anthropic, built into the three big clouds), patient capital (DeepSeek), or vertical specialization (Cohere)〔2026-05-18-daily#1〕.
- **The "water seller" argument**: in July a Benedict Evans interview argued that foundation models have no network effects and customers can switch at any time, so model makers will end up as water sellers, like chipmakers and ISPs; the member who shared it summed it up as "models will become some kind of commodity"〔2026-07-03-daily#8〕. In September one member said "Flash is the real battlefield": models will end up a true commodity and model companies won't have much margin〔2026-09-02-daily#3〕. In October another said large models aren't a good business because switching costs are too low〔2026-10-04-daily#12〕.

### The application layer and wrapper companies: where is the moat?

Bottom line: the application-layer companies mentioned in the digests have each found their own path: some were acquired, some live on developer goodwill and funding, some on AI-driven cost cuts and retention. The group's discussion focuses on how to charge, and on the risk of being absorbed by model labs and platforms.

| Company | What happened | When | Source |
|---|---|---|---|
| Cursor | xAI/SpaceX paid $10B for the right to acquire it for $60B within a year; in June SpaceX announced it was exercising the option, in an all-stock deal; in early August reports put the price at $60 billion and said it could close as early as the following week; the digests did not record a specific closing date | April–August | 〔2026-04-21-daily#5〕〔2026-06-16-daily#5〕〔2026-08-07-daily#6〕 |
| OpenRouter | Acquired by Stripe at a valuation of over $7 billion, with a 50-person team; Chinese models' share rose from under 2% at the start of the year to over 60% | August | 〔2026-08-19-daily#5〕 |
| [OpenCode]({{ '/wiki/opencode/' | relative_url }}) | 13 million monthly active users, nearly $60 million ARR; its inference business Zen reached nearly $40 million annualized in eight months | July | 〔2026-07-31-daily#7〕 |
| Ollama | A 14-person company raised a $65M Series B; serves 8.9 million developers | July | 〔2026-07-10-daily#7〕 |
| Viktor | An AI coworker inside Slack/Teams; $15 million ARR in 10 weeks, $75 million Series A | May | 〔2026-05-31-daily#8〕 |
| Instinct | A personal assistant valued at $2.5 billion while still in private beta; testers reported it sending emails without confirmation | August | 〔2026-08-31-daily#9〕 |
| Pocket FM | An AI audio drama platform; after switching to AI production it reached $500M ARR, and 12-month retention rose from 44% to 76% | September | 〔2026-09-11-daily#6〕 |
| LeptonAI | A year after NVIDIA's $700 million acquisition, the CEO left and the product fell short of expectations | June | 〔2026-06-30-daily#6〕 |

- **Getting beaten down by the models**: in July one member said "agents are just SaaS"; another countered that this is exactly what to avoid, because an agent that really becomes SaaS gets beaten down by the models every day〔2026-07-26-daily#3〕. In September one member argued that model labs have no stickiness unless they invest in the harness or context layer; another thought the harness would soon be commoditized too〔2026-09-02-daily#3〕.
- **Users will build it themselves**: a May article pointed out that in the AI era a product's competitors are not just other products but also tools users build for themselves with their own AI and context〔2026-05-26-daily#3〕. Another member has predicted several times that developers will eventually sell only APIs and building blocks, and that "building an app for other people to use" will ultimately disappear〔2026-07-10-daily#18〕〔2026-09-24-daily#10〕.
- **OpenCode's moat is paid user acquisition**: in August one member said OpenCode has no distinctive technology and runs purely on the mobile-internet logic of buying users; another replied that "knowing how to buy users is the core technology of the internet"〔2026-08-21-daily#9〕.
- **Acquisitions to cut off rivals' supply lines**: within half a year Anthropic acquired Bun, Vercept, Coefficient Bio and Stainless; after the Stainless acquisition its hosted product was shut down and OpenAI lost its automatic SDK syncing〔2026-05-19-daily#1〕. An analysis of Cloudflare's acquisition of VoidZero noted that open-source tools like Vite run entirely locally, leaving no point at which to insert billing, so large-scale adoption ends with a bigger platform taking them over〔2026-06-06-daily#7〕.
- **Skills are hard to sell**: in April the group discussed monetizing Skills: paid downloads can be passed around, selling hosting amounts to reselling cloud, and selling an API first requires an API that makes money. One member partnered with a Chinese platform on a revenue share based on token consumption and found that the platform could easily absorb the capability itself〔2026-04-24-daily#13〕〔2026-04-25-daily#7〕.
- **Big companies are cutting vertical products too**: in August Altman said on a podcast that OpenAI has not yet had its iPhone moment and has given up on Sora and Atlas〔2026-08-26-daily#6〕; in October OpenAI announced it was shutting down Prism, its academic writing product, and one member hoped foundation model companies would build fewer vertical apps〔2026-10-30-daily#2〕.

### Will AI eat SaaS?

Bottom line: most of the reports and articles shared in the group argue that what gets eaten is SaaS's interface and the manual glue between SaaS tools, while the system-of-record layer and the data become more valuable; but products priced per seat face a structural headwind.

- **Chaining, not replacing**: at SaaStr in May, an Anthropic industry lead said they had bought 11 GTM SaaS tools and thrown none of them out, instead chaining them together with Claude, which cut proposal time from 45 minutes to 4〔2026-05-13-daily#4〕. A Ramp report based on spending at 50,000 companies said the winners are moving from "recording" to "executing," and what gets replaced is a set of tools plus manual processes〔2026-05-11-daily#3〕.
- **The interface tax goes first**: a July article argued that the first thing to be eaten is the "interface tax" built up from complex menus and training costs, while the record layer, such as CRM, finance and permission audits, becomes more valuable〔2026-07-26-daily#3〕.
- **Headwinds for per-seat pricing**: in September @Big Day in the Group compared Office [Copilot]({{ '/wiki/copilot/' | relative_url }}) with GitHub: the better Copilot gets, the more one person does the work of two, and a company's first reaction is to cut seats; GitHub sells CI/CD machine time, so AI firing off PRs like crazy only adds revenue〔2026-09-27-daily#2〕.
- **Building instead of buying**: one article gave the example of an engineer who used Claude Max for three weeks to replace a $500-a-month Tempo subscription, and said feature overlap across 50 B2B SaaS products rose from 40% to 85% in two years〔2026-05-16-daily#2〕.
- **SaaS vendors adapt to AI too slowly**: in June @80-HD said Sigma's official [MCP]({{ '/wiki/mcp/' | relative_url }}) "can't do anything," so he switched to driving the UI directly with Playwright; he thinks these SaaS vendors are too conservative in offering only read-only versions〔2026-06-03-daily#12〕.
- **Data protection becomes a paid feature**: Atlassian and others now offer "don't train on my data" only at certain paid tiers; non-Enterprise Confluence accounts can no longer opt out〔2026-05-19-daily#6〕.
- **People buy SaaS to have someone to blame**: one member wanted to hand-build a clone of BuildingLink, the residential building management tool ($2 per household per month), and sell it at half price; @80-HD pointed out that buildings use it "not because it's good, but because there's someone to take the blame"〔2026-06-04-daily#5〕.

### Easy to build, hard to sell

Bottom line: several members have made the same point from different angles: AI has lowered the cost of building a product but not the cost of acquiring customers or validating demand. For details on solo startups, see [One-person companies]({{ '/wiki/opc/' | relative_url }}).

- **Production loses value, adoption gains value**: in May two articles both pointed out that AI lowers the bar for producing a feature and raises the bar for getting others to adopt it〔2026-05-16-daily#1〕〔2026-05-26-daily#3〕. In September one member put it as "productivity is easy, closing the productivity loop is hard"〔2026-09-28-daily#10〕. In December one member, talking about small games, said the implementation barrier no longer exists, but worried that small-budget games made with care will be drowned out by countless games that seem to look better, which makes knowing your positioning more important〔2026-12-12-daily#7〕.
- **"Everyone is building, no one is using"**: in late December an HN post with 1434 points was shared in the group. It says thousands of decent projects launch every day but nobody uses them, because the people who used to be users are all building things for their own circles. Members' views on what paths are left for indie developers〔2026-12-28-daily#6〕:
  - One member thinks traditional indie products like Typora have taken a hit but are thoroughly validated and should still survive; another agreed, saying "the value gap between 99% done and 100% done is enormous."
  - Yet another argued for treating software as a consumable: use software to draw traffic and physical products to make money.
- **Being more efficient isn't the same as making money**: in June someone asked whether anyone in the group had seen a financial return, and one member answered, "this isn't a money-making group, it's an efficiency group"; @Big Day in the Group's explanation was that most people are employees, so when their efficiency goes up, the boss takes the money〔2026-06-06-daily#1〕.
- **Distribution numbers**: one member said that being #1 of the day on Product Hunt brings only 80 signups〔2026-08-20-daily#6〕. In July the group passed around a tweet mocking someone who "uses a ¥30,000 computer, subscribes to a $200-a-month AI tool, and ends up building a product with zero revenue"〔2026-07-10-daily#18〕.
- **AI's business advice can mislead you**: in one startup post-mortem, the subscription route in a hot niche that AI recommended brought in almost no revenue, and things only worked after switching to long-tail free content plus ads; the member who recommended the article concluded that the question to ask is whether the advice is the best move given your own resource constraints〔2026-06-29-daily#8〕.
- **AI lets channels take a bigger cut**: about 128,000 AI short dramas were released in one quarter, with AI making up over 95%, and production costs fell from ¥1.5 million to under ¥300,000, but Hongguo (a short-drama app) cut its revenue share for AIGC short dramas to about 1/20 of what it had been; the article concluded that in industries whose profit structure already favored the channels, cost cuts only let the channels skim faster〔2026-05-29-daily#7〕〔2026-07-05-daily#11〕. Along the same lines, news that WeChat was launching an AI assistant sent Tencent up 10.46% in a single day, and one member's comment was "the entry-point and channel business is still a great business"〔2026-06-02-daily#3〕.

### Models members are bullish and bearish on

Bottom line: the cases in the digests that came with concrete numbers are mostly old businesses like content sites, long-tail small businesses and GPU rental; the ones people are bearish on are mostly productivity tools.

| Model | What the group said | Source |
|---|---|---|
| Free content site + ads | A content-site post-mortem: lots of long-tail pages add up, ads are easier than subscriptions, and AI search summaries are squeezing text-only content | 〔2026-10-02-daily#13〕 |
| Long-tail, overfit small businesses | Machine vision with a fixed camera angle: "just overfit it"; 3D-printed parts for discontinued equipment | 〔2026-08-02-daily#2〕〔2026-08-22-daily#5〕 |
| GPU rental | A $11,000 card nets $879 a month based on Vast.ai data; the other side: within 30 days the rental price of a 5090 at one point fell from $0.80 to $0.40 | 〔2026-06-14-daily#10〕 |
| Selling results instead of tools | "AI Agent BPO," "Service as a Software," charging by delivered results | 〔2026-04-25-daily#7〕〔2026-04-27-daily#10〕 |
| Productivity tools | Bearish: DS V4 Flash plus Vercel will spawn a flood of free tools; "USB drives don't make money, only Labubu (the Pop Mart collectible toy) makes money" | 〔2026-08-12-daily#10〕 |
| Tools like AI PPT | Bearish: by the time the product is finished, its users (people who make slide decks) may have disappeared; some members think PowerPoint will live a long time | 〔2026-09-02-daily#3〕 |
| Viral mini-sites + community tokens | In December a type of small website took off in which you are randomly matched with strangers around the world and compete for your country's ranking; Smartest Country takes a creator's cut from token trading. One member thought it has little staying power, but also costs next to nothing to build | 〔2026-12-21-daily#11〕 |
| Selling courses in Chinese | Bad reputation; one member suggested selling tokens and throwing in the course for free, another suggested exam-prep for certifications | 〔2026-06-06-daily#2〕 |
| Embodied AI | From September, funding fell 40% month over month; after Unitree's IPO its stock's maximum drawdown exceeded 60% | 〔2026-09-02-daily#9〕〔2026-11-01-daily#8〕 |

A year-end article shared in the group in late December collected anonymous gripes about startup pitches from dozens of investors at USD-denominated funds, without naming any companies. One example is a world-model project planning to acquire an API relay, for the sake of "API-relay revenue, foundation-model valuation"〔2026-12-31-daily#7〕.

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| $16.3B | Anthropic's H1 revenue | 2026 H1 | 〔2026-10-26-daily#10〕 |
| $1800 vs $80 | Daily fully loaded cost of a mid-level programmer at a big US tech company (author's estimate) vs daily spend of the top 5% of Claude Code users by spend at enterprises | November | 〔2026-11-22-daily#8〕 |
| $12 / person / month | Median AI spend across US companies; one member expects it to reach about $1000 in the long run | August | 〔2026-08-31-daily#2〕 |
| 2.2% | Share of US households paying for AI; the median paying user spends $25 a month | October | 〔2026-10-05-daily#2〕 |
| 60–70% | Share of ARR from coding tasks broadly defined (one member's analysis) | August | 〔2026-08-30-daily#5〕 |
| 78% / 19% | Companies deploying AI / companies reporting revenue growth above 5% (McKinsey) | May | 〔2026-05-16-daily#2〕 |
| 8.3x | Agent token consumption on OpenRouter relative to humans; it had only just caught up in February (relayed by a year-end predictions article) | November 2026 | 〔2026-12-31-daily#7〕 |

In October the group also posted a YipitData ranking of consumer AI apps by monthly revenue; the top ten were OpenAI, Anthropic, Canva, Superhuman, Higgsfield, Replit, Suno, Lovable, Perplexity and ElevenLabs. Data posted at the same time showed the top 1% of users' average monthly AI spend rising from $504 to $903 over 18 months〔2026-10-05-daily#2〕.

## Disputes and disagreements

### Does Anthropic have a moat? (November, IPO day)

- **No barrier to entry**: @Cheerful Penguin argued that [Google]({{ '/wiki/google/' | relative_url }})'s updates prove users' switching costs are very low; he is more bullish on Google, which could end up taking everything as long as it keeps pace. @Attentive Panda added that Google controls the distribution channels〔2026-11-19-daily#2〕.
- **Tokens are a commodity**: one member said none of data, models or compute is exclusive; another argued that the entry point is in Microsoft's hands, so OpenAI and Anthropic can only be suppliers, and what matters is the efficiency frontier of intelligence versus cost〔2026-11-19-daily#2〕.
- **The barrier is relationships and sales**: @80-HD argued that Anthropic's real barrier is its network of contacts in the enterprise market; @Attentive Panda argued that when products aren't fundamentally different, sales matter most〔2026-11-19-daily#2〕.
- **Too narrow a product line**: one member said Anthropic's revenue and products are both too narrow: "it doesn't even have an [image generation]({{ '/wiki/image-generation/' | relative_url }}) model"〔2026-11-19-daily#2〕.
- **The other side**: only whoever controls the strongest large model can train the best small models (a view relayed by one member)〔2026-11-19-daily#2〕.

### Will agents eat search ads? (October)

- **It will collapse**: one member argued that search advertising will collapse exponentially, just as agents spread exponentially, because video and map ads convert far less efficiently than search〔2026-10-29-daily#10〕. An August article also argued that agents are inherently incompatible with ads, and that OpenAI's higher-quality revenue will come from transactions and verifiable results〔2026-08-31-daily#8〕.
- **It's stable**: another member argued that this "ghost story" has been told for a long time, big brands won't give up brand-keyword ads, and habits won't change much; yet another pointed out that Google and Meta have their own models and GPUs, so they're betting both ways〔2026-10-29-daily#10〕.

### Serve the top tier or go for scale? (November)

- **Serve the top tier**: one member argued that the top 5% of people hold about 80% of disposable income, so rather than earning money from the majority, it's better to offer scarce value to the top 1% to 10%; in their view, when many programmers talk about scaling they really just want to be lazy, and that one should pick directions the giants find not worth their while〔2026-11-03-daily#14〕.
- **Go for scale**: @Cheerful Penguin argued that online businesses are easier to standardize, that in many fields there aren't that many people better than you, and that a small team running cheap experiments to find a repeatable model still has room〔2026-11-03-daily#14〕.

### How long can subscription subsidies and frontier labs' revenue last?

- **The subsidy window is narrowing**: in September one member said the window for milking tens of times in subsidies through personal subscriptions is gradually closing〔2026-09-26-daily#3〕. On whether subscriptions are a loss-leading promotion, see "How model vendors make money" above.
- **Distillation into open source will cut off R&D money**: one member predicted that once AI is distilled into open source, everyone will just buy cheap hosted tokens and nobody will pay for frontier labs' R&D; another member's two-dimensional sigmoid framework holds that per-person token usage still has nearly two orders of magnitude of room to grow〔2026-08-30-daily#5〕〔2026-08-31-daily#2〕.

### What does selling frontier models only to companies tell us? (December)

- **A price increase**: one member thought it's not a bottleneck; the value is just too high to sell at current prices: "an intelligence monopoly is going to raise prices"〔2026-12-21-daily#3〕.
- **There is a bottleneck**: another drew the opposite inference: this shows precisely that this kind of intelligence is very expensive to produce, so there is still a bottleneck〔2026-12-21-daily#3〕.
- **Who is it being sold to?**: one member said that if all you're buying is intelligence two months early, big companies' efficiency bottleneck isn't on the tech side in the first place, and small companies can't generate that much output in two months; if the lead is more than two months, that means model progress has slowed〔2026-12-21-daily#3〕.
- **Going after enterprise business**: yet another guessed that OpenAI wants to use internal models at high prices to solve companies' high-value problems and take enterprise business from Anthropic, while making money on consumer subscriptions by cutting inference costs; or it could be hype to create FOMO and get hold of enterprise data along the way〔2026-12-21-daily#3〕.

### How should information be priced? (late December)

- **What the same piece of information is worth**: one member argued that the same piece of information might earn A 1 million while B could lose money on it, so equal exchange is itself a paradox in many situations〔2026-12-30-daily#10〕.
- **Cost-based pricing**: another member's formula is the cost of getting the information times the average profit margin for this kind of work. Their example: Anthropic prices tokens on cost plus supply and demand, and won't come asking for a cut because you made a fortune with them〔2026-12-30-daily#10〕.
- **The demand side matters too**: yet another added that the distribution of how much value people can create with tokens basically determines the demand curve for tokens〔2026-12-30-daily#10〕.
- **Is the money in knowing more, or in execution?**: someone cautioned that the other person doesn't necessarily know less than you. The member who had called equal exchange a paradox replied that understanding has many dimensions, and you only need to be ahead in the one the other person needs. Another member raised execution as a dimension: buying something is largely buying someone else's time. When you eat out, for example, the restaurant has spread out the upfront cost of prep〔2026-12-30-daily#10〕.

## Practical advice

- **Validate willingness to pay before building**: one side-project talk advised that the key is not building fast but validating willingness to pay fast; the first sale doesn't prove the direction, and repeat purchases and repeatable customer acquisition are the real test〔2026-08-21-daily#9〕. One member sold their own MCP service for ¥10 a month, using the price tag to test its value〔2026-08-21-daily#9〕.
- **Figure out who pays before deciding what to build**: a post discussed in the group in December argued for treating the money you want to make as fixed, while product, price, customers and channels can all change. Its example: turn herbal bath bombs that sell for $20 an order into a $1,000 spa set placed in salons, and landing two salons is worth the original thousand orders〔2026-12-22-daily#9〕.
- **Charge early**: in the AgentKey cold-start post-mortem, 60 people came in, 48 activated and 12 paid; feedback from paying users was specific and actionable, while free users only said "it's pretty good"〔2026-05-18-daily#9〕.
- **Don't write off a landing page after one try**: a landing page one member built in 10 minutes got nearly a thousand views and zero signups in two days; others suggested iterating on the CTA before drawing conclusions〔2026-06-29-daily#11〕.
- **Look for traffic, not ideas**: use tools like DataForSEO to check search volume, find proven categories and long-tail keywords, and redo old demand with a new cost structure〔2026-06-07-daily#2〕〔2026-08-12-daily#10〕.
- **Get it working by hand before automating**: if you don't yet understand why customers come and why they pay, don't rush to have agents take over the process〔2026-06-07-daily#2〕.
- **Price by demand, not by cost**: one member's view was that the more transparent something is, the closer it gets to cost-based pricing, and the more mysterious, the closer to demand-based pricing; another suggested multiplying the price you have in mind by ten first〔2026-06-25-daily#6〕. In December one member added that only once you've used expensive things yourself do you dare to price your own stuff high; when the talk turned to luxury goods, another thought being expensive is itself the core: the cheap end is too crowded, while the expensive end is actually empty〔2026-12-22-daily#9〕.
- **When acquaintances say "just try it with AI for me," talk money first**: sign a contract and get paid before starting〔2026-06-25-daily#6〕.
- **Watch out for the gap from demo to product, and for freemium**: AI hasn't changed the 90-90 rule; one member has seen many freemium companies burn money faster than revenue grows and die as soon as funding dries up〔2026-07-29-daily#14〕.
- **Don't evaluate people with token leaderboards**: a token leaderboard built by Amazon employees internally was shut down, and one member called it the cobra effect; see [Tokenmaxxing]({{ '/wiki/tokenmaxxing/' | relative_url }})〔2026-07-05-daily#12〕.

## Timeline

| Month | Main developments |
|---|---|
| 2026-04 | The group discusses how to monetize Skills; xAI pays $10B for the right to acquire Cursor〔2026-04-24-daily#13〕〔2026-04-21-daily#5〕 |
| 2026-05 | Anthropic and then OpenAI announce PE-backed deployment joint ventures, making opposite bets; see [FDE]({{ '/wiki/fde/' | relative_url }})〔2026-05-11-daily#1〕; AI21 stops selling models; reports at the time expected Anthropic to have its first profitable quarter in Q2〔2026-05-18-daily#1〕〔2026-05-21-daily#2〕 |
| 2026-06 | Discussion of "being more efficient isn't the same as making money"; discussion of demand-based vs cost-based pricing〔2026-06-06-daily#1〕〔2026-06-25-daily#6〕; SpaceX announces it is exercising its option to acquire Cursor〔2026-06-16-daily#5〕 |
| 2026-08 | Stripe acquires OpenRouter; Altman admits product failures〔2026-08-19-daily#5〕〔2026-08-26-daily#6〕; because of SpaceX's acquisition of Cursor, OpenAI gives notice that it will stop providing models to Cursor on November 12 (relayed by a member; the digests have no follow-up on whether it was carried out)〔2026-08-29-daily#1〕 |
| 2026-09 | "Models are a commodity" comes up again and again; comparison of the business structures of Office Copilot and GitHub〔2026-09-02-daily#3〕〔2026-09-27-daily#2〕 |
| 2026-10 | Anthropic's prospectus: H1 adjusted operating profit turns positive; OpenAI shuts down Prism〔2026-10-26-daily#10〕〔2026-10-30-daily#2〕 |
| 2026-11 | Anthropic goes public on November 19; see [Anthropic IPO]({{ '/wiki/anthropic-ipo/' | relative_url }}); the group argues over whether it has a moat〔2026-11-18-daily#11〕〔2026-11-19-daily#2〕 |
| 2026-12 | OpenAI's GPT-Ada is not open to the public and is available only to vetted companies and research institutions〔2026-12-21-daily#3〕 |
