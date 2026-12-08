---
layout: wiki
title: OpenCode
wiki_id: opencode
kind: tool
updated: 2026-10-23
permalink: /wiki/opencode/
---

OpenCode 是开源的编程 agent 工具，也是一个 [Harness]({{ '/wiki/harness/' | relative_url }})：群友拿它接 [Codex]({{ '/wiki/codex/' | relative_url }}) 订阅和 [DeepSeek]({{ '/wiki/deepseek/' | relative_url }})、[GLM]({{ '/wiki/glm/' | relative_url }}) 等国产模型，有人用它并行跑 subagent、一跑一两天〔2026-04-27-daily#4〕〔2026-05-14-daily#4〕。5 月群里讨论过要不要装 Oh My OpenCode（OMO）插件，月底有两位群友说已经卸掉，另一位的插件被 agent 误删后反而觉得原生功能够用〔2026-05-29-daily#3〕。7 月有人发现 OpenCode 里能选 [GPT-5.6 Sol]({{ '/wiki/gpt-sol/' | relative_url }}) Pro，三天后被证实拿到的一直是普通 Sol〔2026-07-13-daily#8〕。截至 2026 年 10 月，群里关于 OpenCode 的讨论大多围绕一位群友开发的第三方手机客户端，对 OpenCode 本身的新评价不多〔2026-10-17-daily#8〕〔2026-10-18-daily#11〕。

| 项目 | 内容 |
|---|---|
| 群里怎么用 | 接 Codex 订阅〔2026-07-15-daily#12〕，或接 DeepSeek、GLM〔2026-05-14-daily#4〕；手机遥控 agent〔2026-07-15-daily#12〕 |
| 不能接的 | [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) 订阅：走 OpenCode 违反 ToS〔2026-07-15-daily#12〕 |
| 自家服务 | 推理服务 Zen、Go 版〔2026-07-31-daily#7〕〔2026-06-22-daily#4〕；Go 8 月被怀疑高峰期掺水〔2026-08-18-daily#3〕 |
| 主要槽点 | 一位群友说同样任务比原生 Codex 慢很多〔2026-07-15-daily#12〕；OMO 插件慢、添乱〔2026-05-29-daily#3〕 |
| 用户量 | 7 月转来的文章称 1300 万月活、ARR 近 6000 万美元〔2026-07-31-daily#7〕 |

## 当前评价

只依据 8 月下旬到 10 月的讨论。这段时间群里聊的大多是一位群友开源的第三方 OpenCode 客户端和家庭部署〔2026-08-26-daily#10〕〔2026-09-20-daily#4〕〔2026-10-17-daily#8〕〔2026-10-18-daily#11〕；平台本身只有 8 月底限时免费的 Ox Alpha 引起过讨论（见大事记）〔2026-08-21-daily#6〕，没有对 OpenCode 这个 harness 的新一轮评价。

- **客户端更新快，fork 跟不上**：8 月底客户端可以在 App 里动态增删模型，作者还写了 shim 让 [DSH]({{ '/wiki/dsh/' | relative_url }}) 的 Web API 直连 OpenCode；@80-HD 说自己 fork 的 iOS 版已经差太多〔2026-08-26-daily#10〕。10 月 @冷静的麋鹿 让 agent 把上游 7 月 18 日到 10 月 18 日合并的 83 个 PR 全部移植过去，他认为最有用的是在 iPhone 上「边看文件边聊天」〔2026-10-18-daily#11〕。
- **语音入口**：10 月这个 iOS 客户端把实验性的 Car Mode 换成全双工的 Ambient Mode，可以用语音提交新 job、查进度、继续操控老 job；作者一口气聊了半小时，「她当 PM，我问问进度」〔2026-10-17-daily#8〕。7 月的 Car Mode 作者自己说「基本没啥用」，@80-HD 也觉得体验一般〔2026-07-28-daily#18〕。
- **给家人用**：9 月 @80-HD 嫌客户端功能太多，给家人另搓了个简化版聊天界面〔2026-09-20-daily#4〕。
- **用量**：一位群友让 agent 统计，10 月 1 日到 23 日他在 OpenCode 里开了 530 个会话，主会话 241、子代理 289〔2026-10-23-daily#9〕。

## 典型用法

| 用法 | 做法 | 出处 |
|---|---|---|
| 自然语言调度 subagent | 「100 个任务 5 个一组并行，用 GLM subagent，每组做完 QA，最后用 GPT 加强最差的 10 个」；额度用完自动等待重试，能连跑一两天（一位群友，4 月） | 〔2026-04-27-daily#4〕 |
| 手机遥控 Codex | @80-HD 绝大部分 Codex 流量走 OpenCode，「手机口嗨很方便」；客户端支持多 server 切换（7 月） | 〔2026-07-15-daily#12〕 |
| 多用户私有部署 | 一位群友开源的部署方案：SSH 网关加每人一个 OpenCode 容器，provider 密钥 BYOK，非技术用户填 IP 和端口就能用 | 〔2026-06-24-daily#6〕〔2026-07-26-daily#8〕 |
| 实体按钮入口 | ESP32 客户端（开源）：钥匙链大小的 M5Stick，按住录音、松手转文字建新 session | 〔2026-08-03-daily#8〕 |
| 借 Zen 在 [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) 里用 [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) | @冷静的麋鹿 号被封后的绕法，见下方「实用技巧与坑」（7 月） | 〔2026-07-02-daily#10〕 |

多用户部署的作者说动机是配合客户端给家人用〔2026-06-24-daily#6〕，后来家人确实在用〔2026-07-26-daily#8〕；@80-HD 的家庭版也是在它基础上魔改的〔2026-09-20-daily#4〕。它和 [老鸭汤]({{ '/wiki/lao-ya-tang/' | relative_url }}) 常一起提：日报称它为「老鸭汤量贩版」〔2026-06-24-daily#6〕。作者 6 月公布的审计显示，他的版本相对官方改动很小，只是在官方开发版上加了一层私有运行补丁〔2026-06-30-daily#12〕。

## 争议与分歧

### 要不要装 Oh My OpenCode

OMO 号称 OpenCode 官方 No.1 插件（16.7 万 star），会自动调度 subagent〔2026-05-29-daily#8〕〔2026-05-14-daily#4〕。5 月中旬群里对它态度不一，到月底有几位群友不用了。

- **用过、说好的**：@冷静的麋鹿 早期就用，看重 subagent 主动性和长任务自我驱动，但 5 月中旬也说它和 Codex、Cowork 的功能已经交叉得差不多了〔2026-05-14-daily#4〕。5 月底 @谨慎的树懒 觉得原生思考深度不够，DeepSeek v4 pro 配 OMO 比 Sonnet 4.6 强，「但就是慢」〔2026-05-29-daily#3〕。
- **嫌重、嫌慢或不用了的**：@风趣的海豚 说它没法简单关掉，小任务太重，Codex 升到 5.5 有了 goals 后「用处不大了」〔2026-05-14-daily#4〕。5 月底一位群友的 OMO 被 agent 误删后反而更爽，「常用的那些功能在现在的 OpenCode 里面全都有」；@低调的北极熊 下载第一天就卸了，@沉稳的兔子 说「都 tm 添乱」，@80-HD 说比原生慢很多〔2026-05-29-daily#3〕。
- **建议先用原生**：5 月有群友说 vanilla OpenCode「本身就蛮 Codex 平替的」，加 OMO 有功能也有很多代价〔2026-05-14-daily#4〕。

### 和原生 Codex 比慢不慢

7 月 @沉稳的松鼠 说同样 workload 比原生 Codex 慢很多；@80-HD 说慢一些但能接受；另一位群友补充 OpenCode 已经有 fast 模式〔2026-07-15-daily#12〕。

## 实用技巧与坑

- **Sol Pro 别信模型列表**（7 月）：7 月 10 日有群友发现 OpenCode 里能选 GPT-5.6 Sol Pro，走 Codex 的额度〔2026-07-10-daily#11〕〔2026-07-11-daily#1〕；有群友 20 分钟长任务用掉 5 小时额度的 15%〔2026-07-11-daily#1〕。[issue #36392](https://github.com/anomalyco/opencode/issues/36392) 显示 OpenCode 设了 `reasoning.mode = "pro"`，但走 Codex plugin 时这个字段被丢掉，大家拿到的一直是普通 gpt-5.6；修复 PR 把带 pro 的模型从 GUI 里藏了起来。贴出 issue 的群友又做了 A/B 测试，结论是 Sol 本来就话唠，加不加 Pro 输出都长〔2026-07-13-daily#8〕。
- **Zen 接 Claude Code 要剥字段**（7 月）：Claude Code 请求带 `thinking`、`output_config`、`context_management` 三个 Zen 不支持的字段，上游返回 400，最小 curl 请求却能通过；解法是中间放一个本地代理，只剥这三个字段，其余原样转发〔2026-07-02-daily#10〕。
- **Go 版体感变差时换官方 API 对照**（8 月）：有用户怀疑 Go 在高峰期把 DeepSeek V4 Flash 的请求路由到更便宜的 MIMO，换官方 API 就正常；@沉稳的仓鼠 的解释是第三方 vendor 难控底层版本，也可能是量化版本差异〔2026-08-18-daily#3〕。
- **省额度用 Flash**（8 月）：@务实的灰熊 用 GLM 煲几轮老鸭汤就把周额度烧完，换 Flash 进度条几乎没动〔2026-08-09-daily#3〕。
- **插件定期清理**：@活泼的羊驼 建议有无 OMO 同时跑项目对比体感，再看 OpenCode 有没有把插件里有用的部分做进原生〔2026-05-29-daily#3〕。

## 大事记

| 月份 | 主要变化 |
|---|---|
| 2026-05 | OMO 团队指控 Anthropic 的 ultracode、Dynamic Workflow 抄袭其功能；Dax 此前称 OmO 是「token burner」，并说听到 Anthropic 拿它当封第三方客户端的理由〔2026-05-29-daily#8〕 |
| 2026-06 | 公开数据面板：日活 5 月 28 日 88K、6 月 22 日 136K；模型份额 DeepSeek 占 53.6%，GLM 5.2 第三，没有 Anthropic 和 [OpenAI]({{ '/wiki/openai/' | relative_url }})〔2026-06-22-daily#4〕 |
| 2026-07 | Sol Pro 风波，三天内从「羊毛」到证伪〔2026-07-13-daily#8〕；转来的文章称 1 月 Anthropic 封禁后 DAU 暴涨，Zen 上线八个月年化近 4000 万美元〔2026-07-31-daily#7〕 |
| 2026-08 | Dax 发推说要做最便宜的 AI 提供商〔2026-08-09-daily#3〕；DeepSeek V4 Flash 用量涨 165% 到 58T，居首〔2026-08-11-daily#5〕；限时免费的 Ox Alpha，据群友向内部人士确认是 GLM〔2026-08-20-daily#8〕〔2026-08-21-daily#6〕 |
| 2026-10 | 群友的第三方 iOS 客户端加入 Ambient Mode，语音派活给 OpenCode〔2026-10-17-daily#8〕 |
