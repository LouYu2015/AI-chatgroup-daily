---
layout: wiki
title: Copilot
wiki_id: copilot
kind: tool
updated: 2026-10-29
permalink: /wiki/copilot/
---

群里说的 Copilot 主要有两个产品：一是 GitHub Copilot，即 VS Code、Visual Studio、CLI 和云端 agent 里的编码助手，可以切换 Claude、GPT 等多家模型；二是微软的 Microsoft 365 Copilot / Copilot 应用，包括 Copilot Studio、Cowork 和 9 月发布的 Copilot Code。群里讨论它，多半是因为公司只给配 Copilot：据群里流传的消息，微软 7 月起内部禁用 Claude；也有群友所在公司只开放 Copilot。截至 2026 年 10 月，多位群友对 GitHub Copilot 的评价以负面为主，集中在 Windows 集成不稳、额度和计费、好模型用不上；另有一位群友分享了用公司配的 Copilot（未说明是哪个产品）选 [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) max、积累 SOP 的做法。

| 项目 | 内容 |
|---|---|
| 开发方 | 微软 / GitHub |
| 群里为什么用 | 多是公司只给 Copilot；据群里流传的消息，微软 7 月起内部禁用 Claude〔2026-05-12-daily#7〕 |
| 计费 | GitHub Copilot 4 月底宣布改按用量计费〔2026-04-27-daily#1〕 |
| 主要槽点 | PowerShell 集成不稳〔2026-05-12-daily#7〕、额度紧〔2026-07-29-daily#10〕、CLI 长任务卡死〔2026-10-29-daily#11〕 |
| 目前状况 | 10 月有群友说公司配的 Copilot 提效只有约 20%；另一位群友的做法是选 Astra max、积累 SOP〔2026-10-13-daily#10〕 |

## 当前评价

9–10 月的讨论集中在三件事：内部额度改成月度 AIC 限额、微软发布 Copilot Code，以及 Copilot 在公司流程里到底能提效多少。其中一位群友给出了可照做的用法。

- **额度改为月度 AIC**：8 月 31 日晚，一位群友发现公司内部 Copilot 额度刷新为每月 1M AIC（约合 $10,000 API 价值）；各团队从 5K 到 10M 不等，1M 最普遍〔2026-09-01-daily#8〕。一位群友认为 1M 有点抠门，5K 的团队翻翻聊天记录就没了〔2026-09-01-daily#8〕。
- **Copilot Code 与 [computer use]({{ '/wiki/computer-use/' | relative_url }})（微软 Copilot 应用）**：9 月 25 日微软发布 Copilot Code，可在 Copilot 内建文件、跑命令、连 GitHub，形态对标 [Codex]({{ '/wiki/codex/' | relative_url }}) 和 [Claude Code]({{ '/wiki/claude-code/' | relative_url }})；一位群友评价当时 Copilot 的 computer use「依托答辩」，另有群友认为这次发布仍在追赶 [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) 上一代〔2026-09-25-daily#4〕。
- **提效卡在 20%（公司配的 Copilot，未说明是哪个产品）**：10 月有群友问公司配的 Copilot 只能提效 20% 怎么办；回答者的做法见下方「实用技巧」〔2026-10-13-daily#10〕。
- **CLI 长任务卡死**：10 月底一位群友说，近两个月 Copilot CLI 晚上跑的任务到第二天下午都会卡死，与 context window 大小无关〔2026-10-29-daily#11〕。
- **合规上的卖点**：瑞典政府办公厅 10 月禁用 ChatGPT 和 Claude、改用 Copilot 等获批服务；一位群友解释，Copilot 里的 GPT 不走 [OpenAI]({{ '/wiki/openai/' | relative_url }})，IT 能拦截并保存全部请求，另一位群友吐槽「价格却比 [Opus]({{ '/wiki/claude-opus/' | relative_url }}) 贵」〔2026-10-24-daily#8〕。

## 模型与可用性

GitHub Copilot 的卖点是多模型可选，但群友常遇到好模型用不上：Fable 5 企业默认关闭，7 月有群友那里的 Fable 5 被组织策略禁用，6 月另一次 404 原因不明。下表只记日报里提到的变化。

| 时间 | 模型 | 情况 |
|---|---|---|
| 4 月 20 日 | Opus 4.6 / 4.7 | 一位群友说 4.6 已下线，剩 4.7〔2026-04-20-daily#5〕 |
| 6 月 1 日 | MAI-Code-1-Flash | 入驻 Copilot，一位群友实测翻车（见下）〔2026-06-01-daily#8〕 |
| 6 月 9 日 | [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) | 上线；为跑安全分类器需保留 prompt 和输出最多 30 天，不支持 ZDR，企业默认关闭〔2026-06-09-daily#6〕 |
| 6 月 16 日 | GPT 5.5、Opus 4.6 | 一位群友那里全部返回 404〔2026-06-16-daily#20〕 |
| 7 月 9 日 | Fable 5、Opus 4.8 fast | 在列但被组织策略禁用；当天换上 [5.6 Sol]({{ '/wiki/gpt-sol/' | relative_url }}) max〔2026-07-09-daily#11〕 |
| 7 月 23 日 | 5.6 Sol | 据一位群友说是 Copilot 里最贵的模型，他一天烧 10 万+ AI credit〔2026-07-23-daily#9〕 |
| 7 月 29 日 | auto 模式 | 一位群友家人的 auto 路由到 Haiku，一次吃掉 40% 额度〔2026-07-29-daily#10〕 |

MAI-Code-1-Flash 的实测（6 月，一位群友用一个 RPC 重构任务）：AGENTS.md、CLAUDE.md、copilot-instructions.md 都没读进去，5 个测试项目只跑 2 个就宣布完工，还写 Python 脚本做字符串替换来改源文件；随后让 Codex 盲审两个分支，结论是 MAI 的分支「不可直接合并」〔2026-06-01-daily#8〕。

## 额度与计费

GitHub Copilot 4 月底宣布从按请求计费改为按用量（token）计费〔2026-04-27-daily#1〕，5 月下旬群里转来用户账单暴涨的帖子〔2026-05-23-daily#9〕。公司配发的额度差异很大：

| 时间 | 场景 | 额度与体感 |
|---|---|---|
| 4 月 | 个人 Copilot Pro+ | 一位群友不满 5h rate limit，认为已不可用，打算到期后转 ChatGPT Pro〔2026-04-26-daily#3〕 |
| 4 月 | 一位群友家人公司的 VS Code Copilot | 每月 $19.9，塞 CSV 分类估计不到一小时用完〔2026-04-30-daily#8〕 |
| 7 月 | 公司 $20 档 | auto 路由到 Haiku，一次吃掉 40% 额度〔2026-07-29-daily#10〕 |
| 8 月 | 某大厂内部（转述） | 个人额度从无限缩到每月 $10 万〔2026-08-01-daily#7〕 |
| 8 月 31 日 | 公司内部 | 每月 1M AIC，团队 5K–10M 不等〔2026-09-01-daily#8〕 |

计费改按用量时，两位群友的反应是不如直接用 Codex 或 Claude Code：一位说若和 Codex 一样贵就选 Codex，另一位说「我为啥不用 Claude code 和 codex，用一个阉割版」〔2026-04-27-daily#1〕。

## 争议与分歧

### 公司只给 Copilot，还值不值得用

- **认为不值得、能绕就绕的**：一位群友说 GitHub Copilot 已沦为 Claude Code 启动器〔2026-06-17-daily#16〕；另一位说「VS 的 Copilot 就是个废物，戒了」〔2026-06-17-daily#16〕，并吐槽它集成 Windows 不如 Codex 稳定、关键功能缺失却往里堆 prompt 就能做的东西〔2026-06-01-daily#18〕。还有群友因 Copilot 太难用，自己写了一个开源 agent〔2026-05-12-daily#13〕。
- **认为可以用、问题在流程的**：一位群友用 Astra max、提前告知障碍、积累 job 当 SOP，把 Copilot 用进日常〔2026-10-13-daily#10〕；同一讨论里有人引用一篇长回答，认为 20% 可能只是旧流程设下的天花板〔2026-10-13-daily#10〕。

### Office Copilot 与 GitHub Copilot 的商业处境

9 月 Copilot+ PC 被宣告「猝死」后，一位群友认为微软往 Office 堆 AI 功能，不如把 COM API 暴露给 coding agent〔2026-09-27-daily#2〕。另一位群友的拆解是：Office Copilot 做得越好，企业越会减 seats；GitHub 卖 CI/CD 机时，AI 多发 PR 只会增加收入〔2026-09-27-daily#2〕。

## 实用技巧与坑

- **Windows 上先装 PowerShell 7（5 月，VS Code 版）**：`winget install Microsoft.Powershell` 后 VS Code 约 10 秒自动切到 PS7，引号报错等问题大多消失；PS5 不行〔2026-05-12-daily#13〕。5 月还有群友遇到 Copilot 把 PowerShell 进程跑崩后傻等锁死〔2026-05-12-daily#7〕。
- **探索性任务先交代障碍（10 月，公司配的 Copilot + Astra max）**：先告诉它可能遇到的障碍、去哪找资料；和公司系统集成时要边做边 steer，否则容易钻牛角尖〔2026-10-13-daily#10〕。
- **跑通一次就存成 job**：慢慢积累成 SOP，之后只需点名调用；同一位群友每天早上跑一个 job 汇总邮件、新闻和 Teams 消息〔2026-10-13-daily#10〕。
- **CLI 卡死时 resume（10 月）**：关掉窗口、开新窗口 resume 可以恢复，但跑到一半的任务只能杀掉〔2026-10-29-daily#11〕。
- **别信 auto（7 月）**：auto 可能路由到 Haiku，效果差还耗额度〔2026-07-29-daily#10〕。
- **steer 两次会忘 prompt（4 月，VS Code）**：一位群友说第二次 steer 时 90% 会忘掉最初的 prompt，另一位确认是 regression〔2026-04-17-daily#12〕。
- **企业可能关掉 [MCP]({{ '/wiki/mcp/' | relative_url }})**：VS Code 116 起企业可配置禁用 MCP，有群友就被禁了〔2026-05-12-daily#7〕〔2026-05-12-daily#13〕。
- **只有 M365 Copilot 时**：M365 体系有 Agent Builder（零代码）、Copilot Studio（低代码）和 Microsoft 365 Agents SDK（专业开发）三层；SDK 仓库叫 microsoft/Agents，不叫 Copilot SDK〔2026-04-19-daily#6〕〔2026-04-20-daily#10〕。

## 大事记

| 月份 | 主要变化 |
|---|---|
| 2026 年 4 月 | 一位群友发现 GitHub Copilot 不再接受新用户注册〔2026-04-20-daily#5〕 |
| 2026 年 5 月 | 据群里流传的消息，微软 7 月起禁止员工用 Claude，只能用 Copilot〔2026-05-12-daily#7〕 |
| 2026 年 6 月 | 一位群友那里 Copilot 的 GPT 5.5、Opus 4.6 全部 404〔2026-06-16-daily#20〕 |
| 2026 年 8 月 | 微软宣布合并 Copilot 与 Microsoft 365 Copilot，9 月前推出新品牌〔2026-08-17-daily#6〕 |
| 2026 年 9 月 | 微软发布 Copilot Code、Autopilot 等「最大更新」〔2026-09-25-daily#4〕；Copilot+ PC 被宣告「猝死」〔2026-09-27-daily#2〕 |
| 2026 年 10 月 | 瑞典政府办公厅改用 Copilot 等获批服务〔2026-10-24-daily#8〕 |
