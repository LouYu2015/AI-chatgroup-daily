---
layout: wiki
title: AI in Education
wiki_id: ai-education
kind: concept
updated: 2026-11-28
permalink: /wiki/ai-education/
---

When the group talks about "AI in education", it means three things: whether students actually learn better or worse once they use AI, how schools and teachers are changing exams and curricula, and how members themselves use AI to learn and how they guide their kids in using it. The daily digests have been archived since mid-April 2026, and the topic keeps coming back for two reasons: research and data keep appearing (failure rates in Berkeley CS courses, a tracking study of roughly 27,000 middle and high school students in China), and the group has several parents and often discusses how university courses should change〔2026-06-03-daily#9〕〔2026-08-19-daily#14〕〔2026-10-11-daily#9〕. As of November 2026, the conclusion that kept recurring through October was "getting it done is not the same as learning it": students who took answers straight from AI during practice scored lower on exams taken without AI, while those who only let AI give hints were hurt much less〔2026-10-03-daily#8〕〔2026-10-11-daily#9〕. On the school side, oral exams, tiered disclosure and outright bans are all in use at once〔2026-05-07-daily#9〕〔2026-09-02-daily#10〕〔2026-11-08-daily#11〕.

| Item | Details |
|---|---|
| Core worry | Homework gets better, exams get worse: one tracking study reported that after two years of AI use, scores on the zhongkao (the high school entrance exam) fell 24%〔2026-10-11-daily#9〕 |
| How schools respond | Oral exams and in-person defenses are coming back; in September New York City announced it would ban student-facing generative AI in grades K-8; some schools give all staff and students a model platform〔2026-05-07-daily#9〕〔2026-09-02-daily#10〕〔2026-09-11-daily#7〕 |
| How members learn | Have AI write practice questions, learn with a real problem in hand; one member thinks it does little for building intuition〔2026-07-10-daily#15〕〔2026-07-04-daily#8〕 |
| Kids and AI | One child built an 88-level game in a month by describing what he wanted out loud; parents in the group disagree about how old a child should be before using AI〔2026-11-28-daily#7〕 |
| Main disagreements | Is AI making students dumber, or is the assessment system outdated; should people still learn the old skills; can universities train senior engineers directly〔2026-08-19-daily#14〕〔2026-10-11-daily#9〕〔2026-10-28-daily#12〕〔2026-10-20-daily#9〕 |

## Core questions

### Does doing homework with AI make you learn worse

Bottom line: the studies shared in the group point the same way. After students start using AI, practice or homework scores go up and scores on exams without AI go down. The difference lies in how AI is used: students who only take hints, and who don't cut back their total time spent, are hurt less〔2026-10-03-daily#8〕〔2026-10-11-daily#9〕.

| Time | Evidence | Source |
|---|---|---|
| May | An experiment across four universities including Carnegie Mellon: 10–15 minutes of AI use measurably erodes "persistence" | A WeChat article〔2026-05-07-daily#9〕 |
| June | F rates in three Berkeley CS courses jumped in spring 2026; CS 10 went from a typical 7% to 35.3% | Data posted by a member〔2026-06-03-daily#9〕 |
| August | A chart covering 26,800 Chinese middle and high school students: those using AI got higher homework scores and finished faster, but did worse on exams | Chart shared by a member〔2026-08-19-daily#14〕 |
| October | High school math experiment: with free use of GPT-4, practice scores were 48% higher and no-AI exam scores 17% lower; a group given hints only scored 127% higher in practice with no clear drop on the exam | A guest lecture〔2026-10-03-daily#8〕 |
| October | Wu Yanhui and colleagues at the University of Hong Kong looked back at 26,811 middle and high school students over 30 months: monthly exam scores fell 20% within 6 months, and zhongkao and gaokao (the national college entrance exam) scores fell 24% and 18% respectively | News report〔2026-10-11-daily#9〕 |

- **Reading the Berkeley data**: one member's entire explanation was "too much AI use"; another was puzzled: "hard to imagine how you can fail an intro course"〔2026-06-03-daily#9〕.
- **Details of the HKU study**: local AI usage had reached about 80% by July 2025; the hardest-hit skill was analytical ability, the kind that takes repeated reasoning, proofs and practice〔2026-10-11-daily#9〕.
- **What teachers see in class**: a researcher's blog post in September described students turning in AI-assisted homework with almost no errors, yet when the instructor walked through an even easier past exam question before the test, some still took photos of it with their phones. Group projects ran fine in the demo, but nobody could be found who really understood the project and was willing to present it. The author called this "comprehension debt"〔2026-09-21-daily#12〕.
- **Not just students**: in April one member complained that some interns wait for the "AI teacher" to answer whenever something comes up, and when asked what their judgment is based on, they say the AI said so. Another replied that if the goal is delivering work, that's fine, but students learning a subject can't work that way〔2026-04-27-daily#13〕.

### How schools and exams are responding

Bottom line: the approaches that showed up in the digests fall into three groups: changing how students are assessed (oral exams, defenses, tiered disclosure), restricting use (bans, screen-time limits), and providing AI centrally (campus-wide platforms, teacher tools, research accounts). An October article argued for oral exams, portfolios and defending your work in person rather than relying on AI detection〔2026-10-10-daily#18〕.

| Approach | Examples | Source |
|---|---|---|
| Oral exams | Cornell and other universities are rolling out 20-minute in-person defenses; Georgia Tech built an AI oral exam system | 〔2026-05-07-daily#9〕 |
| Two-lane assessment | Tsinghua splits assessment into a "safe lane" (e.g. online quizzes replaced by in-person oral exams) and an "open lane" (complex projects with no limits on tools) | 〔2026-10-18-daily#11〕 |
| Tiered disclosure | One school's AI Partnership Scale has five levels; from level 3 up, students must attach a usage note, annotations, or a collaboration log | 〔2026-11-08-daily#11〕 |
| Bans | A September report said New York City was about to ban student-facing generative AI in grades K-8, with daily screen time for grades 3 to 5 capped at 30 minutes; high schools may use it in limited ways, and teachers may use it to prepare lessons but not to grade | 〔2026-09-02-daily#10〕 |
| Campus-wide platform | For the new term, the University of Science and Technology of China's GenAI platform offers [GPT-6 Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}), DeepSeek-V4.1, Kimi-K3 and others, with Chinese open-source models deployed locally and unlimited tokens | 〔2026-09-11-daily#7〕 |
| Research accounts | [OpenAI]({{ '/wiki/openai/' | relative_url }}) is opening frontier models for free to 100,000 researchers, starting with 10,000 this summer | 〔2026-07-29-daily#4〕 |
| Course expansion | Tsinghua's AI-enhanced courses grew from 8 to 493 | 〔2026-10-18-daily#11〕 |

- **Reactions to the New York ban**: one member asked how it would be enforced once kids get home; another joked that after graduating they'll find jobs asking for 10 years of AI experience〔2026-09-02-daily#10〕.
- **Research accounts getting milked**: in July a member posted a forum thread claiming that passing SheerID verification gets you 12 months of Pro-level access, and that "an undergrad EDU address posing as a grad student works too"〔2026-07-29-daily#4〕. Another member noted that students generally use cheap models〔2026-07-29-daily#4〕.
- **Teacher tools, each half done**: a July article argued that OpenAI started with school-district governance without defining what a good lesson plan is, while [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) started by writing curriculum standards into a [skill]({{ '/wiki/skill/' | relative_url }}) but lacks governance features; neither has closed the feedback loop with student learning outcomes〔2026-07-17-daily#21〕.
- **Teachers' attitudes**: when one member brought up Claude for Teachers, the public school teacher he was talking to turned out to loathe AI〔2026-07-17-daily#21〕.

### What courses should teach

Bottom line: of the members who suggested changes to university courses, two focused on testing, and another argued for teaching fundamentals and spending less time on agent and prompting tricks that will soon be outdated〔2026-06-16-daily#2〕〔2026-07-05-daily#14〕.

- **Build the software engineering course around testing**: in June a member asked for input on what AI content to add to a university software engineering course. One member suggested dropping distributed systems and UML and focusing on code coverage and why each kind of test exists, then demonstrating how differently AI performs when changing features with thorough tests versus none〔2026-06-16-daily#2〕. In his words, "just one AGENTS.md explaining how to run the unit tests, and everything changes"〔2026-06-16-daily#2〕. In July another member's advice was the same: "teach more automated testing"〔2026-07-05-daily#14〕.
- **Teach principles, not prompts**: one member argued for teaching how Transformers work underneath, because "yesterday it was ReAct, today it's [harness]({{ '/wiki/harness/' | relative_url }}), tomorrow it's loop... the models themselves will soon swallow all of these"〔2026-06-16-daily#2〕.
- **Unpack the buzzwords**: the October guest lecture split concepts into "packaging that worked around the technical limits of the time" and "underlying problems that have always been there". For example, what you really need to learn behind a RAG chunking pipeline is information retrieval. The test is whether the approach would still matter once models are ten times stronger〔2026-10-03-daily#8〕.
- **Train seniors directly**: in October one member argued that going from junior to senior means the job is completely rewritten, so schools should create realistic environments and train seniors directly. Another wanted industry workshops: "hang out with juniors all the time and your horizon stays junior"〔2026-10-05-daily#6〕.
- **The state of AI majors in China**: in July one member said a relative had spent a year in an undergraduate AI program without ever hearing of OpenAI, [Codex]({{ '/wiki/codex/' | relative_url }}) or [Claude Code]({{ '/wiki/claude-code/' | relative_url }}), and was probably still learning C and studying for the National Computer Rank Examination (Level 2). Someone said "so it's just CS renamed"; others felt the foundations of AI are computing plus statistics anyway〔2026-07-13-daily#20〕.
- **Kids' coding schools change course**: in September a member said children's coding schools have turned into children's AI education, and "there aren't many pure programming classes left"〔2026-09-19-daily#13〕.

### If AI can already do it, should people still learn it

Bottom line: the group has no consensus. One side thinks many old skills can retreat into hobbies, like mental abacus arithmetic; the other worries that "never having the chance to learn" will create a gap in human ability〔2026-10-28-daily#12〕.

- **A gap in ability**: in October one member argued that "choosing not to learn" is different from "no longer having the chance to learn", and even suggested keeping some schools that train people the traditional way, so humans can serve as a backup〔2026-10-28-daily#12〕.
- **Old skills can retire**: another member pointed to mental abacus arithmetic after calculators and film after digital, arguing that not everyone needs to learn these things and that human value should lie more in posing the questions〔2026-10-28-daily#12〕.
- **Learning it, doing it, using it**: a third member split the question into three. He learned assembly and rarely uses it, but it changed how he thinks; he watched 3D modeling tutorials and knows why quad faces are better, yet when he wants AI to fix a model he still can't come up with the right instruction〔2026-10-28-daily#12〕.
- **The structural problem with comprehension debt**: the blog post shared in September argued that people who use AI to deliver faster get more projects and feedback, while those who stop to build understanding look slower in short-term evaluations. For experts, AI amplifies the mental models they already have; for beginners, it may keep those mental models from ever forming〔2026-09-21-daily#12〕.
- **A comic relay**: in September a comic went around the group showing an AI tossing away a child's *Foundations of Math and Science* textbook and saying "what's the point of learning this?", and members took turns posting a whole series of variations〔2026-09-19-daily#13〕〔2026-09-20-daily#13〕.

### Kids and AI

Bottom line: plenty of parents in the group have shared how their kids use AI, but as of November they still disagreed on "how old should a child be before using it"〔2026-11-28-daily#7〕.

| Time | Case | Source |
|---|---|---|
| April | One parent said a young child brings half their questions to the parents and half to AI, and even rates which company's model is smarter; the parent has the child make up a story without telling the ending and lets [Gemini]({{ '/wiki/gemini/' | relative_url }}) guess it | 〔2026-04-15-daily#14〕 |
| September | Someone on one member's team worked with their 7-year-old to build a 3D exploration game in the browser using [Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}) | 〔2026-09-30-daily#11〕 |
| September | One member built a website to help their child learn to read Chinese characters | 〔2026-09-06-daily#10〕 |
| November | A community post: a 9-year-old who writes no code, just describes what he wants out loud, took a platform game to 88 levels and 20 bosses in a month | 〔2026-11-28-daily#7〕 |
| November | One parent used Gemini to build a web app for their child to practice phonics | 〔2026-11-28-daily#7〕 |

In the 88-level game post, the child's instructions went down to specific mechanics and numbers (for example, cut one head off the hydra and two grow back). After the 15th boss he ran out of ideas, and when the AI listed 17 new mechanics, his answer was "add all of them to the game"〔2026-11-28-daily#7〕.

## Key numbers

| Number | Meaning | Time | Source |
|---|---|---|---|
| 35.3% | F rate in Berkeley's CS 10 in spring (typically 7%) | Spring 2026 | 〔2026-06-03-daily#9〕 |
| +48% / −17% | Free use of GPT-4: practice scores / no-AI exam scores | Reported in October | 〔2026-10-03-daily#8〕 |
| +127% | GPT-4 giving hints only: practice scores, with no clear drop on the exam | Reported in October | 〔2026-10-03-daily#8〕 |
| −24% / −18% | Zhongkao / gaokao scores after two years of AI use | October report | 〔2026-10-11-daily#9〕 |
| About 80% | AI usage rate in the county covered by that study | July 2025 | 〔2026-10-11-daily#9〕 |
| 19% slower, felt 20% faster | Experienced developers using AI on real issues in METR's experiment | Cited in a July article | 〔2026-07-21-daily#16〕 |
| 30 minutes | New York City's daily screen-time cap for grades 3 to 5 | Announced in September | 〔2026-09-02-daily#10〕 |
| 8 → 493 courses | Tsinghua's AI-enhanced courses | October article | 〔2026-10-18-daily#11〕 |
| 27% → 9% | Share of junior roles among Anthropic's new hires, according to an article | October | 〔2026-10-20-daily#9〕 |

## Debates and disagreements

### Students are doing worse: blame AI or the assessment system

- **Those who think it exposes a motivation problem**: one member thinks students were always forced to study, and AI just shows them for what they are; another thinks people with genuine curiosity are a minority〔2026-08-19-daily#14〕.
- **Those who think learning is human nature**: one member insisted that taking in new information releases dopamine by itself; the problem is that the barrier to getting started is too high, and what's needed are AI products truly designed for education that spark deep thinking〔2026-08-19-daily#14〕.
- **Those who think the assessment system is outdated**: in October one member said the problem isn't AI stopping kids from learning, it's that the way education evaluates students hasn't kept up. He cited a talk titled "[Fake Work]({{ '/wiki/fake-work/' | relative_url }}), Fake Learning": education assumes "finished means learned", and AI breaks that assumption〔2026-10-11-daily#9〕. Another member added that parents themselves need to understand AI and child psychology to help their kids use it well〔2026-10-11-daily#9〕.

### Should young children use AI

- **Too early**: in November one parent argued that using AI is like managing a team of senior researchers; small children have little experience and can't come up with things they've never seen. Until they've learned basic critical thinking they shouldn't use AI without an adult, though perhaps 8- to 10-year-olds who can read and write on their own are fine〔2026-11-28-daily#7〕. In September another member argued that the bigger the AI hype, the more kids should be kept away from it, because the ability to question and ask comes first〔2026-09-05-daily#14〕.
- **Let them play**: another member thinks kids are highly adaptable and will get very good if you just let them play with it, and someone agreed; others felt kids don't need to "learn AI" as such, since what they make depends on their ideas〔2026-11-28-daily#7〕.
- **Screen time itself isn't the problem**: one member thinks the key is not cutting into outdoor time; another parent thinks active interaction is different from passive watching, but a parent should stay nearby until the child has self-control〔2026-11-28-daily#7〕.

### Will teachers be replaced

- **Partly**: in September one member said Opus 5.5 explains university courses more clearly than the teachers, and that university classes only get that kind of attention from students because attendance is taken. Another member said mathematicians he knows already use 5.5 to generate videos explaining papers〔2026-09-28-daily#9〕.
- **Hard to replace**: in July one member argued that AI can provide the knowledge and the training plan, but what actually works is people practicing themselves; what a teacher provides is guidance that overcomes inertia, and someone to practice with〔2026-07-17-daily#21〕.
- **Don't judge by good teachers**: the same day another member cautioned that "the average teacher is just someone coasting through a job. You can't judge by your experience with good teachers"〔2026-07-17-daily#21〕.

### Can universities train senior engineers directly

- **Yes, raise the bar for graduates**: in October one member said graduates used to be juniors, and now they need to be seniors on graduation〔2026-10-20-daily#9〕.
- **No**: another member said "universities don't train engineers"; adding a couple of courses won't fix it, and from now on companies will have to train people themselves. Another member thought schools can't give senior-level experience, and that education was failing to keep up with the market even before AI〔2026-10-20-daily#9〕.

### Is friction something to remove or keep

- **Start from need, lower the barrier**: in July one member argued, "don't try to convince people of the value; let them see it in their own problems". Another said that when switching fields, learning with AI is much faster than slogging through textbooks〔2026-07-04-daily#8〕.
- **Keep desirable difficulty**: in the same discussion a member pointed out that education also needs the right amount of friction; another felt learning with AI "doesn't speed things up much" when it comes to building intuition, and sometimes just sounds convincing〔2026-07-04-daily#8〕. In August a member called deliberately keeping some steps manual "productive friction"〔2026-08-25-daily#9〕.

### The gaokao and exam-driven education

In June a member tested AI on every subject of the 2026 gaokao: full marks in math and close to full marks in the others, which set off a discussion about the system〔2026-06-08-daily#8〕.

- **Exams mainly test memory**: one member said "the problem with exam-driven education is that 90% of it tests memory"〔2026-06-08-daily#10〕.
- **Not all memory**: another member thinks good students score well precisely because they can think, and that learning naturally involves a lot of memorization; offering suitable paths for lopsided students, hands-on learners and adults "might not be a bad way to reform the gaokao"〔2026-06-08-daily#10〕.
- **Give every student an AI agent**: one member thinks AI agents could make up for the shortage of teachers, and that research on the addiction mechanics used in games and social media could be carried over to education〔2026-06-08-daily#9〕.
- **The gaokao is social sorting**: in April a member argued the gaokao is essentially an exam for sorting people into social tiers; another speculated that future sorting may depend on whether you can use AI rather than on education level〔2026-04-15-daily#6〕.

## Practical approaches

**Self-study**

- **Have AI give hints, not answers**: in two studies, students who only took hints, or who didn't cut back their total time spent, were hurt noticeably less〔2026-10-03-daily#8〕〔2026-10-11-daily#9〕. An October talk put it as treating AI as a spotter, not a forklift〔2026-10-11-daily#9〕.
- **Have AI quiz you afterwards**: in July one member said that when learning a new technology he first does some [vibe coding]({{ '/wiki/vibe-coding/' | relative_url }}), then has AI generate notes and exercises, and "it really works well". Another member disagreed, saying you should just download the code and read it〔2026-07-10-daily#15〕.
- **Define a Socratic tutor in CLAUDE.md**: an open-source repo shared in May uses Claude Code as a tutor, automatically generating a study log and progress record each session; the author used it to prepare for and pass the CFP exam〔2026-05-07-daily#4〕.
- **Get one small loop working first**: a July article argued for first getting a small but real scenario working end to end, and letting real feedback reorder what you learn, rather than chasing new models and new protocols〔2026-07-21-daily#16〕.
- **Write it up and explain it after learning**: in August one member said that after using AI for a long time his thinking had become less rigorous, so he forces himself to organize what he learns and then explain it〔2026-08-25-daily#9〕.
- **Phenomena first, formulas second**: a July popular-science article argued that when learning physics or math, you should first see the phenomenon in a simulation, then go back and understand which phenomenon the formula was invented to explain〔2026-07-13-daily#17〕.

**Teaching**

- **Check with in-person defenses**: in August a member mentioned a teaching plan where students defend their work in person: "if you haven't really understood it, you can't answer"〔2026-08-25-daily#9〕.
- **Teach verification with controlled experiments**: in September the group discussed a teaching design with three comparison groups (a minimal loop, prompt improvements only, and added code acceptance checks), all scored on the same independent test suite, without assuming any group has to win〔2026-09-18-daily#10〕.
- **Agent battles as the final project**: in August a member suggested having student teams build agents that compete against each other, and someone recommended MIT Battlecode as a template; in September someone else recommended the [PokéAgent Challenge](https://pokeagentchallenge.com/)〔2026-08-18-daily#7〕〔2026-09-18-daily#10〕.
- **Define learning outcomes before preparing a lesson**: an open-source lesson-prep skill featured in an October digest first sets learning outcomes and a lesson-by-lesson outline, and only generates slides after those are confirmed; some of its companion skills aren't public, so you have to fill them in yourself〔2026-10-31-daily#3〕.
- **Require disclosure by tier**: one school sorts work into five levels by how much AI was involved; the higher the level, the more students must hand in, ranging from a short usage note to a process reflection or collaboration log〔2026-11-08-daily#11〕.

**With kids**

- **Build small tools just for your kids**: members have used AI to build a website for learning Chinese characters and a phonics practice app〔2026-09-06-daily#10〕〔2026-11-28-daily#7〕; in November someone also recommended an interactive visual math dictionary with draggable parameters as an early introduction for kids〔2026-11-14-daily#13〕.
- **Let the child describe it and pick for themselves**: in the 88-level game case, the child came up with mechanics and pointed out problems, and left all the code to AI〔2026-11-28-daily#7〕.
- **Watch out for kids recruiting AI to argue for them**: in November one parent wanted to use Gemini to explain why ice cream is bad for you, and the child turned it around, trying to coax Gemini into saying popsicles are harmless〔2026-11-28-daily#7〕.

## Timeline

| Month | Main developments |
|---|---|
| 2026-04 | An article argued that the leverage point for AI in education is curriculum design rather than one-on-one tutoring, sparking a gaokao discussion〔2026-04-15-daily#6〕 |
| 2026-05 | A shared article: AI cheating has made written exams ineffective, and universities are returning to oral exams〔2026-05-07-daily#9〕 |
| 2026-06 | Berkeley CS F-rate data〔2026-06-03-daily#9〕; a member tested AI on every gaokao subject with near-full marks〔2026-06-08-daily#8〕 |
| 2026-07 | OpenAI launched [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) for Academic Researchers〔2026-07-29-daily#4〕 |
| 2026-08 | The "homework up, exams down" chart covering 26,800 middle and high school students reached the group〔2026-08-19-daily#14〕 |
| 2026-09 | New York City announced a K-8 ban on student-facing generative AI〔2026-09-02-daily#10〕; kids' coding classes turned into kids' vibe coding〔2026-09-19-daily#13〕 |
| 2026-10 | The "getting it done is not learning it" guest lecture〔2026-10-03-daily#8〕; reports on the HKU tracking study〔2026-10-11-daily#9〕; Tsinghua's two-lane assessment〔2026-10-18-daily#11〕 |
| 2026-11 | A school's five-level AI disclosure scale〔2026-11-08-daily#11〕; the 9-year-old's 88-level game set off a debate over young children using AI〔2026-11-28-daily#7〕 |
