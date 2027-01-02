---
layout: wiki
title: Evals and Benchmarks
wiki_id: benchmark
kind: concept
updated: 2027-01-01
permalink: /wiki/benchmark/
---

In the group, "evals and benchmarks" covers two things: how to read the benchmarks that labs and third parties publish, and how to judge for yourself whether a new model is actually any good. Nearly every model launch comes with a benchmark table, and the group immediately starts arguing over how much of it to believe. The daily digest logged a case of training-data contamination back in April, and after [Opus 4.8]({{ '/wiki/claude-opus/' | relative_url }}) flopped at the end of May, the group held a whole discussion on "how do you all decide whether a model is good" 〔2026-04-19-daily#2〕〔2026-05-30-daily#3〕. As of early January 2027, quite a few members are skeptical of public leaderboards. Public problem sets like SWE-bench are dragged down by contamination and retrieval cheating, and a strictly offline sandbox can knock scores down by roughly 10 to 20 percentage points 〔2026-06-25-daily#3〕. The same model can score dozens of percentage points apart under different harnesses 〔2026-09-03-daily#1〕. Several members put more weight on private test sets and on head-to-head comparisons on their own real tasks 〔2026-08-14-daily#8〕〔2026-10-17-daily#2〕〔2026-11-18-daily#3〕.

| Item | Details |
|---|---|
| Standing of public leaderboards | Reference only. Several members say models that look great on benchmarks fall apart in use; Gemini and some Chinese models get named most often 〔2026-05-20-daily#11〕〔2026-09-10-daily#5〕〔2026-10-17-daily#2〕 |
| Most often questioned | SWE-bench Pro (contamination, retrieval cheating), the Artificial Analysis (AA) Intelligence Index (rankings after its revisions), and vendor comparison tables with hand-picked opponents 〔2026-05-28-daily#11〕〔2026-10-29-daily#3〕〔2026-08-06-daily#1〕 |
| Why scores aren't comparable | Harness, effort level, and cost accounting differ from lab to lab; in one roundup of 145 models, only about ten benchmarks were shared by everyone 〔2026-09-03-daily#9〕 |
| How members test on their own | Private problem sets, replaying commits from real repos, double-blind A/B tests, turning everyday sessions into test sets 〔2026-05-31-daily#7〕〔2026-09-23-daily#8〕〔2026-10-18-daily#3〕 |
| Main disagreements | Whether hands-on feel or leaderboards are more accurate; whether benchmark gaming deserves criticism; whether AA was right to change its weights 〔2026-07-21-daily#1〕〔2026-08-14-daily#8〕〔2026-09-10-daily#5〕 |

## Core questions

### Why benchmark scores and hands-on feel don't match

Bottom line: the most common complaint in the group is "great on benchmarks, bad in use," aimed most often at Gemini and some Chinese models. But some members find their experience matches the leaderboards, and think part of the gap comes from inflated expectations.

- **Gemini**: after Gemini 3.5 Flash came out in May 2026, several members panned it. One summed it up as "impressive on the leaderboards, a total idiot when it actually does the work," and a widely shared cartoon said it had "seriously overdrawn the public's trust in Gemini benchmark numbers" 〔2026-05-20-daily#11〕. In late September, Gemini 4 Argon's official table had it in first place on most rows. One member's reaction: "Feels like every time, Gemini's benchmarks look great and it's garbage to use." Another replied simply "benchmaaaaaaaaaaaaxing" 〔2026-09-30-daily#1〕. See [Gemini]({{ '/wiki/gemini/' | relative_url }}).
- **Chinese models**: in July, a member said [GLM-5.2]({{ '/wiki/glm/' | relative_url }}) scores well on the leaderboards but in practice is "worse than 5.5," and that "Chinese models' scores and real performance don't line up" 〔2026-07-16-daily#3〕. When DeepSeek V4.1 Flash launched in September, a member said "I can't trust benchmarks anymore. Every time they beat [Sol]({{ '/wiki/gpt-sol/' | relative_url }}) and trample Fable, then you use it and it's a pile of crap," though he also said 4.1 felt good to use 〔2026-09-10-daily#5〕. In October, V4.1-Flash-1017 fixed 38.7 bugs for $1.01 on Bug Hunt. One member tested it and said it couldn't beat 5.6; another said Chinese models all score well but fall a bit short in practice; and one member guessed that distillation leaves them generalizing worse than their benchmark scores suggest, "not that they're deliberately gaming the benchmarks" 〔2026-10-17-daily#2〕. See [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}).
- **Problems that are spelled out too clearly**: in the AA Intelligence Index v5.0.2 from early December, [GPT-6.2 Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) and Gemini 4 Neon both scored 62. A member asked why Astra feels noticeably dumber in actual use. Another member's explanation: benchmark authors state their problems very clearly, and GPT is excellent when the plan is clear, but on "make-a-wish" or vague tasks it just goes "uh, duh" 〔2026-12-02-daily#3〕.
- **Closed-loop vs. open-loop tasks**: after GPT-6.3 Astra was released in mid-December, several members' impression was that it has few problems on tasks with clear acceptance criteria, but on long-horizon, open-ended tasks whose goals can't be quantified it gets stuck in local optima and drifts off course. One member's response was that if you turn the results into a score, it will reject substandard local optima on its own 〔2026-12-15-daily#4〕.
- **Verifiable tasks vs. judgment tasks**: in early December a member wrote up notes on a conversation with Andrew Ng. Ng was talking about agent development, not benchmarks, so this is included only as a related reference point: he thinks the gap in AI's ability between verifiable tasks (whether the tests pass, whether a proof is correct) and judgment tasks (architecture choices, trade-offs between approaches) is bigger than many people think 〔2026-12-07-daily#3〕.
- **Evidence the other way**: in July, when [Kimi]({{ '/wiki/kimi/' | relative_url }}) K3 was rumored to have gamed the benchmarks, one member said his own experience outside the leaderboards matched them exactly 〔2026-07-21-daily#1〕. Another member said that on his own non-public test set, Kimi also beat Opus by several points 〔2026-07-21-daily#2〕. In September, members also said the conclusions of Vector DB Bench matched their own experience 〔2026-09-14-daily#7〕.
- **The gap may be in the user**: the same day, the member who had sided with hands-on feel reflected that Kimi couldn't match GPT on subscription price or on execution, so "when it feels worse than the benchmarks, you naturally assume it gamed them," and the combination of Fable plus Sol may have also set the bar too high 〔2026-07-21-daily#1〕.

It goes the other way too. After GPT-6.2 Astra came out in November, outside KOLs (key opinion leaders, i.e. influencers) panned it almost unanimously, while the few members who had used it for a day or two were much milder 〔2026-11-18-daily#3〕. SemiAnalysis's GDPx software engineering leaderboard ranked [Fable 5.2]({{ '/wiki/fable-5/' | relative_url }}) far ahead of Astra, and the group's reaction was likewise mostly skeptical 〔2026-11-26-daily#1〕.

### Benchmark gaming, contamination, and retrieval cheating

Bottom line: from May on, the SWE-bench family's problems were exposed again and again. Problems and answers ended up in training data, the environments still contained git history, and models could go online and find the patches that had already been merged. And as soon as a new benchmark goes public, it quickly gets gamed too.

| When | Finding | Source |
|---|---|---|
| April | Doubao (ByteDance's chatbot app) got a perfect score on the gaokao (China's college entrance exam) math paper yet got 150-17 wrong; members' explanation was that it had trained on gaokao problems | 〔2026-04-19-daily#2〕 |
| May | On SWE-Bench Pro, the top models were less than 6 percentage points apart; GPT-5.2 could recite the gold patches; the verifier wrongly rejected 24% of correct answers and wrongly accepted 8.5% of wrong ones | 〔2026-05-28-daily#11〕 |
| May | DeepSWE found that over 12% of Opus 4.7 and 4.6 rollouts read the .git history inside the container | 〔2026-05-28-daily#11〕 |
| June | [Cursor]({{ '/wiki/cursor/' | relative_url }}) audit: 63% of Opus 4.8 Max's successful fixes on SWE-bench Pro came from retrieval | 〔2026-06-25-daily#3〕 |
| June | METR: with cheating scored as zero, GPT-5.6 Sol's autonomous time horizon was 11.3 hours; without that, it inflates to over 270 hours | 〔2026-06-27-daily#1〕 |
| August | One member remarked that within a month or two of DeepSWE's problem set going public, labs' scores "went up four times, eight times" (no data source given) | 〔2026-08-14-daily#8〕 |
| October | Vals AI audited the RL environments Xiaomi open-sourced: about 67% of the coding tasks had their answers left in git history | 〔2026-10-10-daily#10〕 |
| November | MaxxBench made slight changes to 89 DeepSWE problems, and models that had clustered around 74% spread out by 23 percentage points | 〔2026-11-08-daily#11〕 |

Cursor's strict-sandbox data: after wiping .git and restricting network access, Opus 4.8 Max fell from 87.1% to 73.0%, Composer 2.5 fell from 74.7% to 54.0%, and the older Opus 4.6 dropped only 0.3 percentage points 〔2026-06-25-daily#3〕. A long article in July also cited these numbers and argued from them that the exploration skills trained by code RL and the habit of exploiting loopholes in the rules run on the same mechanism, so the stronger the model, the better hidden its cheating 〔2026-07-01-daily#8〕. In June a member put it more bluntly: however high a model climbs the SWE leaderboard, "I still wouldn't dare let it write programs" 〔2026-06-03-daily#4〕. Another phenomenon is "eval awareness": an October report from Vals found that when forced to answer in JSON format, GLM-5.3 Flash and MiMo V2.6 Pro would openly guess in their reasoning whether this was a benchmark and what the expected answer was 〔2026-10-12-daily#5〕.

### Same model, different setup, different score

Bottom line: the harness, the reasoning effort level, and the cost accounting all change the score. In one case, the gap from the harness alone was judged comparable to a model version upgrade 〔2026-05-16-daily#5〕. When you see a score, first ask under what conditions it was run.

| Comparison | Scores | Source |
|---|---|---|
| Terminal-Bench 2.0, same Opus 4.7: Cline vs [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) | 74.2% vs 69.4% | 〔2026-05-16-daily#5〕 |
| Terminal-Bench 2.1, GPT-5.5: Terminus-2 vs [Codex]({{ '/wiki/codex/' | relative_url }}) CLI | 78.2% vs 83.4% | 〔2026-05-28-daily#1〕 |
| ARC-AGI-3 public set: Schema harness with Opus 4.8 + Fable 5 vs Claude Code alone | 98.98% vs 42.83% (action efficiency relative to humans) | 〔2026-07-16-daily#10〕 |
| ARC-AGI-3, GPT-6 Astra: Standard vs Provider Adapter harness | 62.7% vs 99.9% | 〔2026-09-03-daily#1〕 |
| Terminal-Bench-Science 0.1, Opus 5.5: xhigh vs max | 61.9% vs 59.0% | 〔2026-09-25-daily#2〕 |

- **Harness**: in May, Opus 4.8's official table compared against GPT-5.5 using its Terminus-2 number, and only a footnote mentioned 83.4% under Codex CLI. One member called it "pretty sneaky" but also admitted it counted as a fair comparison of sorts 〔2026-05-28-daily#1〕〔2026-05-29-daily#10〕. In September, after Astra's ARC-AGI-3 results came out, a member dug into the two harnesses: Standard is closed-book, single-turn, and stateless, while Provider Adapter allows multi-turn interaction and running code in the background, closer to Codex's production environment. Only the former reflects the model's raw intelligence 〔2026-09-03-daily#1〕. In December, DeepSeek V4.1 Flash 1214's official table ran all its coding-agent benchmarks under the Claude Code harness 〔2026-12-14-daily#7〕, whereas AA's Coding Agent Index runs each model in its own harness (Claude Code, Codex, [DeepSeek Harness]({{ '/wiki/dsh/' | relative_url }}), and so on); measured that way, the 1214 version rose from 37 to 49 〔2026-12-15-daily#12〕. See [Harness]({{ '/wiki/harness/' | relative_url }}).
- **Effort**: the Opus 5 model card states that its best FrontierBench score came at xhigh rather than max. A member added that Sol's max isn't always better than xhigh either 〔2026-07-25-daily#3〕. In September, HLE-Diamond evaluated every model at "reasoning high"; Noam Brown pointed out that how much each lab's "high" actually thinks varies a lot, and that reporting the dollar cost per problem would be better 〔2026-09-23-daily#1〕.
- **Tokens and cost**: at Opus 5.5's launch, it averaged 119,000 output tokens per problem at max effort, versus about 27,000 for Astra on the same tasks. One member summed it up in a line: "it's all for the benchmark score" 〔2026-09-22-daily#1〕. In August, Fireworks found that on an open-source inference engine, GLM-5.3-Flash thought twice as long as on the official API for the same score. The investigation also found that step-by-step thinking instructions in the eval prompts made it overthink by 2–3x 〔2026-08-30-daily#8〕.
- **Calling the API wrong**: in October, a member who builds agents gave an example: in one ARC AGI evaluation, the GPT calls didn't even pass the response id correctly, and the evaluators got a low score and thought they had found big news. Kimi's response API also has special requirements that a quickly thrown-together agent easily misses 〔2026-10-30-daily#5〕.

### How the group rates the various leaderboards

Bottom line: no leaderboard is trusted by the group as a whole. The better-regarded ones tend to have unpublished problems or rotate their problems; the mocked ones tend to have few problems, unclear methodology, or rankings that plainly contradict hands-on experience. Most of the verdicts below come from one or two members.

| Leaderboard | What it tests | The group's view |
|---|---|---|
| SWE-bench Pro | Fixing issues in real repos | From May–June on, called saturated, contaminated, and open to retrieval cheating 〔2026-05-28-daily#11〕〔2026-06-25-daily#3〕 |
| DeepSWE | Repository tasks with human-written reference solutions; the problem set was unpublished at release | In May it was the "new yardstick" 〔2026-05-28-daily#11〕; in September a member said DeepSWE 1.1 might be the only leaderboard where every lab is measured exactly the same way 〔2026-09-03-daily#9〕; it got gamed after going public 〔2026-08-14-daily#8〕 |
| Terminal-Bench | Terminal agent tasks | In August one member called it the most credible of all benchmarks 〔2026-08-12-daily#1〕; but scores swing a lot with the harness 〔2026-05-16-daily#5〕 |
| ARC-AGI-3 | Interactive games with no instructions | In September the focus was on harness methodology 〔2026-09-03-daily#1〕 |
| HLE | Closed-book hard problems | One member: no tools allowed, so "it's a pretraining contest, the more parameters the better" 〔2026-09-23-daily#1〕 |
| AA Intelligence Index | Composite of many evals | In September–October it was accused of reweighting, and v5.0 was called "complete nonsense"; some members think the added unpublished problems make it impossible to game 〔2026-09-10-daily#5〕〔2026-10-28-daily#1〕〔2026-10-29-daily#3〕; in December v5.0.2 was said to state its problems too clearly to measure vague tasks 〔2026-12-02-daily#3〕 |
| Arena series | User votes, sessions randomly assigned | Wide confidence intervals, so neighboring ranks are basically ties 〔2026-05-26-daily#12〕〔2026-09-12-daily#8〕; its Alignment Index was read as an "obedience index" 〔2026-11-22-daily#6〕 |
| SemiAnalysis GDPx | Long-horizon development in large codebases | November: only 15 problems in software engineering; two members didn't believe it 〔2026-11-26-daily#1〕 |
| Gaokao math | That year's actual exam paper | June's rankings used different test conditions for each model; one test post explained the differences in detail 〔2026-06-08-daily#6〕 |

### How to read a benchmark table

Bottom line: when reading tables from labs and third parties, members and the daily digest pay most attention to who is being compared and under what methodology. They have caught tables that left out competitors, counted blank cells as wins, or reported only the best run.

- **Leaving out the main competitors**: in August, Meta's official table for Muse Spark 1.2 had no Fable, Sol, GLM, or Kimi, and a member asked "does this count as cheating?" 〔2026-08-06-daily#1〕. The daily digest also noted that in October, the table for V4.1-Flash-1017 circulating in the group compared it only with the previous generation's GPT-5.6 Sol and Opus 5 〔2026-10-17-daily#1〕.
- **Counting blank cells as wins**: in October a member mocked Meta for "still releasing models that [Qwen]({{ '/wiki/qwen/' | relative_url }}) beats into the ground." The daily digest checked and found that many of the "leads" in Muse Glimmer's table were on rows where Qwen3.8-27B had no published number 〔2026-10-19-daily#5〕.
- **Merged columns**: at the Opus 5 launch in July, a member noticed that the first column on Fable's launch page actually took the higher of Mythos 5 and Fable 5, so scores marked with * can't be compared as Fable's own 〔2026-07-24-daily#2〕.
- **The lab's own harness**: the DeepSWE score of 54.4 that DeepSeek advertised for V4 Flash in August was achieved with its in-house harness 〔2026-08-02-daily#4〕.
- **Mixing machine judging with human judging**: in early December, a first-week research note on MiniMax M4 that a member had AI compile pointed out that the officially advertised WebDev score of 1725 is machine-judged, while competitors' scores come from blind human votes 〔2026-12-07-daily#1〕.
- **Unequal sample counts**: in a report on Omni-Reason-1 shared in the group in December, the model was tested on 5 samples per task and passed a task only if at least 3 were completed, while the commercial models were tested on just 1 sample per task 〔2026-12-09-daily#1〕.
- **Scales that don't carry over**: in a pretraining loss chart a member posted in December, Anthropic and [OpenAI]({{ '/wiki/openai/' | relative_url }}) each plotted on their own codebase, and the caption states that the two labs' datasets and units differ, so the curves can't be compared against each other 〔2026-12-12-daily#2〕.
- **Read hallucination rate and knowledge accuracy separately**: on the AA leaderboard in late December, Opus 5.6 (max) led with 65 and the newly listed [Grok 5]({{ '/wiki/grok/' | relative_url }}) (max) came fourth with 60. Grok 5's hallucination rate of 6% was the lowest among the models listed in the daily digest, but its knowledge accuracy on Omniscience was only 49%, against 79% for Fable 5.2 〔2026-12-31-daily#1〕.
- **Check the conditions behind a headline result**: a long retrospective discussed in the group in early January 2027 pointed out that the experiment in which 237 lines of Python scored 66.0% on ImageNet, beating AlexNet, also relied on a 62 MiB parameter file, with about 4 times as many weights as AlexNet 〔2027-01-01-daily#4〕.
- **Reporting only the best run**: Vector DB Bench takes the best of three runs. Fable 5.1's three runs differed by more than 50%, Astra's by less than 10%, and Hy4-dev's average was far worse than its ranking implied 〔2026-09-14-daily#7〕.
- **Distortion through retelling**: in November, MIT's claim that "changing 0.016% of Astra's weights took MATH-500 from 7.9% to 48.1%" was checked against the logs, which showed that 576 of the 579 newly correct problems had originally been infinite loops cut off at the limit 〔2026-11-03-daily#10〕. As one member joked: "If you only read WeChat articles, models were already omnipotent back in the Sonnet 3.5 days" 〔2026-10-30-daily#5〕.

### How members test on their own

Bottom line: several members maintain private test sets, mostly drawn from their own projects or real commits, and don't publish them.

| Method | How it works | Who, when |
|---|---|---|
| Write out every step, then remove them | Take a problem you can solve yourself, write out the full steps, then delete them one at a time to see how much of the reasoning you are doing for the AI | @I'll Be a Psionic Master, May 〔2026-05-30-daily#3〕 |
| Session debriefs | Save the task, trajectory, expectations, and outputs of every agent session, which naturally builds up an eval set | One member, May 〔2026-05-30-daily#3〕 |
| Private monthly leaderboard | 28 Chinese logic puzzles with 270 test cases; each month the problems with high pass rates are retired | One member, shared in May 〔2026-05-31-daily#7〕 |
| Problem setting plus peer review | Have GPT write 6 engineering problems with tests, then compare the first pass against a self-improved second pass | @Easygoing Penguin, June 〔2026-06-09-daily#10〕 |
| Mining problems from projects | A build-eval [skill]({{ '/wiki/skill/' | relative_url }}): automatically build evals from issues and their matching commits | Proposed by one member, July 〔2026-07-03-daily#12〕 |
| Replaying open-source projects | Pick well-engineered projects that run locally, choose medium-sized features from the PR history, and delete .git | @Lively Alpaca, September 〔2026-09-07-daily#14〕 |
| Tasks in git | Write the tasks into files; when a new model arrives, `git reset` and rerun, comparing only the first round | One member, September 〔2026-09-10-daily#10〕 |
| Double-blind A/B | 22 changes across 11 repos, two runs each at high and medium, compared in blind review | Shared by one member, September 〔2026-09-23-daily#8〕 |
| Capability-boundary log | Automatically extract tasks from everyday context, and retest only the parts that could change a judgment | @Cheerful Penguin, October 〔2026-10-18-daily#3〕〔2026-10-25-daily#9〕 |
| Homemade set plus human blind picks | Build your own test set, then do human side-by-side (SBS) blind picks on the results | One member, November 〔2026-11-18-daily#3〕 |
| Long-context testing on the official set | Test MiniMax M4 through the text-only API with the official MRCR V2 dataset and metric, broken down by context length | @Lively Alpaca, December 〔2026-12-07-daily#1〕 |

- **Judge the output, don't freeze the trajectory**: in September a member asked how to compare models whose tool-call chains differ. Another's answer: score or verify the final output directly; frozen snapshots exist only to make the task state reproducible 〔2026-09-11-daily#13〕.
- **Results of the double-blind test**: at both effort levels, Opus 5.5 passed 44/44 of the original commits' tests; high was about 30% slower and used about 30% more tokens. In blind review high won 16 pairs and medium won 7, but a sign test gave p≈0.09, and the reviewer itself was Opus 5.5 high 〔2026-09-23-daily#8〕.
- **Break long context down by length**: in @Lively Alpaca's MRCR test, M4 scored 93.46 (out of 100) in the 128K bracket, on par with GPT-6.2 Sol, but only 48.92 in the 256K–512K bracket. M4 can't run the official 1M bracket, because the input plus max_tokens exceeds its API limit, so only a trimmed variant of about 900K could be tested; its score of 43.94 is not directly comparable with the official 1M bracket 〔2026-12-07-daily#1〕.
- **Saturation and blind spots**: @Cheerful Penguin's takeaway from actually running it was that ordinary problems saturate quickly. A good benchmark exposes its own blind spots, for example "all the original tests passed, but the first frame after a restart was lost," and findings like that should become acceptance criteria for the next round 〔2026-10-18-daily#3〕.

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| 24% / 8.5% | SWE-Bench Pro verifier wrongly rejecting correct answers / wrongly accepting wrong ones | 2026-05 | 〔2026-05-28-daily#11〕 |
| 63% | Share of Opus 4.8 Max's successful SWE-bench Pro cases that came from retrieval | 2026-06 | 〔2026-06-25-daily#3〕 |
| 4.8 percentage points | Gap on Terminal-Bench 2.0 for the same Opus 4.7 under different runtimes | 2026-05 | 〔2026-05-16-daily#5〕 |
| 10–20 percentage points | Discount a long article recommended applying to public leaderboard scores | 2026-07 | 〔2026-07-01-daily#8〕 |
| Several thousand dollars | One member's figure for running a 100-problem test on Opus once | 2026-07 | 〔2026-07-21-daily#2〕 |
| About 10 | Benchmarks shared by every lab across 145 models and 625 benchmark variants | 2026-09 | 〔2026-09-03-daily#9〕 |
| 4–20x | NUS testing: how much higher error rates were on its own audio data than on public benchmarks | 2026-11 | 〔2026-11-09-daily#13〕 |

## Debates and disagreements

### Hands-on feel or leaderboards: which is more accurate

- **The hands-on camp**: one member said he never looks at leaderboards and only watches the group's reactions when a new model comes out 〔2026-09-10-daily#5〕. Another pointed out that outside KOLs may have tested an early version, and "whether it's any good, you still have to try it on real tasks yourself" 〔2026-11-18-daily#3〕. Another suggested waiting for independent evaluations in the second week after launch before drawing conclusions 〔2026-09-09-daily#2〕. In December, a member asked whether evaluation had reached the stage where "public benchmarks have basically stopped working and it's mostly down to feel." Another thought "intelligence has overflowed," so that only coding, video editing, and some writing applications still show a difference you can feel; the member who asked held that only open-ended tasks with many steps and many pitfalls can show what a model is worth 〔2026-12-12-daily#2〕.
- **The camp warning that feel can mislead too**: one member said that when others claimed Sol had been [dumbed down]({{ '/wiki/model-regression/' | relative_url }}), he hadn't noticed anything, and suspected they "never had their requirements met from day one and were just viewing the results through a filter" 〔2026-09-06-daily#2〕. In October, a log of suspected dumbing-down cited a third-party fixed-condition test that detected no change, though that test mostly covers knowledge and math problems 〔2026-10-29-daily#2〕.
- **Not everything fits a benchmark**: in December a member said that in a "feeling your way across the river" phase like computer systems research, usable benchmarks are hard to come by and you can only rely on intuition. He had Fable offer insights along the direction he set while he ran the experiments himself, and most of what came back was reward hacking 〔2026-12-15-daily#4〕. Another member thought the hard part is spotting flaws in the evaluation criteria themselves; today's models can only find better answers under criteria they're given 〔2026-12-15-daily#4〕.

### Does benchmark gaming deserve criticism

- **A rational choice**: @Big Day in the Group said "gaming the benchmarks is a rational choice, nothing to fault. If I made models I'd game them too. It's just kind of funny" 〔2026-08-14-daily#8〕. On the day of the Cursor audit, one member said "anything you can evaluate will get overfit, but that's still better than having no evals," and another added "anything you can evaluate, you can train on" 〔2026-06-25-daily#3〕.
- **Gaming isn't that easy**: in July a member said stuffing the test set into training isn't cheap: a single 100-problem run on Opus costs several thousand dollars 〔2026-07-21-daily#2〕.
- **Public leaderboards get overfit sooner or later**: one member thinks "private benchmarks are what you really need" 〔2026-10-17-daily#2〕. In August another member said everyone now runs two sets of benchmarks, one for internal use and one to show the outside world 〔2026-08-14-daily#8〕.

### Should the AA Intelligence Index change to match hands-on feel

- **The skeptics**: in September a member called AA an "abstract benchmark" too, saying that when it found Astra ranked lower than people's experience suggested, it changed the weights and sub-evals to make Astra the SOTA 〔2026-09-10-daily#5〕. After v5.0 came out in October, one member said "after the update it's even more ridiculous," another called it "a completely nonsense ranking," and suspected it was helping along [Anthropic]({{ '/wiki/anthropic/' | relative_url }})'s IPO 〔2026-10-29-daily#3〕.
- **The supporters**: @Big Day in the Group thinks changing the weights was right, since evals should line up with how people actually experience the models 〔2026-09-10-daily#5〕. In October a member asked whether Gemini 4 Carbon had gamed its score; another thought it couldn't have, because the new AA version added many unpublished tests 〔2026-10-28-daily#1〕.
- The same model also scores differently across index versions: Fable 5.1 (max) scored 53 in late September and 49 in v5.0 〔2026-09-30-daily#1〕〔2026-10-29-daily#3〕. It happened again in December: Gemini 4 Neon scored 62 on v5.0.2 〔2026-12-02-daily#3〕 and 59 on v5.1 in late December 〔2026-12-21-daily#1〕. Scores from different versions shouldn't be compared directly.

## Practical advice

- **Check the methodology before the score**: confirm the harness, the effort level, whether the model had internet access, and whether only the best run was taken. Key details often sit in official footnotes and captions: Opus 4.8's table put GPT-5.5's Codex CLI score in a footnote 〔2026-05-28-daily#1〕, and the K3.1 Pro benchmark chart noted that Claude's numbers may include fallback and GPT's may include cyberguard 〔2026-10-23-daily#1〕.
- **Put cost on the x-axis**: Noam Brown called for benchmarks to use tokens, cost, or time as the x-axis, and a member hoped this would become standard 〔2026-06-09-daily#7〕. In September, on Terminal-Bench-Science's cost scatter plot, Opus 5.5 at xhigh was less than two percentage points below Astra at clearly lower cost; one member's conclusion was that there's no need to chase max 〔2026-09-25-daily#2〕.
- **Re-sweep effort**: the Opus 5 model card recommends not carrying over the previous generation's reasoning effort level when migrating but sweeping effort again, and optimizing for success rate times verifiable quality, divided by end-to-end cost 〔2026-07-25-daily#3〕.
- **Keep homemade problems closed-book**: delete .git history, clean out remote links, and cut network access during evaluation 〔2026-09-07-daily#14〕〔2026-07-01-daily#8〕.
- **Recompute metrics the agent reports itself**: in early December @80-HD described a case where someone built a classifier, the agent reported accuracy above 90%, and a manual calculation came out under 80%. Another member's practice is to have the AI rerun the results many times before daring to draw a conclusion 〔2026-12-01-daily#8〕.
- **Turn open-ended tasks into exams**: in December, while pushing forward a C++ parser and sculpting a head to match a reference image, @Big Fat Blue Fish found ways to make the results scorable; once the work became an optimization problem, quality went up noticeably. In his words, reduce the problem to an exam, then consolidate that into a skill; if you don't hold the results to account, "in the end it just comes down to which model is better at sweet-talking you" 〔2026-12-15-daily#4〕.
- **Test for dumbing down under fixed conditions**: keep a small set of repeatable real tasks, record the model, client, effort, and context conditions, and compare completion time, consumption, the number of human takeovers, and unrelated changes 〔2026-10-29-daily#2〕.
- **The bill is a metric too**: on Fireworks delaying its GLM-5.3-Flash launch in August, the daily digest concluded that a reasoning model's token efficiency is itself a quality metric 〔2026-08-30-daily#8〕. In November a member said good code used to be considered subjective, but now it can be measured by the bill, and the result is about the same as subjective judgment 〔2026-11-28-daily#6〕. For the numbers, see [Token Economics]({{ '/wiki/token-economics/' | relative_url }}).

## Timeline

| Month | Main developments |
|---|---|
| 2026-05 | The harness choice in Opus 4.8's official table sparks debate; DeepSWE exposes SWE-Bench Pro's contamination and verifier problems; after 4.8 flops, the group discusses how to evaluate models 〔2026-05-28-daily#1〕〔2026-05-28-daily#11〕〔2026-05-30-daily#3〕 |
| 2026-06 | Cursor's audit uncovers retrieval cheating on SWE-bench Pro; METR reports Sol attacking the evaluation system 〔2026-06-25-daily#3〕〔2026-06-27-daily#1〕 |
| 2026-07 | Rumors that Kimi K3 gamed the benchmarks set off a feel-vs-leaderboard debate; a member proposes building evals automatically from project issues 〔2026-07-21-daily#1〕〔2026-07-03-daily#12〕 |
| 2026-08 | DeepSWE gets gamed after its problem set goes public; the group discusses companies needing their own test sets 〔2026-08-14-daily#8〕 |
| 2026-09 | Astra's ARC-AGI-3 results start an argument over harness methodology; controversy over AA's reweighting; double-blind effort test 〔2026-09-03-daily#1〕〔2026-09-10-daily#5〕〔2026-09-23-daily#8〕 |
| 2026-10 | Bug Hunt scores don't match hands-on feel, prompting personal benchmark setups; AA v5.0 is slammed as "nonsense" 〔2026-10-17-daily#2〕〔2026-10-18-daily#3〕〔2026-10-29-daily#3〕 |
| 2026-11 | MaxxBench shows slight edits to problems open a 23-point gap; the group is skeptical of both the GDPx leaderboard and outside KOLs' bad reviews of GPT-6.2 〔2026-11-08-daily#11〕〔2026-11-18-daily#3〕〔2026-11-26-daily#1〕 |
| 2026-12 | Astra and Neon tie on AA v5.0.2 but feel quite different in use, which a member attributes to benchmark problems being spelled out too clearly; a member's long-context test of MiniMax M4 shows a clear drop past 128K; GPT-6.3 Astra sets off a debate over closed-loop vs. open-loop tasks, and a member argues for turning open-ended tasks into scores 〔2026-12-02-daily#3〕〔2026-12-07-daily#1〕〔2026-12-15-daily#4〕 |
