---
layout: wiki
title: Code Review
wiki_id: code-review
kind: concept
updated: 2026-11-24
permalink: /wiki/code-review/
---

When the group talks about code review, it mostly means who reviews code after AI writes it, and how: humans reviewing AI code, AI reviewing AI code, and different models picking holes in each other's work. It keeps coming up because AI has made the volume of code grow too fast for people to review line by line, while AI review was noisy early on and tended to make things more complicated the longer it ran. As of November 2026, [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) had published its internal pipeline of "[multiple agents]({{ '/wiki/multi-agent/' | relative_url }}) hunt for bugs, vote to cut noise, and human approval is assigned by risk level"〔2026-10-23-daily#4〕, and in late November it released Claude Ship (beta), which hands review, fixes and approval after a PR is submitted to Claude〔2026-11-24-daily#2〕. Several members in the group put their weight on building tests and acceptance checks first〔2026-08-13-daily#13〕〔2026-08-25-daily#8〕〔2026-11-20-daily#6〕. Some people still read the code: in November one member kept reviewing even though Astra was writing well, and still caught problems〔2026-11-11-daily#5〕〔2026-11-14-daily#10〕.

| Item | Details |
|---|---|
| Core problem | AI code volume has exploded and humans can't keep up; AI review brings noise and endless loops |
| Official approach | Anthropic's goal is at most one human in the loop when most PRs merge, judged by rollback and incident rates rather than "did anyone read it"〔2026-10-23-daily#4〕 |
| What several members do | Build tests and acceptance checks first〔2026-08-28-daily#2〕〔2026-11-20-daily#6〕; skim diffs quickly〔2026-06-13-daily#3〕〔2026-09-02-daily#6〕; cross-model review needs severity levels and triage〔2026-08-31-daily#5〕 |
| Typical problems members caught | Over-engineering, defensive code, duplicated code, implementations chosen for convenience〔2026-05-08-daily#2〕〔2026-11-11-daily#5〕〔2026-11-14-daily#10〕〔2026-11-20-daily#6〕〔2026-11-22-daily#5〕 |
| Main disagreements | Do humans still need to read AI code; is review a waste of human attention |

## Core questions

### AI reviewing code: approaches and tools

Bottom line: the digests record a few approaches: single-model review, cross-model review, and multi-agent voting. How well they work depends on two things: whether the reviewer has enough context, and whether there is a way to filter out noise.

| Approach | Tool / model | When | Result |
|---|---|---|---|
| Two gates in the [harness]({{ '/wiki/harness/' | relative_url }}): plan review and code review | Not specified | April | Used to nitpick and force rework over and over; after one update it passed in a single round and actually used fewer tokens〔2026-04-24-daily#17〕 |
| Turning on Codex's built-in review | [Codex]({{ '/wiki/codex/' | relative_url }}), during the 5.6 sol period | July | Kept flagging irrelevant edge cases; adding guard rails didn't stop it〔2026-07-28-daily#11〕 |
| Having AI review a complex task before execution | [Sol]({{ '/wiki/gpt-sol/' | relative_url }}) Ultra | August | The person who designed the setup said it was the first time in over a year that it produced a valuable comment〔2026-08-06-daily#7〕 |
| Implement → review → fix loop | Sol | August | One feature ran 21 rounds of blind review over 13 hours 34 minutes and still hadn't finished〔2026-08-06-daily#10〕 |
| Automated PR review | [Copilot]({{ '/wiki/copilot/' | relative_url }}) | August | Flagged a dozen or so "critical issues" that may have rested on wrong assumptions; fixing them as suggested would have broken the code〔2026-08-13-daily#13〕 |
| Cross-model review | GPT-5.5 reviewing [Opus 5]({{ '/wiki/claude-opus/' | relative_url }}) | Late August | One member said it worked well; another confirmed that other models can find problems even in a strong model's code〔2026-08-31-daily#5〕 |
| Two Claude sessions reviewing each other | Claude | September | They egged each other on, and the over-engineering wouldn't stop〔2026-09-24-daily#12〕 |
| Repo-wide review of files and references | Astra High | September | Cleanup finished in 27 minutes and tests passed; side effects were unknown at the time〔2026-09-08-daily#9〕 |
| Multi-agent bug hunting + voting | Anthropic internal | Disclosed in October | See "What companies and vendors do" below〔2026-10-23-daily#4〕 |

Another use is having AI review documents instead of code: in September a member reported that everything [GPT-6 Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) produced with a doc [skill]({{ '/wiki/skill/' | relative_url }}) passed an independent reviewer on the first try, which had never happened before〔2026-09-05-daily#2〕.

### Pitfalls of AI review: noise, wrong premises, piling work on each other

Bottom line: the AI review problems recorded in the digests are mostly false positives and excessive suggestions, and agents take every comment seriously and go fix it.

- **Noise costs more with agents**: A human can ignore a nit in seconds; an agent will go change it, adding a commit and another round of review. At Anthropic, one CLI PR ran more than 50 rounds of review and fixes overnight until its author stopped it〔2026-10-23-daily#4〕.
- **Old code gets flagged again and again**: Anthropic ran git blame on code that kept getting flagged and found that about 59% of it was old code already present in the first round〔2026-10-23-daily#4〕.
- **Missing context**: In July a member guessed that Codex review flagged things at random because, as a standalone review, it couldn't see his [Lao Ya Tang]({{ '/wiki/lao-ya-tang/' | relative_url }}) context〔2026-07-28-daily#11〕. In August another member's experience was that the diff alone isn't enough; the reviewer needs the full codebase〔2026-08-13-daily#13〕.
- **Running with a wrong premise**: In [Building Pi With Pi](https://lucumr.pocoo.org/2026/5/24/pi-oss/), Armin Ronacher wrote that when he fed AI-generated issues to Pi for analysis, Pi would also follow the issue's wrong premise all the way down〔2026-05-24-daily#3〕.
- **Two AIs creating work for each other**: Two Claudes reviewing each other keep finding "room for improvement". Members jokingly called them "token shills", and one member's idea was to "bring in a boss" for them〔2026-09-24-daily#12〕.
- **Who decides what matters**: In late August a member asked how a model is supposed to know what to care about and what to leave alone without context like Lao Ya Tang〔2026-08-31-daily#5〕.

### What to watch for when reviewing AI-written code

Bottom line: most problems reported in the group are design-level: tests pass, but the code gets harder to change with every edit. Experiences differ on whether instructions can rein this in. In May a member said "don't duplicate" is a useless instruction; in November another found Astra 6 much better once told explicitly not to over-engineer〔2026-05-08-daily#2〕〔2026-11-22-daily#5〕.

| Problem | Example | When |
|---|---|---|
| Tearing out implicit defensive assumptions | The implicit constraints in code can't all be spelled out in docs, and AI wants to tear them out right away〔2026-05-04-daily#1〕 | May |
| Hot fixes piling up into a legacy mess | One member was refactoring two months of code because Codex often ignored instructions and wrote hot fixes〔2026-05-04-daily#1〕 | May |
| Duplicated code | Now a main target in review; "don't duplicate" is a useless instruction, since it won't look at code it didn't grep〔2026-05-08-daily#2〕 | May |
| Output volume out of control | One RPC exception-handling change produced a diff touching 744 files and crashed Codex cloud〔2026-05-08-daily#2〕 | May |
| Stuffing in lots of useless code | One member: sol writes a feature in a day and the follow-up refactor takes a week; "it needs code review even more than 5.5"〔2026-08-01-daily#11〕 | August |
| Twisted usage, poor grasp of library scope | One member said this is mostly what review actually catches, not code the AI "is afraid to change"〔2026-09-06-daily#6〕 | September |
| Data structures and implementations chosen for convenience | Astra implemented key lookup by iterating over an array; it added member variables to the AST for convenience〔2026-11-11-daily#5〕〔2026-11-14-daily#10〕 | November |
| Not knowing what can be left undone | 80-HD thinks AI doesn't know what it can skip and writes too much defensive code; another member described it as "if one layer of crap doesn't solve it, pile on two more"〔2026-11-20-daily#6〕 | November |

### Why review has become more tiring

Bottom line: each piece of AI code is harder to review and the total volume has exploded, so reviewers are squeezed from both sides.

- **Each change is harder to review**: In June a digest shared an article that used Bayes' theorem to explain this: AI makes "clearly written" easy, but the share of "soundly designed" work hasn't changed, so the probability that "clearly written means sound" drops from about 90% to about 70%〔2026-06-01-daily#6〕.
- **Different failure modes**: An article discussing Pi's data argued that once AI goes off on one premise, every following step is internally consistent, and veterans' instincts have never seen this kind of failure〔2026-05-24-daily#3〕.
- **Volume has exploded**: The same Bayes article gave the example of one person's daily output of CLs (changelists) going from 2 to 20〔2026-06-01-daily#6〕. In September an article on Xiaohongshu (a Chinese lifestyle and social platform) described an engineer with three years of experience submitting 47 PRs in two weeks〔2026-09-17-daily#9〕.
- **Passing the buck to the next person**: Shopify CEO Tobi Lütke coined the term "slop grenade" for handing AI-generated content to the next person without checking it〔2026-09-22-daily#17〕.

### What companies and vendors do

Bottom line: Anthropic's is the most detailed public disclosure. It hands most review to AI and uses rollback and incident rates to show this works. Information about other companies is mostly secondhand.

| Source | Approach | When |
|---|---|---|
| A talk by Anthropic VP of Engineering Fiona Fung (as relayed by an article) | Humans review intent, AI reviews implementation〔2026-05-21-daily#7〕 | May |
| Shopify CTO (as relayed by an article) | PR review must be a deep review using a flagship-level model like GPT-5.5 or [Gemini 3.1]({{ '/wiki/gemini/' | relative_url }})〔2026-05-27-daily#11〕 | May |
| An internal meeting at a big tech company (relayed by a member) | Leadership reflected on the flood of "AI slop" and praised "reject it if you can't understand it"; afterward someone proposed using AI to measure the share of slop in PRs〔2026-05-20-daily#2〕 | May |
| [Cursor]({{ '/wiki/cursor/' | relative_url }}) engineer Lauren Tan | First give the agent full verification capabilities, have sub-agents cross-score, and finally let the agent merge PRs on its own〔2026-08-26-daily#12〕 | August |
| A big tech company (relayed by a member) | Not reviewing PRs violates company policy; some departments require people to know AI-written PRs as well as their own code〔2026-10-05-daily#7〕 | October |
| Anthropic, [Solving code review at Anthropic](https://claude.dev/blog/solving-code-review-at-anthropic/) | See below〔2026-10-23-daily#4〕 | October |
| Anthropic, [Claude Ship](https://claude.com/resources/articles/introducing-claude-ship) | Review, fixes and approval after a PR is submitted go to Claude; teams write policies that decide what can pass automatically〔2026-11-24-daily#2〕 | November |

Key points of the Anthropic article (covered in the October 23 digest):

- **Review moves earlier**: Most review happens before the PR is created. Claude first gets verification tools such as tests, builds and screenshot comparison and is required to show the output; then a subagent with a fresh context reviews the diff. Before submitting, three internal skills run: bug hunting, diff simplification, and end-to-end behavior checks〔2026-10-23-daily#4〕.
- **Cutting noise**: Several agents hunt for bugs in parallel, another group of agents votes, and a finding is posted only if it gets enough votes. Pure style, diagnostic and cleanup comments are dropped outright〔2026-10-23-daily#4〕.
- **Hard rules**: A classifier sets the risk level based on what the change contains, not who wrote it. Sensitive paths and CI workflow files always need a human. An agent's approval doesn't count as a human's, and an approval is valid for only one commit〔2026-10-23-daily#4〕.
- **Not done yet**: A circuit breaker that automatically tightens approval when rollbacks or incidents rise; and review's role in spreading code understanding across the team, which for now relies on having Claude write explainers〔2026-10-23-daily#4〕.

Claude Ship as a whole is in beta. Reported in the November 24 digest, it is limited to Team and Enterprise plans on GitHub and has three parts〔2026-11-24-daily#2〕:

| Module | Status | What it does |
|---|---|---|
| Code Review | Generally available | Reviews PRs from multiple angles and verifies issues adversarially before posting them; three tiers: Quick / Standard / Deep |
| PR Steward | beta | Handles failing CI, merge conflicts and review comments; doesn't approve or merge |
| Claude Approvals | beta | Reads an approval policy file in the repo and auto-approves routine changes; the official advice is to start in observe-only mode |

In [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) the matching command is `/ship`. It is billed by token, and when a policy uses Claude review it is billed even in observe mode. Organizations with zero data retention, HIPAA, or customer-managed keys enabled can't use it〔2026-11-24-daily#2〕.

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| About 90% | Share of Claude Code's own code written by Claude | Disclosed in October | 〔2026-10-23-daily#4〕 |
| More than doubled / down more than 40% | Claude Code team's merged PRs / rollback rate, June to September; an October news item relaying it labeled it 2025, while the official blog gave no year | Disclosed in October, cited again at the Claude Ship launch in November | 〔2026-10-19-daily#2〕〔2026-10-23-daily#4〕〔2026-11-24-daily#2〕 |
| About 2,500 → over 30,000 | Changes merged per day into Anthropic's monorepo, May → September | Disclosed in October | 〔2026-10-23-daily#4〕 |
| 16% → 54% | Share of internal PRs receiving substantive review comments | Disclosed in October | 〔2026-10-23-daily#4〕 |
| 2–3x | Boris Cherny's estimate of the improvement from giving Claude ways to verify its own work | Disclosed in October | 〔2026-10-23-daily#4〕 |
| 3,145, 83% auto-closed | External issues and PRs Pi received in 90 days; under 10% of PRs were merged | May | 〔2026-05-24-daily#3〕 |
| 1,000 PRs | PRs Lauren Tan merged at Cursor in July; nearly 800 more in the first 12 days of August | Relayed in August | 〔2026-08-26-daily#12〕 |
| 9,000+ of about 10,000 lines skipped | AI-written code one member didn't need to review in a week, thanks to orthogonal code organization | August | 〔2026-08-28-daily#2〕 |
| 2,800 → 300 | Number of tests after 80-HD had Astra slim down CI | October | 〔2026-10-23-daily#4〕 |
| At least $10,000 | Credit Claude Ship offers eligible Enterprise organizations, to be claimed before 2027-01-15 | November | 〔2026-11-24-daily#2〕 |

## Disputes and disagreements

### Do humans still need to read AI-written code

Discussed from April through November, with new cases on both sides.

- **Those who say you must read it**: In April a member said many design problems only show up when you read the code, not from the design doc, and otherwise you end up with code where "tests pass but every change makes it harder to change"〔2026-04-27-daily#7〕. In May a member went back to an "AI writes, I read" mode because AI piles up crap too fast〔2026-05-04-daily#1〕. In August @Do-Gooder Mao Yiren argued that over-engineering has no metric you can watch: "you only get a feel for this kind of value judgment by doing the code review yourself"〔2026-08-24-daily#2〕. The same month another member said that if the code isn't quick and comfortable for him to read, the AI's version isn't good either〔2026-08-25-daily#8〕. In November @Big Fat Blue Fish kept reviewing even though Astra was already writing well, and still caught data-structure problems〔2026-11-11-daily#5〕.
- **Those who say you can read less or not at all**: In August a member said he hadn't typed code by hand in a year or two and only had AI draw architecture diagrams to review〔2026-08-25-daily#8〕. In October, reacting to a company requiring employees to know AI-written PRs as well as their own, a member pushed back that "reviewing AI's PRs is a form of delusional self-importance" (though his remarks in April and November sided with looking at the design). Another member only checks which files changed, two seconds each〔2026-10-05-daily#7〕〔2026-11-20-daily#6〕. In November 80-HD said the vast majority of people no longer read code and just have Claude look at it〔2026-11-24-daily#2〕.
- **Anthropic's standard**: Whether you can read less is judged by whether rollback and incident rates go up, not by "whether anyone read the code"〔2026-10-23-daily#4〕.

### Should line-by-line human review change

- **Those for changing the process**: The May article based on Fiona Fung's talk listed line-by-line code review as a process built on the outdated premise that "engineering bandwidth is scarce", and argued that humans should review intent and AI the implementation〔2026-05-21-daily#7〕.
- **Those who say it's too early**: One member's response to scrapping code review was "based on recent experience, we're nowhere near that"〔2026-05-21-daily#7〕. In August a member said that if you keep humans out of the loop entirely, "it will never end up looking the way you want"〔2026-08-26-daily#12〕.

### Does it help if only you review carefully

- **Those for seniors as the backstop**: An article on Xiaohongshu shared in a September digest argued for having seniors act as reviewers who backstop the logic〔2026-09-17-daily#9〕.
- **Those who find it unrealistic or pointless**: The member who shared it felt it was "not very realistic". @Do-Gooder Mao Yiren thinks it's pointless if only you review and others don't. Another member said "the only ones who suffer are the ones who care", and another added "caring doesn't necessarily bring in money either"〔2026-09-17-daily#9〕.

### Is turning "extract 200 pages" into "delete the other 1,083 pages" a problem

In November a member used this agent implementation as a case for "humans need to care about implementation strategy". Two others disagreed: one thought copying the file and then deleting was fine, the other said it depends on which part is easier to filter〔2026-11-11-daily#5〕.

## Practical tips

- **Give the reviewer full context**: Don't hand over just the diff; pull the PR into a separate worktree and review it with the full codebase. Being able to build and run it matters more than the review (August)〔2026-08-13-daily#13〕.
- **Cross-model review, with severity levels and triage**: Use another model to review (such as GPT-5.5 reviewing Opus 5), only deal with what's important by severity, and triage after the review instead of making everything P0 (late August)〔2026-08-31-daily#5〕.
- **Cap the rounds of AI-on-AI review**: Two AIs reviewing each other keep creating work for each other; you need an arbiter or a human to call it off (September–October)〔2026-09-24-daily#12〕〔2026-10-23-daily#4〕.
- **Build tests that can fail first**: Construct an executable spec from the start and make the AI prove it fails before the fix and works after. That saves more time than reading the AI's root-cause report (November)〔2026-11-20-daily#6〕.
- **Acceptance should be trustworthy and non-agentic**: When the existing tests are sufficient and haven't been modified, acceptance mainly comes down to checking for over-engineering (August, @Do-Gooder Mao Yiren)〔2026-08-25-daily#8〕.
- **Once a feature barely runs, try to prove it doesn't**: This step produces a lot of test assets; only then write the next feature〔2026-08-28-daily#2〕.
- **Keep skimming diffs**: However big the PR, scroll through it quickly, skip generated files, and be wary when it doesn't look clean. Like a hash table, the cost is amortized across every review (September)〔2026-09-02-daily#6〕. One member skims on his phone at a screen per second while the agent works〔2026-06-13-daily#3〕.
- **Judge the shape of the diff, don't quiz yourself**: Rather than having AI set questions to check whether you reviewed carefully, keep the codebase in good shape so the shape of the diff shows whether it's good or bad (October, @Big Fat Blue Fish)〔2026-10-19-daily#2〕.
- **Write the habits review uncovers into your conventions**: In every review, collect the AI's over-engineering habits and add them to the coding conventions or context (November)〔2026-11-14-daily#10〕〔2026-11-22-daily#5〕. Also in November, a member found Astra 6 much better after saying explicitly "don't over-engineer, don't design defensively"〔2026-11-22-daily#5〕.
- **Do a plan review before execution**: Write down the goal and the approach you expect, have the model produce a plan, and surface conflicts between your ideas and the reality of the code early (August, during the Sol period)〔2026-08-24-daily#2〕.
- **Ask four questions before a change**: Reversibility (check with `git log -S`), stage, blast radius (find callers with `grep -rl`), and don't refactor and add features at the same time (September)〔2026-09-06-daily#6〕.
- **Make issues state only facts**: Ronacher wrote an `/is` command that has AI verify independently from the code rather than trust the analysis in the issue. The ideal issue contains only the command, expected result, actual result and logs (May)〔2026-05-24-daily#3〕.
- **Review architecture with diagrams**: One member is building a skill that has the agent draw changes as before/after architecture diagrams, so PRs can be reviewed by looking at the diagrams; the bottleneck is that he still can't bring himself to read the detailed code (June)〔2026-06-13-daily#3〕.
- **Delete useless tests promptly**: One member found that Astra adds a pile of useless tests during acceptance; another has the agent check for duplicate or improvable tests before every commit (October)〔2026-10-23-daily#4〕.

## Timeline

| Month | Main changes |
|---|---|
| April 2026 | A member relayed that in Anthropic's internal tests Sonnet 4.6 was preferred, partly because its code was cleaner, which sparked a debate over "do users actually read the code"〔2026-04-27-daily#7〕 |
| May 2026 | A member considered "merging without reading the code" too risky; the Pi maintainer published data on being flooded with AI PRs〔2026-05-04-daily#1〕〔2026-05-24-daily#3〕 |
| July 2026 | During the 5.6 sol period, a member thought turning on Codex review made tasks go off track〔2026-07-28-daily#11〕 |
| August 2026 | A member said Sol needs review more than 5.5 did; cross-model review and trustworthy acceptance became focal points〔2026-08-01-daily#11〕〔2026-08-31-daily#5〕 |
| September 2026 | A member had Astra take over a long task, and the first round of code review found nothing to fault〔2026-09-05-daily#2〕 |
| October 2026 | Anthropic disclosed its internal review pipeline: most review goes to AI, judged by rollback and incident rates〔2026-10-19-daily#2〕〔2026-10-23-daily#4〕 |
| November 2026 | Anthropic released Claude Ship (beta, reported in the November 24 digest)〔2026-11-24-daily#2〕 |
