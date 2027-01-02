---
layout: wiki
title: 编程 Agent
wiki_id: coding-agents
kind: hub
updated: 2026-12-31
permalink: /wiki/coding-agents/
---

本页横向比较群里常用的六个编程 agent 工具：模型厂自家的 Claude Code、Codex、Antigravity，第三方 harness OpenCode，IDE 起家的 Cursor，以及多由公司配发的 Copilot。日报 2026 年 4 月开始记录时，Claude Code 和 Codex 都已有群友在重度使用，也已有群友把主力从前者换到后者〔2026-04-15-daily#2〕〔2026-04-23-daily#14〕。这两家的讨论有很大一部分是额度和重置，主力也跟着额度和底层模型来回换：10 月多位群友嫌 [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) 费额度，从 Codex 转投 Claude〔2026-10-05-daily#3〕，12 月下旬又有群友宣布弃用 Claude，主力换成 GPT-6.3 Astra 加 Gemini 4 Neon〔2026-12-24-daily#1〕。截至 2026 年 12 月，有群友把 Antigravity 当作用 [Gemini 4]({{ '/wiki/gemini/' | relative_url }}) Argon 的入口，也有人拿它和别的 agent 互相调用〔2026-10-25-daily#4〕〔2026-11-18-daily#8〕〔2026-12-24-daily#6〕；Cursor 和 Copilot 在群里讨论不多。

## 对比

| 成员 | 定位 | 价格/门槛 | 群里的评价 | 目前状况 |
|---|---|---|---|---|
| [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) | [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) 自家 agent，CLI、App、云端会话都有〔2026-05-18-daily#13〕〔2026-06-10-daily#13〕〔2026-09-23-daily#2〕 | 4 月群友转发消息称 $20 Pro 对新用户移除 CC〔2026-04-21-daily#6〕，之后有没有恢复日报没有交代，5 月 CC 的 5 小时限额翻倍、9 月 Cloud Sessions 试用额度都包含 Pro〔2026-05-06-daily#1〕〔2026-09-23-daily#2〕；5 月两位嫌 $20 档不经用〔2026-05-15-daily#2〕 | 5–6 月有群友抱怨额度不够、等重置〔2026-05-11-daily#14〕〔2026-06-18-daily#11〕，11 月一位 Codex 用户仍说 Claude 动不动要等重置〔2026-11-16-daily#8〕 | 11 月讨论多是配置细节〔2026-11-17-daily#8〕；12-21 Opus 5.6、Sonnet 5.6 上线，价格与上一代相同，订阅最高双倍用量（2026 年 12 月 21 日至 2027 年 1 月 3 日的限时活动）〔2026-12-21-daily#1〕 |
| [Codex]({{ '/wiki/codex/' | relative_url }}) | [OpenAI]({{ '/wiki/openai/' | relative_url }}) 自家 agent，CLI 和桌面 App，7 月并入 [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) 应用〔2026-07-09-daily#1〕 | Plus 有 5 小时限制〔2026-08-25-daily#5〕，Pro 100/200/500 没有〔2026-11-08-daily#1〕 | 能长时间自主跑〔2026-06-16-daily#13〕；多位嫌过度工程〔2026-08-04-daily#9〕〔2026-09-20-daily#1〕 | 评价分化〔2026-11-16-daily#8〕；12 月起与 ChatGPT 额度合池〔2026-11-01-daily#2〕；12-11 上线 GPT-6.3 Astra，官方称同套餐可用量为 6.2 Astra 的 3 倍〔2026-12-11-daily#1〕，消耗快慢各人说法不一〔2026-12-18-daily#7〕〔2026-12-26-daily#1〕；12-25 至 29 几乎每天重置，31 日又一次〔2026-12-25-daily#1〕〔2026-12-26-daily#1〕〔2026-12-27-daily#3〕〔2026-12-28-daily#2〕〔2026-12-29-daily#1〕〔2026-12-31-daily#3〕 |
| [Antigravity]({{ '/wiki/antigravity/' | relative_url }}) | [Google]({{ '/wiki/google/' | relative_url }})；桌面 App、IDE 和 `agy` CLI，Gemini CLI 6 月 18 日起对 Pro/Ultra 停服〔2026-05-19-daily#4〕 | 随 Gemini 订阅：Pro $20，Ultra $100/$200〔2026-11-23-daily#4〕〔2026-11-13-daily#7〕 | 有群友夸里面的 Gemini 4 写作、规划〔2026-10-25-daily#4〕〔2026-11-30-daily#3〕；软件难用〔2026-11-21-daily#6〕 | 额度规则多变〔2026-11-29-daily#3〕，12-24 重置过一次〔2026-12-24-daily#8〕；账号地区检测严〔2026-11-23-daily#6〕 |
| [OpenCode]({{ '/wiki/opencode/' | relative_url }}) | 第三方 harness，接 Codex 订阅或 [DeepSeek]({{ '/wiki/deepseek/' | relative_url }})、[GLM]({{ '/wiki/glm/' | relative_url }})〔2026-07-15-daily#12〕〔2026-05-14-daily#4〕 | 自带推理服务 Zen〔2026-07-31-daily#7〕；Anthropic 订阅走它违反 ToS〔2026-07-15-daily#12〕 | 7 月一位说比原生 Codex 慢很多〔2026-07-15-daily#12〕；5 月底几位不再用 OMO 插件〔2026-05-29-daily#3〕 | 8–10 月的讨论多围绕开源的第三方手机客户端〔2026-08-26-daily#10〕〔2026-10-17-daily#8〕〔2026-10-18-daily#11〕 |
| [Cursor]({{ '/wiki/cursor/' | relative_url }}) | AI 编程 IDE，有自研 Composer 模型〔2026-05-18-daily#3〕 | 据一位群友，按 30 天给额度〔2026-07-11-daily#16〕，不设 5 小时/周限额（7 月）〔2026-07-29-daily#8〕 | 7 月有群友纳闷还有什么场景要用它〔2026-07-29-daily#8〕 | SpaceX 收购〔2026-06-16-daily#5〕；据转述 OpenAI 定于 11 月 12 日停供，日报没有后续〔2026-08-29-daily#1〕 |
| [Copilot]({{ '/wiki/copilot/' | relative_url }}) | 微软/GitHub；群友用它多是因为公司只给它〔2026-05-12-daily#7〕 | 4 月底宣布改按用量计费〔2026-04-27-daily#1〕；公司内部额度差别大〔2026-09-01-daily#8〕 | 5 月有群友嫌 Windows 集成不稳〔2026-05-12-daily#7〕；6 月一位说它沦为 CC 启动器〔2026-06-17-daily#16〕；10 月一位说 CLI 长任务卡死〔2026-10-29-daily#11〕 | 9 月微软发布 Copilot Code〔2026-09-25-daily#4〕；据报道，微软重写 Windows 11「照片」的团队 5 月起从 Claude Code 转向 GitHub Copilot〔2026-12-25-daily#3〕 |

各家的订阅档位和重置规则见 [订阅与额度]({{ '/wiki/subscription/' | relative_url }})，底层模型的比较见 [前沿模型]({{ '/wiki/frontier-models/' | relative_url }})。

## 选型与分工

下面是群友把几个工具搭着用的做法，动机多和额度分池、各家模型擅长的事不同有关〔2026-07-13-daily#9〕〔2026-09-16-daily#2〕。每条都注明了时期和人数，不代表全群。

### 各自在群里的位置

- **实操人数 Codex 最多**：12 月初，一位群友用群聊 [MCP]({{ '/wiki/mcp/' | relative_url }}) 统计 7 个 AI 主题群近 3 周的聊天，跨群去重后明确在实操的 87 人里，用 Codex 的 54 人，Antigravity 33 人，Claude Code 20 人（只比较了这三个工具，有人同时用几个）〔2026-12-01-daily#2〕。
- **Claude Code 和 Codex 是群里比较最多的一对**：比较多落在同价位的耐用度和模型脾气上，见下文「主力更替」和「争议与分歧」。
- **Antigravity 是 Argon 的入口**：10 月有群友说，想用 Gemini 4 Argon 得走它，token 导出给别的工具会封号〔2026-10-25-daily#4〕；11 月时里面也有 Claude，但多位群友说额度很少〔2026-11-13-daily#7〕〔2026-11-20-daily#7〕〔2026-11-30-daily#3〕。
- **OpenCode 是接别家订阅和国产模型的壳**：一位群友半个月来用 DeepSeek 当它的主力开发模型，说简单和中等难度的迭代够用，深度复杂的搞不定〔2026-06-03-daily#5〕。
- **Cursor、Copilot 常是公司配的**：有群友的公司统一配发 Cursor〔2026-04-15-daily#9〕，也有公司只开放 Copilot〔2026-05-12-daily#7〕。10 月一位群友认为，在国内用 Anthropic 模型要经 Cursor 或 Copilot 这类渠道才不会封号（参见 [Claude 封号]({{ '/wiki/claude-ban/' | relative_url }})）〔2026-10-05-daily#3〕；9 月底另一位通过 Copilot 走 API 调 Astra，没觉得变笨〔2026-09-28-daily#7〕。

### 混着用的做法

| 做法 | 时期与人数 |
|---|---|
| 网页版 ChatGPT Pro 经只读 MCP 做规划，交给 Codex 执行，当时规划不吃 Codex 额度 | 9 月一篇转来的文章，两位群友也在用类似做法〔2026-09-16-daily#2〕；12 月合池后，省额度这个理由可能不再成立〔2026-11-01-daily#2〕〔2026-12-25-daily#1〕 |
| Claude Code 做 plan，拿去给网页版 Pro 审核 | 11 月一位〔2026-11-15-daily#2〕 |
| Claude Code 当主控，把调用 `agy` 封装成 [skill]({{ '/wiki/skill/' | relative_url }})，让 Gemini 做初搜和润色 | 11 月一位〔2026-11-18-daily#8〕 |
| Codex 用 [GPT-6.2 Sol]({{ '/wiki/gpt-sol/' | relative_url }}) 调 Antigravity 里的 Neon，`/goal` 跑一整天 | 11 月一位，他说 Antigravity「是给 AI 用的」〔2026-11-21-daily#6〕 |
| Antigravity 里 Neon 做计划，Astra 查缺补漏和执行 | 11 月底一位〔2026-11-30-daily#3〕 |
| Neon 当主控：Astra 只读勘察，Neon 起草任务文件，再交给 Opus 5.6 | 12 月下旬一位；另据一位群友说，好几位群友直接用 Antigravity 里的 Neon 调 Codex 或 Claude，他觉得比在 Orca 里调效果好〔2026-12-24-daily#6〕 |
| 用代理把 GPT-5.6 接进 Claude Code（claudex） | 7 月一位亲测，理由是更喜欢 CC、但 Codex 额度大方〔2026-07-13-daily#9〕 |
| 绝大部分 Codex 流量走 OpenCode，用手机遥控 | 7 月一位〔2026-07-15-daily#12〕 |
| 在 OpenCode 里让 GLM subagent 分组并行，最后用 GPT 加强最差的几个 | 4 月一位〔2026-04-27-daily#4〕 |

同一个工具里也常按档位分工：8 月一位群友在 Codex 里用 xhigh 写 RFC、开新 session 用 medium 实现〔2026-08-20-daily#15〕；9 月另一位先用 Astra Ultra 扩写任务文档，再开新 session 用 xHigh 执行〔2026-09-08-daily#10〕。

按场景挑工具的例子（各一位群友）：

- **浏览器操作和排障**：9 月底一位群友日常用 [Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}) medium，浏览器操作仍觉得 Codex 里的 Astra 好使，triage incident 时 Opus 更主动〔2026-09-28-daily#7〕。
- **限时任务**：8 月一位面试官转述，一位候选人全程用 Cursor 的 Composer，模型弱一些但反馈快，效果比用 Claude Code + Opus 的候选人都好〔2026-08-08-daily#7〕。
- **核心任务别偷懒**：6 月一位群友说 Claude Code 以 session 太长为由回避核心任务，换 Codex 则「一点不偷懒」〔2026-06-25-daily#8〕。

### 主力更替

Claude Code 与 Codex 之间的迁移，跟着额度政策和底层模型走：

1. **7 月，Codex 额度宽**：Codex 临时取消 5 小时限制（Plus 8 月恢复〔2026-08-25-daily#5〕），又借用户数里程碑频繁全员重置〔2026-07-12-daily#2〕〔2026-07-15-daily#1〕；有群友为此把 GPT-5.6 接进 Claude Code〔2026-07-13-daily#9〕。
2. **9 月底，Astra 被嫌[降智]({{ '/wiki/model-regression/' | relative_url }})**：多位群友反映 Astra 降智，其中一位说个人号「被降麻了」；另一位的处方是「用 Opus 5.5」〔2026-09-28-daily#7〕。
3. **10 月初，体感和测算对上，一批人转投 Claude**：群里连续几天抱怨 Astra 费额度，随后转进群的测算称，同为 $200 档，Claude Code 一周的 API 等值约为 Codex 的 2 倍，日报说这印证了群里的体感；测算早于 12 月 GPT-6.3 Astra 上线〔2026-12-11-daily#1〕。一位群友宣布转投 Claude 20x，GPT 只留 $20 档画画，多位群友也做了同样选择〔2026-10-05-daily#3〕。
4. **10 月底至 11 月，没有一边倒**：Codex Pro 各档用量上限翻倍（$200 档是取消原定的下调）后，有人的结论仍是「不能退订 Claude」〔2026-10-29-daily#1〕；也有群友拿 Codex 当主力几个月，理由之一是 Pro 档没有 5 小时限制〔2026-11-16-daily#8〕。
5. **12 月下旬，又有人离开 Claude**：Claude 双倍额度期间，一位写 agent 代码的群友担心核心代码被它改坏，觉得 GPT-6.3 Astra 配 Neon 效果非常好；另一位宣布弃用 Claude，主力换成同一组合；还有一位认为它不知道什么时候就降智，排查成本太高，不值得用了〔2026-12-24-daily#1〕。日报只记了他们换的模型，没写用哪个工具。

迁移本身也有成本：12 月 20 日的日报里，一位 Claude 200 档用户说大量东西都在 Claude Code 里，很难迁；一位群友建议直接让 Codex 做迁移，另一位认为一开始就该把记忆和上下文放在各家 harness 之外〔2026-12-20-daily#6〕。

## 争议与分歧

### Claude Code 和 Codex 差多少

11 月中旬群里就此分成几派〔2026-11-16-daily#8〕。

- **认为差距大、Claude 好用的一方**：一位群友说 Claude 两三轮就能和仓库历史对齐，Astra 是「靠智商硬上」；另一位认为开发效率还是 Claude 高。
- **认为 Codex 够用的一方**：一位日常用 6.1 Sol high、审核和设计用 Astra；另一位说没有 5 小时限额是他最喜欢 Codex 的地方，并认为能自己定义什么是「好」的人用 Astra 更好。
- **认为差别不大的一方**：有群友说大部分工作已经智能溢出，另一位说这话至少说了三个月。

### agent 写的代码还要不要人验收

12 月 25 日，一位群友主张人的验收精力已成瓶颈，应该让 AI 主动报方案，人只做选择、看业务指标；反对的人不少，其中一位说放手不管会让代码腐化、后面的 token 消耗猛涨，他的办法是持续重构，让 review 变快〔2026-12-25-daily#2〕。review 的具体做法见 [代码审查]({{ '/wiki/code-review/' | relative_url }})。

### 订阅能不能拿去喂别的工具

订阅额度能不能用在别的工具上，三家态度不一，群里看法也不一。

| 事件 | 群里的反应 |
|---|---|
| 5 月 Anthropic 通知 `claude -p` 改用独立 credit，6 月 15 日取消〔2026-05-13-daily#2〕〔2026-06-15-daily#8〕 | 有群友认为订阅被当中转站，限制有道理；依赖 `-p` 编排的群友反对〔2026-06-14-daily#1〕 |
| 7 月有人把 GPT-5.6 接进 CC，OpenAI 的 Tibo 回帖「我们不挑 harness」〔2026-07-13-daily#9〕；Anthropic 订阅则不能走 OpenCode〔2026-07-15-daily#12〕 | 一位群友照配方跑通，动机是用 Codex 的额度〔2026-07-13-daily#9〕 |
| 11 月底 `agy` 的 `--agent` 按 4 倍扣额度，后称撤回；有人把订阅转成 API 被封〔2026-11-29-daily#3〕〔2026-11-30-daily#1〕 | 一位只通过 ACP 用 `agy`；另一位认为这是逼人用 Antigravity 本身〔2026-11-29-daily#3〕 |

工具层的封装问题另见 [Harness]({{ '/wiki/harness/' | relative_url }})。

### Copilot 和 Cursor 还值不值得用

- **不值、能绕就绕**：4 月 GitHub Copilot 宣布改按用量计费时，一位群友说若和 Codex 一样贵就选 Codex，另一位说何必用「阉割版」，直接用 Claude Code 和 Codex〔2026-04-27-daily#1〕；6 月一位说「VS 的 Copilot 就是个废物，戒了」〔2026-06-17-daily#16〕。7 月底也有群友纳闷现在还有什么场景需要 Cursor〔2026-07-29-daily#8〕。
- **问题在用法**：10 月一位群友用公司配的 Copilot 选 Astra max，提前交代障碍、把跑通的任务存成 job，用进了日常〔2026-10-13-daily#10〕；7 月另一位用个人的 Cursor 20 刀老 plan 跑 [Grok]({{ '/wiki/grok/' | relative_url }})，用到额定量的 20 多倍〔2026-07-29-daily#8〕。

## 格局变化

| 月份 | 主要变化 |
|---|---|
| 2026-04—05 | 4 月群友转发消息称 $20 Pro 对新用户移除 CC〔2026-04-21-daily#6〕，GitHub Copilot 宣布按用量计费〔2026-04-27-daily#1〕；5 月 Antigravity 2.0 和 `agy` 发布，宣布 Gemini CLI 6 月 18 日起对 Pro/Ultra 停服〔2026-05-19-daily#4〕 |
| 2026-06 | SpaceX 宣布收购 Cursor〔2026-06-16-daily#5〕；`claude -p` 订阅剥离在生效当天取消〔2026-06-15-daily#8〕 |
| 2026-07 | Codex 临时取消 5 小时限制并频繁重置〔2026-07-12-daily#2〕 |
| 2026-08 | Codex 改为付费重置，Plus 恢复 5 小时限制〔2026-08-18-daily#2〕〔2026-08-25-daily#5〕；据转述 OpenAI 将停止向 Cursor 供模型〔2026-08-29-daily#1〕 |
| 2026-09 | 微软发布 Copilot Code〔2026-09-25-daily#4〕；月底多位嫌 Astra 降智，有人改用 Opus 5.5〔2026-09-28-daily#7〕 |
| 2026-10 | 多位群友因额度耐用度从 Codex 转投 Claude〔2026-10-05-daily#3〕；Codex Pro 各档用量上限翻倍，$200 档不再下调〔2026-10-29-daily#1〕 |
| 2026-11 | Codex 宣布 12 月与 ChatGPT 额度合池〔2026-11-01-daily#2〕；`agy` 4 倍扣费风波、反代封号〔2026-11-29-daily#3〕〔2026-11-30-daily#1〕 |
| 2026-12 | Codex 上线 GPT-6.3 Astra，官方称同套餐可用量为 6.2 Astra 的 3 倍〔2026-12-11-daily#1〕；Claude 换代到 Opus 5.6，限时最高双倍用量〔2026-12-21-daily#1〕；24 日又有群友弃用 Claude〔2026-12-24-daily#1〕 |
