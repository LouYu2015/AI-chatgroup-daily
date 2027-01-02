---
layout: wiki
title: 多 Agent 与编排
wiki_id: multi-agent
kind: concept
updated: 2027-01-01
permalink: /wiki/multi-agent/
---

群里说的「多 Agent 与编排」，指的是让不止一个 agent 一起干活的各种安排：主 agent 开 subagent、同时开多个 session 或 thread、一个调度者管一群执行者、强模型规划交给便宜模型执行，以及把这些串起来的控制台和 [harness]({{ '/wiki/harness/' | relative_url }})。日报存档从 2026 年 4 月中开始就有这类讨论，此后几乎每周都有人晒新做法，也有人踩坑，主要是额度烧穿、限流、上下文被污染和派出去的活没人验收〔2026-04-27-daily#4〕〔2026-06-03-daily#7〕〔2026-11-09-daily#5〕。11 月下旬有群友认为对 [vibe coding]({{ '/wiki/vibe-coding/' | relative_url }}) 来说做编排已失去意义〔2026-11-28-daily#4〕；截至 2027 年 1 月初，仍有群友在分享主控派活、分角色派活的做法〔2026-12-24-daily#7〕〔2026-12-27-daily#1〕〔2026-12-30-daily#6〕〔2027-01-01-daily#6〕。10 月转进群里的一篇长文的结论是：多 agent 买不到更强的智能，能买到的是并行、上下文隔离和独立核验〔2026-10-18-daily#1〕；12 月 Anthropic 公开的内部报告结论相近：加 agent 买的是时间，不是上限〔2026-12-15-daily#8〕。

| 项目 | 内容 |
|---|---|
| 典型做法（各一位群友） | 主 agent 开 subagent 并行读、调研、审查〔2026-05-04-daily#4〕〔2026-06-08-daily#1〕；写入收回给一个 Merger〔2026-10-26-daily#2〕 |
| 代价 | 转来的文章（10 月那篇引 [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) 数据）：agent 约为聊天的 4 倍 token，多 agent 约 15 倍〔2026-05-25-daily#10〕〔2026-10-18-daily#1〕；Anthropic 12 月报告自述约三分之一输出 token 用在 agent 互查上〔2026-12-15-daily#8〕 |
| 最大的坑 | 并发乘数烧额度、触发限流，子任务默认继承贵模型〔2026-06-03-daily#7〕〔2026-07-08-daily#8〕 |
| 主要分歧 | 自己做编排还有没有用；agent 之间该不该直接对话；瓶颈在成本、人的审查还是单点决策；几百个 agent 的产出谁来验收 |
| 目前状况 | 截至 2026 年 12 月：常驻调度者从 11 月的 [Grok]({{ '/wiki/grok/' | relative_url }}) Bot 聊到 Orca 的 Bot：转来的文章说 Bot 只适合外围杂活，几位群友认为 Bot 是入口不是角色〔2026-11-03-daily#1〕〔2026-12-02-daily#1〕；几位群友让 Neon 做规划、调度或对接人，[Astra]({{ '/wiki/gpt-6-astra/' | relative_url }})、GPT 等干活〔2026-12-06-daily#3〕〔2026-12-11-daily#3〕〔2026-12-24-daily#6〕 |

## 核心问题

### 群里试过哪些编排方式

结论：试过的形式很多，留下来的多是「一个主控 + 隔离的执行者 + 独立核验」这一类，差别在执行者是 subagent、独立进程、另一个 session 还是另一家模型。

| 方式 | 做法 | 工具 · 时期 | 适合什么 |
|---|---|---|---|
| subagent 分波派活 | 一个 subagent 管 10 个任务，一波派 10 个，每波收回做 QA〔2026-05-04-daily#4〕 | opencode、[Claude Code]({{ '/wiki/claude-code/' | relative_url }}) · 4–5 月〔2026-04-27-daily#4〕 | 大批同质的调研、爬取任务 |
| 自动大规模分发 | 模型自定计划，并行开几十个 subagent 再汇总验证；[Codex]({{ '/wiki/codex/' | relative_url }}) Ultra 按官方说明默认并行调度 4 个 agent | CC Dynamic Workflows（[Opus 4.8]({{ '/wiki/claude-opus/' | relative_url }})，5 月）〔2026-05-28-daily#2〕；Codex Ultra（GPT-5.6，7 月）〔2026-07-12-daily#8〕 | 大规模 audit、review、refactor |
| 独立进程 | [skill]({{ '/wiki/skill/' | relative_url }}) 里用脚本起 `claude -p` 子进程，子进程还能再分〔2026-04-29-daily#14〕〔2026-05-12-daily#3〕 | Claude Code · 4–5 月；Codex · 7 月（见「工具一览」） | 隔离上下文，按任务指定模型 |
| 多 session / thread | 主 thread 不干活，数据、分析、回测交给 worker thread〔2026-09-20-daily#3〕 | Codex + GPT-6 Astra · 9 月 | 长项目，保持主线程清醒 |
| 规划与执行分开 | planning 和 execution 各开新 session，规划时写好验收清单〔2026-09-12-daily#2〕 | Codex · 9 月 | 治偷懒和 scope creep |
| worktree + Merger | 各 session 拉 worktree，主目录只许一个 Merger 写〔2026-10-26-daily#2〕 | 10 月 | 多 agent 同改一个 repo |
| 独立审查 | 不共享上下文的 reviewer、adversary 先挑刺〔2026-04-29-daily#13〕〔2026-05-08-daily#3〕 | Claude Code CLI · 4–5 月 | 写作、plan 和[代码审查]({{ '/wiki/code-review/' | relative_url }}) |
| 多模型分工 | 强模型规划验收，便宜模型干活（见下文） | 5–12 月 | 省额度 |
| 常驻调度者 | 一个入口 agent 只接活分活，子 agent 挂本机 CLI〔2026-11-03-daily#1〕 | Grok Bot、[DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) Super-agent 原型 · 10–11 月〔2026-10-31-daily#1〕 | 一个人同时跟很多条线 |
| 粗细两层调度 | 团队级调度工具串 SOP、粗分任务，Orca 在 worktree 里执行单任务〔2026-12-13-daily#7〕 | Orca · 12 月 | 铺货这类大批量业务流程 |

### 内置 subagent：先是管不住，后来又嫌它乱开

结论：两家的抱怨方向不同。Claude Code 在 5 月底到 6 月被抱怨开太多、烧穿额度；Codex 在同一时期和 10 月被说不肯开，11 月又被说动不动就开。

| 时间 | 工具 | 变化与群里的体验 |
|---|---|---|
| 4 月 | Codex | 内置带角色的 subagent，如 Feynman agent〔2026-04-23-daily#14〕 |
| 5 月下旬 | Claude Code | 一位群友前几天还能自开 50 个，之后似乎限到 8 个；另一位一直以为上限就是 8〔2026-05-25-daily#8〕 |
| 5 月下旬 | CC Dynamic Workflows | 一位群友的审计任务一次开了 43 个，以前最多两三个〔2026-05-28-daily#2〕 |
| 5 月 | Codex | 一位群友说文档规定要多开，它一直不执行〔2026-05-28-daily#2〕 |
| 6 月初 | Claude Code | 官方修复了生成过多并行 subagent 的 bug，并重置了 Pro/Max 额度〔2026-06-01-daily#10〕 |
| 7 月 | Codex | 一位群友嫌 Ultra 的所有 subagent 都用 [Sol]({{ '/wiki/gpt-sol/' | relative_url }}) max〔2026-07-12-daily#8〕；两天后他在 0.144.4 上找到办法：自定义多个 agent，各自指定模型和推理档位〔2026-07-14-daily#9〕 |
| 10 月底–11 月初 | Codex | 一位群友把 Windows 版子智能体上限改到 100〔2026-10-28-daily#3〕；他说客户端开了 ultra 每会话也最多 3 个，可以改〔2026-11-01-daily#1〕 |
| 11 月下旬 | Codex | 一位群友说 Codex CLI 里的 Astra max 动不动就开 subagent，另一位说 Codex「经常一言不合就开」；还有群友引一项 10 月的研究，说这是用几倍消耗换速度，质量很少超过单模型〔2026-11-26-daily#3〕 |

一篇 Dynamic Workflows 的[分析文章](https://yage.ai/share/claude-code-workflow-determinism-20260528.html)指出：控制流由 Claude 生成的 JS 脚本锁定，subagent 自主执行，多个独立 agent 交叉验证；但脚本本身有缺陷时，它也会照着有问题的计划稳稳执行下去〔2026-05-29-daily#1〕。作者拿一个移植任务实测，十分钟跑完，可只做了最简单的部分，没写测试也没集成；十几次用下来，作者觉得和 Oh My [OpenCode]({{ '/wiki/opencode/' | relative_url }}) 差不多，建议吸收思路，不要无脑用这个功能〔2026-05-29-daily#1〕。

### 多 session 并行：主线程只调度

结论：9 月起，至少两位用 Codex 的群友改用多个 primary session / thread 分工，不依赖内置 subagent。理由是主线程的上下文要留给思考，以及 Codex 管 subagent 的方式有毛病。

- **主线程不做具体的事**：一位群友让 Astra xHigh 做顶层设计，验证思路时要求它另开 primary agent thread 去测，主线程不做实验；他觉得这样推理效率高很多〔2026-09-16-daily#3〕〔2026-09-20-daily#3〕。
- **coding 和 review 分 session**：另一位群友认为不分开会有「思维惯性」〔2026-09-20-daily#3〕。
- **为什么不用 subagent**：一位群友说 Codex 的主 session 会花大量 token 去看长跑 subagent 的进度，他改成自己估算范围、手动拆任务；另一位对比说 OpenCode 不会这样〔2026-09-12-daily#2〕。8 月有群友挖到 Codex 等待子 agent 的路由 bug，还有一个关联问题：一个 11 小时的任务里 45% 的 token 花在状态检查上〔2026-08-25-daily#5〕。
- **反过来的意见**：10 月一位群友说 Claude 上下文 rot 得快，开 subagent、由主 agent 微操效果好不少；他认为 Codex 自己不太愿意开 subagent〔2026-10-15-daily#6〕〔2026-10-16-daily#5〕。
- **插进来的子任务派出去**（12 月下旬）：一位群友说 GPT-6.3 Astra 的 session 一长，中间插做几个子任务，再回到原任务时就忘了开头的构思；他说换成自己做的编排工具，由编排者把子任务派给 worker，就没有这个问题。另一位的自用框架也是由最顶层的负责人派发子任务，让自己少占上下文〔2026-12-27-daily#1〕。前一位次日画图解释：插进来的 C、D 派给用完即弃的「金鱼」，一直攥着 A 的是「大象」（见下文「三层分工」）；有群友看完说，忘了 A 的是他自己〔2026-12-28-daily#4〕。
- **另开一个「清醒」的 side chat**（12 月底）：一位群友同时跑三个 persistent 任务，主对话当调度者，负责设计和分配 subagent；另在主对话里开一个 medium 档的 side chat，用来问进度、派新任务、随时注入想法，他觉得比直接在主对话框里打字好得多〔2026-12-31-daily#4〕。

session 之间也开始直接对话。7 月有群友在 Codex 里专门开一个 thread 让两个 AI 讨论问题，觉得深度比 subagent 好〔2026-07-26-daily#7〕。9 月有群友看到 Astra 自己跑到同一 project 的另一个对话汇报进度，用的是 Codex 的跨会话通信（另一位群友说已上线约一个月）〔2026-09-05-daily#3〕。10 月一位群友同时开两个 OpenCode job 改同一个 repo，其中一个 Astra 自己找到 OpenCode API 去协调（他事先写过介绍这类 API 的 skill）：各用独立 worktree，交接时报 commit SHA，把「已收到」和「已 merge」分开报告〔2026-10-08-daily#1〕。

### 主从调度：「董秘」与「刘亚楼」

结论：10 月底 DeepSeek 发布了常驻 Router 的原型，11 月初一位群友把 Grok Bot 用成只接活、分活、盯进度的「董秘」，几位群友反馈好用。他说工程上不难，难的是「调教董秘」〔2026-10-31-daily#1〕〔2026-11-03-daily#1〕。

- **DeepSeek Super-agent 原型**（10 月底）：Router 常驻，不执行任务，连 Bash 都不配；Worker 隔离并发，配最强模型。团队的合成负载测试里 p95 为 15.7 分钟，单 session + subagent 为 29.5 分钟，作者说明只供初步参考〔2026-10-31-daily#1〕。
- **Grok Bot 当董秘**（11 月）：一位群友让 Grok Bot 只接活分活，子 agent 绑定本机的 CLI 和仓库根目录，用自己的 token 跑，原有上下文都能读到，一周下来评价「简直太爽了」〔2026-11-03-daily#1〕。
- **刘亚楼模式**：@80-HD 把「管所有 session 的 session」分成两种，一种是随便开一个 session 直接聊（去中心化），一种是固定入口（中心化）。他认为现在的 harness 都能从一个 session 找到或新建别的 session〔2026-11-10-daily#5〕。12 月底他单独开一个「总控」session 管所有 persistent session，看进度、steering、查额度都在这里做，他只跟总控聊；各 session 之间用一块 blackboard 交流，各自还能再派 subagent〔2026-12-31-daily#4〕。
- **Orca 的 Bot 不写代码？**（12 月初）：转来的一篇[文章](https://mp.weixin.qq.com/s/fKcflwrvNbYUjWCucMY5mA)认为 Bot 只适合值班、分诊、定时巡检（官方 Bot 模板也多是这类），正经开发应在 Worktree 里直连 Claude Code、Codex 或 [Antigravity]({{ '/wiki/antigravity/' | relative_url }})；中间多架一层 Bot 当传话筒，token 翻倍，还产生垃圾会话。文章举的正面用法是用 orca-cli 拉三个隔离 Worktree，让 DeepSeek、[Qwen]({{ '/wiki/qwen/' | relative_url }})、Opus 同时做安全审计，挑最稳的一版提 PR〔2026-12-02-daily#1〕。
- **Bot 是入口，不是角色**（12 月初）：一位群友不同意「Bot 不能写代码」，他把所有项目挂在一个 Bot 下，管几十个 repo、二三十个 agent 并发开发；@80-HD 把 Bot 比作公司里的一个 org，可以管一堆 agent 甚至别的 Bot，「也就是一/几个 md file」；另一位群友说它更像 chief of staff〔2026-12-02-daily#1〕。
- **不用 Bot 的做法**（12 月初）：一位群友把 Google Doc 的 tab 当项目列表，comment 就是和 agent 交互的界面，agent 只在被 @ 到指定 tag 时才行动〔2026-12-02-daily#1〕；12 月中他说已两个月没打开过 IDE〔2026-12-15-daily#9〕。
- **不用学新界面的 super agent**（12 月初）：一位群友在做的同类系统不强调跨 harness，而是嵌进用户已有的工作流，标准是「能让我妈上手就开始用」；他认为现在界面复杂是过渡形态〔2026-12-04-daily#2〕。12 月中 @80-HD 也认为 Orca 的界面「能吓走一多半的 non eng」，入口该放在飞书一类工具上〔2026-12-15-daily#9〕。
- **一个主 session 挂几十个子 session**（12 月上旬）：一位群友在 Claude 原生 App 里让一个主 session 管整个大项目，靠 prompt 派子 session 干活，已挂了几十个；每天把前一天的 session 蒸馏进一个 repo 做持久化。他发现 Claude 会自己找到并复用相关的已有 session，session 之间的沟通也比 opencode 好用得多〔2026-12-08-daily#2〕。
- **Orca 的 Bot 怎么用**（12 月中）：一位群友建议从 Bot 进、放弃 worktree：每个项目集合一个 Bot（个人、公司项目各几十个 repo），再加一个管 infra 的 Bot 给其他 Bot 定规则〔2026-12-15-daily#9〕。据 Orca CEO 直播，他们团队的 bot 常驻、有使命和记忆，约每 15 分钟主动找一次活，如 release manager bot 每小时检查新合入的代码，发现问题直接找责任人的 bot 去修〔2026-12-19-daily#2〕。
- **Neon 当主控，在哪里调**（12 月下旬）：一位群友的体感是，在 Antigravity 里让 Neon 直接调别家 CLI，比在 Orca 里调效果好；他自己仍用 Orca，但先走自己写的编排 skill 再路由过去。另一位猜测是 Orca 在上下文里多加了一层抽象，提示词可能有问题，建议查调用轨迹。第三位说缺一个 orchestration benchmark，但很难做；他自己用下来，量一大就会冒出很多本可优化掉的冗余 agent〔2026-12-24-daily#6〕。
- **三层分工：Super Agent / Elephant / Goldfish**（12 月底，一位群友的做法）：Super Agent 看全局、做规划、和各项目沟通；每个项目配一个 Elephant 当 PM，记背景、决定和他的偏好；Goldfish 每次开全新 session，只拿一页 brief（做什么、背景、边界、完成标准），干完就走。Elephant/Goldfish 模型由 Dave Rensin 在 2026 年 4 月提出，Super Agent 是这位群友加的。花钱、给真人发消息仍由他自己来〔2026-12-30-daily#6〕。
- **验收没人管**：委派出去的会话做完不回来报告，秘书也常常不去验收，还会自己跑去干活〔2026-11-09-daily#5〕。

### 多模型分工：强模型想，弱模型干

结论：一位群友的概括是「弱一些的模型不能去想，只能去干」〔2026-09-16-daily#3〕，下表多数组合都是这个思路。规划写得越周全，便宜模型跑得越久；规划漏一处，执行端就会跑飞。

| 组合 | 时期 · 工具 | 结果 |
|---|---|---|
| Opus 4.6 调度，4.7 执行 | 5 月 · Claude Code | 一位群友：4.7「当打手可以，当老板不太行」〔2026-05-21-daily#9〕 |
| GPT-5.5 主控，5.3 Spark 点 GUI | 6 月 · [Computer Use]({{ '/wiki/computer-use/' | relative_url }}) | 一位实测者说比手动还快；Spark 只适合不动脑子的活〔2026-06-19-daily#11〕 |
| DeepSeek、[GLM]({{ '/wiki/glm/' | relative_url }})、[Gemini]({{ '/wiki/gemini/' | relative_url }})、GPT 并行吵 | 6 月 · OpenCode | 用于 brainstorm〔2026-06-08-daily#1〕 |
| Fable 规划验收，Sonnet 5 / Opus 4.8 执行 | 7 月 | 写明分工后 Fable 会照做〔2026-07-12-daily#8〕 |
| Sol xhigh 调度，Terra 干常规活，Sol max 攻难题 | 7 月 · Codex 0.144.4 | 一位群友的分层配置，附升级条件〔2026-07-14-daily#9〕 |
| GPT + DeepSeek 子代理 | 9 月 · `.codex/agents/*.toml` | DeepSeek 要另付费，提出者担心缓存一致性〔2026-09-14-daily#6〕 |
| Astra 写 plan，Terra xHigh 执行 | 9 月 · Codex | 一位群友：能跑十几小时；另一位：前提是执行时没有意外〔2026-09-16-daily#3〕 |
| Claude 调 Codex | 10 月 | 一位群友：不省 token，两边一起扣；另一位用 ccswitch 接 Codex 模型效果更好〔2026-10-11-daily#4〕 |
| Grok Bot 按任务派给 Astra、Grok fast、Gemini Argon、Opus 5.5 | 11 月 | 子 agent 按「机器-工具-模型-档位」命名〔2026-11-03-daily#1〕 |
| Claude Code 把 Antigravity CLI 封成 subagent | 11 月 | 用 Gemini 做大范围初搜和润色〔2026-11-18-daily#8〕 |
| Neon 规划调度，Astra、Opus 干活 | 12 月 | 一位群友在 Orca 里让 Neon 规划汇报、Astra 干活，觉得效果不错〔2026-12-06-daily#3〕；另一位做成连续流程：Astra 只读勘察完自动唤醒 Neon，Neon 起草任务文件再交给 Opus 5.6〔2026-12-24-daily#6〕 |
| Neon 对接人，Claude 审稿，GPT 干活 | 12 月 | 一位群友的通用做法；他在一个具体项目里则由 Gemini 总架构兼人类接口、Claude 盲审、Codex/GPT 出代码和素材；另一位也说 Neon 适合做 router〔2026-12-11-daily#3〕 |

省钱效果有具体数字：9 月一位群友让 Astra 调度子任务时显式用 Terra Medium，他说单位工作量的 token 降到原来的 5%〔2026-09-21-daily#11〕。但转来的文章也指出，能力路由跨不过主控模型的天花板，弱主控带一群便宜 worker 不如强模型单干〔2026-10-18-daily#1〕。8 月有两位群友说，让 Opus 5 管一群 Sol agent，一天后它忘了要干什么〔2026-08-12-daily#14〕。

### 多 agent 到底买到了什么

结论：10 月转进群里的长文[《多 agent 不是更聪明，是更贵》](https://yage.ai/share/multi-agent-what-it-buys-20261021.html)给出的答案是四样：端到端时间、查漏补缺、搜索多样性和上下文隔离，每样都有前提〔2026-10-18-daily#1〕。

- **读和写要分开**：一篇被群友转述的文章认为，写入要保持单线程，额外的 agent 贡献的是智能而不是动作〔2026-05-25-daily#10〕。11 月转来的文章引 Cognition 的立场：多 agent 只适合只读的信息搜集〔2026-11-28-daily#4〕。
- **一起讨论会互相拉低**：5 月转来的一篇论文显示，GPT-5.4 遇到两个坚持错误答案的 agent 后，正确率从 100% 跌到 23%。群里做过类似系统的两位群友，一位说让 AI 互相 debate 的系统「维持不了」，另一位说多人格分析「除了浪费 token 外基本没啥用」〔2026-05-18-daily#7〕。
- **独立判断再汇总有用**：一位群友的做法是，第一轮每个 session 独立给意见，peer review 期间不改代码，最后让一个旁观者 AI 总结〔2026-05-18-daily#7〕。
- **候选便宜了，核验没有**：12 月初转来的一篇[文章](https://yage.ai/share/maya-lidar-agents-rediscovery-20261122.html)讲一位研究员让 48 个通用多模态 agent 一个周末扫完 1200 平方公里激光雷达数据，找出的玛雅金字塔早已发表；查重只搜文字和坐标，而考古论文通常不写坐标。作者的归纳是 agent 擅长找孤立的异常点，生成候选的成本降了百倍，核验成本没变〔2026-12-03-daily#4〕。
- **Anthropic 内部报告**（12 月，数字为其自述）：同样的总 agent 工时下，大团队更快达到同样水平，给足时间小团队也能追平；加速幅度取决于任务能否拆开，换更强的模型比加 agent 管用。@今天群内信息量极大 认为它「打脸」了公众号宣传的一人带 100 个 agent 的 Orca 用法〔2026-12-15-daily#8〕。
- **一位群友的实际用途**：多派几个 subagent 分别试不同算法、调研不同主题；做 prompt engineering 时，用 subagent 代替 API 测 prompt 来省钱〔2026-10-18-daily#1〕。

## 关键数字

| 数字 | 含义 | 时间 | 出处 |
|---|---|---|---|
| 4 倍 / 15 倍 | agent、多 agent 相对聊天的 token 消耗 | 5 月、10 月 | 〔2026-05-25-daily#10〕〔2026-10-18-daily#1〕 |
| 1.8–5.1 倍 | 组队相对单干的开销；四组里只有一组显著提分 | 10 月 | 〔2026-10-18-daily#1〕 |
| 100 → 23% | 旁观者效应论文里 GPT-5.4 的正确率 | 5 月 | 〔2026-05-18-daily#7〕 |
| 39 + 28 秒 | 一次子代理测试：启动加一次往返 | 8 月 | 〔2026-08-31-daily#6〕 |
| 108 个 | 默认跑 Fable 的子任务，四个 Max 账号用完 | 7 月 | 〔2026-07-08-daily#8〕 |
| 266 vs 21 | Anthropic 研究：协作集群与并行独立搜索找到的漏洞数 | 8 月 | 〔2026-08-15-daily#8〕 |
| 约 1 万个 | [OpenAI]({{ '/wiki/openai/' | relative_url }}) 公告称解 Navier–Stokes 时的并发 agent 数，用了 88 小时 | 9 月 | 〔2026-09-08-daily#1〕〔2026-11-03-daily#4〕 |
| 3–5 个 | DeepSeek 团队观察：一个人能同时跟进的活跃 session 数 | 10 月 | 〔2026-10-31-daily#1〕 |
| 0.38–0.91 | Anthropic 14 项内部测试的团队扩展因子 λ（1 为线性加速） | 12 月 | 〔2026-12-15-daily#8〕 |
| 快约 4 倍 | 100 个对 10 个 agent 达到最终分 50%，token 多约 2.5 倍 | 12 月 | 〔2026-12-15-daily#8〕 |

子代理测试那位群友的结论是：几十秒内能做完的小检索直接做，子代理适合并行消化一分钟以上的大范围读取〔2026-08-31-daily#6〕。

## 争议与分歧

### 编排还值不值得自己做

- **认为不值得的一方**：5 月一位群友说模型才是最重要的，他在 GPT-5.4 和 Opus 4.6 出来后清理了自己写的大量 orchestration；另一位当时也说，提醒一句「用 subagent」就够了〔2026-05-20-daily#1〕。另一位群友 10 月说，单一任务没必要引入 orchestration，做完再看，做烂了 revert 就行，但他仍把 orchestration 用在 IT 系统的自动化流水线上〔2026-10-27-daily#2〕〔2026-10-11-daily#4〕；11 月他进一步认为，对 vibe coding 来说做 orchestration「应该完全摒弃」〔2026-11-28-daily#4〕。
- **认为要自己做的一方**：7 月一位群友嫌 Codex Ultra 调度「有点呆」（两天后他找到自定义 agent 的办法，见上文表格）；另一位群友当天主张 harness 要自己做，免得被一家绑定〔2026-07-12-daily#8〕。8 月一位群友说，同一个 prompt 在他自写的 harness 上表现很好，Codex 原生方案却跑了 10 小时〔2026-08-25-daily#5〕。
- **折中**：11 月有群友认为 Super-agent 的设计「充满了上一代的思路」，用 GPT 的话一份 coordinator skill 就够了；争论双方最后都同意，多 agent 之间上下文的养成和交接才是关键〔2026-11-03-daily#2〕。
- **认为框架是过渡的一方**：12 月下旬一位群友自称「暴论」的推导是：agent 越强，很多脚手架越用不上，框架和界面都只是「中间带」，好的 agent 会融进人原有的工作流；他同时押注不挑模型的 agent 方案会兴起〔2026-12-24-daily#6〕。

### agent 之间该不该直接对话

- **不直接对话，共享文件**：5 月一位群友的做法是各 agent 写同一个 handoff file 或知识库〔2026-05-09-daily#13〕。7 月一篇长文主张：同一个 owner 内部，AI 之间少沟通、多共享上下文〔2026-07-07-daily#13〕。
- **让它们对话**：7 月用 Codex thread 让两个 AI 讨论的群友觉得比 subagent 好（见上文）〔2026-07-26-daily#7〕。Claude Code 的 teammate mode 也能让 subagent 互相通信，但两位群友评价不高〔2026-07-09-daily#13〕。
- **对话的副作用**：两个 Claude session 互审，越聊越 high，over-engineering 停不下来，被叫作「token 托」〔2026-09-24-daily#12〕；agent 之间的聊天还会挤占人的信息位，有群友的建议是「开个群」〔2026-09-19-daily#7〕。

### 调度 Bot 要不要人格化分工

12 月初围绕 Orca 的 Bot 展开〔2026-12-02-daily#1〕。

- **认为没有实际好处的一方**：@今天群内信息量极大 认为一个普通的 Codex session 就能干这些事，人格化是提高 user adoption 的产品设计，生效的是更大众的用户；两位群友说它提供的是「当老板」的情绪价值，其中一位算账说情绪价值要花额外 token，一个 project 有一个 lead 就够了〔2026-12-02-daily#1〕。
- **认为对人有用的一方**：一位群友说人格化命名本身不消耗 token，人能一眼看出一批 session 是干什么的；另一位说它帮人做认知管理。这两位都认为分工落在 context 层面，「分工归根结底就是一个 context engineering」〔2026-12-02-daily#1〕。
- **产品化的是高手的习惯**：一位从 Grok bot 迁到 Orca 的群友承认一个 session 什么都能干，但用 Bot 后他设的定时和循环任务变多了；他认为重度用户的共同点是有一套外化的流程，Bot 把它内化进了产品〔2026-12-02-daily#1〕。
- **起名帮自己派活**（2027 年 1 月初）：一位群友给每个 bot 起名，如 Grok 的叫「老马」、Muse 的叫「张廷玉」，提醒自己按能力和场景分配任务；另一位说自己这样用了一年，每个角色都沉淀了下来〔2027-01-01-daily#6〕。

### 云端董秘还是本地上下文

- **云端产品方便**：Grok Bot 每个 bot 有独立的「Computer」，手机上一目了然〔2026-10-24-daily#1〕。
- **云端接不上本地上下文**：两位群友试过后弃用或卡住，原因是 bot 用不了本地[老鸭汤]({{ '/wiki/lao-ya-tang/' | relative_url }})（群里常用的一套上下文仓库）里的记忆和 skill〔2026-10-24-daily#1〕；11 月也有群友说 dots 开的云端 session 加载不了老鸭汤〔2026-11-10-daily#5〕。11 月初的解法见上文「Grok Bot 当董秘」。

### 瓶颈在哪

11 月转来的 Steve Yegge 访谈说，多 agent 的瓶颈在推理成本和人的审查精力〔2026-11-27-daily#6〕。两位在搭多 agent 系统的群友看法不同：一位认为他那套 blackboard + superagent + project manager 的架构，解决的就是速度上来后人怎么跟上；另一位认为人怎么跟上有解法，「单点 decode 才是 bottleneck」〔2026-11-27-daily#6〕。

12 月一场 Orca 交流会的纪要认为瓶颈是同时推进的独立任务数，单机 24 个并发已接近人的注意力极限〔2026-12-13-daily#7〕。@80-HD 说超过 3 个 agent 用了 worktree 也会冲突，另一位群友认为那是架构没解耦〔2026-12-18-daily#2〕。

12 月底两位群友又争到人这一侧：一位说主 agent 比他聪明得多，他自己跟不上，人没法变强，界面该围绕人的弱点设计；另一位认为人可以无限变强，以前只能管一个员工，现在能管十个、二十个〔2026-12-28-daily#4〕。后者回顾说，2026 年 1 月他同时盯 15 到 20 个 session，那时最大的瓶颈是 verification〔2026-12-30-daily#6〕。

### 几百个 agent 有没有用、谁来验收

12 月中旬 Orca CEO 的直播提到 400 个 agent，两位群友失望于没有 demo，另一位说全程听完学到很多〔2026-12-18-daily#1〕。回放里她解释，9 月靠 LLM Council（3 到 5 个模型各做一遍、盲评、汇总）提准确率才要 400 个并行，现在多数任务单个模型就够，已降到约 100 个〔2026-12-19-daily#2〕。

- **有大任务才用得上**：一位群友认为这套东西适合部门级业务，如线上问题的采集和修复，但他个人「真没那么大任务要并发」〔2026-12-18-daily#1〕。群友举的例子是给全世界约 2 万个机场各画一张登机口 3D 导览图，或在几百个机型上跑回归〔2026-12-18-daily#2〕。
- **卡在验收**：一位群友追问 2 万张图的准确度怎么验证。一种回答是抽样，或看产品对精确性的要求，不验直接上线等反馈；另一种是先拿几个机场小批量试点，跑通建模和验证的闭环再上量〔2026-12-18-daily#2〕。Orca 产品本身不做验收、只提供编排，CEO 的理由是前身做 AI 测试时调的提示词，下一代模型一出就用不上了〔2026-12-19-daily#2〕。

### 多 agent 会不会自己「长出来」

12 月一篇为 multi-agent 辩护的长推认为，模型够强、再给一个共享的文本空间，多 agent 协作会自己长出来，不必人为硬编码组织架构；文中主张产品上不必按 agent 计费，也不提供一键建 agent team 的模板〔2026-12-20-daily#8〕。

- **认同的一方**：文中说共享频道里的记录本身就是持久化记忆，单个 agent 的 Memory.md 不必太长；一位群友最认可这点：「记忆越多，越锁智能。」〔2026-12-20-daily#8〕
- **质疑的一方**：一位群友说 100 个 agent 无锁交互，「搞不好一个网络抖动就团灭」，AI 的时间感也没法和人同步（另一位回应「你需要 blackboard」）；还有群友问，人若只向一个 agent 或一个公共场所输入，agent 团队和 subagent 有什么区别〔2026-12-20-daily#8〕。

## 实用做法

- **先判断该不该拆**（6 月起）：一份公开的并行 subagent 工作流文档要求至少满足两条正向条件（信息面宽、能拆成独立的读任务、需要独立判断），并且不命中反模式（单点小任务、强顺序依赖、共享状态写入）〔2026-06-08-daily#1〕。
- **并行调用写在同一条消息里**（同上）：否则实际是串行；每个 subagent 的 prompt 写清负责维度、重叠范围、输出格式和落盘路径〔2026-06-08-daily#1〕。
- **显式指定子任务的模型**（7 月 Claude Code）：子任务默认继承主会话模型〔2026-07-08-daily#8〕。
- **存中间产物**（7 月）：subagent 中途挂了，没落盘就白跑〔2026-07-10-daily#13〕。
- **长任务拆成里程碑，到点就合**（10 月）：配合上文的 worktree + Merger 用〔2026-10-26-daily#2〕。
- **回执不等于完成**（11 月）：一份 coordinator skill 把收到、执行完成、验收分开记录，主线程要读回实际落盘的产物〔2026-11-03-daily#2〕。
- **把「做完找秘书」写进 skill**（11 月）：一位群友说管用，但会把秘书刷屏；另一位用定期巡检〔2026-11-09-daily#5〕。
- **让 AI 直接调别家 CLI**（11 月）：几位群友说不必拘泥 subagent 形式，用一份 markdown 交代 CLI 用法就行〔2026-11-17-daily#7〕。
- **跨引擎派活走 Orca CLI**（12 月）：一位群友查到 Orca + Antigravity 环境内置的 `invoke_subagent` 只能拉起同引擎子代理；跨引擎要用 `orca orchestration worker-start --agent …` 派任务并带回结果，或 `send --to bot:<name>` 交给已有 Bot，也可以直接 `claude -p`〔2026-12-06-daily#3〕。
- **按状态分诊，不要巡检**（12 月）：一份整理自 Orca 重度用户分享的清单建议派完活就走，只处理「等你拍板」和「待验收」两类；要人频繁把关的任务换一个够用、快 3 倍的模型，免得等待时分心；需求没想清楚、或拆开后每份都要逐行验收的活别并发，「派三个 agent 只会得到三份不同的误解」〔2026-12-15-daily#10〕。
- **派完就结束当前 turn**（12 月下旬）：一位群友给 Herdr 写的多会话协作原则是，每项工作只设一个负责人，派发时一次说清目标、边界和验收条件；主控没有别的独立工作就直接结束 turn，等对方回报，不用 sleep 或轮询盯进度；不需要行动的消息不回，免得形成消息循环；主控独立验收，有问题交回原执行者修〔2026-12-24-daily#7〕。
- **验收交给全新的 agent，过关标准先讲清**（12 月底）：一位群友的理由是写的人脑子里带着原意，自己看不出问题；他踩过的坑是 PM 不停地 review，半天过去正事没干多少〔2026-12-30-daily#6〕。
- **从聊了很久的 session 上手**（12 月底）：同一位群友建议先让它把聊过的内容写成文档，再口述三到五分钟讲清要什么、已定了什么、规矩和偏好，然后让它把活派给全新的 agent〔2026-12-30-daily#6〕。
- **给主控留额度退路**（12 月下旬）：有群友担心主控额度用完就整个下线。一位的做法是每个 session 配一份模型顺序，一个额度用完自动切下一个；另一位建议备一个 API 版，加 DeepSeek Flash〔2026-12-26-daily#6〕。
- **SOP 先定输入输出和异常**（12 月）：一场 Orca 交流会的纪要建议明确决策点、设好异常捕捉；完备度高的任务只留 1–2 个人工验收节点；agent 多到记不住时，再加一个 AI 助手每小时筛出要关注的任务推到钉钉〔2026-12-13-daily#7〕。
- **看住机器资源**（11 月）：并行 agent 先撑爆内存，清完轮到 CPU；有群友把无依赖的任务分到不同电脑上〔2026-11-14-daily#11〕。

### 工具一览

| 工具 | 定位 | 时间 | 群里的反馈 |
|---|---|---|---|
| Vibe Island、CodePal | 监控多个 agent 会话 | 5 月 | 一位付费用户称「戒断反应明显」〔2026-05-06-daily#5〕 |
| cmux、AWS CAO | 多 agent 终端；tmux 隔离 + [MCP]({{ '/wiki/mcp/' | relative_url }}) 编排 | 5 月 | 分享 CAO 的群友自己用 Ghostty 开多个 tab〔2026-05-20-daily#12〕 |
| 群友自制控制台 | [个人 agent]({{ '/wiki/personal-agent/' | relative_url }}) 集群控制台 | 7–10 月 | 一位用户喜欢它额度用完能换账号接着跑〔2026-07-06-daily#1〕〔2026-10-23-daily#11〕 |
| Herdr | 管 headless Claude Code 会话，可当 tmux 的替代 | 7 月、12 月 | 7 月两位群友说开箱即用〔2026-07-02-daily#11〕〔2026-07-28-daily#13〕；12 月一位群友看重终端之间能互看、互相通信，任何 CLI 都能当主控，另有两位称好用〔2026-12-24-daily#7〕 |
| Codex 子任务分发 skill | 把子任务交给独立 Codex worker | 7 月 | alpha 版，按任务限定写入路径〔2026-07-19-daily#9〕 |
| Paseo | 跨 agent、跨 provider 编排层 | 8–9 月 | 有群友装上后 Codex CLI 自己开始给 Opus 派活〔2026-08-06-daily#6〕〔2026-09-27-daily#4〕 |
| Orca、Cindy | ADE，管多任务并行和跨模型接力 | 8 月 | Cindy 初版的 Codex 通道报 502〔2026-08-20-daily#1〕〔2026-08-20-daily#4〕；Orca 12 月的用法和争论见上文「主从调度」 |
| Grok Bot | 一句话拉起一组 bot | 10–11 月 | 一个 5 分钟 MV 吃掉 $100 套餐 30% 周额度〔2026-10-24-daily#1〕 |
| OAR | 用同一套 API 驱动 claude、codex、grok、pi | 11 月 | 有群友推荐〔2026-11-18-daily#8〕 |
| OpenBot | 桌面应用，把 Codex、Claude Code、Gemini、Grok 等放进同一工作区互发消息、移交任务、互审 | 12 月 | 一位群友说「这个概念开始炒起来了」；个人免费，商用要另买许可〔2026-12-04-daily#2〕 |
| 一位群友的开源编排层 | 通过订阅调用 Claude Code、Codex、Gemini，界面只有 Discord，内置 skill 偏科研 | 12 月 | 据 README：一个频道一个项目，等待作业时不调用模型；每条消息都以机器的完全权限执行，建议用专门的独立账号〔2026-12-26-daily#5〕 |

### 踩过的坑

| 坑 | 工具 · 时间 | 后果 / 应对 |
|---|---|---|
| subagent 没按要求用 Sonnet，跑成了 Haiku | OpenCode · 5 月 | 让它修路由〔2026-05-12-daily#19〕 |
| agent 并发 × subagent 并发，触发限流 | CC Dynamic Workflows · 6 月 | 一位群友一次开了 22 个 Opus subagent，正在跑的任务全被杀；控制并发量〔2026-06-03-daily#7〕〔2026-07-08-daily#7〕 |
| 主会话开了免审批，sub-agent 不继承 | Antigravity 2 · 6 月 | 20 个 sub-agent 只能逐个 approve〔2026-06-06-daily#11〕 |
| 对模型说 Tavily 和 subagent「随便用，没有 limit」 | Fable · 7 月 | 一次调研刷掉约 1.7 万 Tavily credit〔2026-07-10-daily#13〕 |
| 额度用完，子会话被自动切到 Spark | Codex · 8 月 | Spark 十几分钟耗掉 21%〔2026-08-04-daily#8〕 |
| 父对子的指令加密，本地看不到 | Codex Multi-Agent V2 · 9 月 | 审计变难；跨厂商子 agent 退回 V1〔2026-09-05-daily#3〕 |
| 主 agent 的说明和 skill 冲突时，builder 听主 agent | Opus · 10 月 | 主 agent 没指明版式示例，builder 自造了一套〔2026-10-30-daily#6〕 |
| agent 在 Teams 上拉错人 | 9 月 | 给 agent 专用账号，或让消息加 `-agent` 后缀〔2026-09-01-daily#10〕 |
| 新建 Bot 聊天权限默认 Full access，免确认直接执行 | Orca · 12 月 | 读陌生邮件、工单的外联 Bot 改成 Ask for approval；SOUL.md 里的「禁止」挡不住提示词注入〔2026-12-13-daily#7〕 |
| 合并后不删 worktree 和分支 | 10 月、12 月（Orca） | 占硬盘，用完要删〔2026-10-03-daily#9〕；有人攒出 37 个僵尸目录〔2026-12-15-daily#10〕 |
| 用 prompt 压住的模型脾气，开子代理后回原形 | 12 月 | 一位群友的经验：单轮对话压得住，长程任务一开子代理就回到原有风格〔2026-12-11-daily#4〕 |

## 大事记

| 月份 | 主要变化 |
|---|---|
| 2026 年 4 月 | [Kimi]({{ '/wiki/kimi/' | relative_url }}) K2.6 Agent Swarm 一句话开 30 多个 subagent 出百页报告〔2026-04-21-daily#1〕；群里开始用 skill 起独立进程隔离上下文〔2026-04-29-daily#14〕 |
| 5 月 | Opus 4.8 带来 Dynamic Workflows 和 ultracode 档，一位群友说 5 小时额度 1 小时烧完〔2026-05-28-daily#2〕；旁观者效应论文引发十余人讨论 debate 式多 agent〔2026-05-18-daily#7〕 |
| 6 月 | Claude Code 修复 subagent 过多的 bug 后，用户侧仍频繁撞限流〔2026-06-01-daily#10〕〔2026-06-03-daily#7〕 |
| 7 月 | GPT-5.6 Ultra 烧额度极快，「规划用强模型、干活用别的」成为省钱打法〔2026-07-10-daily#2〕；多款 agent 控制台集中出现〔2026-07-06-daily#1〕 |
| 8 月 | Anthropic 发布多智能体研究：协作集群找到的漏洞远多于并行独立搜索，也会集体出错〔2026-08-15-daily#8〕 |
| 9 月 | 群里注意到 Codex 的跨会话通信，Astra 会主动用〔2026-09-05-daily#3〕；OpenAI 公告称用约一万个 agent 解出 Navier–Stokes〔2026-09-08-daily#1〕 |
| 10 月 | 「多 agent 不是更聪明，是更贵」一文引发讨论〔2026-10-18-daily#1〕；DeepSeek 开源 Super-agent 原型〔2026-10-31-daily#1〕 |
| 11 月 | 有群友用 Grok Bot 当「董秘」，群里讨论「刘亚楼模式」〔2026-11-03-daily#1〕〔2026-11-10-daily#5〕 |
| 12 月 | 群里争论 Orca 的 Bot 该不该写代码、人格化分工有没有用〔2026-12-02-daily#1〕；Anthropic 公开内部 agent 报告〔2026-12-15-daily#8〕；Orca CEO 直播后争论几百个 agent 谁来验收〔2026-12-18-daily#2〕；月底有群友分享 Super Agent / Elephant / Goldfish 三层分工〔2026-12-30-daily#6〕 |
