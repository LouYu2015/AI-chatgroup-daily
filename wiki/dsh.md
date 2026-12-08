---
layout: wiki
title: DSH（DeepSeek Harness）
wiki_id: dsh
kind: tool
updated: 2026-11-14
permalink: /wiki/dsh/
---

DSH（DeepSeek Harness）是 DeepSeek 官方开源的 agent harness，核心理念是「一切都是插件」：goal、tmux、subagent、web、todo、workflow 等内置能力都以插件形式组织，连 agent loop 本身也能在运行时替换〔2026-08-13-daily#1〕〔2026-08-13-daily#2〕。它在 2026 年 8 月 13 日以 developer preview 形式上线，群里当天就开始试用〔2026-08-13-daily#1〕。8 月底到 9 月初，有两三位群友把它和 [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) V4 Flash 搭配当主力，体感一度压过 [Codex]({{ '/wiki/codex/' | relative_url }}) + [Sol]({{ '/wiki/gpt-sol/' | relative_url }})；但也有人嫌出结果慢，有人嫌版本跟不上，也有人只拿它跑简单任务〔2026-09-01-daily#1〕〔2026-09-03-daily#8〕。截至 2026 年 11 月，评价分化：有人照旧用它跑[本地模型]({{ '/wiki/local-inference/' | relative_url }})，有人认为 Pi 比它严谨或直接说「真垃圾」〔2026-10-25-daily#2〕；官方开源了 Super-agent 原型〔2026-10-31-daily#1〕，据群友转述还在筹备插件市场〔2026-10-01-daily#4〕。

| 项目 | 内容 |
|---|---|
| 开发方 | DeepSeek 官方，[GitHub 仓库](https://github.com/deepseek-ai/deepseek-harness) 开源〔2026-08-13-daily#1〕 |
| 群里开始讨论 | 2026 年 8 月 12 日（内测群截图）〔2026-08-12-daily#5〕 |
| 门槛 | 无订阅，按 API 用量付费；也可接本地模型〔2026-09-01-daily#2〕〔2026-08-17-daily#3〕 |
| 群里怎么用 | 配 V4 Flash 跑长程任务；配本地 [Qwen 3.8]({{ '/wiki/qwen/' | relative_url }}) 跑通宵任务〔2026-09-01-daily#1〕〔2026-08-18-daily#4〕 |
| 主要槽点 | 版本多、breaking change 多；工具生态不如 Codex〔2026-09-03-daily#8〕〔2026-09-12-daily#11〕 |
| 目前状况 | 0.2.x 版本；开源了 Super-agent 原型，据群友转述在筹备插件市场〔2026-10-17-daily#1〕〔2026-10-01-daily#4〕〔2026-10-31-daily#1〕 |

## 它是什么

DSH 由 Cordis 框架驱动，agent 可以通过加载或替换插件来调整自身行为；发布当天有群友把这称为某种意义上的「自进化」〔2026-08-13-daily#1〕。Cordis 此前在聊天机器人框架 Koishi 上已有超过 3000 个插件的实际使用〔2026-08-13-daily#3〕。另有群友称 DSH 底层「似乎」基于 Pi 框架，也有人觉得它和 Pi 很像但自由度更高〔2026-08-17-daily#3〕。

发布当天出现的几种架构解读：

- **与 Codex 对比**：有分析认为，DSH 的命令式插件模型和 Codex 的声明式插件模型能力上限相当，DSH 开发更重，但现成的基础设施更多（撤销管理、依赖通知、事务性热更新等）〔2026-08-13-daily#2〕。
- **结构性优势**：同一分析认为，DSH 的 agent loop 是插件、能在运行时整体替换，而 Codex 的 agent loop 写死在 Rust 核心里；Cordis 的全部机制都为这一点服务〔2026-08-13-daily#2〕。
- **押注终局形态**：另一份基于源码阅读的调研认为，DSH 押注 agent 最终会是常驻、多会话、能自我修改的运行时；押对了这套机制必不可少，押错了就是额外的复杂度〔2026-08-13-daily#3〕。
- **形式化基础**：@坚定的貂 认为 DSH 建立在「每个操作都有 inverse」的形式系统上，这是其他 harness 没有的〔2026-08-13-daily#2〕。

关于通用 harness 本身的争论见 [Harness]({{ '/wiki/harness/' | relative_url }})。

## 版本变化

上线后迭代很快：9 月 3 日有群友的说法是「上线 24 天出了 17 个版本」〔2026-09-03-daily#8〕。下表「时间」一栏是日报提到该版本的日期，不一定是发布日。

| 版本 | 时间 | 定位/变化 | 群里的评价 |
|---|---|---|---|
| 内测版 | 8 月 12 日 | 内测群公告 13 日推最后一个内测版后转公测，插件可移至用户账号下公开发布〔2026-08-12-daily#5〕 | 有人表示等出来再试〔2026-08-12-daily#5〕 |
| developer preview | 8 月 13 日 | GitHub 开源上线〔2026-08-13-daily#1〕 | 首批试用：改几个 bug 花 1.5 元，写一个 web UI 花 1.7 元〔2026-08-13-daily#1〕 |
| 0.1.0-rc.5 | 见于 8 月 13 日 | 被审计出 4 个 PoC 安全漏洞〔2026-08-13-daily#4〕 | 见下文「坑」 |
| v0.1.2-alpha.4 | 9 月 1 日 | 父子 Agent 双向 `send_message`、模型目录搜索筛选、长会话渲染优化〔2026-09-01-daily#1〕 | 有群友推荐走 alpha 通道〔2026-09-01-daily#1〕 |
| 跨 session @ | 8 月底 | 9 月 5 日有群友说 DSH「上周」加入跨 session @ 能力〔2026-09-05-daily#3〕 | — |
| 桌面端 0.1.7-rc.1 | 9 月 24 日 | 有 Win x64 和 Mac arm64 安装包；删除 chat API 支持，只保留 response API〔2026-09-24-daily#4〕 | 有群友补充 chat completion 已被官方建议 deprecate〔2026-09-24-daily#4〕 |
| 0.2.1-rc.1 | 见于 10 月 17 日 | DeepSeek V4.1-Flash-1017 针对 DSH 做了优化，要求升级到此版本以上〔2026-10-17-daily#1〕 | — |

同期的其他官方动作：

- **搜索 API**：10 月 17 日起，在 DSH、[Claude Code]({{ '/wiki/claude-code/' | relative_url }})、Codex 里调 DeepSeek API 时服务端会自动调用搜索，当时不计费，11 月 1 日起按次收费（5 元/千次）〔2026-10-17-daily#1〕。
- **插件市场**：10 月 1 日有群友转述，官方正在筹备插件市场，称之为「AiOS 的雏形」〔2026-10-01-daily#4〕。
- **Super-agent 原型**：10 月 31 日，DSH 团队发表 [Super-agent 设计文章](https://mp.weixin.qq.com/s/zoS7GlReWPhfCjENGxXCdg) 并开源 [dsh-superagent-prototype](https://github.com/deepseek-ai/dsh-superagent-prototype)：常驻 Router 只派活、不配 Bash，Worker 隔离并发干活；合成负载下 p95 完成时间 15.7 分钟，单 Session + Subagent 为 29.5 分钟。团队说明这是研究代码，不是正式产品〔2026-10-31-daily#1〕。文中的异步 ReAct Loop 已在 Harness 中实现，但还没默认开启〔2026-10-31-daily#1〕。
- **B 站账号**：11 月 2 日前后 DeepSeek Harness 入驻 B 站，首条视频播放 4.7 万〔2026-11-02-daily#10〕。

## 当前评价

9 月中旬以后的讨论里，DSH 没有形成一致看法：有人长期稳定在用，也有人明确转走或否定。

| 时期 | 看法 | 来源 |
|---|---|---|
| 9 月中 | 一位群友把游戏项目的服务器和周边工具全切到 DSH + V4.1 Flash，客户端仍留在 Codex | 〔2026-09-12-daily#11〕 |
| 9 月中 | 一位群友在 Codex 20x 额度不够时用 DSH 补位 | 〔2026-09-13-daily#1〕 |
| 9 月中 | 一位群友日常主力是 sglang + DSH 跑本地 Qwen 3.8 27B，24 小时连轴转 | 〔2026-09-19-daily#5〕 |
| 10 月初 | 一位群友觉得 DS Flash 挂在 DSH 上干活挺稳 | 〔2026-10-07-daily#5〕 |
| 10 月下旬 | 一位群友认为 Pi 比 DSH 严谨很多，同一模型在 Pi 里完成得更完整，DS 上最明显；另一位只说「真垃圾」 | 〔2026-10-25-daily#2〕 |
| 10 月下旬 | 本地跑 DSH 的那位群友照旧在用，并给它加了按官方价折算的账单 | 〔2026-10-23-daily#2〕〔2026-10-25-daily#2〕 |

## 群里怎么用

### 搭配 DeepSeek V4 Flash 跑长任务

8 月底到 9 月初群里讨论比较集中，几位群友的用法各不相同〔2026-09-01-daily#1〕：

- **一周 294 轮**：一位群友用 DSH + V4 Flash Vision Exp（Max 思考），连续一周每天晚 6 点干到早 6 点，累计 294 轮、11318 步、输入 51 亿 token，缓存命中 99.8%，总花费 ¥362.84〔2026-09-01-daily#1〕。
- **两天重构**：另一位被 Codex 坑了两周后改用 DSH + V4 Flash Max，两天重构了代码库〔2026-09-01-daily#1〕；他后来说最近烧了快一千块〔2026-09-02-daily#13〕。
- **「继续」就能跑几小时**：跑 294 轮的那位群友认为 DSH 不需要 plan 或 goal，一句「继续」就能跑几个小时；思考链完全开放，程序员可以跟着学〔2026-09-01-daily#1〕。

### 跑本地模型

一位群友把 DSH 当本地模型的 harness 用：

| 时间 | 模型 | 任务规模 |
|---|---|---|
| 8 月 17 日 | 本地 Qwen 3.8 | 网站逆向，190 分钟、488 步，稳定性评价很高〔2026-08-17-daily#3〕 |
| 8 月 18 日 | 本地 Qwen 3.8-27B | 22 轮、1886 步、846 分钟，输入 1.03 亿 token，跑整夜没崩〔2026-08-18-daily#4〕 |
| 10 月 25 日 | 本地部署的模型 | 按官方高峰价折算一小时约 $0.75〔2026-10-25-daily#2〕 |

### 与其他 harness 混用

| 对比对象 | 群里的说法 |
|---|---|
| Codex | 一位群友认为 Sol 用 Codex、V4 Flash 用 DSH 是各自最优解〔2026-09-01-daily#1〕；DSH 的工具生态不如 Codex 完善，很多东西要自己配〔2026-09-12-daily#11〕 |
| Claude Code / Codex / [OpenCode]({{ '/wiki/opencode/' | relative_url }}) | 一位群友主要用这三个，认为用的人多、迭代久的才好用；DSH 只做二次检查这类简单任务〔2026-09-03-daily#8〕 |
| OpenCode | 一位群友 harness 混用 DSH 和 OpenCode〔2026-09-02-daily#4〕，还写了一个 shim 把 DSH 的 Web API 翻译成 OpenCode 格式〔2026-08-26-daily#10〕 |
| Claude Code mods | 有群友觉得有 DSH 的味道；也有分析认为 mods 离 DSH 的思路只差一步〔2026-10-08-daily#9〕 |
| Pi | 见上表：一位群友认为 Pi 更严谨〔2026-10-25-daily#2〕；也有人说等 DSH 稳定了就从 Pi 切过来〔2026-08-17-daily#3〕 |

更多横向对比见 [Coding Agents]({{ '/wiki/coding-agents/' | relative_url }})。

## 插件生态

发布当天就有社区插件，此后陆续有群友在群里分享。下表都是公开仓库，「分享」指在群里转发，不代表是分享者所写。

| 插件 | 做什么 | 出现时间 |
|---|---|---|
| [dsh-deep-whale](https://github.com/Small-tailqwq/dsh-deep-whale) | 鲸鱼娘主题皮肤 | 8 月 13 日〔2026-08-13-daily#1〕 |
| [dsh-xiaohei](https://github.com/opensetk/dsh-xiaohei) | 罗小黑桌面宠物，按 agent 运行状态切换姿态；Host + 浏览器双半插件示例 | 8 月 13 日〔2026-08-13-daily#1〕 |
| [dsh-anchored-standard](https://github.com/xiaobright/dsh-anchored-standard) | 首轮只给 shell + read 两个工具，绕过 V4 Pro 首轮工具敏感 | 8 月 14 日〔2026-08-14-daily#5〕 |
| [picturereader](https://github.com/jing-hy/picturereader) | 给纯文本模型加读图能力（DSH/ZCode 插件） | 8 月 17 日〔2026-08-17-daily#8〕 |
| [seedance-video-generator](https://github.com/Malenia12/seedance-video-generator) | 注册 tool-seedance，从创意到分镜到生成视频 | 10 月 1 日〔2026-10-01-daily#4〕 |
| [dsh-tavern](https://github.com/flizzywine/dsh-tavern) | 类 SillyTavern 角色扮演，兼容人物卡（当时 657 星） | 10 月 4 日〔2026-10-04-daily#3〕 |
| 限额插件 | 照 [Kimi]({{ '/wiki/kimi/' | relative_url }}) 旧档位给 DSH 加周/月限额，防止人工作过度 | 10 月 12 日〔2026-10-12-daily#9〕 |
| [dsh-hongguo](https://github.com/frostming/dsh-hongguo) | agent 干活时在右侧边栏放红果短剧，agent 停就暂停 | 11 月 6 日〔2026-11-06-daily#9〕 |

其他：

- **限额插件的反响**：作者称 DSH「哪都好，就是没有周限额与月限额」；一位群友的评价是「没有需求要创造需求」〔2026-10-12-daily#9〕。
- **群友自建**：有群友在 DSH 上做过个人助理插件〔2026-11-03-daily#1〕；也有人建议把实验做成 DSH 插件来跑〔2026-11-14-daily#7〕。
- **整活**：发布次日有人把 Web UI 改成满屏游戏广告的样子〔2026-08-14-daily#15〕。

## 争议与分歧

### 「一切皆插件」值不值得

- **认为是过度设计的一方**：有群友认为 [MCP]({{ '/wiki/mcp/' | relative_url }})、[skill]({{ '/wiki/skill/' | relative_url }})、plugin 一层层往上加，每层都在给前一层补漏，不如更简单的方案〔2026-08-13-daily#2〕；有群友类比 Plan 9 等微内核 OS，认为用户关心体验而非 kernel 设计，agent 时代 fork + modify + redeploy 已经很便宜〔2026-08-13-daily#3〕；也有人拿 Android 举例，可替换组件最终不能协同〔2026-08-13-daily#3〕。
- **认为有新东西的一方**：有群友认为它的理论基础别的 harness 没有〔2026-08-13-daily#2〕；但同一天的讨论里也有人预期这些好东西最终会被其他方案抄走〔2026-08-13-daily#3〕。
- **折中**：也有群友的最终态度是思路激进、有启发，但不能像 Codex 那样用，得先理解设计思想〔2026-08-13-daily#2〕。

8 月 14 日有群友汇总推特上的评价：做 PLT 的觉得太 trivial，做工程的觉得虚头巴脑，建议放到 DeepSeek Labs 当实验项目〔2026-08-14-daily#15〕。

### 快是不是真快

- **觉得快的一方**：V4 Flash 在 DSH 上 130–150 tok/s，「现在快就是好」〔2026-09-01-daily#1〕〔2026-09-02-daily#13〕；V4.1 Flash 内测期在 DSH 上 340–450 tok/s〔2026-09-08-daily#4〕。
- **觉得慢的一方**：一位群友的体感是看起来快、出结果慢，十分钟的任务等忙完一看过了 30 分钟〔2026-09-03-daily#8〕。

### 好用是因为模型还是 harness

9 月 1 日讨论 V4 Flash 是否胜过 Sol 时，有群友提出可能是 harness 差异，Sol 接 DSH 搞不好更强；另一位反驳说各自配最优 harness 才是实际生产对比〔2026-09-01-daily#1〕。同日还有群友的解释是：[OpenAI]({{ '/wiki/openai/' | relative_url }})、[Anthropic]({{ '/wiki/anthropic/' | relative_url }}) 卖订阅，harness 会隐性约束使用强度，DSH 按量付费不怕你烧；反对者不信 Codex 会自我削弱〔2026-09-01-daily#2〕。

## 实用技巧与坑

- **注意早期版本的安全问题**：8 月 13 日一篇安全审计用 V4 Pro 评审 0.1.0-rc.5，发现 4 个 PoC 漏洞，包括 `!!js` 配置求值导致加载期执行代码、read-only 沙箱配置为 `--ro-bind / /` 可读到 `~/.ssh`、`.env` 等凭据〔2026-08-13-daily#4〕。后续版本是否修复，群里没有讨论。
- **手动提醒读 agents.md**：9 月初有群友发现 DSH 不会默认读 agents.md，提醒一下即可〔2026-09-02-daily#13〕。
- **长上下文切 PTC 模式**：9 月初切到 PTC 模式后，模型更积极地并行调用工具，不再跑工具干等〔2026-09-02-daily#13〕；同一位群友建议创造模式用来让 AI 写插件，PTC 模式适合自己写代码〔2026-09-12-daily#11〕。
- **V4 Pro 首轮少给工具**：8 月中社区测试显示 V4 Pro 在 DSH 官方 Standard/PTC 模式下得 91/92 分，只给 shell + read 的 Minimal 模式反而 99/96；上表的 anchored-standard 插件可绕过，但有群友对其实际价值持保留〔2026-08-14-daily#5〕。另一组独立评测里 v4pro-dsh 得 79 分（C+），略高于 ARC 框架的 v4pro-arc（75）；给 ARC 配置加 J-Space 提示词后升到 93，没有测 DSH + J-Space〔2026-08-18-daily#5〕。
- **加删库硬门**：10 月一位觉得 DS Flash 挂 DSH 很稳的群友说，他还加了一道拒绝任何删库命令的硬门〔2026-10-07-daily#5〕。
- **UI 统计的 token 速度别当真**：8 月 DSH UI 在多 subagent 场景下会把并发请求的 token 累加，曾让人误以为单卡跑出 31 万 tok/s〔2026-08-17-daily#15〕。
- **缓存命中率差异**：9 月 9 日两位群友同用 DSH 跑 V4.1 Flash，一位缓存命中 67%，另一位 99.9%，原因不明〔2026-09-09-daily#7〕。
- **升级跟得上才用**：9 月初有群友因为大量 breaking change、经常要重启，决定等稳定一点再用〔2026-09-03-daily#8〕。9 月 24 日桌面端删掉了 chat API，接只支持 chat completion 的服务前先确认版本〔2026-09-24-daily#4〕。
- **反代其他平台的免费额度**：10 月有群友推荐用 [ai-proxy-hub](https://github.com/vagunreal/ai-proxy-hub) 把 Qoder 等平台的凭据聚合成本地 API 给 DSH 用；该工具管理端点不鉴权、走非公开逆向接口，只能监听 127.0.0.1〔2026-10-19-daily#6〕。
- **仓库里的「壮胆」提示词**：DSH 仓库的 `testing.zh.md` 写着「我们是 DeepSeek，不要吝惜真实 API 测试」；10 月下旬有人把类似说法当提示词给 1017 用，截图称有提升但 token 用量增大，未经严格验证〔2026-10-24-daily#12〕〔2026-10-25-daily#2〕。

## 大事记

| 月份 | 主要变化 |
|---|---|
| 2026-08 | 13 日开源上线，当天出现社区插件、架构争论和安全审计〔2026-08-13-daily#1〕〔2026-08-13-daily#4〕；本地 Qwen 在 DSH 里跑通宵任务〔2026-08-18-daily#4〕 |
| 2026-09 | 月初几位群友用 DSH + V4 Flash 替代 Codex 干活〔2026-09-01-daily#1〕；也有人因 breaking change 暂停使用〔2026-09-03-daily#8〕 |
| 2026-10 | 据群友转述官方筹备插件市场〔2026-10-01-daily#4〕；有群友认为 Pi 比 DSH 严谨〔2026-10-25-daily#2〕；31 日开源 Super-agent 原型〔2026-10-31-daily#1〕 |
| 2026-11 | 入驻 B 站〔2026-11-02-daily#10〕；社区插件继续出现〔2026-11-06-daily#9〕 |
