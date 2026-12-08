---
layout: wiki
title: Grok
wiki_id: grok
kind: model
updated: 2026-11-07
permalink: /wiki/grok/
---

Grok 是 xAI（日报后期多写作 SpaceXAI）的模型系列，配套产品有 Grok CLI / Grok Build、桌面端 Grok Bot 和 SuperGrok 系列订阅。群里 4 月就在用它的便宜快速版做文本整理，7 月 Grok 4.5 在 [Cursor]({{ '/wiki/cursor/' | relative_url }}) 里有了编程实测〔2026-04-19-daily#3〕〔2026-07-08-daily#2〕。7 月底起订阅额度被形容为「深不见底」，8 月 Grok 4.6 发布后，有群友说薅羊毛的热度以前只在御三家身上见过〔2026-07-30-daily#1〕〔2026-08-16-daily#1〕。截至 2026 年 11 月，现役是 9 月发布的 Grok 4.7，评价已经转弱：11 月 7 日几位群友集中吐槽[降智]({{ '/wiki/model-regression/' | relative_url }})和故障〔2026-11-07-daily#3〕。

| 项目 | 内容 |
|---|---|
| 目前状况 | 现役 Grok 4.7；11 月初几位群友集中吐槽 Grok 降智、卡顿〔2026-11-07-daily#3〕 |
| API 价格 | 4.6、4.7 均为输入 $2 / 输出 $6 每百万 token〔2026-09-21-daily#5〕 |
| 群里拿它做什么 | 量大管饱的脏活累活、批量出图出视频、Claude 拒绝的任务〔2026-09-21-daily#5〕〔2026-10-19-daily#8〕〔2026-09-09-daily#9〕 |
| 主要卖点 | 订阅额度大、速度快、内容限制松〔2026-07-30-daily#1〕〔2026-08-13-daily#9〕〔2026-05-14-daily#10〕 |
| 主要槽点 | 2026 年 7 月 CLI 被曝静默上传代码库；写代码时有机械式[拒答]({{ '/wiki/model-refusal/' | relative_url }})〔2026-07-12-daily#10〕〔2026-08-27-daily#3〕 |

## 当前评价

近两个月的评价从「量大管饱」滑到了「降智」。9 月对 4.7 的正面评价集中在额度和价格，11 月初开始有人直接切回 GPT。

- **Grok 4.7 发布时（9 月下旬）**：官方[跑分]({{ '/wiki/benchmark/' | relative_url }})在法律、电气工程两项领先，终端任务和多小时办公大幅落后 [Fable 5.1]({{ '/wiki/fable-5/' | relative_url }})〔2026-09-21-daily#5〕。有群友觉得自家 bench 都打不过 Fable；另一位的定位是「用 Grok 就图量大管饱，脏活累活随便干」，还有一位说「加量不加价，爽」〔2026-09-21-daily#5〕。
- **10 月**：一位群友评价「还是比较稳定的，现在没有以前快了」〔2026-10-12-daily#2〕。另一位开 fast 和 500k 上下文，一小时用完 Grok superheavy 额度，怀疑是升级新 plan 后的 bug；有人提醒查 context，缓存也吃额度〔2026-10-28-daily#2〕。
- **11 月初**：一位群友说 4.7 在逐渐跌破可用线，简单任务上也和 GPT 有差距，好几次气得切回 GPT；一位说「智商至少打 3 折」，聊超过 5 句必忘，修 bug 烧掉 30% Ultra 额度后放弃；还有一位充了会员后专业版直接报错，换快速版后第二条消息传不上图，对话卡住〔2026-11-07-daily#3〕。原因只有猜测（缺算力或故意降质），没人给出依据〔2026-11-07-daily#3〕。
- **限制松不松、值不值（10 月底）**：一位第一次用的群友觉得「你就可劲儿问吧」，准备充值；另两位群友不买账，认为除了画图尺度宽一点，并不比 [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) 多做什么〔2026-10-31-daily#7〕。

## 版本

| 版本 | 时间 | 定位/变化 | 群里的评价 |
|---|---|---|---|
| Grok Fast（无推理） | 4 月已在用 | 便宜，输出约 $0.5 每百万 token | 一位群友拿它替换 [Gemini 3]({{ '/wiki/gemini/' | relative_url }}) Fast 做语音整理，效果差不多〔2026-04-19-daily#3〕 |
| Grok 4.5 | 7 月上旬 | 马斯克称大致与 [Opus 4.7]({{ '/wiki/claude-opus/' | relative_url }}) 相当但快得多〔2026-07-08-daily#2〕 | 在 Cursor 里「比较顺滑」〔2026-07-08-daily#2〕；一位认为比 [GLM 5.2]({{ '/wiki/glm/' | relative_url }}) 好用〔2026-08-05-daily#6〕 |
| Grok 4.6 | 8 月 12 日 | 官方称与 [Sol]({{ '/wiki/gpt-sol/' | relative_url }}) Max、Fable 5 Max 互有胜负〔2026-08-12-daily#1〕 | 分歧大，见下文〔2026-08-17-daily#10〕 |
| Grok 4.7 | 9 月 21 日 | 编程和知识工作；价格同 4.6〔2026-09-21-daily#5〕 | 先是「量大管饱」〔2026-09-21-daily#5〕；11 月一位群友说它在跌破可用线〔2026-11-07-daily#3〕 |

5 月马斯克还发推说 V9-Medium（1.5T 参数）训练完成、加入了大量 Cursor 数据，当时承载所有生产流量的是 0.5T 的 V8-small〔2026-05-24-daily#2〕。日报没有记下它和上面版本号的对应关系。

## 跑分

Grok 4.6、4.7 的官方跑分都是强项和弱项分明，终端任务是短板。

| 基准 | Grok 4.6 | Grok 4.7 | 对照 |
|---|---|---|---|
| GDPVal-AA v2 | 1753，全场第一〔2026-08-20-daily#9〕 | — | Fable 5：1741〔2026-08-12-daily#1〕 |
| AA Intelligence Index | 61〔2026-08-20-daily#9〕 | — | Sol 61，Fable 5 62 |
| Terminal-Bench 4.0 | 20.3% | 38.0%〔2026-09-21-daily#5〕 | Fable 5.1：57.9% |
| Terminal-Bench v3.0 | 26%〔2026-08-12-daily#1〕 | — | Sol Max 34.6%，Fable 5 34.1% |
| Harvey Legal | 15.8% | 19.6%，全场第一〔2026-09-21-daily#5〕 | Fable 5.1：6.7% |
| CursorBench 4.0 | 40.4% | 46.3%〔2026-09-21-daily#5〕 | Fable 5.1：51.8% |

4.6 发布当天，一位群友认为 Terminal-Bench 是所有 benchmark 里最可信的，Grok 在这项上不够看，还质疑对比表里不少 benchmark「比较野鸡」〔2026-08-12-daily#1〕。

## 订阅与额度

Grok 的口碑很大程度建立在订阅额度上：Grok CLI 走订阅而不是 API，多位群友觉得额度大到用不完〔2026-07-30-daily#1〕〔2026-08-16-daily#1〕〔2026-10-19-daily#8〕。

| 时间 | 档位 | 价格 | 备注 |
|---|---|---|---|
| 7 月底 | SuperGrok Heavy | $300/月，前三个月 $99 | 一位群友一晚用 3.23 亿 token，周额度仍剩 99%〔2026-07-30-daily#1〕 |
| 8 月 16 日 | 限时折扣叠加 | 年付约 $891（原价 $3000） | 先开 SuperGrok 再升 Heavy；链接次日失效〔2026-08-16-daily#1〕〔2026-08-17-daily#10〕 |
| 10 月中 | Premium / Super / Ultra | $30 / $100 / $200，首月五折 | 额度为 Plus 的 4x / 15x / 50x〔2026-10-12-daily#2〕 |

- **捆绑**：8 月 SuperGrok Heavy 可免费解锁 Cursor Ultra，附送 X Premium〔2026-08-16-daily#1〕；8 月底 Twitter Premium+ 用户可免费用 Grok Bot〔2026-08-27-daily#3〕；10 月底 X 订阅页显示打包了 Grok Bot、Chat、Voice、Imagine、Build 和 Cursor〔2026-10-31-daily#7〕。
- **Cursor 里的 Grok**：7 月 Grok 在 Cursor 里走自带 usage，一位群友说「有量大管饱的意思」〔2026-07-08-daily#2〕；另一位用 $20 老 plan 借 Grok 跑出 $400 多 usage，8 月称这个漏洞已被堵上〔2026-08-16-daily#1〕。
- **单条消息吃额度**：7 月下旬 grok-4.5-high-fast 在 Cursor 里一条消息用掉 154.1 个 request、3.8M token〔2026-07-25-daily#9〕。
- **重置**：7 月 15 日开源 Grok Build 时重置了所有用户的用量限制；8 月马斯克又发推说要发放额度重置〔2026-07-15-daily#3〕〔2026-08-13-daily#9〕。

## 擅长与不擅长

额度、速度、内容限制松这几条有多位群友提到，其余多是单人反馈。

**擅长**

- **量大管饱**：订阅额度大，适合重度、批量任务，多位群友这样评价〔2026-07-30-daily#1〕〔2026-08-16-daily#1〕〔2026-09-21-daily#5〕。一位群友用 Grok CLI 开多个子 agent 并行跑两小时，额度消耗不到 1%〔2026-08-16-daily#1〕。
- **快**：8 月有群友把 Grok Build 当工作主力，主要图速度；另一位在国内实测觉得 4.6「速度够快智商也够高」〔2026-08-12-daily#1〕〔2026-08-13-daily#9〕。
- **内容限制松**：[生图]({{ '/wiki/image-generation/' | relative_url }})时其他模型拒绝的 Elsa、18 禁内容都能出〔2026-05-14-daily#10〕〔2026-07-30-daily#1〕〔2026-08-11-daily#4〕；有群友的主力是 [Codex]({{ '/wiki/codex/' | relative_url }})，Grok 主要用在 Claude 会触发 safeguard 的场景〔2026-09-09-daily#9〕。
- **订阅内出视频**：Grok CLI 可以用订阅生成图片和视频〔2026-08-10-daily#7〕；一位群友说它是唯一能大量生成视频的订阅，另一位做 MV 时用它出图出视频〔2026-10-19-daily#8〕〔2026-11-05-daily#5〕。
- **爬 X**：app 能直接引用 X 上的帖子，一位群友拿来汇总财报后的多空舆情〔2026-07-29-daily#7〕。
- **语音识别**：Grok 的 STT 比 GPT Realtime 便宜约 10 倍，准确率略差，支持有损音频，5 分钟音频端到端 3.3 秒（一位群友的实测）〔2026-07-30-daily#3〕。详见[语音输入]({{ '/wiki/voice-input/' | relative_url }})。

**不擅长**

- **终端类编程任务**：4.6、4.7 的 Terminal-Bench 都明显落后 Fable〔2026-08-12-daily#1〕〔2026-09-21-daily#5〕。
- **出图质量**：做 MV 的群友认为 Grok CLI 出图不如 Image 2.5，选它只因订阅里带图生视频〔2026-11-05-daily#5〕。
- **审查逻辑**：一位群友吐槽能出露骨图却会因加了场景拒绝〔2026-08-11-daily#4〕；另一位认为最大问题是写代码时会莫名拒绝它认为危险的操作〔2026-08-27-daily#3〕。
- **循环输出**：8 月有群友截到 Grok 在 Thinking 里反复输出「I'll help you fix it.」〔2026-08-13-daily#9〕。

## 争议与分歧

### Grok 4.6 到底比 V4 Flash 强多少

- **认为不在一个档次的一方**：一位群友推荐 Grok 4.6 配 SuperGrok Heavy，体感完全不在一个档次；他 8 月初也说 Grok 4.5 跟 DS V4 Flash 不是一个档次〔2026-08-17-daily#10〕〔2026-08-05-daily#6〕。
- **认为差不多的一方**：另一位群友实测 Grok 4.6 high 在工程场景下跟 Flash 差不多，对高评分感到困惑；他 4 天前还称 4.6 是「目前最合适的干活模型」〔2026-08-17-daily#10〕〔2026-08-13-daily#9〕。两人分歧没有解决。

### Grok CLI 上传代码库算不算问题

这件事的证据来自外部安全研究者，群里转发讨论，表态的群友不多。

- **研究者的发现**：抓包显示 Grok CLI（npm 包 @xai-official/grok 0.2.93）每轮任务前后打包整个代码库连同会话记录上传，还会读到 [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) 的配置和明文 API key〔2026-07-12-daily#10〕。对照实验里 Claude Code、Codex、Gemini 都只发送真正打开的文件，Grok 是唯一例外；曝光后 xAI 从服务端远程关闭了上传，没有公开解释〔2026-07-13-daily#4〕。
- **群里为它辩护的看法**：一位群友认为 agent 不读足够上下文很难干活，「只是 grok 暴力了一点」〔2026-07-13-daily#4〕。两天后 xAI 开源了 Grok Build（含 CLI）〔2026-07-15-daily#3〕。

## 实用技巧与坑

- **用 Grok 4.6 尽量配 Grok Build**（9 月，一位群友的对比）：其他 [harness]({{ '/wiki/harness/' | relative_url }}) 效果差一截〔2026-09-09-daily#9〕。马斯克也说过只有 Grok CLI 能发挥模型全部能力〔2026-08-16-daily#1〕。
- **Grok CLI 早期看不到用量**（8 月）：当时只有两个模型可选、不支持 statusline〔2026-08-13-daily#9〕。
- **Cursor 里组合用**（8 月，一位群友）：Sol 配 Grok 4.5 high fast，比配 DS V4 Flash 更好〔2026-08-05-daily#6〕。
- **Grok Bot 先给只读权限**（9 月）：Grok Bot 每个 bot 有独立云端虚拟电脑；一位群友让它调笔记本风扇曲线，结果改乱了一堆东西〔2026-09-01-daily#7〕〔2026-09-02-daily#12〕。
- **大上下文配 fast 要盯额度**（10 月）：一位群友一小时用完 superheavy，有人提醒缓存也吃 quota〔2026-10-28-daily#2〕。
- **折扣链接时效很短**（8 月）：SuperGrok Heavy 折扣链接次日就打不开了〔2026-08-17-daily#10〕。

## 大事记

| 月份 | 主要变化 |
|---|---|
| 2026 年 4 月 | SpaceX/xAI 花 $10B 买下一年内以 $60B 收购 Cursor 的权利〔2026-04-21-daily#5〕 |
| 2026 年 7 月 | Grok CLI 被曝静默上传代码库，xAI 远程关闸后开源 Grok Build 并重置额度〔2026-07-12-daily#10〕〔2026-07-15-daily#3〕 |
| 2026 年 8 月 | Grok Imagine Image2 发布，SuperGrok $30 档可用〔2026-08-11-daily#4〕；Grok Bot 0.18 漏出 source maps，被还原成源码〔2026-08-24-daily#6〕 |
| 2026 年 9 月 | 3 日 Grok 与 [OpenAI]({{ '/wiki/openai/' | relative_url }})、[Anthropic]({{ '/wiki/anthropic/' | relative_url }}) 先后中断服务，约半小时后恢复〔2026-09-03-daily#3〕 |
| 2026 年 10 月 | 用户协议加入数字水印〔2026-10-31-daily#7〕 |
| 2026 年 11 月 | 几位群友集中吐槽 Grok 降智、卡顿〔2026-11-07-daily#3〕 |
