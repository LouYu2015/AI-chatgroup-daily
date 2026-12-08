---
layout: wiki
title: FDE
wiki_id: fde
kind: concept
updated: 2026-11-24
permalink: /wiki/fde/
---

An FDE (Forward Deployed Engineer) is an engineer sent on site to a client to build technology straight into the client's business. Palantir is the usual reference model〔2026-05-28-daily#16〕〔2026-07-23-daily#14〕. The digests have come back to FDEs again and again since May 2026: first an article arguing that "AI's biggest opportunity is selling services", then [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) and [OpenAI]({{ '/wiki/openai/' | relative_url }}) announcing private-equity joint ventures for enterprise deployment about a week apart, and Google Cloud expanding its FDE hiring〔2026-05-03-daily#1〕〔2026-05-11-daily#1〕〔2026-05-14-daily#1〕〔2026-05-12-daily#9〕. In July FDEs flooded the group chat twice, with both fans and skeptics speaking up〔2026-07-18-daily#19〕〔2026-07-22-daily#2〕. From October a new question came up: if agents are this capable, why still put people on site? Most answers in that discussion came down to organizations and people〔2026-10-17-daily#7〕. For how companies push AI internally, see [AI in the Enterprise]({{ '/wiki/enterprise-ai/' | relative_url }}); for how model companies make money, see [AI Business Models and Startups]({{ '/wiki/business-model/' | relative_url }}).

| Item | Details |
|---|---|
| What it is | An engineer who brings industry know-how on site to put AI into production; one definition says FDEs report to the product team and can change production code directly〔2026-07-22-daily#2〕 |
| Who does it | Palantir (the original model), OpenAI, Anthropic, Google Cloud, 01.AI, Cresta and others; see the table below |
| Why it's hot now | There is a gap between what models can do and how companies actually use them, and someone has to be on site to close it〔2026-07-22-daily#2〕〔2026-11-24-daily#3〕 |
| Main disagreements | Is it a new role or "a fancy name for contractors"; can it scale; does FDE work make sense for companies without their own foundation model |

## Core questions

### What exactly is an FDE

Several definitions coexist. The disagreement is about where FDEs end and sales, outsourcing and Solution Engineers begin.

- **A general contractor with know-how**: In May one member pushed back on "an FDE is just sales or a contractor". The member argued that FDEs arrive with industry know-how, while clients who hire contractors themselves often don't know what needs doing; it's like renovating a house, where you hire a general contractor rather than a pile of individual contractors〔2026-05-03-daily#1〕.
- **Reports to product, can change code**: In a July interview, Jove, who leads the FDE team at Cresta, said FDEs are often mistaken for on-site engineers or solution engineers. His definition: an FDE reports to the product team rather than sales, and must be able to change production code directly〔2026-07-22-daily#2〕.
- **Nothing new**: One member pointed out that the semiconductor industry has long had similar roles. ASML and Applied Materials both have customer onsite engineers, which are essentially technical sales + marketing + customer support rolled into one〔2026-07-22-daily#2〕.
- **Fundamentally different from a Solution Engineer**: Another member took this view in May, adding that in an era when editing code costs nothing, this shift will go faster and deeper〔2026-05-14-daily#1〕.
- **The joke version**: In August a meme read "FDE = outsourcing"〔2026-08-11-daily#11〕.

### Why it keeps coming up in the AI era

Members offered different reasons, each with its own source:

| Reason | Who said it, and when |
|---|---|
| Owners of traditional small businesses feel very unsure about technology; a product alone can't fix that, so it takes services | A member in May, sharing an article related to a closed-door Sequoia meeting〔2026-05-03-daily#1〕 |
| Progress inside the AI industry doesn't match adoption outside it, so "someone has to hold their hand"; the pay is high because big AI companies need adoption numbers to give the market confidence | A member in July〔2026-07-22-daily#2〕 |
| Employees inside a company don't want to change, so "the only way is to bring in a whip from outside" | @80-HD in July〔2026-07-22-daily#2〕 |
| It tells model companies what downstream users need, so they know how to design RL and what data to gather | A member in July〔2026-07-23-daily#15〕 |
| Tribal knowledge needs infrastructure built first, and people don't want to do it; only FDEs can talk them into it and use AI to lower the cost of building it | A member in October〔2026-10-17-daily#7〕 |
| Intelligence is already good enough for most industries; what's missing is roles like the FDE | A member in November〔2026-11-24-daily#3〕 |

A long post by the CEO of Hebbia, shared in July, was also cited as support: the next big opportunity belongs to transformation companies that encode the implicit processes of established enterprises into evals and agents, with Palantir as living proof〔2026-07-23-daily#14〕. A write-up of a talk in August predicted that FDEs will spread quickly〔2026-08-27-daily#8〕.

### Which companies are doing it

| Company | What it did | When and source |
|---|---|---|
| Palantir | Treated as the original FDE model; one member noticed that the "AI FDE" on its website is an AI agent | 2026-05〔2026-05-03-daily#1〕〔2026-05-28-daily#16〕 |
| OpenAI | Set up the deployment joint venture DeployCo with PE partners (TPG leading), and acquired Tomoro, gaining about 150 FDEs | On May 4 Anthropic announced a similar joint venture first, and reports that OpenAI was setting one up came out the same day; OpenAI officially announced on May 11 ([OpenAI announcement](https://openai.com/index/openai-launches-the-deployment-company)); deal terms per an analysis article〔2026-05-11-daily#1〕〔2026-05-14-daily#1〕 |
| Anthropic | Formed a JV with Blackstone and others, taking a model-neutral approach and selling deployment services | Announced 2026-05-04〔2026-05-11-daily#1〕 |
| Google Cloud | CEO Thomas Kurian announced on LinkedIn a new AI Focused Organization and expanded FDE hiring | 2026-05〔2026-05-12-daily#9〕 |
| 01.AI | In early 2025 gave up pretraining and went all in on enterprise (To B) work, modeling itself on Palantir's FDE approach | Shifted in early 2025; reported by Huxiu (a Chinese tech news site) on May 28, 2026〔2026-05-28-daily#16〕 |
| Cresta | Its FDE lead gave two interviews explaining the role | 2026-05 and 2026-07〔2026-05-04-daily#11〕〔2026-07-22-daily#2〕 |
| OpenAI (product) | Released Presence; one analysis argued it builds the FDE's on-site "capture, correct, feed back" loop into the product | 2026-07-22〔2026-07-22-daily#1〕 |

There are also scattered first-hand reports: in May one member said OpenAI's FDEs were at their company pushing [Codex]({{ '/wiki/codex/' | relative_url }}) app integration〔2026-05-27-daily#8〕; in October a member asked why Anthropic and OpenAI still keep FDEs on staff〔2026-10-17-daily#7〕.

### The two JVs' bets

The two were announced about a week apart and point in opposite directions (according to an analysis article)〔2026-05-11-daily#1〕. One member's take in the group: "if you can't sell it, you have to throw people at it"〔2026-05-11-daily#1〕. The article's breakdown:

- **OpenAI DeployCo**: The JV is a customer-acquisition pipeline rented at a high price; distribution is a cost and the model is the core product. The risk: if models become commodities, the 17.5% guaranteed return turns into a heavy cost.
- **Anthropic JV**: Whether the back end runs Claude or [Gemini]({{ '/wiki/gemini/' | relative_url }}) depends on the use case. The risk: if GPT keeps pulling ahead, a neutral pipeline loses its selling point.
- **Shared risk**: Once both sides' agents enter the same market, they undercut each other until margins hit zero.

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| Over $4B | DeployCo's initial investment, led by TPG | 2026-05 | 〔2026-05-11-daily#1〕 |
| 17.5% | DeployCo's guaranteed return, paid first whether or not the JV makes money | 2026-05 | 〔2026-05-11-daily#1〕 |
| About 150 people | FDEs gained through the Tomoro acquisition | 2026-05 | 〔2026-05-11-daily#1〕 |
| $1.5B | Valuation of Anthropic's JV, with no guaranteed return | 2026-05 | 〔2026-05-11-daily#1〕 |
| $750 million | Google Cloud's Ecosystem Commitment, paired with the FDE hiring push | 2026-05 | 〔2026-05-12-daily#9〕 |
| Over ¥1.5 billion | 01.AI's orders as of May 2026 (the report said they had "doubled", without giving the baseline) | 2026-05 | 〔2026-05-28-daily#16〕 |
| 1 person vs 28 | An article claimed one person using AI to build a SOC could technically replace a 28-person outsourced team | 2026-04 | 〔2026-04-28-daily#6〕 |

## Controversies and disagreements

### A new role, or upmarket outsourcing

- **The outsourcing/middleman camp**: In May @80-HD said it's "really just a fancy name for contract workers"〔2026-05-03-daily#1〕; in July one member said an FDE does basically what you already do, except someone else now takes a cut of money you would have earned yourself〔2026-07-18-daily#19〕.
- **The independent-value camp**: FDEs bring know-how, and clients don't know what to do on their own〔2026-05-03-daily#1〕; in October a member on the business side argued that whatever an FDE with no industry knowledge builds will be unusable, for the same reason traditional consulting needs people on site〔2026-10-17-daily#7〕.

### Can it scale, and where does it fit

- **Hard to scale**: @80-HD thought FDE work is hard to scale in industries like finance〔2026-05-03-daily#1〕; in July a member argued that self-service models like SaaS scale better, and FDEs may only be a transitional phase〔2026-07-23-daily#15〕.
- **Not a fit for China**: In May a member said FDE doesn't really work in China because "people are so cheap"〔2026-05-12-daily#9〕.
- **Forget scale for now**: In May a member said that just finding one real need that makes money already puts you ahead of 99% of people〔2026-05-03-daily#1〕.
- **Implementation itself is hard**: In May a member said "the pitfalls in implementation run incredibly deep": for many companies that deliver physical products, their core strength isn't software, and the hardest part is getting different industries to agree on "business outcomes"〔2026-05-28-daily#16〕. In July another member, who had seen traditional consultancies sell software and had also built RAG at a tech company, doubted FDEs could deliver real projects of real value〔2026-07-23-daily#15〕.

### With agents this strong, do you still need people

- **Yes, you still need people**: In the October discussion, several answers came back to people: FDEs solve people problems, and in the end it comes down to the top boss; even a boss who wants to push AI may not be able to〔2026-10-17-daily#7〕. The member who asked the question also guessed that even if you wrote a [skill]({{ '/wiki/skill/' | relative_url }}) for every small process and piled up thousands of skill files, in a complex enough company execution would still depend on people's taste and knowledge〔2026-10-17-daily#7〕.
- **People may not be worth it either**: In November a member added that people in "most industries" haven't been trained and can't get much out of AI, so compared with API prices the math may not work out〔2026-11-24-daily#3〕.
- **Replacing it with product**: Presence was read as turning FDE experience into a product; @80-HD's verdict was that it's "basically just saving the jsonl"〔2026-07-22-daily#1〕. In October a member mentioned that the FDE agents on the market don't really work yet either〔2026-10-17-daily#7〕.

### Who benefits from FDEs

- **Model companies learn what's needed**: In July a member argued that FDEs mainly let model companies find out where the demand is and improve their models accordingly〔2026-07-23-daily#15〕.
- **The client's worry**: Another member sensed a whiff of "soft plagiarism": once FDEs have learned the client's needs, might the model company turn into a direct competitor〔2026-07-23-daily#15〕.
- **Companies without a foundation model**: One member pressed the point: most companies doing FDE work don't have their own foundation model, so does FDE still make sense for them〔2026-07-23-daily#15〕.

## Practical approaches

For readers who want to become an FDE or hire one, here are the concrete suggestions and cases from the group (each from a single member):

- **Decide whether to be one or hire one**: In July @80-HD wanted to try it but was put off by having to "chat about APIs with clients over IPAs"; another member's view was that you shouldn't become an FDE, you should hire FDEs〔2026-07-18-daily#19〕. For more on career choices, see [AI and Careers]({{ '/wiki/ai-career/' | relative_url }}).
- **Pin down the business outcome**: In May a member said getting different industries to agree on "business outcomes" is the hardest step, and joked that the "dream project" is one where you can't deliver, aren't held responsible, and still get paid〔2026-05-28-daily#16〕.
- **Keep guardrails when distilling a domain expert**: In October a member on the business side described distilling a should-cost model, industry supply-and-demand judgment and their own communication style into a price-negotiation agent. No supplier wants to negotiate with an AI, so the writing had to be stripped of AI flavor, and a human-in-the-loop had to be designed to define when a real person must step in: "you don't want the AI to place a 5M order for you halfway through a negotiation"〔2026-10-17-daily#7〕.
- **Three things an FDE has to do** (same member): fight rule-of-thumb habits, get outside parties aligned (for example, getting suppliers willing to use the tools too), and distill SMEs〔2026-10-17-daily#7〕.
- **Consolidate on-site experience into infrastructure**: In July a member built a team version of context infra on the company intranet; asked whether that made them "half an FDE", they said pretty much〔2026-07-25-daily#14〕. For how, see [Context Infrastructure]({{ '/wiki/context-infrastructure/' | relative_url }}).
- **Read job ads to see where a company is heading**: In May @80-HD suggested that Anthropic's job ads also reveal which industries it is moving into〔2026-05-14-daily#1〕.

Signals from the practitioner side: in May a member argued that for many coders, moving into FDE work is the way forward〔2026-05-12-daily#2〕; in July a founder two years into a startup whose customer base wasn't growing was drawn by FDE salaries〔2026-07-22-daily#3〕; the same month a member was hiring for an AI investment research team, with FDE among the open roles〔2026-07-03-daily#10〕.

## Timeline

| Month | Main developments |
|---|---|
| 2026-05 | "AI selling services" kicks off the FDE discussion; Anthropic and OpenAI announce deployment JVs one after the other; Google Cloud expands FDE hiring; results of 01.AI's early-2025 pivot are reported〔2026-05-03-daily#1〕〔2026-05-11-daily#1〕〔2026-05-12-daily#9〕〔2026-05-28-daily#16〕 |
| 2026-07 | FDE interviews set off two rounds of discussion, with a wave of voices cutting through the hype; OpenAI releases Presence〔2026-07-18-daily#19〕〔2026-07-22-daily#2〕〔2026-07-22-daily#1〕 |
| 2026-10 | The discussion turns to "with agents this strong, why still need FDEs"〔2026-10-17-daily#7〕 |
| 2026-11 | A member argues intelligence is already good enough for most industries, and what's missing is roles like the FDE〔2026-11-24-daily#3〕 |
