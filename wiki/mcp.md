---
layout: wiki
title: MCP
wiki_id: mcp
kind: concept
updated: 2026-11-01
permalink: /wiki/mcp/
---

MCP（Model Context Protocol）是让 agent 调用外部工具和数据的协议。在群里，它一面是接入各种服务的通用插头，群里用过或推荐过的 MCP 从微软官方集成、浏览器到手机、逆向工具都有；一面又有群友吐槽说明太长、加鉴权难，也有文章举例说明工具定义太占上下文，2026 年 7 月起有群友把 MCP 全部换成 [Skill]({{ '/wiki/skill/' | relative_url }})。截至 2026 年 10 月，近两个月群里提到的用法多是「拿 MCP 当桥」：把本地项目、生产数据或手机接给网页版 [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) 或 Claude，而协议本身的设计一直有人不看好。

| 项目 | 内容 |
|---|---|
| 群里拿它做什么 | 接办公全家桶、浏览器、手机、逆向工具；9 月有群友给网页版 Pro 接数据省 [Codex]({{ '/wiki/codex/' | relative_url }}) 额度（12 月起合池）〔2026-09-16-daily#2〕〔2026-11-01-daily#2〕 |
| 主要槽点 | 工具定义占上下文；在已有 API 上再套一层要多维护一份；加鉴权麻烦 |
| 主要分歧 | MCP 还是 Skill/CLI；鉴权到底难不难 |
| 安全 | 4 月有文章曝出协议安全缺陷；9 月给网页版 Pro 接生产数据的两例都用只读 server |
| 目前状况 | 7 月新 spec 改为无状态；多个新开源工具仍以 MCP server 形式发布 |

## 核心问题

### 上下文占用：工具一多，模型就变笨

工具定义占上下文的问题，群里看到的材料有三条，其中只有一条是群友本人的吐槽：

- **一对一映射 API 不可行**：一篇讨论「为 AI 重写工具」的文章举例，Cloudflare 有 2594 个 API endpoint，一对一映射成 MCP tool 要占 244K token，于是压缩成 search + execute 两个工具，让 agent 在 sandbox 里写 JS 调用；文中引用 [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) 的数据，134K token 的工具定义下 [Opus 4]({{ '/wiki/claude-opus/' | relative_url }}) 准确率只有 49%〔2026-05-17-daily#8〕。
- **说明比代码还长**：一位群友自己写的 MCP 工具代码 1623 行，协议说明压缩后还有 1774 行，他觉得「还不如直接喂源码」〔2026-04-22-daily#15〕。
- **工具作者也在省**：10 月的逆向工具 REA 默认用精简的 MCP 输入 schema 来减少 context 开销，需要完整字段说明时再用环境变量切换〔2026-10-22-daily#6〕。

### 安全：「MCP == YOLO」

MCP 让 agent 直接对外部系统执行操作，群里的担心集中在缺乏约束层：

- **协议安全缺陷（4 月）**：有群友转了 MCP 协议被曝安全缺陷的文章（「一行配置可接管电脑」）。他认为根源是 Anthropic 把一个科研性质的协议包装成工程协议推广，流量又让它迅速成了事实标准；另一位群友把现状比作「免费防火墙普及之前的电脑市场」〔2026-04-20-daily#2〕。
- **缺审批层（4 月）**：一位群友想控制 agent 的外发操作（例如自动发邮件只能发给一部分人），需要一个兼容 Codex 和 Claude 的 approve layer，考虑过在 OS 层做 shim 或接 temporal 做人工审批〔2026-04-26-daily#20〕。
- **能下单的 MCP（6 月）**：Robinhood 上线 agentic account（Beta），通过 MCP 让 AI 分析持仓甚至下单；分享者的总结是「MCP == YOLO」〔2026-06-05-daily#3〕。
- **只读作为边界（9 月）**：一篇文章给网页版 Pro 接生产日志和数据库用的是只读 MCP，一位群友当晚挂到 Web Pro 上的私有 MCP 也只做只读分析〔2026-09-16-daily#2〕；接本地代码仓库的 codex-with-chatgpt，9 个 MCP 工具全是只读，写、删、shell 工具在服务端根本不存在〔2026-09-17-daily#5〕。同期也有群友的流程让 GPT 开 PR、更新任务状态，并非只读〔2026-09-16-daily#2〕。

### 鉴权：中间层的麻烦

10 月一位群友在公司做统一 MCP，把所有第三方服务收进一个入口，结论是「MCP 这玩意就只适合裸奔，加 auth 就是折磨人」。难点在中间层：后面每个服务各有鉴权，MCP 要替用户再做一遍，还要同时支持 service-to-service 和 OAuth；他认为做成 CLI 可以直接复用已有鉴权〔2026-10-23-daily#5〕。反对意见见下方「争议与分歧」。

### 多一层封装值不值

4 月有群友指出一种常见情况：已有完整 API server，又套一层 MCP，要同时维护两个 service；更有甚者再套一层 CLI 给 skill 用，形成 skill→cli→mcp→api 的架构。另一位群友说自己干过，「后面谁接手谁倒霉」〔2026-04-22-daily#15〕。10 月一位群友调侃「MCP 也不过就是 2025 年时兴的 OLE 罢了」，同一讨论里另一位群友主张让 Codex 用 PowerShell 直接调 Office 的 COM 组件，把 VBA 文档做成 skill 即可〔2026-10-14-daily#6〕。

### 官方 MCP 不好用时绕过去

6 月一位群友吐槽 Sigma 等 BI 工具的官方 MCP「啥都不能干」，改用 Playwright 直接操作 UI 建 dashboard；他认为这些 SaaS 公司「扭扭捏捏搞个 readonly 的版本，还不如不搞」〔2026-06-03-daily#12〕。分享 Robinhood MCP 的群友提到，它必须在 AI 对话中主动调用，不能让它定时操作持仓（用 OpenClaw 或 Hermes Agent 除外）〔2026-06-05-daily#3〕。

## 群里用过或提到的 MCP server

| 类别 | MCP / 项目 | 用法与评价 |
|---|---|---|
| 微软全家桶 | Azure DevOps、WorkIQ、MS365 系列 | 6 月 Azure DevOps 搜索接入，被称「最后一块拼图」〔2026-06-23-daily#9〕；9 月有群友据此搭 AI 秘书〔2026-09-01-daily#6〕 |
| 浏览器 | Chrome DevTools MCP、Chrome MCP | 6 月浏览器自动化讨论中各有一位推荐〔2026-06-19-daily#12〕 |
| 本地开发环境 | codex-with-chatgpt、WebCodex | 前者让 ChatGPT 只读拉代码做 review；后者把本机开发环境暴露给任意云端 agent〔2026-09-17-daily#5〕 |
| 手机 | iphone-use；自建的 Android 方案 | 作者实测 iPhone 读屏约 0.1 秒〔2026-10-20-daily#4〕；安卓纯视觉操作后封装成 MCP〔2026-10-13-daily#8〕 |
| 桌面微信 | wxauto-mcp | 需 Windows、微信已登录，还要激活 wxautox4〔2026-10-13-daily#8〕 |
| 逆向 | REA | 接 Hopper、Ghidra、IDA，本地分析〔2026-10-22-daily#6〕 |
| 记忆 | Stash | Postgres + pgvector，自带 MCP server〔2026-08-29-daily#9〕 |
| 数据开放 | Lenny's Data | 播客和 Newsletter 存档开放为 MCP 数据，群里有人提议效仿〔2026-06-09-daily#13〕 |
| 金融 | Robinhood agentic trading | 可下单，Beta〔2026-06-05-daily#3〕 |

群友自建的 MCP 也不少：一位群友因 [Copilot]({{ '/wiki/copilot/' | relative_url }}) 难用，自建了一个以 MCP server 提供工具的开源 agent〔2026-05-12-daily#13〕；一位群友开发了签到记录 MCP，让 ChatGPT 定时任务交叉核对信用卡消费，近一个月 47 笔消费里筛出 23 笔线下交易逐条比对〔2026-08-18-daily#6〕；还有群友用另一位群友的 MCP 读取文字记录（归档约 1.46 万条发言），做了一个数字分身〔2026-10-30-daily#8〕。

## 关键数字

| 数字 | 含义 | 时间 | 出处 |
|---|---|---|---|
| 244K token | Cloudflare 2594 个 endpoint 一对一映射成 MCP tool 的开销 | 2026-05 | 〔2026-05-17-daily#8〕 |
| 49% | 134K token 工具定义下 Opus 4 的准确率（Anthropic 数据） | 2026-05 | 〔2026-05-17-daily#8〕 |
| 1774 行 vs 1623 行 | 一位群友的 MCP 工具：协议说明 vs 代码 | 2026-04 | 〔2026-04-22-daily#15〕 |
| 4 亿+ | MCP SDK 月下载量，2026 年内（截至 7 月）翻 4 倍（官方博客） | 2026-07 | 〔2026-07-28-daily#6〕 |
| 约 4% | 网页版 Pro 规划、Codex 执行，执行环节花掉的周额度（合池前） | 2026-09 | 〔2026-09-16-daily#2〕 |
| 约 200 vs 20 多 | 一个号每周 Pro turn 数 vs 每 6 小时一次的 automation 每周 turn 数（合池前） | 2026-09 | 〔2026-09-17-daily#5〕 |

## 争议与分歧

### MCP 还是 Skill / CLI

- **放弃 MCP 的一方**：7 月一位群友让 agent 把自己的 MCP 全删了、全部换成 skill；另一位群友连 skill 都不用，把三级目录写进 markdown 让 AI 自己发现〔2026-07-31-daily#13〕。4 月已有群友建议把 MCP 说明直接转成 skill，或让 AI 跑 curl 调 MCP〔2026-04-26-daily#20〕。
- **偏好 CLI 的一方**：做统一 MCP 的群友认为 CLI 能直接复用已有鉴权〔2026-10-23-daily#5〕；浏览器自动化讨论中也有群友说「playwright-cli 才是给 agent 用的」〔2026-06-19-daily#12〕。
- **继续用 MCP 的一方**：9–10 月给网页版 ChatGPT 接本地项目、生产数据，接手机和逆向工具，用的都是 MCP〔2026-09-16-daily#2〕〔2026-09-25-daily#9〕〔2026-10-13-daily#8〕〔2026-10-20-daily#4〕〔2026-10-22-daily#6〕。同一场浏览器讨论里，也有群友说 agent 场景更推荐 Chrome MCP，「不用烦登录」〔2026-06-19-daily#12〕。

### 加鉴权难不难

| 认为难 | 认为不难 |
|---|---|
| 中间层要替每个后端服务再做一遍鉴权，「加 auth 就是折磨人」〔2026-10-23-daily#5〕 | 有群友觉得 OAuth 很好用；也有群友提醒 CLI 一样要走 OAuth〔2026-10-23-daily#5〕 |
| 缺 token exchange；有的话「还是没那么难」〔2026-10-23-daily#5〕 | 关键看「全家桶够不够整齐」，所有服务同一套账号体系时「特别丝滑」〔2026-10-23-daily#5〕 |

### 协议设计：无状态是不是对的

7 月 28 日的新 spec 把核心改为无状态请求/响应。群里有人转出 7 月初的一篇文章，其观点是 MCP 的状态管理一年半改三版、全被采用率推着走，而 [OpenAI]({{ '/wiki/openai/' | relative_url }}) 反向用 Responses API 加状态；一位群友则认为无状态是对的，因为 agent 的运行时就是 context window〔2026-07-28-daily#6〕。

## 实用做法

- **用只读 MCP 把数据接给网页版 Pro（9 月）**：当时网页版 Pro 的对话额度和 Codex 额度分池计算；12 月起两边合池，省额度这个理由可能不再成立〔2026-11-01-daily#2〕。一篇文章的做法是让 Codex 搭一个只读 MCP 接生产日志和数据库，GPT-6 Pro 在网页端推理出方案，再交给 Codex 执行〔2026-09-16-daily#2〕。有群友打算把各种自动化任务的 API 都包成 MCP 交给网页版跑，也有群友提醒 turn 数有上限〔2026-09-17-daily#5〕。
- **Codex 宕机时的备用路线（9 月）**：通过 MCP 连接器把本地项目接入 ChatGPT 网页版，让 GPT Pro 读 AGENTS.md 和 rules 后直接操作〔2026-09-25-daily#9〕。同一讨论里有人设想团队合买套餐共享，有群友当时就提醒，额度一旦合并，这种 plan sharing 可能失效〔2026-09-25-daily#9〕。
- **工具少而粗**：参考 Cloudflare 的 search + execute 两工具设计，不要把 API 一对一映射成 tool〔2026-05-17-daily#8〕。
- **能走 API 就别走 UI 自动化**：接微信这类没有开放接口的应用时，一位群友的原则是有 API 或 bot 就走那条路，UIA 是最后的手段〔2026-10-13-daily#8〕。
- **注意企业策略**：VS Code 从 116 版本起，企业可以配置关闭 MCP，独立于 VS Code 的入口不受此限制〔2026-05-12-daily#13〕。
- **[harness]({{ '/wiki/harness/' | relative_url }}) 没内置 MCP 就让 AI 补**：7 月有群友发现 pi 没有内置 MCP、交给 extension 实现，另一位群友的办法是让 AI 照着 [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) 的 MCP 功能做一个〔2026-07-31-daily#13〕。

## 大事记

| 月份 | 主要变化 |
|---|---|
| 2026-04 | MCP 被曝安全缺陷，群里批评协议不成熟；开始有人提议把 MCP 转成 skill〔2026-04-20-daily#2〕〔2026-04-26-daily#20〕 |
| 2026-05 | VS Code 116 起企业可关闭 MCP〔2026-05-12-daily#13〕；一篇文章以 Cloudflare 为例，主张别把 API 一对一翻译成 MCP〔2026-05-17-daily#8〕 |
| 2026-06 | Robinhood 上线可下单的 MCP〔2026-06-05-daily#3〕；Azure DevOps 搜索接入 MCP〔2026-06-23-daily#9〕 |
| 2026-07 | 新 spec 改为无状态核心〔2026-07-28-daily#6〕；有群友把 MCP 全部换成 skill〔2026-07-31-daily#13〕 |
| 2026-09 | 用 MCP 给网页版 Pro 接数据、绕开 Codex 额度，多位群友尝试〔2026-09-16-daily#2〕〔2026-09-17-daily#5〕 |
| 2026-10 | 群里出现接手机、微信、逆向工具的 MCP 方案〔2026-10-13-daily#8〕〔2026-10-20-daily#4〕〔2026-10-22-daily#6〕；统一 MCP 的鉴权之争〔2026-10-23-daily#5〕 |
