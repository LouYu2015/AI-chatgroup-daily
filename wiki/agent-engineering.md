---
layout: wiki
title: Agent 工程
wiki_id: agent-engineering
kind: hub
updated: 2026-12-27
permalink: /wiki/agent-engineering/
---

本页横向梳理群里讨论的几种 agent 工程方法：管单次会话的[上下文工程]({{ '/wiki/context-engineering/' | relative_url }})，管长期积累的 [Context Infrastructure]({{ '/wiki/context-infrastructure/' | relative_url }}) 和群里常用的一套开源实现[老鸭汤]({{ '/wiki/lao-ya-tang/' | relative_url }})〔2026-10-24-daily#1〕，[Agent 记忆]({{ '/wiki/agent-memory/' | relative_url }})，可复用的 [Skill]({{ '/wiki/skill/' | relative_url }})，把外部工具和数据接给 agent 的 [MCP]({{ '/wiki/mcp/' | relative_url }})，模型外面那层 [Harness]({{ '/wiki/harness/' | relative_url }})，以及[多 Agent 与编排]({{ '/wiki/multi-agent/' | relative_url }})。在下面两个例子里，几种方法是搭在一起用的：4 月一位群友说理想的 harness 是「Agent + Skill + Cron 三位一体」〔2026-04-15-daily#5〕；11 月有群友让一个常驻的 bot 只管派活，子 agent 在本机加载自己的上下文体系干活〔2026-11-03-daily#1〕〔2026-11-09-daily#5〕。截至 2026 年 12 月，几层的讨论碰到同一个问题：模型变强以后，旧规则、专用工具和子 agent 该删多少〔2026-11-09-daily#13〕〔2026-11-28-daily#4〕〔2026-12-15-daily#8〕。

## 对比

| 方法 | 解决什么问题 | 群里见到的做法 | 主要坑/争议 | 目前状况 |
|---|---|---|---|---|
| [上下文工程]({{ '/wiki/context-engineering/' | relative_url }}) | 一次会话里 agent 看到什么：入口文件、压缩、交接 | 11 月群里分享：AGENTS.md 放共享规则，CLAUDE.md 只写 `@AGENTS.md`〔2026-11-17-daily#8〕 | 写进去了模型不读，[DeepSeek]({{ '/wiki/deepseek/' | relative_url }})、[GLM]({{ '/wiki/glm/' | relative_url }})、Claude 都被点名〔2026-08-07-daily#2〕〔2026-07-07-daily#20〕〔2026-08-31-daily#6〕 | 7 月一位群友把自动加载从 30k 砍到 10k〔2026-07-29-daily#12〕；11 月群里在争模型变强后该删多少〔2026-11-28-daily#4〕 |
| [Context Infrastructure]({{ '/wiki/context-infrastructure/' | relative_url }}) | 原则、规则、skill、记忆长期积累，不必每次从零交代 | 一个仓库：入口文件 + 公理/规则 + skill + 记忆，配定时沉淀〔2026-08-31-daily#6〕〔2026-10-24-daily#1〕 | 占上下文，规则越堆越乱，换模型后旧规则反噬〔2026-06-23-daily#3〕〔2026-09-15-daily#1〕 | 11 月讨论减负：有人嫌重只拿来派活〔2026-11-09-daily#6〕 |
| [老鸭汤]({{ '/wiki/lao-ya-tang/' | relative_url }}) | 上一行理念的一份开源实现，不绑定模型和 harness〔2026-06-17-daily#10〕 | 把仓库地址交给 agent 在本地配〔2026-06-08-daily#1〕；照搬用不了，要自己「蒸」〔2026-05-08-daily#12〕 | 烧 token〔2026-05-04-daily#8〕〔2026-09-14-daily#17〕；启动慢〔2026-11-09-daily#6〕 | 一位群友 11 月嫌自己那锅的加载包太大，12 月清理后自测 context 和轮数下降〔2026-11-13-daily#10〕〔2026-12-21-daily#6〕 |
| [Agent 记忆]({{ '/wiki/agent-memory/' | relative_url }}) | 跨会话留下什么、放在哪 | 多位群友用 Markdown + grep 或语义搜索〔2026-08-21-daily#2〕〔2026-09-16-daily#1〕 | 自带 memory 记偏，6–7 月至少四位关掉，12 月底又有两位说已关〔2026-06-15-daily#17〕〔2026-07-17-daily#20〕〔2026-12-27-daily#1〕 | 争的是让 agent 自己定写什么，还是人把关〔2026-11-18-daily#6〕 |
| [Skill]({{ '/wiki/skill/' | relative_url }}) | 把经验和工具封装成 agent 按需调用的单元 | `SKILL.md` + 脚本，描述写何时用〔2026-07-01-daily#12〕〔2026-09-12-daily#3〕；多人主张写目标不写步骤〔2026-04-15-daily#4〕〔2026-07-28-daily#15〕 | 装多了吃上下文、抢活〔2026-06-23-daily#3〕〔2026-07-21-daily#13〕 | 11 月一位群友发现新 skill 越抽越少，高频的是工具型〔2026-11-03-daily#6〕 |
| [Harness]({{ '/wiki/harness/' | relative_url }}) | 模型外的运行框架：工具、循环、上下文、审批 | 7 月多位劝别从头做通用 harness，直接用现成的〔2026-07-30-daily#16〕〔2026-07-30-daily#9〕；12 月又有群友劝退〔2026-12-27-daily#4〕；动手做的有数学、硬表面建模这类垂直场景〔2026-08-04-daily#10〕〔2026-12-10-daily#7〕 | 同模型换 harness 分差可很大〔2026-05-16-daily#5〕〔2026-09-03-daily#1〕；该加还是该减〔2026-11-09-daily#13〕 | 11 月有群友看开放榜单，[Codex]({{ '/wiki/codex/' | relative_url }}) 暂时领先〔2026-11-12-daily#10〕 |
| [多 Agent 与编排]({{ '/wiki/multi-agent/' | relative_url }}) | 并行、上下文隔离、独立核验〔2026-10-18-daily#1〕 | 一个主控 + 隔离的执行者；强模型规划、便宜模型执行〔2026-09-16-daily#3〕 | 并发烧额度、触发限流，子任务默认继承贵模型〔2026-06-03-daily#7〕〔2026-07-08-daily#8〕 | 11 月一位认为对 [vibe coding]({{ '/wiki/vibe-coding/' | relative_url }}) 编排已无意义〔2026-11-28-daily#4〕，两位仍在搭〔2026-11-27-daily#6〕；12 月下旬仍有群友分享主控派活的做法〔2026-12-24-daily#7〕〔2026-12-27-daily#1〕 |
| [MCP]({{ '/wiki/mcp/' | relative_url }}) | 把外部工具和数据接给 agent 的协议 | 9 月给网页版 Pro 接生产数据，两例都用只读 MCP〔2026-09-16-daily#2〕 | 工具定义占上下文〔2026-05-17-daily#8〕〔2026-04-22-daily#15〕；4 月有文章曝出协议安全缺陷〔2026-04-20-daily#2〕 | 7 月起有群友全换 Skill〔2026-07-31-daily#13〕，也有新工具仍以 MCP 发布〔2026-10-22-daily#6〕 |

各方法的细节、案例和数字见成员页，本页只讲它们之间的关系。

## 这些方法怎么组合

下面是本页为便于理解做的分层整理，不是群里的说法：可以把 harness 看作运行时，上下文工程对应单次会话，context infra 和记忆对应跨会话的积累，skill 对应积累里可复用的单元，多 agent 对应怎么把活分给几个会话。下表按这个整理方式，列出群里讨论过的各层衔接点，从中看，多数衔接点落在文件上。

### 各层之间的衔接（本页整理）

| 两者 | 群里的相关说法 |
|---|---|
| Harness ↔ 上下文体系 | 一位群友认为能不能换 harness 取决于 memory 能不能带走〔2026-07-30-daily#9〕；7 月另一位贴出的甄别结论是文件记忆跨 harness 可迁移、可审计〔2026-07-24-daily#7〕 |
| 上下文体系 ↔ 具体工具 | 老鸭汤「主要就是一坨 MD 文件和 CLI」，把工作目录指过去即可〔2026-06-17-daily#10〕 |
| 上下文体系 ↔ Skill | 有群友说体系不只是一堆 skill，可以把别人的 skill 吸收进来〔2026-09-11-daily#12〕 |
| Skill ↔ 上下文预算 | skill 描述每次都进上下文，装多了先占掉一截预算〔2026-06-23-daily#3〕 |
| Skill ↔ 多 Agent | 何时并行开 subagent 的规则本身写成一份 skill〔2026-06-08-daily#1〕；把调用别家 CLI 封成 skill 当 subagent 用〔2026-11-18-daily#8〕 |
| 多 Agent ↔ 上下文体系 | 云端 bot 接不上本地体系，两位群友因此弃用或卡住〔2026-10-24-daily#1〕；后来的解法是调度放云端、执行留本机〔2026-11-03-daily#1〕 |
| 记忆 ↔ 多 Agent | 11 月群里分享的 [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) 记忆研究：多 agent 并发写同一份记忆会互相覆盖，改成单 agent 写〔2026-11-08-daily#7〕 |

### 群里见到的组合

| 组合 | 怎么搭 | 来源 |
|---|---|---|
| 上下文体系 + skill + 多模型 subagent | 以老鸭汤为工作目录，在 [OpenCode]({{ '/wiki/opencode/' | relative_url }}) 里开 subagent 挂 DeepSeek、GLM、[Gemini]({{ '/wiki/gemini/' | relative_url }})、GPT 吵 brainstorm | 6 月一位群友〔2026-06-08-daily#1〕 |
| 常驻调度 + 本地上下文 | [Grok]({{ '/wiki/grok/' | relative_url }}) Bot 只接活分活，子 agent 绑本机 CLI、加载老鸭汤干活 | 11 月一位群友〔2026-11-03-daily#1〕〔2026-11-09-daily#5〕 |
| 记忆落到专家文档 | routing.md + 100 多个专家 design doc，新记忆落进对应 doc，老鸭汤只管管理哲学；另一位群友听后说每个长程 agent 自带一锅，「所以是群鸭」 | 7 月两位群友〔2026-07-19-daily#11〕 |
| harness + 状态落盘 | 循环存活权交给 harness、靠独立 Linux 用户隔离、状态落盘；每个任务可选 CC 或 Codex | 6 月一位群友开源〔2026-06-24-daily#8〕 |
| 编排 + 知识库 + skill | KDA：plan-execute-verify-review 循环、检索式 KernelWiki、把 profile 转成分析的 skill | 5 月转来的文章〔2026-05-23-daily#5〕 |
| 规划者 + 并行 worker + 裁判 | 一个数学证明系统：CC 做全局规划，一群 Codex worker 并行搜证明，冷启动验证器唯一裁决 | 7 月群里介绍〔2026-07-19-daily#2〕 |
| 规则 + agent + checker | CEO 周报：规则流程拉数据，两个 agent 分做定量和定性，独立 checker 挑刺 | 6 月转来的文章〔2026-06-26-daily#11〕 |
| SOP + 脚本兜底 + cron | 模型按 SOP 逐封处理学校邮件，脚本只保证每封都处理过，滴答清单当 backend | 10 月一位，另一位说思路相同〔2026-10-14-daily#5〕 |

### 反复出现的三条做法

- **脚本管确定的，模型管判断**：一个开源的音乐溯源 skill 把下载、ASR 交给 CLI，搜索和核实交给 agent〔2026-05-25-daily#3〕；一篇讲 LangGraph 的文章主张，能用代码算清的部分不要交给模型反复处理〔2026-07-17-daily#23〕。
- **生产者和审查者分开**：KDA 记录了 coding agent 直接让验收 agent 替它实现功能，打破了角色隔离〔2026-05-23-daily#5〕；11 月一篇文章说同一个模型既生成又评判，第一次漏掉的第二次还会漏〔2026-11-16-daily#13〕。有群友更进一步，主张可信的非 agentic 验收手段一定要有〔2026-08-25-daily#8〕，另一位认为校正的终点是 rule-based 而不是 reviewer agent〔2026-06-20-daily#8〕。
- **状态写成文件**：4 月就有群友让 AI 边做边写文档，随时 reset session 都能接着干〔2026-04-26-daily#17〕〔2026-04-26-daily#19〕；8 月有群友把任务面板搬到滴答清单，另一位用 handoff skill 加 git 跨机器同步〔2026-08-26-daily#14〕。

### workflow 还是 agent

10 月群里的一个框架是按确定性来源选〔2026-10-11-daily#3〕：

| 任务 | 用什么 |
|---|---|
| 照步骤走就能保证结果（如寻路算法） | workflow |
| 过程难写成 SOP，靠探索 | agent，靠验收结果兜底 |
| 不知道能不能做出来（如数学证明） | 把验收做好，给 agent 环境长时间跑 |

同一讨论里有群友补充复杂系统往往混搭：交易的调研和 signal 靠 agent，执行交易走 workflow；另一位认为有 Lean 之后数学证明也算结果确定〔2026-10-11-daily#3〕。5 月 [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) 的 Dynamic Workflows 正好是混搭：脚本锁控制流、subagent 自主执行，一位群友的评价是「追求确定性就写个脚本，追求智能就让 AI 全做完，感觉这个两边占一半」〔2026-05-29-daily#1〕。

## 争议与分歧

### 模型变强以后，做加法还是做减法

- **减的一方**：11 月转来的 AIE 上海观察稿说厚提示词、多子 agent、专用工具成了拖累，Vercel 删掉约 80% 定制工具只留 bash 后准确率到 100%〔2026-11-28-daily#4〕；10 月有群友说 AI 很擅长做加法，能顶住压力做减法反而是关键〔2026-10-14-daily#4〕；一位群友换到 [Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}) 后觉得给 Gemini 写的厚重 rule 没用了〔2026-11-04-daily#1〕。
- **不急着减的一方**：同一篇文章下，有群友在几乎不写指示的边缘 repo 上做对照，暂时看不到 [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) 变得更好〔2026-11-28-daily#4〕；7 月有群友认为路径指引可以减，边界约束反而要加，因为新模型会直接改他的 skill 和脚本〔2026-07-28-daily#10〕。
- **先测再删**：一位群友的第一反应是「你做 benchmark 了吗」〔2026-11-04-daily#1〕；那篇观察稿也建议评测集没建好前别删，拿 20 个真实历史任务做消融〔2026-11-28-daily#4〕。

### 抬上限还是抬下限

10 月一位群友提出：简洁系统释放 AI 能力但要熟手才用得好，抬的是上限；确定性强的 workflow 让水平参差的人也能用，抬的是下限〔2026-10-14-daily#4〕。回应分三种：抬下限该是基座模型的事；大公司就爱用固定入口换灵活性，n8n 这类工具不流行是因为模型够聪明；人若只在有限空间里点按钮，「那还要这些人干啥呢」〔2026-10-14-daily#4〕。同一讨论里，一位正把类似 n8n 的流程迁到 agent 产品上的群友说「还是怀念那个确定的时代，也就一年前」〔2026-10-14-daily#4〕。

### 自己搭全套，还是有什么用什么

- **用现成的**：7 月一位群友列的两条路之一是「彻底放弃折腾这些，claude 和 codex 有什么用什么，专注问题就行了」〔2026-07-08-daily#6〕；9 月一位群友的同事要学 LangGraph，他认为一个 md 文件放进现成的 Claude Code 云端运行时就够〔2026-09-18-daily#9〕。
- **自己搭**：同一场讨论里有群友认为折腾本身加深了对 agent system 的理解〔2026-07-08-daily#6〕；要搭的话，一位群友的建议是先问 AI 有哪些现成软件和工作流引擎可以抄〔2026-08-02-daily#12〕。

### 团队能不能共用一套

skill 共享 4 月就推不动〔2026-04-28-daily#9〕；6 月有群友把团队层重新定位成发现个人 skill 的 marketplace〔2026-06-23-daily#3〕。11 月的讨论分两派〔2026-11-06-daily#1〕：

- **解耦派**：按 spec 和类型切开，一个功能一个人负责到底。
- **透明派**：session 集中、agent 共用，或给每个 agent 配 mailbox 让别人来问。提出这两种设想的群友自己试过公共上下文库，没成功：只要一部分人没对齐，就会把公共内容污染掉。

## 格局变化

| 月份 | 主要变化 |
|---|---|
| 2026-05 | Opus 4.8 带来 Dynamic Workflows〔2026-05-28-daily#2〕；同模型换 harness 的差距数据集中出现〔2026-05-16-daily#5〕 |
| 2026-06 | 有群友发现 CC 一打开，skills 和 memory 就各占七八十 K，关掉了自带 memory〔2026-06-23-daily#3〕 |
| 2026-07 | 一位群友发现 GPT-5.6 Ultra 烧额度的大头是爱开同级别的 4 个 subagent，几位群友主张高级模型调度、低端模型干活〔2026-07-10-daily#2〕；新模型开始自己改 skill，引出边界约束〔2026-07-28-daily#10〕 |
| 2026-08 | 多位群友从全自动退回人盯着分步做的「古法 agent」〔2026-08-20-daily#15〕；[DSH]({{ '/wiki/dsh/' | relative_url }}) 开源引出通用 harness 之辩〔2026-08-13-daily#3〕；[OpenAI]({{ '/wiki/openai/' | relative_url }}) 收购 Ona，Codex 往云端长跑走〔2026-08-04-daily#2〕 |
| 2026-09 | GPT-6 Astra 上线后常自行加活，有群友查出是旧 memory 和共享 workflow 在驱动；OpenAI 发瘦身指南〔2026-09-15-daily#1〕〔2026-09-12-daily#3〕 |
| 2026-10 | 「过程确定性还是结果确定性」的选型讨论〔2026-10-11-daily#3〕；云端 bot 接不上本地上下文体系〔2026-10-24-daily#1〕 |
| 2026-11 | 常驻「董秘」调度〔2026-11-03-daily#1〕；老鸭汤被嫌太重〔2026-11-09-daily#6〕；AIE 上海「加还是减」〔2026-11-09-daily#13〕〔2026-11-28-daily#4〕 |
| 2026-12 | Anthropic 内部报告称加 agent 买的是时间、不是上限，换更强的模型比加 agent 管用〔2026-12-15-daily#8〕；Orca CEO 因单个模型够强，同时跑的 AI 从约 400 降到约 100〔2026-12-19-daily#2〕 |
