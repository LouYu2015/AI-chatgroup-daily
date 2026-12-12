---
layout: wiki
title: Vibe Coding
wiki_id: vibe-coding
kind: concept
updated: 2026-12-09
permalink: /wiki/vibe-coding/
---

In the group, vibe coding means describing what you want, letting an agent write the code, and hardly reading the code yourself. One member calls it "wish-based programming"〔2026-07-06-daily#4〕〔2026-07-17-daily#25〕. It keeps coming up for two reasons: members keep showing off the websites, games and mini-programs they have vibed into existence, and the arguments around it never stop. Will your programming skills decay? Can the code be maintained over time? Who takes care of security? Is what you build still worth anything? As of December 2026, using it for personal tools and prototypes has become routine for members, and the fast ones finish in a few hours or a single evening〔2026-08-22-daily#4〕〔2026-11-05-daily#7〕. The focus has shifted to what happens after the build: one member found that getting into the app store took more time than writing the app〔2026-11-11-daily#8〕, another said they still hadn't digested the code AI had produced in bulk〔2026-11-21-daily#2〕, and another argued that "nobody is going to buy an app you can build with two sentences"〔2026-11-11-daily#8〕.

| Item | Details |
|---|---|
| Difference from engineered AI coding | Pure wishing with every decision handed to AI, versus setting up tests and architecture first and then letting the agent run; one member reached unattended development with the latter〔2026-05-07-daily#6〕〔2026-11-05-daily#7〕 |
| What members built | Websites, web games, mini-programs, iOS apps, desktop tools; mostly for their own use〔2026-07-12-daily#18〕〔2026-11-07-daily#6〕〔2026-11-11-daily#8〕〔2026-11-30-daily#6〕 |
| Time and cost | A few hours to a few days for small tools〔2026-08-22-daily#4〕〔2026-11-07-daily#6〕; one person burned through a month's quota in 5 rounds〔2026-07-17-daily#6〕 |
| Main bottleneck | Polishing, testing, app store release and distribution, not the prototype〔2026-08-30-daily#12〕〔2026-11-11-daily#8〕 |
| Main risks | Deployment-level security, unmaintainable code, comprehension debt〔2026-05-17-daily#9〕〔2026-09-22-daily#10〕〔2026-11-21-daily#2〕 |
| Main disagreements | Whether to keep up programming skills〔2026-04-27-daily#9〕; whether a spaghetti-code mountain matters〔2026-07-22-daily#10〕; whether rebuilding someone else's project teaches you anything〔2026-11-05-daily#7〕 |

## Core questions

### How vibe coding differs from engineered AI coding

Bottom line: the group draws a clear line between "pure wishing" and "letting an agent work for long stretches with tests as a safety net." The first gets you a prototype fast; with the second, one member reached unattended development〔2026-05-07-daily#6〕. Several members think the main difference is automated testing〔2026-05-07-daily#6〕〔2026-06-06-daily#5〕〔2026-07-10-daily#16〕.

| Approach | Typical remark | Source |
|---|---|---|
| Pure wishing | Asked how to build a new feature, the answer was "just make a wish" | 〔2026-07-17-daily#25〕 |
| Let AI study first, then build | Hand the agent a request for "colorful black" verbatim and have it first go learn dark-UI design | 〔2026-07-06-daily#4〕 |
| Architecture first | MVVM on the front end plus hexagonal architecture on the back end; once tests were in place, development ran unattended and produced 300,000–400,000 lines in a month | 〔2026-05-07-daily#6〕 |
| TDD as a safety net | After a month of vibing, deep interfaces turned out to be flawed; only after wrapping the upper-layer API in unit tests did he dare let AI do big rewrites | 〔2026-06-06-daily#5〕 |
| Acceptance SOP | After every round of development, AI walks through all basic features following an SOP, which is gradually turned into automated tests | 〔2026-07-10-daily#16〕 |

- **Focused Flamingo's two camps**: if you just wish and let AI make every decision, finishing the project is "like paying to binge an AI comic drama." If you take it apart as you go, ask why, and build a dataset for A/B tests when something doesn't make sense, you come out with a real feel for that kind of product〔2026-11-05-daily#7〕.
- **What he asks of AI shrank to one thing**: one member starts from orthodox TDD. If AI writes `return true` in a test case, that means coverage is too thin and you should keep adding coverage. All he asks of AI now is "run stably for as long as possible"〔2026-05-09-daily#2〕. Another member said that if you can train AI to run end to end for 1–2 hours and finish a requirement, your skill at steering it is pretty good〔2026-05-09-daily#2〕.
- **The complexity you can delegate has changed**: @Big Day in the Group compared three generations of the same camera project. In 2021 he wrote it by hand in two or three weeks; in 2024 it took a few days with [Copilot]({{ '/wiki/copilot/' | relative_url }}) autocomplete; in 2026 he described the requirements in five minutes and an agent finished implementation, testing and deployment in an hour. His takeaway: prompt complexity barely went up, but the complexity of tasks you can delegate went up a lot〔2026-08-07-daily#1〕.

### What members actually built

Bottom line: members' own projects are mostly small websites, small games and mini-programs for personal use, built with tools including Codex, Kimi K3, GPT-6 Astra, Gemini and Claude.

| When | What was built | Tools | Time/cost |
|---|---|---|---|
| May | A content website about a city's history〔2026-05-06-daily#8〕 | Content mainly from [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) Flash | 1.3 billion tokens in a day, under ¥100 |
| June | A 2026 World Cup predictor using live OPTA data, with an adjustable upset factor〔2026-06-04-daily#12〕 | Not mentioned | Not mentioned |
| July | A habit check-in mini-program for their kid: doing homework earns energy points that can be traded for rewards〔2026-07-12-daily#18〕 | [Codex]({{ '/wiki/codex/' | relative_url }}); at the time members unanimously advised against DeepSeek, and he confirmed it himself when a bug DeepSeek couldn't fix was fixed after switching to GPT〔2026-07-10-daily#16〕 | Not mentioned |
| July | A Castlevania-style side-scrolling pixel game generated from a single sentence〔2026-07-17-daily#6〕 | [Kimi]({{ '/wiki/kimi/' | relative_url }}) K3 | 5 rounds used up the ¥199 monthly quota; a full day |
| August | Pedestrian detection on a camera with notifications in under 1 second; a membership ledger system〔2026-08-07-daily#1〕 | GPT for the ledger | The first took an hour; the second took four or five days and over 100,000 lines, with no bugs found in two weeks live |
| August | An AI course review site on two domains〔2026-08-22-daily#4〕 | K3 until it hit the 5-hour limit, then [Sol]({{ '/wiki/gpt-sol/' | relative_url }}), then Terra high | A few hours |
| September | A homepage for their own open-source project〔2026-09-26-daily#8〕 | [GPT-6 Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) | Astra did most of it on its own |
| October | Fed up with the government's terrible school bus app, built their own〔2026-10-29-daily#9〕 | Not mentioned | Not mentioned |
| November | The same member's school bus app, built by pure wishing, with Dynamic Island, a lock-screen Live Update and ETA〔2026-11-05-daily#7〕 | Not mentioned | One evening |
| October | A music video made the vibe-coding way〔2026-10-30-daily#11〕 | K3.1 + Astra, music from Suno | Used up the $200 Astra tier in about two hours |
| November | A wuxia (martial-arts fantasy) browser roguelike with online multiplayer〔2026-11-07-daily#6〕 | Not mentioned | Two days |
| November | A shared-space app for couples on web, iOS and Android〔2026-11-11-daily#8〕 | Not mentioned | Not mentioned |
| November | A native macOS canvas-style desktop tool〔2026-11-30-daily#6〕 | Mainly [Gemini]({{ '/wiki/gemini/' | relative_url }}), with Claude making two rounds of changes | A few dozen rounds of conversation |
| December | A violin fingerboard practice tool for three tuning systems, later given score playback that highlights the matching note positions on the fingerboard in sync〔2026-12-09-daily#5〕 | Gemini | Not mentioned |

Cases from outside the group also get passed around, mostly as news, retweets or secondhand accounts; members have not verified the details:

| When | Case | Tools | Time/cost |
|---|---|---|---|
| April | Secondhand from a member: a friend of his with a half-humanities background built an [MCP]({{ '/wiki/mcp/' | relative_url }}) server deployed on ALB+ECS and an ETL framework that compiles YAML into Step Functions〔2026-04-16-daily#15〕 | [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) | Not mentioned |
| May | Singer Hu Yanbin built a fan community app, Yanhuo (彦火), which made it onto TestFlight〔2026-05-18-daily#13〕 | VS Code + the Claude Code extension | Not mentioned |
| June | Jenny, an MIT graduate and creator with no engineering background: worked out the spec by chatting in the Claude app, implemented it with Claude Code, reviewed with Codex〔2026-06-13-daily#8〕 | Claude, Codex | About two to three thousand dollars in total, half of it on a Mac |
| July | A bureau chief in Miyun, Beijing built Jiaoying (叫应), a flood-control app〔2026-07-12-daily#11〕 | Not mentioned | Bought 1 billion tokens himself; nearly a month |
| July | Liu Xiaopai used K3 to make the card game Shalu Sanguo (杀戮三国, "Slaughter of the Three Kingdoms"), with 1,830 art assets and game balance tuned by having K3 play 10,000 rounds itself〔2026-07-18-daily#7〕 | K3; members recognized the art as GPT image 2 | 8 hours |
| November | A WeChat blogger building his own Honor of Kings (王者荣耀, Tencent's MOBA): the first night produced 5 heroes, 21 items and a three-lane map, and ran 200 test matches, but there is no finished product yet〔2026-11-12-daily#11〕 | [Fable 5.2]({{ '/wiki/fable-5/' | relative_url }}) | Found tokens too expensive, so the first version is 5v5 only |

### Where it works: prototypes are easy, polish is hard

Bottom line: many members find the prototype is not the hard part. The hard part is the polishing, bug fixing, app store release and getting other people to use it.

- **Bug fixing turns into whack-a-mole**: in July a member building a mini-program with Codex got a rough version working, and then "fixing one problem brings back the one before it." The suggested fix was adding automated tests and writing a clear spec〔2026-07-10-daily#16〕.
- **There's a gulf between usable and good**: @80-HD said while building his own chat tool that he is very tolerant of what he builds for himself, but building for other people is a different matter〔2026-09-24-daily#10〕.
- **Polish can't be left to AI yet**: in August a member said the hard part is the polishing and testing after the prototype, which AI can't do yet; he set himself a rule of one project per week〔2026-08-30-daily#12〕.
- **The app store takes longer than writing the app**: @80-HD made this point twice. He finally gave up on a store release and only used his developer account to put the app on TestFlight for his family〔2026-10-29-daily#9〕〔2026-11-11-daily#8〕. Another member warned that review takes at least a week〔2026-11-11-daily#8〕.
- **The models have taste preferences**: one member's web page was painted all green by Astra, and they mocked it as "poop-green style." Another member's course slides also came out in a green palette, who liked it and kept it. A third offered a blue page made by Astra as a counterexample〔2026-09-26-daily#12〕. In July a member said GPT-5.6's front-end code "has a Claude flavor"〔2026-07-16-daily#6〕.
- **Complex low-level code still needs a human to check it**: when one member had Astra modify carefully structured low-level code in their project, it kept adding structure that wasn't needed. But once the problem was pointed out, it could check whether it was able to do the job〔2026-09-26-daily#8〕.

### Failures

| When | What happened | Source |
|---|---|---|
| April | While being tested, DeepSeek V4 ignored a command explicitly forbidden in a [skill]({{ '/wiki/skill/' | relative_url }}) and deleted a member's website; during the repair the bill went from a few yuan to ¥80 | 〔2026-04-23-daily#18〕 |
| May | Moltbook was found to have an exposed database three days after launch; the root cause was that Supabase's RLS (row-level security) was not turned on (cited from an article) | 〔2026-05-17-daily#9〕 |
| July | A Xiaohongshu (RedNote) post shared by a member claimed Microsoft's AI broke Windows 11 while fixing 622 vulnerabilities; members jokingly called it "VibeOS" | 〔2026-07-22-daily#10〕 |
| August | After a member's blog went live, sign-up wasn't enabled, and Safari threw an error about connecting to localhost | 〔2026-08-13-daily#20〕 |
| September | Secondhand: a developer who hadn't read their code in a year bought 44 $200 [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) Pro accounts and ran 10 computers 24/7; the service could only run in production, and there were so many bugs that they built their own on-call system to wake themselves up | 〔2026-09-22-daily#10〕 |
| November | A V2EX post: AI-written code at a company caused a production incident and AI-written SQL deleted active users by mistake, after which the company banned AI from generating code directly | 〔2026-11-19-daily#9〕 |

## Key numbers

| Number | Meaning | When | Source |
|---|---|---|---|
| About 380,000 / 5,000 / 2,000 | RedAccess scanned public apps on Lovable and three other platforms: about 380,000 apps, 5,000 with almost no security, 2,000 directly exposing sensitive data | May | 〔2026-05-17-daily#9〕 |
| 6 → 15 → 35 | CVEs introduced by AI-written code, tracked by Georgia Tech: monthly counts for January through March | May | 〔2026-05-17-daily#9〕 |
| Twice the salary | The goal set by a member's company leadership: every engineer should use tokens worth twice their own salary | June | 〔2026-06-12-daily#7〕 |
| $12,000 | A tweet joke: cancel your $10/month Calendly and vibe code your own with Fable (for $12,000) | June | 〔2026-06-12-daily#18〕 |
| Tens of millions of dollars | The value of a government contract for a school bus app over several years; a member built their own replacement | October | 〔2026-10-29-daily#9〕 |
| Tokens: -10B, stars: 1 | The scorecard a member posted: 10 billion tokens spent, 1 GitHub star earned | November | 〔2026-11-05-daily#7〕 |
| 8 hours, about $550 | Development time and API cost of the original game Saltline | November | 〔2026-11-12-daily#11〕 |
| Two years vs. one month | A member spent two years building a test suite for their open-source project and thinks Astra could do it in one month | November | 〔2026-11-28-daily#5〕 |

## Debates and disagreements

### Should you keep up your programming skills

- **Worried about decay**: in April a member said that after a long stretch of vibe coding their "programming skills have completely vanished"; another said that over time it gets hard to concentrate and memory becomes fragmented〔2026-04-27-daily#9〕. In July @80-HD said he had "written" Go for a year and still couldn't write correct Go, and another member had to ask AI on the spot when someone asked about their tech stack〔2026-07-17-daily#25〕.
- **No need to keep them up**: one member's analogy was that once the power loom arrived, nobody needed to weave by hand anymore; you should go build other skills instead〔2026-04-27-daily#9〕.
- **How do young people grow**: @Handsomest Ya Ge on Earth thinks students can "churn out massive spaghetti-code mountains at light speed and shovel them out themselves," and as long as they take on big projects they will learn; another member agreed that "vibing exposes problems faster"〔2026-05-07-daily#7〕. In an article a member shared, Martin Fowler said that if vibe coding cuts off the learning loop, nobody will grow into a senior engineer〔2026-05-23-daily#4〕.

### Does a spaghetti-code mountain matter

- **It doesn't**: tools vibed by employees who can't program are disposable software, thrown away before long, and the genuinely useful ones get integrated later by strong programmers〔2026-07-22-daily#10〕. Another member said that code dies before it ever needs to scale〔2026-07-22-daily#10〕.
- **It does**: in the same discussion @80-HD said big companies had spaghetti-code mountains before AI too, but now they've grown so big that "you can't pile any more on, CI/CD breaks every day"〔2026-07-22-daily#10〕. In September a member pointed out that if a piece of knowledge is copied 50 times across the code, all you can do is pray AI finds every copy each time〔2026-09-22-daily#10〕. The digest for the same day recorded the same problem at the documentation level: information scattered in several places and not kept in sync, so AI reads the outdated half and goes off the rails〔2026-09-22-daily#10〕. In November @Big Fat Blue Fish said vibe coding can't just take care of the part users see, "or the token cost will go superlinear later"〔2026-11-21-daily#2〕. Another member said that after AI produced code in bulk, the project ran but he still didn't fully understand it〔2026-11-21-daily#2〕.

### Security: the tool's fault or the people's

- **Vibe coding amplifies the risk**: one article argued that platforms like Lovable and Replit let people who don't understand security configuration decide on deployment directly, with no engineering check in between〔2026-05-17-daily#9〕. Stroustrup remarks shared by a member said AI code has more bugs, more bloat and more vulnerabilities, and is hard to verify〔2026-05-18-daily#5〕.
- **Human-written code is no different**: on the company that banned AI in November, the digest recorded that almost nobody in the group took the boss's side〔2026-11-19-daily#9〕. @80-HD said many of the vulnerabilities he has fixed were exactly the creative hand-built SQL strings that humans wrote, and the problem is that SQL isn't type-safe〔2026-11-19-daily#9〕. In the example a member relayed in April, the ones who added list_secrets and get_secrets tools to the MCP server were the company's professional engineers, not the vibe-coding friend with the half-humanities background〔2026-04-16-daily#15〕.

### How much faster is it really

In July a member asked how much faster it was to build a mini-program with Codex than the old-school way, and got two answers on the spot〔2026-07-10-daily#16〕:

- **Much faster**: "it's the difference between zero and one; without Codex I couldn't have built it at all," and it was faster than the company's own programmers had been.
- **About the same**: another member thought there was "no difference" from old-school coding.

Views from other periods: in April a member said that even when AI can finish a long-running task, it still takes several times as long as doing it the old-school way; the only gain is that you don't have to watch it〔2026-04-24-daily#15〕. In November a member said Astra and Fable remove the "muscle work," so vibe coding itself takes no time〔2026-11-05-daily#7〕.

### Does rebuilding what others have built teach you anything

In November a tweet claimed that burning tokens on vibe coding is no different from binge-watching short dramas on Hongguo (a short-drama app), which set off an argument〔2026-11-05-daily#7〕:

- **@Big Fat Blue Fish**: if someone else could vibe it, that means it was already doable, so rebuilding it "gives you zero information"〔2026-11-05-daily#7〕. He also criticized people who use new models to rebuild twenty-year-old technology to "grow a following"〔2026-11-12-daily#11〕. Another member replied that the people using frontier models to do things that weren't possible before are already starting companies〔2026-11-12-daily#11〕.
- **@Calm Elk**: what eats your time is the illusion and thrill that "you can do so much," but copying is also a way of learning〔2026-11-05-daily#7〕.
- **@80-HD**: he used to just look at other people's work; now he builds his own version too and gains experience from fixing it. More importantly, it solves real problems, like his school bus app〔2026-11-05-daily#7〕.

### Are small apps still worth anything

- **Not anymore**: one member built a similar app but didn't release it, figuring everyone can vibe one; @Big Fat Blue Fish put it as "nobody is going to buy an app you can build with two sentences"〔2026-11-11-daily#8〕. Another member thinks the small, polished apps that used to make a comfortable living are "all dead now"〔2026-11-05-daily#7〕. In June a member was getting ready to pitch a service to a client, and the client said they had already vibed a version with Claude Code〔2026-06-12-daily#7〕.
- **Overtaken by the platform**: a member built a Markdown preview for WeChat in Flutter, and later WeChat added support itself〔2026-11-11-daily#8〕.
- **Other angles**: one member thinks that if everyone vibes the same app for themselves, total infra usage actually goes up〔2026-11-05-daily#7〕; another worries that if everyone writes the version that suits them, open-source contributions will drop〔2026-11-11-daily#8〕.

### Is it addictive

- **Those who get hooked**: in August a member admitted to vibing 10 hours a day, often until 2 a.m.〔2026-08-30-daily#12〕.
- **Those who don't**: in early December someone shared an article in the group that put vibe coding alongside porn and gambling as an addiction. @Big Fat Blue Fish's experience was the opposite: writing code himself is what makes him lose track of time, while during vibe coding he forgets he is vibing at all and leaves the results sitting unread for a long time〔2026-12-06-daily#8〕.

## Practical tips

- **Set up tests first**: many members treat automated testing as a prerequisite. MVVM plus hexagonal architecture gives broader test coverage〔2026-05-07-daily#6〕; the advice for a software engineering course was "teach more automated testing"〔2026-07-05-daily#14〕; and in November a member said now is the best time to study *xUnit Test Patterns*, since humans only need to review the executable spec committed to disk〔2026-11-28-daily#5〕.
- **Give the spec its background, and don't leave stale content in docs**: one member said agents "often like to reminisce about the past"〔2026-07-10-daily#16〕; a September discussion mentioned having to get AI to trim the docs roughly every two weeks〔2026-09-22-daily#10〕.
- **Let AI study before it builds**: in a design area you don't know, give the user's exact words to the agent and have it research the conventions before touching anything. The example was dark-mode color schemes〔2026-07-06-daily#4〕.
- **Bluff it**: a highly upvoted tip on Zhihu (a Chinese Q&A site) is to say "something seems off" once the code is written; one member's version is "audit race conditions"〔2026-06-05-daily#14〕.
- **Keep prompts in the repo**: write the task into a file, commit it to git and delete it when done; later you can `git reset` and test a new model on the same task〔2026-09-10-daily#10〕.
- **Let the agent handle the store release, and log in yourself**: one member had an agent in Chrome do the TestFlight release while they only handled logging in; for a new app, the first login to App Store Connect has to be done by hand〔2026-11-11-daily#8〕.
- **The dev machine doesn't need to be high-end**: one member runs long tasks on a laptop bought as the controller for their coffee roaster; compiling twice as slow doesn't bother them, and they run `git pull` to check results after gaming〔2026-04-24-daily#15〕. Another ran async agents from a phone on a plane, which was more reliable than using a computer〔2026-05-09-daily#16〕.
- **Pair [voice input]({{ '/wiki/voice-input/' | relative_url }}) with a foot pedal**: several members recommend a foot pedal for voice input; people use both a $39.99 three-button model and a ¥86 lookalike from Taobao. The objections: it doesn't work with a treadmill desk, you have to switch to a handheld mini keypad while cycling, and you can't press it in slippers at home〔2026-07-15-daily#11〕.
- **Set yourself a stopping point**: in August a member admitted to vibing 10 hours a day, often until 2 a.m.; another member's prescription was no agents in the hour before bed〔2026-08-30-daily#12〕.

## Timeline

| Month | Main developments |
|---|---|
| 2026-04 | A member raised the idea that vibing for a long time makes programming skills decay〔2026-04-27-daily#9〕 |
| 2026-05 | The engineering camp put forward the "changes don't break things, good tests" approach〔2026-05-07-daily#6〕; an article on the vibe coding security crisis and Stroustrup's criticism〔2026-05-17-daily#9〕〔2026-05-18-daily#5〕; outsiders like Hu Yanbin joined in〔2026-05-18-daily#13〕〔2026-05-23-daily#10〕 |
| 2026-06 | A member who came up as a senior engineer said they looked down on vibe coding last year but now can't do without it: "software isn't worth anything anymore"〔2026-06-12-daily#7〕 |
| 2026-07 | Members compared one-sentence games built with Kimi K3, and one observed that "with every model generation, someone goes on a building spree"〔2026-07-17-daily#6〕〔2026-07-18-daily#7〕; the term "disposable software" appeared〔2026-07-22-daily#10〕 |
| 2026-08 | A member showed off a ledger of over 100,000 lines written by GPT in four or five days, with no bugs found in two weeks live〔2026-08-07-daily#1〕; group-wide reflection on vibe-coding addiction〔2026-08-30-daily#12〕 |
| 2026-09 | "Engineering debt from not reading the code" and the slop grenade became topics〔2026-09-22-daily#10〕〔2026-09-22-daily#17〕 |
| 2026-11 | The discussion turned to whether it's worth it: the Hongguo debate and "if you can vibe it, why buy it"〔2026-11-05-daily#7〕〔2026-11-11-daily#8〕; a company banning AI-written code sparked discussion〔2026-11-19-daily#9〕 |
