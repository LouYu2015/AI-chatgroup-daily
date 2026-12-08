---
layout: wiki
title: Cursor
wiki_id: cursor
kind: tool
updated: 2026-11-07
permalink: /wiki/cursor/
---

Cursor 是 AI 编程 IDE，除了接 Claude、GPT 等外部模型，也有自研的 Composer 系列模型。日报从 2026 年 4 月起提到它：4 月聊的是公司额度管控和 SpaceX/xAI 买收购权〔2026-04-15-daily#9〕〔2026-04-21-daily#5〕，5 月下旬是新发布的 Composer 2.5 和 Multitask Mode〔2026-05-18-daily#3〕〔2026-05-26-daily#4〕，7 月有几位群友在 Cursor 里用有补贴的 [Grok]({{ '/wiki/grok/' | relative_url }}) 和 GLM 5.2〔2026-07-08-daily#2〕〔2026-07-29-daily#8〕。6 月 SpaceX 宣布行使期权收购 Cursor〔2026-06-16-daily#5〕；8 月底据群友转述，[OpenAI]({{ '/wiki/openai/' | relative_url }}) 宣布将停止向 Cursor 提供模型〔2026-08-29-daily#1〕。截至 2026 年 11 月，群里对 Cursor 本身的新评价很少，最近一次讨论是用它的内置[生图]({{ '/wiki/image-generation/' | relative_url }})工具给网文配插图〔2026-11-07-daily#4〕。

| 项目 | 内容 |
|---|---|
| 归属 | 6 月 SpaceX 宣布行使期权、以全股票收购〔2026-06-16-daily#5〕；8 月报道称最快次周完成，品牌将逐步消失〔2026-08-07-daily#6〕 |
| 计费方式（7 月） | 据一位群友，plan 直接给 30 天额度，不设 5 小时/每周限额〔2026-07-11-daily#16〕〔2026-07-29-daily#8〕；grandfathered 老 plan 按 request 计〔2026-07-25-daily#9〕 |
| 群里怎么用 | 7 月有几位群友在里面跑 Grok、GLM 5.2〔2026-07-02-daily#13〕〔2026-07-08-daily#2〕；也有公司统一配发〔2026-04-15-daily#9〕 |
| 槽点举例 | 两位群友各怀疑过一次实际跑的模型不是标注的那个〔2026-05-11-daily#13〕〔2026-11-07-daily#4〕；8 月一位群友吐槽自定义 API 只对付费用户开放、不能和 plan 额度混用〔2026-08-28-daily#7〕 |
| 模型来源 | 据群友转述，OpenAI 定于 2026-11-12 停供，新模型（含 [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }})）不再提供；日报没有停供执行的后续〔2026-08-29-daily#1〕 |

## 当前评价

9 月到 11 月初群里只有一次围绕 Cursor 的使用讨论，谈不上有新的总体评价。7 月底已经有群友纳闷现在还有什么场景需要 Cursor〔2026-07-29-daily#8〕；8 月底的讨论集中在 OpenAI 断供和 API 接入限制〔2026-08-28-daily#7〕〔2026-08-29-daily#1〕。

- **内置生图（11 月）**：@稳重的海豚 用 Cursor 2.4 新增的 GenerateImage 工具给一部网文做网页配插图，觉得阅读体验「高了几十个档次」〔2026-11-07-daily#4〕。
- **生图额度低、质量存疑**：同一次使用里额度消耗小得出奇；changelog 写的是 Nano Banana Pro，他觉得「真用这个肯定爆了」，换到 agy 后出图质量明显更高；另一位群友猜背后是不按 token 计费的 diffusion 模型〔2026-11-07-daily#4〕。

## 模型与计费：各时期的评价

Cursor 里能选的模型和计费在半年里变化很大，评价要和时期、模型一起看。

| 时期 | 模型 | 计费/用量 | 群里的评价 |
|---|---|---|---|
| 4 月 | 公司版，模型未说明 | 一家公司每人每月 120 刀，超 200 刀要部长审批 | 一位群友吐槽这是把超额当滥用来管〔2026-04-15-daily#9〕 |
| 5 月中 | [Opus 4.7]({{ '/wiki/claude-opus/' | relative_url }}) | 一篇文章耗 2000 万 token | 质量速度都不像 Opus，模型自报「composer-2-fast 框架下的 Claude Opus 4.7」，他怀疑被「整了一个 composer 2」〔2026-05-11-daily#13〕 |
| 5 月下旬 | Composer 2.5 | 发布时宣布下周内 included usage 翻倍〔2026-05-18-daily#3〕 | 一位群友说比 2 好多了，不用再切 Claude〔2026-05-20-daily#9〕 |
| 7 月初 | GLM 5.2 | 同一位群友先说「有补贴的，可以烧」〔2026-07-02-daily#13〕，后又说要走额外 API cost，不像 Grok 走自带 usage〔2026-07-08-daily#2〕 | 一位群友说公司降额度后同事全转向 GLM〔2026-07-02-daily#13〕 |
| 7 月 | Grok 4.5 | 走自带 usage，「似乎有量大管饱的意思」 | 一位群友评「蛮丝滑」，与 GLM 5.2 一个级别〔2026-07-08-daily#2〕〔2026-07-11-daily#16〕 |
| 7 月 | Fable | 需额外批准 | 据一位群友说它无视 Cursor 的 privacy 设置、一定存对话，所以公司版基本没戏〔2026-07-07-daily#21〕 |

**Composer 2.5 的官方 benchmark**（5 月 18 日发布时）：Terminal-Bench 2.0 为 69.3%，Opus 4.7 为 69.4%，GPT-5.5 为 82.7%；CursorBench v3.1 为 63.2%，低于 Opus 4.7 的 64.8%〔2026-05-18-daily#3〕。

**Teams 套餐**（6 月 1 日的邮件）：7 月 1 日起每个 Teams seat（仍是 $40）多一个自有模型的独立用量池，新增 5 倍用量的 Premium seat（$120/seat），仪表盘可按模型查用量〔2026-06-01-daily#12〕。

## 典型用法

| 用法 | 做法 | 出处 |
|---|---|---|
| Multitask 并行开发 | @今天群内信息量极大 用 Composer 2.5 一小时并行合了 28 个 PR，从零做出一个 iOS [语音输入]({{ '/wiki/voice-input/' | relative_url }}) App，没有 merge conflict（5 月） | 〔2026-05-26-daily#4〕 |
| 对比模型 | 一位群友同一 prompt 对比 Composer 2.5 和 [Antigravity]({{ '/wiki/antigravity/' | relative_url }}) 里的 [Gemini 3.5]({{ '/wiki/gemini/' | relative_url }}) Flash：浏览做页面 Gemini 快但浅，模糊任务两者相当、Gemini 慢一倍（5 月） | 〔2026-05-20-daily#9〕 |
| 手机接 Cloud SDK | 一位群友把 Cursor Cloud SDK 封成 web server 接手机 App（5 月） | 〔2026-05-01-daily#3〕 |
| 网文配插图 | 用 GenerateImage 加风格锁、角色锁、参考图，一次一张（11 月） | 〔2026-11-07-daily#4〕 |

Composer 2.5 在对比里还有个插曲：它自己发现有个类似的历史项目，直接拿来用，测试者只好重跑一轮公平对比〔2026-05-20-daily#9〕。

## 争议与分歧

### 收购之后 Cursor 还剩什么

- **xAI 买的是数据**：4 月一位群友认为 xAI 主要想要 Cursor 的数据来做 Grok 的 coding agent〔2026-04-21-daily#5〕；8 月转来的报道也把 Cursor 的企业客户和真实编码数据列为估值支撑〔2026-08-07-daily#6〕。
- **新型收购模式**：4 月有群友把这种先买收购权、相当于「试用期」的做法看作继 Character AI 只挖核心团队之后的新模式，担心 startup 增值越来越难让员工受益〔2026-04-21-daily#5〕。
- **报道给出的动机**：Grok 在编程领域企业采用率仅 7%，Cursor 有 5 万家企业客户、百万付费用户〔2026-08-07-daily#6〕。
- **对用户的影响**：@沉稳的仓鼠 担心 Cursor coding plan 并入 Grok Build，独立的 coding plan 又少一个；当天日报还提到开发者社区担心 Cursor 失去模型中立性〔2026-08-07-daily#6〕。

### OpenAI 为什么断供

8 月 28 日一位群友转来小红书消息，称 OpenAI 终止与 Cursor 的合作〔2026-08-28-daily#7〕。次日 @天真的浣熊 补充始末：导火索是 SpaceX 收购 Cursor，OpenAI 通知 SpaceX 按合同允许的最长提前期于 11 月 12 日终止提供模型；据他转述，声明称基于 Musk 旗下公司违约的经验，无法确信 SpaceX 会在服务条款内使用其技术；Musk 随即在 X 上回怼〔2026-08-29-daily#1〕。前一天一位群友借这条消息吐槽 Cursor 的 API 限制：若开放自由接入第三方 API，应能吸引不少用户〔2026-08-28-daily#7〕。

## 实用技巧与坑

- **注意不同模型的 request 消耗（7 月）**：@今天群内信息量极大 用 Composer 2.5 每条消息 2 个 request，grok-4.5-high-fast 一条消息吃掉 154.1 个 request、3.8M token〔2026-07-25-daily#9〕。
- **升档按天退款（7 月）**：@沉稳的仓鼠 的 60 刀档约一天就用完 30 天额度（约 2B token），升 200 刀档时按天退了 50 多刀〔2026-07-11-daily#16〕。
- **老 plan 用 Grok 划算（7 月）**：@今天群内信息量极大 7 月 25 日说 grandfathered plan 用 Grok 也免费〔2026-07-25-daily#9〕；7 月 29 日他又说这个 20 刀老 plan 用 Grok 5 能用到额定量的 20 多倍，前一天任务跑到一半 credit 用完，Cursor 主动补了 20 刀〔2026-07-29-daily#8〕。
- **补贴有上限**：Cursor 按整月给额度，但被问到有没有 Codex、[Claude Code]({{ '/wiki/claude-code/' | relative_url }}) 那种几十倍补贴时，从对话看比不过当月补贴近百倍的 [Codex]({{ '/wiki/codex/' | relative_url }})〔2026-07-11-daily#16〕。
- **Multitask 入口**：Agent 模式下拉菜单里选 Multitask，prompt 不用特别改〔2026-05-26-daily#4〕。
- **怀疑路由时直接问**：5 月有群友追问模型 ID，得到「composer-2-fast 框架下的 Claude Opus 4.7」；另一位群友调侃「有没有可能这就是 Opus 4.7」，没有定论〔2026-05-11-daily#13〕。

## 大事记

| 月份 | 主要变化 |
|---|---|
| 2026-04 | SpaceX/xAI 花 $10B 买下一年内以 $60B 收购的权利〔2026-04-21-daily#5〕；Cursor 发 Agent [Harness]({{ '/wiki/harness/' | relative_url }}) 文章，一篇解读文章认为暗线是 evaluation-first〔2026-04-30-daily#4〕 |
| 2026-05 | Composer 2.5 发布〔2026-05-18-daily#3〕；推出 Multitask Mode〔2026-05-26-daily#4〕 |
| 2026-06 | SpaceX 宣布行使期权收购 Cursor，双方联合训练的模型将同时在 Cursor 和 Grok Build 发布〔2026-06-16-daily#5〕 |
| 2026-07 | 新增 [GLM 5.2]({{ '/wiki/glm/' | relative_url }})〔2026-07-02-daily#13〕；jenny wen 离开 [Anthropic]({{ '/wiki/anthropic/' | relative_url }})， 出任 Cursor 设计负责人〔2026-07-13-daily#5〕 |
| 2026-08 | 报道称收购金额 600 亿美元、最快次周完成，Cursor 将并入 SpaceX AI〔2026-08-07-daily#6〕；有群友分析其桌面 agent 的动态工具只给一行提示、用时再拉完整 schema，以免 KV cache 失效〔2026-08-27-daily#6〕；据群友转述，OpenAI 定于 11 月 12 日停供〔2026-08-29-daily#1〕 |
| 2026-11 | Cursor 2.4 的 GenerateImage 被拿来给网文配图〔2026-11-07-daily#4〕 |
