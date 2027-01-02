---
layout: wiki
title: 老鸭汤
wiki_id: lao-ya-tang
kind: tool
updated: 2027-01-01
permalink: /wiki/lao-ya-tang/
---

「老鸭汤」是群里对群友鸭哥的开源项目 [context-infrastructure](https://github.com/grapeot/context-infrastructure) 的叫法：一个大文件夹，放着必读文件、[skill]({{ '/wiki/skill/' | relative_url }}) 体系和工具，配合定时任务更新记忆，所有项目都从这里开始〔2026-10-24-daily#1〕。它是 [Context Infrastructure]({{ '/wiki/context-infrastructure/' | relative_url }}) 理念的一个具体实现，不绑定某个模型或 [harness]({{ '/wiki/harness/' | relative_url }})，[OpenCode]({{ '/wiki/opencode/' | relative_url }})、[Claude Code]({{ '/wiki/claude-code/' | relative_url }})、[Codex]({{ '/wiki/codex/' | relative_url }}) 都能接〔2026-05-08-daily#4〕〔2026-06-08-daily#1〕〔2026-06-17-daily#10〕。群友说「炖」「煲」老鸭汤〔2026-06-15-daily#4〕〔2026-08-09-daily#3〕〔2026-09-11-daily#12〕，把吸收别人的内容、按自己情况重做一版叫「蒸馏」〔2026-05-07-daily#3〕〔2026-05-08-daily#12〕。烧 token 是 5 月以来一直有的抱怨〔2026-05-04-daily#8〕〔2026-09-14-daily#17〕；2026 年 11 月仍有群友把所有项目都放在它下面，也有人觉得它太重、启动慢，只适合派任务而不适合随口提问〔2026-11-09-daily#6〕〔2026-11-13-daily#10〕。12 月有群友故意不接老鸭汤跑 Codex，结果明显变差〔2026-12-19-daily#4〕。12 月底作者说 infra 本身没动，主要是各种 skill 在升级〔2026-12-29-daily#7〕。

| 项目 | 内容 |
|---|---|
| 作者 | 群友鸭哥，仓库 grapeot/context-infrastructure；skill 另有独立仓库按需装（2026 年 5 月十几个，12 月底展示页列出 43 个）〔2026-05-25-daily#4〕〔2026-12-29-daily#7〕 |
| 怎么上手 | 把仓库地址丢给 Codex / Claude Code，让它在本地带你配；或在 OpenCode 里直接试〔2026-06-08-daily#1〕 |
| 群里拿它做什么 | 调研写作、出报告、跑定时任务、个人秘书、团队知识库，见下方用法表 |
| 主要槽点 | 烧 token〔2026-05-04-daily#8〕〔2026-08-09-daily#3〕〔2026-09-14-daily#17〕；加载慢〔2026-11-09-daily#6〕；需要驾驭能力〔2026-07-26-daily#8〕；个人色彩重，照搬用不了〔2026-05-08-daily#12〕 |
| 目前状况 | 12 月底作者说 infra 本身没动，主要在升级 skill〔2026-12-29-daily#7〕；11 月 @稳重的海豚 嫌自己那锅的加载包太大〔2026-11-13-daily#10〕，12 月清理后自测 context 和轮数下降、效果没变〔2026-12-21-daily#6〕；@80-HD 认为有它换模型几乎不用迁移，代价是加载慢〔2026-12-20-daily#6〕 |

## 当前评价

10–11 月的讨论集中在三件事：它太重、云端 agent 接不上它、要不要再加一个常驻的「秘书」。12 月又多了四个话题：不接老鸭汤的对照、换模型时的迁移、做成可安装的工具、怎么跟上作者的更新。

- **太重，只适合任务**：@坦荡的灰熊 和 @80-HD 都觉得加载老鸭汤让启动变慢；@冷静的麋鹿 认为它适合任务、不适合普通提问，@80-HD 只拿它异步派活，快问快答改用 [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) Instant〔2026-11-09-daily#6〕。@稳重的海豚 晒出自己那锅的完整加载包（含他的记忆层和 AGENTS.md）77.7 KB、约 1.9 万 token，结论是「太大了」〔2026-11-13-daily#10〕。
- **云端产品怎么接**：10 月 @冷静的麋鹿 因 [Grok]({{ '/wiki/grok/' | relative_url }}) Bot 接不上老鸭汤的记忆和 skill 弃用过它〔2026-10-24-daily#1〕；11 月他改用 Grok Bot 当秘书，让它建的 agent 关联电脑端客户端、加载老鸭汤干活〔2026-11-09-daily#5〕。dots 开的云端 session 加载不了老鸭汤，有群友说可以让 dot 读电脑上的老鸭汤，只是不如从 agents.md 自动进入方便；@80-HD 不愿把「鸭汤」交给 dots 或 Muse〔2026-11-10-daily#5〕。
- **从被动到主动**：@80-HD 认为老鸭汤缺一个常驻进程主动提醒，10 月下旬给自己的老鸭汤做出了秘书 App，能看到它开的 session 并接管〔2026-10-24-daily#2〕〔2026-10-26-daily#3〕。
- **思路被追上**：Matt Pocock 11 月分享的 home repo 做法（skill 和 wiki 放一个仓库、agent 在这里启动），@80-HD 的评价是终于赶上了一年前的老鸭汤〔2026-11-11-daily#10〕。
- **没汤对照**：12 月 @稳重的海豚 故意在一台没接老鸭汤的机器上让 Codex（6.3 Astra）整理项目准备发布，它写 CLI 交出 pyz 包、更新文档不读他写好的规则，「早上起来骂了它一早上」；他的结论是这套系统好用不是因为架构，而是因为有老鸭汤〔2026-12-19-daily#4〕。他的老鸭汤放在 GitHub 上，接入方式是 Drive 加 FUSE 挂载，或本地存放加 GitHub 备份〔2026-12-19-daily#4〕。
- **换模型不用迁移**：12 月有群友说迁出 Claude Code 很难，@淡定的喜鹊 认为 memory 和 context 一开始就该放在各家 harness 之外；@80-HD 说老鸭汤就能做到，「几乎不需要 migrate」，缺点是有些 skill 比原生的慢、加载也慢〔2026-12-20-daily#6〕。@蓝色大肥虞 的另一条路是干脆关掉 memory、要求所有东西都 git commit〔2026-12-20-daily#6〕。
- **做成可安装的工具**：12 月下旬有群友把自己那锅老鸭汤做成单独的工具发布（不是 context-infrastructure 的新版本），项目记忆只整理、压缩一次，存成精简笔记，原文保留，需要细节再回查〔2026-12-22-daily#3〕。项目方自测 BEAM-128K 的 80 题（两边都用 Opus 5.5），对照组是 Claude Code 加全部原文：每次作答的平均 token 从约 21.6 万降到约 3.9 万，少八成多，平均分 79.86% 对 78.28%。这个 token 数不含建库和整理，发布者说算进整理成本后用量约为对照组的一半〔2026-12-22-daily#3〕。
- **更新在 skill，不在 infra**：12 月底有群友问最近有没有升级，作者答 infra 本身没动，主要是各种 skill 在升级。两位群友的追更做法不同：@冷静的麋鹿 每隔十天半个月去原版里找一次新东西；@认真的荷兰猪 专门开了一个 thread，每天检查作者所有公开仓库的新提交和发布〔2026-12-29-daily#7〕。

## 它由什么组成

一位群友对它的一句话概括是：「一切都是文件，搜索文件来获取知识，迭代文件来帮助未来的 AI。」〔2026-09-16-daily#1〕

| 部分 | 作用 | 出处 |
|---|---|---|
| 必读文件 | 要求先读的几个文件，如 SOUL.md、USER.md、WORKSPACE.md | 〔2026-06-05-daily#6〕〔2026-06-15-daily#14〕 |
| skills | 主仓库只带 starter set，其余是独立仓库按需装 | 〔2026-05-25-daily#4〕 |
| axioms / observations | 单次经验先记 observation，跨三次情境才升为公理 | 〔2026-08-09-daily#5〕 |
| facts | 7 月起让 AI 从本地约两万个 session 里标注客观事实 | 〔2026-07-11-daily#15〕 |
| 定时任务 | ai_heartbeat 自动沉淀；后台进程管理器发每日简报 | 〔2026-09-11-daily#12〕〔2026-10-24-daily#2〕 |
| 会话导出 | AI Export Skill 把各工具的对话导出成 MD | 〔2026-09-05-daily#10〕 |

7 月起的目标架构是「三足鼎立」：skills 复用技能、axioms 复用主观观点、facts 复用客观事实〔2026-07-11-daily#15〕。9 月有群友说，即使什么都不做，只配好 session export 和 semantic search 两个 skill，以前的会话就能被调出来〔2026-09-16-daily#1〕。

几份常被群友引用的 skill 文档：[图片生成](https://github.com/grapeot/context-infrastructure/blob/main/rules/skills/generate_image.md)（[Gemini]({{ '/wiki/gemini/' | relative_url }}) 和 GPT-Image-2 双后端）〔2026-05-07-daily#3〕、[PDF 转 Markdown](https://github.com/grapeot/context-infrastructure/blob/main/rules/skills/bestpractice_pdf_to_markdown.md)〔2026-06-05-daily#11〕、[并行 Subagent](https://github.com/grapeot/context-infrastructure/blob/main/rules/skills/workflow_parallel_subagents.md)〔2026-06-08-daily#1〕、[内部写作规范](https://github.com/grapeot/context-infrastructure/blob/main/rules/skills/workflow_internal_writing.md)〔2026-06-13-daily#3〕。6 月上线的 [skill 目录网站](https://grapeot.github.io/skills/index_zh.html)收录的 skill 不全〔2026-06-27-daily#5〕〔2026-12-29-daily#7〕。

## 怎么搭、怎么用

结论：原版带着很强的个人色彩。@80-HD 的说法是原版「只是个例子」，自己的汤还是自己炖〔2026-09-11-daily#12〕；@认真的荷兰猪 拿别人的老鸭汤 skill 来用后，也「开始理解为什么应该蒸馏自己」〔2026-05-13-daily#7〕。

- **安装**：把 GitHub 地址直接发给 agent。一位群友的建议是「试用的话就 OpenCode 里面，把这个网址发过去……真的用的话，Codex、Claude Code 都行，叫他在本地带着你配置整个 repo」〔2026-06-08-daily#1〕。私有数据和 API key 放本地 overlay，不进公开仓库〔2026-05-25-daily#4〕。
- **入门读物**：@80-HD 推荐的两篇入门文章《[Stop Using ChatGPT](https://yage.ai/stop-using-chatgpt.html)》和《[Skill First](https://yage.ai/skill-first.html)》，再让 Claude Code 或 Codex 帮你拆解仓库〔2026-06-24-daily#6〕。
- **怎么蒸**：直接搬用不了，因为很多内容带着原作者的个人色彩；@80-HD 的建议是去问原始老鸭汤是怎么更新的，再让 AI 帮自己做个计划一点点蒸〔2026-05-08-daily#12〕。
- **沉淀节奏**：@冷静的麋鹿 每天做 session 级沉淀、每周做反思蒸馏，觉得输出「味儿越来越正」〔2026-05-04-daily#2〕。
- **用说的，不用命令**：@80-HD 认为用 slash command 触发沉淀「很不老鸭汤」，直接说「把当前 session 沉淀一下」，任何 harness 都能用〔2026-09-11-daily#12〕。
- **接不同 agent**：老鸭汤与具体 LLM 和 harness 相对独立，用群里的话说「主要就是一坨 MD 文件和 CLI，只要把工作目录指向老鸭汤的目录就可以了」；其中的 multi-agent skill 按任务推荐模型，写作给 [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) / Gemini / [GLM]({{ '/wiki/glm/' | relative_url }})，隐私相关的健康分析优先给本地 Ollama〔2026-06-17-daily#10〕。
- **给非技术用户**：同一 GitHub 账号下开源了 [opencode-private-host](https://github.com/grapeot/opencode-private-host)，多用户 OpenCode 跑在自己的 VPS 上，配 iOS 客户端，非技术用户填 IP 和端口就能连〔2026-06-24-daily#6〕〔2026-07-26-daily#8〕。

## 群友的改造与组合

| 做法 | 内容 | 出处 |
|---|---|---|
| 和 Hermes 合并 | 一位群友合并后不知道怎么用，得到的建议是「变成你用 AI 的唯一入口」 | 〔2026-04-25-daily#8〕 |
| OpenCode + 多模型 | 一位群友在 OpenCode 里开 subagent 挂 DeepSeek、GLM、Gemini、GPT 让它们吵 | 〔2026-06-08-daily#1〕 |
| 口述写作 | OpenCode iOS 客户端 + AgentHub + 写作 skill，口述十分钟出带调研的随笔 | 〔2026-05-08-daily#12〕 |
| 汇入 monorepo | 把各 provider 的 memory 用 reverse symlink 汇进 monorepo，定期清理 | 〔2026-06-17-daily#10〕 |
| 放进 GitHub monorepo | ChatGPT Deep Research、网页版 6 Pro 可直接读仓库 | 〔2026-05-12-daily#4〕〔2026-09-07-daily#3〕 |
| 群鸭 | @敏锐的海狸：老鸭汤只管管理哲学，新记忆落到各项目 design doc；@稳重的海豚 听后改口：每个长程 agent 自带一锅 | 〔2026-07-19-daily#11〕 |
| 接外部连接器 | 把 WorkBuddy 的连接器摘进老鸭汤，用现成 CLI | 〔2026-07-23-daily#11〕 |
| 开发专用简化版 | 每天回顾 session，按 DAG 重组 context，冷启动更快 | 〔2026-11-10-daily#8〕 |
| 简易老鸭汤 | @80-HD：在 Claude 或 Codex 原生 app 里让新 session 干活、做完回报，派活 session 只管调度，结果沉淀进一个 git repo | 〔2026-12-14-daily#9〕 |

用法举例（各一位群友）：把 Garmin 健康数据和日历灌进去做压力分析〔2026-06-14-daily#6〕；把房源链接丢给它，它自己找图、写个看图网页〔2026-08-01-daily#14〕；每天让它从新闻里筛几条并点评为什么值得读〔2026-07-22-daily#4〕；把 Codex 代上培训课的流程蒸成 skill〔2026-09-12-daily#14〕。

## 不同模型读不读老鸭汤

同一锅汤，换模型效果差很多。下表按时间排，后面的观察不一定推翻前面的。

| 时间 | 模型 | 观察 |
|---|---|---|
| 5 月初 | DeepSeek | 有群友：OpenCode 和 Claude Code 间切换没问题，唯独 DeepSeek 不读指定文件〔2026-05-08-daily#4〕 |
| 5 月初 | DeepSeek V4 Flash / Pro | @冷静的麋鹿：Flash 照做，Pro 懒得读〔2026-05-08-daily#4〕 |
| 6 月初 | 多家对比 | @冷静的麋鹿 六七次测试：[Opus]({{ '/wiki/claude-opus/' | relative_url }})、GPT 几乎全遵循；V4 Pro 每次读完五个必读文件；V4 Flash 偶尔不稳〔2026-06-05-daily#6〕 |
| 6 月中 | DeepSeek | 读完 SOUL.md 等六个文件后被内容风控拦截，要改文件名〔2026-06-15-daily#14〕 |
| 6 月 | Opus 4.8 | 以前主动读老鸭汤和自定义 skill，现在要提醒〔2026-06-10-daily#12〕 |
| 7 月 | GLM-5.2 | 不展开 agents.md 里的文件路径引用，GPT 会读〔2026-07-07-daily#20〕 |
| 7 月 | 5.6、Fable | 太自信，直接改老鸭汤的 skill 和脚本；之前 5.5 和 Opus 至少会问一嘴〔2026-07-28-daily#10〕 |
| 8 月 | Opus 5 | 有群友的老鸭汤配置文件被它自行删除〔2026-08-21-daily#11〕 |
| 8 月底 | Claude | @80-HD：「根本不读」，「一骂就是对不起我忘读了」〔2026-08-22-daily#3〕〔2026-08-31-daily#6〕 |
| 12 月 | GPT-6.3 Astra | @稳重的海豚 在老鸭汤、rule 和指令里都写过不要的测试，它照样加，自称「自己觉得需要」〔2026-12-20-daily#3〕 |

另有一位群友 6 月推荐把整个老鸭汤当上下文丢给 Gemini 3.5 Flash，说反应很快〔2026-06-02-daily#7〕。

## 争议与分歧

### 烧 token 和体积

- **代价实测**：有群友说 infra 完善后迭代越来越快，「当然烧 token 也越来越快」〔2026-05-04-daily#8〕；用 GLM 煲几轮就烧完周额度，换 Flash 几乎没动〔2026-08-09-daily#3〕；一小时老鸭汤流程用光了剩下 20% 的 [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) 额度〔2026-09-14-daily#17〕。
- **适配也烧**：2027 年 1 月初 @机智的水獭 让 agent 把 Orca、老鸭汤和另一套[多 agent]({{ '/wiki/multi-agent/' | relative_url }}) 系统适配到一起，额度全部烧干，主要花在试几种组合再跑 eval 上〔2027-01-01-daily#5〕。
- **瘦身**：7 月有群友按 [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) 的 Claude 5 [上下文工程]({{ '/wiki/context-engineering/' | relative_url }})文章清理，把每个 session 自动加载的内容从 30k 降到 10k token，「就是不知道会不会变难用」〔2026-07-29-daily#12〕。12 月 @稳重的海豚 发现自己那锅用久了积累大量无效上下文，清理后跑 benchmark，context 和轮数降了 30%–40%，performance 没变，他建议定期清理〔2026-12-21-daily#6〕。

### 能不能分享、能不能给团队用

- **难分享的一方**：@洒脱的仓鼠 的比喻是 Hermes 是「成品玩具车带说明书」，老鸭汤是「称了几斤乐高给你然后送了本秘笈」〔2026-04-25-daily#8〕；有群友推荐给同事，对方用不了〔2026-05-08-daily#12〕。@80-HD 说用老鸭汤「需要一定驾驭能力」，被人问起就推荐 Codex〔2026-07-26-daily#8〕。
- **能互相偷师的一方**：有群友认为价值在社群效应，改一下 skill 就能把别人的经验植入自己的体系〔2026-09-16-daily#1〕。
- **团队版**：有群友主张团队老鸭汤是让组员发现、分享各自 skill 的 marketplace，不必通用，适配交给 AI〔2026-06-23-daily#3〕；有群友在公司内网搭了团队版，被比作「半个 [FDE]({{ '/wiki/fde/' | relative_url }})」〔2026-07-25-daily#14〕。@80-HD 试过给团队引入，发现需要全队认知一致，最后还是自己干效率高〔2026-08-31-daily#4〕。
- **个人汤还是公司汤**：@我要成为灵能高手 认为「带着自己的老鸭汤去公司上班」是无稽之谈，公司必须有自己的 memory；@冷静的麋鹿 同意个人和组织各有各的老鸭汤〔2026-06-15-daily#5〕。

### 汤越浓越好吗

- **上下文主权**：一位群友提醒，不分权重地往里装，最后会变成「更综合我看过的一切的鸭汤」，而不是「更懂我的鸭汤」；他主张按信息与本人的归属程度给内容分层，AI 生成的内容混进长期记忆会反复污染后续输出〔2026-05-10-daily#3〕。
- **放大器**：9 月讨论「普通人沉淀会不会拉低水平」，@冷静的麋鹿 认为它会让厉害的人更厉害、有执念的人强化偏差；@坦荡的灰熊 认为「肯定会拉低大模型的水平」〔2026-09-16-daily#1〕。
- **混领域还是分层**：@坦荡的灰熊 想复用技术细节，和老鸭汤跨域打通的思路冲突；折中是技术细节放项目级文件，全局只留公理〔2026-09-16-daily#1〕。11 月他仍认为老鸭汤鼓励混领域，不适合边界精密的项目开发，@80-HD 同意〔2026-11-10-daily#8〕。
- **自动记忆**：有群友说自动更新 memory 不特别有用，后来只在需要时让 AI 更新；@开朗的企鹅 和 @80-HD 觉得每天的 observation 最有用〔2026-07-26-daily#8〕。

## 实用技巧与坑

- **入口文件按 runtime 分两套**：5 月多人的做法是 AGENTS.md 给 [Cursor]({{ '/wiki/cursor/' | relative_url }})/OpenCode/Codex，CLAUDE.md 给 Claude Code〔2026-05-08-daily#4〕；9 月 Claude Code 支持读 AGENTS.md 后，有群友说「终于可以把老鸭汤里面的两份文件扔掉一个了」〔2026-09-19-daily#4〕；11 月有群友提醒，删掉 CLAUDE.md 后 Claude Code 有时也不读 AGENTS.md〔2026-11-17-daily#8〕，稳妥写法见 [上下文工程]({{ '/wiki/context-engineering/' | relative_url }})。
- **别全靠 symlink 和 @ 引用**：部分 harness 不展开 @ 引用〔2026-09-19-daily#4〕。
- **用聊天记录驱动更新**：有群友让 AI 扫最近半年一两万个 session，判断哪些 skill、公理、优先级要改，「抓大放小」〔2026-09-06-daily#5〕；据介绍，老鸭汤的写作 skill 也是让 AI 读几千条历史纠正总结出来的〔2026-09-05-daily#10〕。
- **从 session 里找规律**：@80-HD 认为跑坏的 session 最有价值，但需要人工蒸；另一位群友主张自动化：单个 session 大都是噪音，要先把 session 存档、建索引，再让 AI 批量找 consistent failure pattern、看用户怎么纠正〔2026-07-23-daily#16〕。
- **给强模型加边界约束**：模型会直接改汤，多台电脑共用时会让其他机器的自动化漂移；@冷静的麋鹿 的结论是路径指引可以减、边界约束要加〔2026-07-28-daily#10〕。
- **清理 agent 乱写的 skill**：agent 会把 skill 写进 Codex 或 OpenCode 自带的 `skills/` 目录〔2026-11-09-daily#6〕。
- **只让模型给 options 和分析**：@稳重的海豚 在老鸭汤里压住了 GPT 替人缩小选择空间的倾向（12 月）〔2026-12-20-daily#3〕。
- **定期检查汤本身**：@80-HD 有时遮住老鸭汤再跑一遍，看它是不是屏蔽了有用的东西；@敏锐的海狸 每周复盘一次 Astra 为什么不听话，再决定给老鸭汤「兑水或加盐加糖」（12 月）〔2026-12-20-daily#3〕。
- **每个项目一个 agents.md**：@认真的荷兰猪 说这是老鸭汤 scaffold skill 的推荐做法；他的理解是 agents.md 只当索引目录，控制主线的是项目下的 PRD、RFC 和 Working.md（12 月）〔2026-12-27-daily#1〕。
- **只让主管 agent 带汤**：一位群友的做法是只有主管持有 rule、memory、老鸭汤和 agents.md，执行任务时再把上下文派给 worker（12 月）〔2026-12-27-daily#1〕。
- **追更可以让 agent 先筛一遍**：@冷静的麋鹿 让 agent 把作者的公开仓库筛了一遍，发现目录漏收了已在用的几个包；agent 的建议是先修三个已复现的问题，再试引用审计和 Agent 评测，认为这比继续堆 skill 数量更明确（12 月）〔2026-12-29-daily#7〕。
- **把汇报方式写进全局规则**：@冷静的麋鹿 在 `rules/COMMUNICATION.md` 里加了两条，用了一周觉得「体验提升特别明显」：需要人决策或汇报结果时，优先用图表或前后对照，能演示的做成交互式 HTML；给方案时通常给 2 到 3 个有实质区别的，各讲理由和利弊。@开朗的企鹅 让自己的 agent 照着写，agent 又多补了一条：AI 必须明确给出自己的推荐和理由（12 月）〔2026-12-30-daily#7〕。
- **想清楚敏感内容**：有群友因私人内容多，不敢把老鸭汤放 GitHub〔2026-09-07-daily#3〕。

## 大事记

| 月份 | 主要变化 |
|---|---|
| 2026 年 4 月 | 群里已在叫「老鸭汤」，与 Hermes 的对比引出「乐高 vs 玩具车」之说〔2026-04-25-daily#8〕 |
| 5 月 | 公开 Skill 生态：主仓库只带 starter set，十几个独立 skill 仓库〔2026-05-25-daily#4〕；上下文按归属分层的讨论〔2026-05-10-daily#3〕 |
| 6 月 | 开源 opencode-private-host〔2026-06-24-daily#6〕；三十多个 skill 上线目录网站〔2026-06-27-daily#5〕；讨论团队版〔2026-06-23-daily#3〕 |
| 7 月 | 提出 skills / axioms / facts 三足鼎立〔2026-07-11-daily#15〕；新一代模型开始自己改汤〔2026-07-28-daily#10〕 |
| 8 月 | @80-HD 反映 Claude 5 系常不读老鸭汤配置〔2026-08-22-daily#3〕〔2026-08-31-daily#6〕 |
| 9 月 | 强调会话导出和聊天记录驱动的更新〔2026-09-05-daily#10〕〔2026-09-06-daily#5〕 |
| 10 月 | 常驻进程与秘书 App；云端 bot 接不上老鸭汤〔2026-10-24-daily#2〕〔2026-10-26-daily#3〕 |
| 11 月 | 「太重」的讨论：启动慢，一位群友自己那锅的加载包约 1.9 万 token〔2026-11-09-daily#6〕〔2026-11-13-daily#10〕 |
| 12 月 | 不接老鸭汤的 Codex 对照实验明显变差〔2026-12-19-daily#4〕；有群友把自己那锅老鸭汤做成可安装的工具〔2026-12-22-daily#3〕 |
