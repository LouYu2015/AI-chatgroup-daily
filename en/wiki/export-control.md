---
layout: wiki
title: Export Controls
wiki_id: export-control
kind: concept
updated: 2026-11-23
permalink: /wiki/export-control/
---

When the group talks about "export controls", it means governments restricting who can get frontier AI models, chips and compute, along with the tighter usage permissions companies adopt in response. On June 12, 2026, the US Commerce Department put Fable 5 and Mythos 5 under controls, and [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) shut both models off for every customer. Mythos 5 got a limited release on June 27, Fable 5 was blocked for 18 days in total, and the daily digests followed the story for days on end〔2026-06-12-daily#1〕〔2026-06-12-daily#2〕〔2026-06-27-daily#2〕〔2026-07-02-daily#1〕. In the second half of the year the topic shifted to chips: in September there were reports that the US was drafting rules to stop Chinese companies from remotely using AI servers in third countries〔2026-09-04-daily#8〕, and on November 16 BIS (the Commerce Department's Bureau of Industry and Security) issued an interim final rule that puts remote access to advanced chips through third-country data centers under control〔2026-11-16-daily#1〕. As of November 2026, the controls on Fable 5 and Mythos 5 have been lifted〔2026-06-30-daily#3〕. On the day the chip rule came out, someone in the group asked "so there are no more jump servers we can use?", and one member thought the rule targets big orders and has nothing to do with individual users〔2026-11-16-daily#1〕.

| Item | Details |
|---|---|
| Models | Fable 5 and Mythos 5 were placed under controls on June 12, the controls were lifted June 30, and access returned July 1〔2026-06-12-daily#2〕〔2026-06-30-daily#3〕 |
| Chips and compute | New BIS rule on November 16: remote access to advanced chips through third-country data centers is also controlled〔2026-11-16-daily#1〕 |
| Impact on group members | During the cutoff, nobody could use Fable 5, wherever they were and whatever their nationality〔2026-06-12-daily#2〕; for the chip rule, see "Disputes and disagreements" below |
| Related pages | For details of the Fable 5 cutoff see [Fable 5]({{ '/wiki/fable-5/' | relative_url }}); for Claude's regional policies see [Claude account bans]({{ '/wiki/claude-ban/' | relative_url }}) |

## Policies and events

### Models and services

| Event | Issued by | Announced | Effective | Nature of source |
|---|---|---|---|---|
| Fable 5 and Mythos 5 may not be exported, and foreign nationals inside the US can't use them either〔2026-06-12-daily#1〕 | US Commerce Department (the Secretary wrote to Dario Amodei) | June 12 | Same day; Anthropic shut them off for all customers〔2026-06-12-daily#2〕 | Axios exclusive, confirmed by an official Anthropic statement |
| Trigger for the controls: a jailbreak found by Amazon researchers, which Jassy (Amazon's CEO) raised with the Treasury Secretary and other officials〔2026-06-13-daily#1〕 | — | Digest of June 13 | — | WSJ report shared by a group member |
| Limited release of Mythos 5; Fable 5 still blocked〔2026-06-27-daily#2〕 | US Commerce Department (the Secretary's letter to Anthropic) | Digest of June 27 | Not stated in the digest | Screenshot of the letter |
| All controls on Fable 5 and Mythos 5 lifted〔2026-06-30-daily#3〕 | US Commerce Department | June 30 | Access restored July 1 | Confirmed by an official Anthropic tweet; earlier, a reporter had tweeted that a White House official said so |
| Sakana AI says its Fugu is "unaffected by US export controls"〔2026-06-22-daily#2〕 | Sakana AI | June 22 | — | Vendor marketing |
| Beijing considers restricting overseas access to China's top AI models〔2026-07-07-daily#4〕 | — | July 7 | — | Reuters report citing sources |
| The first two tracks of Anthropic's protein design competition exclude teams from China and some other places〔2026-09-19-daily#2〕 | Anthropic and Adaptyv Bio | Digest of September 19 | Competition starts September 28 | Secondhand, via a WeChat article (the application form) |
| JPMorgan cuts Claude access for all its Hong Kong staff; Goldman Sachs had already done so the month before〔2026-06-19-daily#1〕 | JPMorgan, Goldman Sachs | Digest of June 19 | — | Tweet screenshot; the digest attributes it to the wording of Anthropic's terms of use on use outside the US |

- **Details of June 12**: Anthropic received the order at 5:21 p.m. Eastern time. Its statement said the jailbreak the government cited was a narrow, non-general vulnerability, that the capabilities it showed are also available in public models such as GPT-5.5, and that recalling the models on that basis was "unreasonable". Even so, it shut off both models to comply. Other Claude models were unaffected, and Anthropic reset every user's weekly quota〔2026-06-12-daily#2〕.
- **Scope of the June 27 letter**: the release covered only Anthropic's own non-US researchers, "trusted partners" in the US and their foreign employees, and US civilian government agencies and national labs. Everyone else still needed a license, and the requirements of the June 12 letter stayed in force〔2026-06-27-daily#2〕.

### Chips and compute

| Event | Issued by | Announced | Effective | Nature of source |
|---|---|---|---|---|
| RASA (Remote Access Security Act)〔2026-11-14-daily#1〕 | US Congress | Passed the House 369 to 22 on January 12, 2026 | As of November 14, not in effect; stuck in the Senate Banking Committee | Legislation, per SemiAnalysis |
| US robot ban, covering all foreign makers〔2026-08-02-daily#6〕 | — | Digest of August 2 | Not stated in the digest | Repost from Xiaohongshu (RedNote) |
| Proposed limits on Chinese companies remotely using advanced AI servers in Thailand, Singapore and elsewhere〔2026-09-04-daily#8〕; on November 11 there was further news that the Commerce Department was about to finalize remote-use rules〔2026-11-11-daily#9〕 | Trump administration (September report); Commerce Department (November news) | Digest of September 4; November 11 | Neither had been formally published at the time; for the rule on the same subject issued on November 16, see the next row (the digests don't say whether it is the same one) | DeepTech report; news shared by a group member |
| Interim final rule (IFR): remote access to advanced chips and servers through third-country data centers is controlled the same way as physical exports〔2026-11-16-daily#1〕 | US Commerce Department, BIS | November 16 | Not stated in the digest | Official rule |
| [Nvidia]({{ '/wiki/nvidia/' | relative_url }}) sets up a national security and export control committee and is hiring a chief compliance officer〔2026-11-23-daily#1〕 | Nvidia | November 23 | — | Official press release |

For the details of the November 16 rule, the digests only have a secondhand account from an anonymous export control lawyer, whose article doesn't cite the original document〔2026-11-17-daily#5〕:

- **License countries**: five countries (Malaysia, Singapore, Thailand, Indonesia and Brazil). Shipping high-end chips to them first requires a BIS license. The news shared in the group on November 11 said the remote-use rules cover 7 countries including Malaysia, Singapore and Thailand〔2026-11-11-daily#9〕; the digests don't say whether the two counts measure the same thing.
- **Compute threshold**: a supplier needs a license if it knows a data center will provide more than 12 million TPP (Total Processing Performance) of compute to a company whose parent is in China (the author estimates about 750 H100s). Both training and inference count.
- **Transition period**: data centers already providing this kind of compute must get a license within 90 days of the rule taking effect, and the author thinks the licenses will most likely not be granted. Shipping used B-series or H-series chips to these places, or reselling them there, also requires a license.

## What it actually meant for group members

Bottom line: the cases in the digests where group members were directly affected are being unable to use Fable 5 during the blocked period, the strings attached when it came back, and one member who switched to routing traffic out through Singapore because of regional restrictions. The chip rule has been formally issued, but its details are known only through the lawyer's account, and no one in the digests reported being concretely affected by it.

| Impact | What happened | When |
|---|---|---|
| Model simply unavailable | [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) showed "There's an issue with the selected model (claude-fable-5)"; it was unavailable to everyone, inside or outside the US, citizen or not〔2026-06-12-daily#2〕 | June 12–30 |
| Compensation | Anthropic reset all users' weekly quotas〔2026-06-12-daily#2〕 | June 12 |
| Return with conditions | Tasks fall back to [Opus]({{ '/wiki/claude-opus/' | relative_url }}), a 50% weekly limit, and billing in credits; on HN this was criticized as a bait and switch〔2026-07-02-daily#1〕; for billing after that, see [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) | On its return on July 1 |
| Traffic shift | An article using OpenRouter data found that Anthropic's share fell week by week from a peak of 20.7% in Fable 5's launch week to 17.6%, while [GLM]({{ '/wiki/glm/' | relative_url }}) rose to 7.4%〔2026-07-02-daily#1〕 | June |
| Access routes | Because the region one member is in is on the blacklist, he set up a dedicated Singapore exit node〔2026-10-10-daily#14〕; see [Claude account bans]({{ '/wiki/claude-ban/' | relative_url }}) | October |
| Rumor | Nvidia's employees in China heard the company was discussing whether they could still use Claude Code〔2026-11-19-daily#5〕 | November |

- **Compliance questions on day one**: one member asked what happens to foreign employees at enterprise customers and how that would be enforced; another asked whether every account would have to upload a US passport〔2026-06-12-daily#1〕.
- **Worry about Chinese open-weight models drying up**: after the Reuters report in July, one member worried that "GLM 5.2 won't be the last good open-source model, will it"〔2026-07-07-daily#4〕.
- **Gray-market prices**: an unsourced piece of text claimed that an 8-GPU B300 server goes for about ¥20 million (RMB) on China's gray market, against a public US price of about $550,000. One member said a set means buying 16 or 32 units and you have to prove your funds before seeing the goods; another said a batch is usually 128 or 256 units〔2026-11-16-daily#2〕.

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| 18 days | Length of the Fable 5 blocked period | June 12–30 | 〔2026-07-02-daily#1〕 |
| 20.7% → 17.6% | Anthropic's share of traffic on OpenRouter (peak in launch week → end of month) | June | 〔2026-07-02-daily#1〕 |
| 369 to 22 | House vote on RASA | January 12, 2026 | 〔2026-11-14-daily#1〕 |
| Over 1.5 GW | Restricted chips tracked by SemiAnalysis that shouldn't be in China | November | 〔2026-11-14-daily#1〕 |
| 12 million TPP | License threshold in the new rule (per the lawyer) | November | 〔2026-11-17-daily#5〕 |
| 417 people | BIS headcount as of May, with an estimated 80-some doing frontline license reviews (per the lawyer) | November | 〔2026-11-17-daily#5〕 |

## Where each side stands

Below are the positions recorded in the digests, listed by source (interviews with and company articles by Anthropic's CEO, a group member's secondhand account, SemiAnalysis, and an anonymous lawyer), without judgment:

- **Bloomberg interview**: Dario Amodei said "Baidu has never hurt me, but I have always argued for export controls"; his concern is geopolitical〔2026-06-19-daily#3〕.
- **G7 lunch** (relayed by a group member): Dario Amodei and Demis Hassabis called for a US-led alliance on AI rules that would exclude China and its allies and restrict access to frontier models and chips〔2026-06-26-daily#6〕.
- **July 27 position piece**: says it never argued for banning open source; argues for banning sales of high-end chips to China and cracking down on smuggling, deterring industrial-scale distillation, and requiring every frontier model to pass safety testing〔2026-07-27-daily#10〕.
- **SemiAnalysis**: opposes RASA, on the grounds that when Chinese labs use overseas compute remotely, the US can monitor them and cut them off at any time; it also concedes that a full cutoff would speed up Chinese substitutes〔2026-11-14-daily#1〕.
- **Anonymous export control lawyer**: argues that Chinese companies should stop "complying with US rules" and buy the chips in Southeast Asian data centers as fast as possible and ship them back to China〔2026-11-17-daily#5〕.

## Disputes and disagreements

### Who is to blame for the Fable 5 controls

- **Government overreach**: one analysis article laid out two competing narratives. The first holds that the problem was missing process (no window to appeal within 48 hours), lack of proportionality (the jailbreak cited was a narrow, known vulnerability), and that the compliance assumptions of multinational teams and API resellers had been rewritten overnight〔2026-06-12-daily#3〕.
- **Got what it asked for**: the other narrative in the same article holds that Anthropic had been the loudest voice calling for government safety intervention for two years; it wanted predictable regulation and got an opaque ban instead〔2026-06-12-daily#3〕. Memes and jokes in the group played on this〔2026-06-12-daily#4〕.
- **The White House's version**: White House AI adviser Sacks accused Anthropic of "putting business ahead of safety"〔2026-06-13-daily#1〕.
- **Suspicion of a rename and price hike**: one member thought it was "very likely just a face-saving show", to be re-released under a different version number; another said "today's fable5 is just opus5"〔2026-06-12-daily#4〕.
- **Worry about supply risk**: one member thought this kind of uncertainty is something "anyone running a company has to take into account"〔2026-06-12-daily#4〕.

### Will the remote compute rule affect individuals

This never split into two camps; there were only questions and one opinion:

- **Questions**: the group's first reaction on the day the rule came out was "so there are no more jump servers we can use?", and someone also asked whether clouds like Azure are affected〔2026-11-16-daily#1〕.
- **Opinion**: one member thought the Commerce Department usually chokes things off at the payment and transaction end and goes after big orders, so it "has nothing to do with ordinary folks like us"〔2026-11-16-daily#1〕.

### How much the Jensen Huang affair has to do with export controls

On November 8, reports said US officials had concluded that the woman Jensen Huang was having an affair with was working for Chinese intelligence, and the group first discussed the motive behind the leak〔2026-11-08-daily#10〕. After the WSJ reported on November 11 that Nvidia was preparing to have him step down, the discussion turned to why an affair could bring down a CEO〔2026-11-11-daily#9〕:

- **Political timing**: one member thought he was being made an example of after the midterm elections, and another also found the timing of the leak suspicious〔2026-11-08-daily#10〕.
- **About chip policy toward China**: one member thought the point might be to make Jensen Huang back down and go along with not selling chips to China〔2026-11-08-daily#10〕. SemiAnalysis, presenting it as its own judgment, said the real reason points to GPU smuggling and the driving force is the US intelligence community〔2026-11-14-daily#1〕.
- **National security blew it up** (November 11): two members thought an affair on its own wouldn't be a big deal and that national security is what magnified it; another countered that not both of the reported relationships had anything to do with national security〔2026-11-11-daily#9〕.

## Timeline

| Month | Main changes |
|---|---|
| 2026-06 | On the 12th, Fable 5 and Mythos 5 were placed under controls and shut off; on the 27th, Mythos 5 got a limited release; on the 30th, all controls were lifted〔2026-06-12-daily#2〕〔2026-06-27-daily#2〕〔2026-06-30-daily#3〕 |
| 2026-07 | On the 1st, Fable 5 came back with conditions〔2026-07-02-daily#1〕; Reuters reported that Beijing was considering restricting overseas access to Chinese models〔2026-07-07-daily#4〕 |
| 2026-09 | Reports said the US was drafting rules to close off remote compute in third countries〔2026-09-04-daily#8〕 |
| 2026-11 | During the Jensen Huang affair, smuggling and chip sales to China became the focus of discussion〔2026-11-14-daily#1〕; on the 16th, BIS issued the remote access rule〔2026-11-16-daily#1〕; on the 23rd, Nvidia set up an export control committee〔2026-11-23-daily#1〕 |
