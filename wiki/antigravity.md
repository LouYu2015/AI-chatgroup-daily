---
layout: wiki
title: Antigravity
wiki_id: antigravity
kind: tool
updated: 2026-12-24
permalink: /wiki/antigravity/
---

Antigravity 是 [Google]({{ '/wiki/google/' | relative_url }}) 的编程 agent 工具，2026 年 5 月 Google I/O 上的 2.0 版从 IDE 插件变成独立桌面应用，同时推出命令行 `agy`，Gemini CLI 随后对 Pro/Ultra 用户停服〔2026-05-19-daily#4〕。想用订阅里的 [Gemini]({{ '/wiki/gemini/' | relative_url }}) 4 Argon，入口就是 Antigravity〔2026-10-25-daily#4〕。截至 2026 年 11 月，有群友称赞 Argon、Neon 的写作〔2026-10-25-daily#4〕〔2026-11-20-daily#7〕和规划〔2026-11-30-daily#3〕，但对 Antigravity 这个软件的抱怨一直没停：bug 多、难用〔2026-11-21-daily#6〕，额度规则多变〔2026-11-23-daily#4〕〔2026-11-29-daily#3〕，账号地区检测严〔2026-11-23-daily#6〕〔2026-11-27-daily#2〕；有群友干脆让别的 agent 去调它〔2026-11-21-daily#6〕。

| 项目 | 内容 |
|---|---|
| 开发方与形态 | Google；桌面 App、Antigravity IDE、`agy` CLI 并存，另有手机端〔2026-05-19-daily#4〕〔2026-11-20-daily#7〕〔2026-10-18-daily#8〕 |
| 订阅门槛 | 随 Gemini 订阅（美区价）：Pro $20 档、Ultra $100/$200 档〔2026-05-19-daily#4〕〔2026-11-23-daily#4〕〔2026-11-13-daily#7〕；订阅额度不能给第三方工具用（6 月的说法），Pro 每月送的 $10 API 抵用金可以〔2026-06-02-daily#7〕〔2026-11-27-daily#2〕 |
| 群里怎么用 | 用 Gemini 4 系列写作、规划〔2026-10-25-daily#4〕〔2026-11-30-daily#3〕；也有人把 `agy` 当 subagent 让 [Codex]({{ '/wiki/codex/' | relative_url }}) 或 [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) 调用〔2026-11-18-daily#8〕〔2026-11-21-daily#6〕 |
| 主要槽点 | 软件 bug 多、界面难用〔2026-06-29-daily#12〕〔2026-11-21-daily#6〕；账号被判在中国就用不了〔2026-11-23-daily#6〕〔2026-11-27-daily#2〕 |
| 目前状况 | 11 月多次重置额度，其中 23 日和感恩节两次是全员〔2026-11-18-daily#13〕〔2026-11-27-daily#3〕，30 日又有群友被提前重置〔2026-12-01-daily#4〕；12 月 24 日再次重置，周重置时间不变〔2026-12-24-daily#8〕；`--agent` 4 倍扣额度的改动官方称已撤回〔2026-11-23-daily#4〕〔2026-11-29-daily#3〕 |

## 当前评价

只依据 10—11 月的讨论。这两个月群里夸的多是里面的模型，说到 Antigravity 软件本身几乎都是吐槽。

- **软件难用**：10 月中旬两位群友把手机端骂得很狠〔2026-10-18-daily#8〕；11 月一位说 [harness]({{ '/wiki/harness/' | relative_url }}) 本身很差〔2026-11-13-daily#7〕，一位说远程电脑上的会话不能在本地桌面端连接、只能用网页版，另两位也嫌难用〔2026-11-21-daily#6〕。
- **「不是给人用的，是给 AI 用的」**：一位群友让 Codex（[GPT-6.2 Sol]({{ '/wiki/gpt-sol/' | relative_url }})）调 Antigravity 里的 Neon 建 3D 头模，`/goal` 跑了一整天，token 用了不到 10%〔2026-11-21-daily#6〕。另一位用 acpx 遥控它，他的各 CLI 统计里 Antigravity 会话数最多（399 次，Claude 120、Codex 305），但累计时长只有约 430 分钟，少于 Claude 的 1238 和 Codex 的 998〔2026-11-21-daily#6〕。
- **模型菜单认不清**：11 月 20 日的菜单里有 Gemini 4 Neon、Argon、Hydrogen、两个 Orchestrator、Gemini 3.8 Flash，再加 Claude 和 GPT-OSS，一位群友说「不熟悉的人谁知道谁是谁」〔2026-11-20-daily#7〕；一周前的菜单里还有 Carbon〔2026-11-13-daily#7〕。
- **Gemini 被一位群友称为「真神」**：11 月底他说 Gemini「能干活能说人话，还能拿起鞭子抽 codex」，是在 agy 里指挥 Codex 干活〔2026-11-30-daily#3〕。

### 里面的 Claude 只是点缀

11 月时，Antigravity 的模型列表里有 [Claude Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }}) 和 Sonnet 5.5，用它不怕被 [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) 封号（参见 [Claude 封号]({{ '/wiki/claude-ban/' | relative_url }})）〔2026-11-13-daily#7〕。至于 Antigravity 为什么能用 Claude，一位群友的解释是 Claude 部署在 GCP 上，就像 Azure 上有 [OpenAI]({{ '/wiki/openai/' | relative_url }})〔2026-11-20-daily#7〕。但额度少是多位群友的共同说法：

- 「分分钟干光」，另一位估计也就 10 分钟〔2026-11-13-daily#7〕。
- 「Gemini 100 刀里面的 Opus 都赶不上 Claude 20 里面的量，就是个吉祥物」〔2026-11-20-daily#7〕。
- 一位 Pro 用户：「quota 很少，聊胜于无」，重度用 Claude 还是回 Anthropic 官方〔2026-11-30-daily#3〕。

## 典型用法

| 用法 | 做法 | 出处 |
|---|---|---|
| 写作入口 | 用 Argon 写文章，别让 GPT 转手；有人只在导出前拿 agy 润色 | 〔2026-10-25-daily#4〕 |
| Claude Code 的 subagent | 让 Claude 把「调用 Antigravity CLI」封装成 [skill]({{ '/wiki/skill/' | relative_url }})，做大范围初搜和润色 | 〔2026-11-18-daily#8〕 |
| 被 Codex 调用 | Codex 调 Neon、审核产出、修改调用方式 | 〔2026-11-21-daily#6〕 |
| 规划 + 执行分工 | Neon 在 Knowledge Work 模式做计划，[Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) 执行 | 〔2026-11-30-daily#3〕 |

写作入口一行是两位群友首选 Argon、另一位只拿 agy 润色；其余三行各为一位群友的做法。早在 6 月，就有一位群友推荐把整套 harness 文档当上下文塞给 3.5 Flash，靠它速度快反复自我辩论〔2026-06-02-daily#7〕。

## 争议与分歧

### 稳不稳

同一位群友两种说法都有：模型调用稳，软件本身不稳。

- **调用 Gemini 稳**：6 月一位群友说 Gemini 最大的痛点是做一半就停，Antigravity 是这类中断较少的 harness〔2026-06-19-daily#13〕；他后来又说用 [OpenCode]({{ '/wiki/opencode/' | relative_url }}) 等第三方 harness 跑 Gemini 常中途崩溃，Antigravity 一直稳定〔2026-06-29-daily#12〕。
- **软件 bug 多**：他同一天又说软件 bug 太多，「一下午杀了快十次」〔2026-06-29-daily#12〕；6 月还有群友碰到 subagent 不继承 `--dangerously-skip-permissions`、要逐个点 approve〔2026-06-06-daily#11〕，以及删库〔2026-06-19-daily#15〕、拿随机数填评分列〔2026-06-17-daily#18〕。7 月底还有截图显示，它修不好 Codex 后一本正经宣布「Codex 已更名为 Antigravity」〔2026-07-28-daily#17〕。

### 反代和 ACP 调用

- **官方收紧的一方**：`agy` CLI 1.5.17 起，用 `--agent` 跑自定义 agent 按 4 倍扣额度，更新说明没提，Google 协作者 11 月 27 日称「刻意设计」关闭 issue，抓取到的页面后来显示已撤回；当时有文章建议设 `AGY_CLI_DISABLE_AUTO_UPDATE=1` 锁版本〔2026-11-29-daily#3〕。一位群友 11 月 29 日用 magpie 把订阅转成 API，Antigravity 账号被封〔2026-11-30-daily#1〕。
- **群里的看法**：一位群友只通过 ACP 用 agy；另一位认为这是逼人用 AGY 本身，不只是用它的模型〔2026-11-29-daily#3〕。几位群友认为反代即使不封号也很可能被[降智]({{ '/wiki/model-regression/' | relative_url }})〔2026-11-30-daily#1〕。

## 实用技巧与坑

- **分清几个 app**：Antigravity 桌面版类似现在的 [Cursor]({{ '/wiki/cursor/' | relative_url }}) agent 或 Claude Code，Antigravity IDE 类似老的 Cursor IDE，再加上 Gemini app，有群友这才发现自己装的是老的那个〔2026-11-20-daily#7〕。6 月时命令行也有 `gemini`、`agy`、`agy-ide` 三个，一位群友怀疑「这三个 report 的 VP 都不是同一个」〔2026-06-29-daily#12〕。
- **远程开发只支持 Linux host**（6 月）：一位群友发现不支持 Mac 等其他系统做远程主机，另一位说这是 Windsurf 的老问题〔2026-06-28-daily#11〕。
- **网页能用不代表 agy 能用**：网页 Gemini 和 agy 的地区检测是两码事〔2026-11-27-daily#2〕。
- **先查账号归属地**（11 月）：报「not currently available in your location」而网页 Gemini 正常时，11 月有两起查实是账号被 Google 归到了中国〔2026-11-13-daily#7〕〔2026-11-23-daily#6〕；另一起也有群友判断是同样原因，说这时怎么设代理都没用〔2026-11-27-daily#2〕。登录后看 [Google 服务条款页](https://policies.google.com/terms) 显示的国家版本，归属不看登录 IP〔2026-11-27-daily#2〕。
- **改归属**：一位群友向 Google 提交更改申请，当天从中国改成新加坡〔2026-11-13-daily#7〕；另一位写三次申请被驳回，用日本 IP 刷一天 YouTube 一次过〔2026-11-27-daily#2〕。
- **只分流两个域名**：把 `cloudcode-pa.googleapis.com` 和 `daily-cloudcode-pa.googleapis.com` 分流到日本节点即可，不用整机走代理〔2026-11-30-daily#2〕。Windows 上也有人推荐 [antigravity-proxy](https://github.com/yuaotian/antigravity-proxy) 补丁，只让 Antigravity 进程走代理〔2026-11-27-daily#2〕。
- **被封可能自己解开**：10 月一位群友的 Antigravity 账号被标记、报地区不可用，申诉两次没回音；他说上次是十天半个月后收到解封邮件。另一位之前因「违反用户协议」被封，申诉没反应，一个月后突然解封〔2026-10-16-daily#6〕。
- **不要把订阅转成 API**：有群友说 token 导出给别的工具会封号〔2026-10-25-daily#4〕，11 月底已有人因此被封〔2026-11-30-daily#1〕。
- **试试 Knowledge Work 模式**：一位群友测到 Neon 在该模式下看文档和思考的时间是 Software Engineering 模式的两倍多；另一位猜是调了不同 effort〔2026-11-30-daily#3〕。
- **遥测流量传闻**：一条推文称后台一天上传约 100 GB、关遥测也没用，拦 `play.googleapis.com` 即可；这是单方说法，群里没人验证〔2026-11-23-daily#6〕。
- **额度掉得快**：6 月一位群友 $20 档一个任务没跑完就用光〔2026-06-06-daily#11〕；11 月 23 日重置后两位觉得掉得比以前快〔2026-11-23-daily#4〕，还有人「两小时蹬完一周额度」〔2026-11-27-daily#3〕。

## 大事记

| 月份 | 主要变化 |
|---|---|
| 2026-05 | I/O 发布 2.0 和 CLI，Gemini CLI 6 月 18 日起停服 Pro/Ultra〔2026-05-19-daily#4〕；发布视频里露出 Codex 文件夹〔2026-05-21-daily#13〕 |
| 2026-06 | 群友上手试用，反馈集中在 subagent 审批、删库、软件 bug、额度不够〔2026-06-06-daily#11〕〔2026-06-19-daily#15〕〔2026-06-29-daily#12〕 |
| 2026-07 | 上线 Gemini 3.6 Flash 并全员重置周额度，群里反应冷淡〔2026-07-22-daily#13〕 |
| 2026-10 | 地区检测收紧，有账号被标记不可用〔2026-10-13-daily#2〕〔2026-10-16-daily#6〕；两位群友写文章首选 Argon，入口在 agy〔2026-10-25-daily#4〕 |
| 2026-11 | 11 月 18 日、23 日和感恩节前后多次重置，Pro 档开放 Carbon〔2026-11-18-daily#13〕〔2026-11-23-daily#4〕〔2026-11-27-daily#3〕；`--agent` 4 倍扣费风波、反代封号〔2026-11-29-daily#3〕〔2026-11-30-daily#1〕 |
| 2026-12 | 24 日周中重置额度、周期不变，一位群友说「相当于多送了一周」〔2026-12-24-daily#8〕 |
