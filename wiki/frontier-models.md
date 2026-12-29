---
layout: wiki
title: 前沿模型
wiki_id: frontier-models
kind: hub
updated: 2026-12-26
permalink: /wiki/frontier-models/
---

本页横向比较群里常用的六条闭源前沿模型线：Anthropic 的 Fable、Opus，OpenAI 的 GPT-6 Astra、Sol，Google 的 Gemini，xAI 的 Grok。日报存档期间，一位群友统计的「体感霸权模型」从 GPT-5.5 换到 Fable 5，再到 GPT-6 Astra 和 Opus 5.5，单个模型的领先期短的只有十几天〔2026-09-28-daily#6〕。截至 2026 年 12 月下旬，9 月以后的分工讨论多围绕 Opus 5.5 和 Astra 展开，11 月下旬 Gemini 4 Neon 成了几位群友的新主力，12 月几位群友用 Neon 定方向或对接、Astra 或 GPT 执行〔2026-10-13-daily#5〕〔2026-11-17-daily#2〕〔2026-11-29-daily#2〕〔2026-12-01-daily#1〕〔2026-12-11-daily#3〕。12 月 21 日 Opus 5.6 同价接替 5.5；24 日有两位群友表示弃用 Claude，都看好 GPT-6.3 Astra 配 Neon，其中一位已把主力换过去〔2026-12-21-daily#1〕〔2026-12-24-daily#1〕。多位群友混用多家模型，各人的分工不同〔2026-08-31-daily#3〕〔2026-10-13-daily#5〕〔2026-11-29-daily#2〕。

## 对比

| 成员 | 定位 | 价格/门槛 | 群里的评价 | 目前状况 |
|---|---|---|---|---|
| [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) | Anthropic；和 Mythos 同底层，触发安全分类器时降级给 Opus〔2026-06-09-daily#1〕 | 5.2 每百万 token $8/$40〔2026-11-09-daily#1〕 | 发布当天多位好评〔2026-06-09-daily#5〕；11 月转来的实测嫌太贵，适合规划和指挥〔2026-11-09-daily#1〕 | Fable 5.2；11 月发布时官方建议日常先用 Opus 5.5〔2026-11-09-daily#1〕 |
| [Claude Opus]({{ '/wiki/claude-opus/' | relative_url }}) | Anthropic 主力线，Opus 5 起是 Max 默认模型〔2026-07-24-daily#1〕 | 5.6 为 $4/$20，与 5.5 相同〔2026-12-21-daily#1〕；国内用不了〔2026-09-27-daily#1〕 | 6 月初 4.8 被嫌退步，有人回退旧版〔2026-06-03-daily#1〕；5.5 口碑回升，快、适合调度〔2026-10-02-daily#10〕〔2026-11-13-daily#6〕；5.6 首日三位说强，两位觉得提升不明显（其中一位说快了很多）〔2026-12-21-daily#1〕 | Opus 5.6（12 月 21 日）〔2026-12-21-daily#1〕；11 月（5.5）已有群友遇到安全拦截变严〔2026-11-02-daily#3〕，5.6 又新增大模型预训练限制，讲 tokenizer 这样的入门问题也会被切回 5.5〔2026-12-21-daily#2〕〔2026-12-22-daily#1〕 |
| [GPT-6 Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) | OpenAI 旗舰，GPT-6 起排在 Sol 之上〔2026-09-22-daily#3〕 | 6.3 API $8/$40〔2026-12-11-daily#1〕；[ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) Pro 或 [Codex]({{ '/wiki/codex/' | relative_url }}) 可用〔2026-09-04-daily#1〕 | 规格明确的长任务强〔2026-10-20-daily#6〕；过度工程、防御式措辞、烧额度〔2026-10-21-daily#1〕〔2026-09-13-daily#1〕 | 6.3 Astra 12 月 11 日发布，官方称同套餐可用量为 6.2 的 3 倍（群友实测单次消耗约 1/3）；首日好评集中在读懂要求、3D、找 6.2 的 bug，仍嫌不讲人话〔2026-12-11-daily#1〕〔2026-12-11-daily#2〕；上线后一周多，开放任务跑偏、额度是否缩水有争议〔2026-12-15-daily#4〕〔2026-12-20-daily#1〕 |
| [GPT Sol 系列]({{ '/wiki/gpt-sol/' | relative_url }}) | 5.6 起的旗舰档命名，GPT-6 起上面多了 Astra〔2026-06-26-daily#1〕〔2026-09-22-daily#3〕 | GPT-6 Sol 降到 $2/$10〔2026-09-22-daily#3〕 | 5.6 执行踏实、不如 Fable 聪明〔2026-07-10-daily#1〕；过度设计、慢〔2026-07-31-daily#17〕 | 6.2 Sol 已进 Codex〔2026-11-17-daily#1〕，两派对立〔2026-11-24-daily#3〕 |
| [Gemini]({{ '/wiki/gemini/' | relative_url }}) | Google；Gemini 4 按元素命名分档〔2026-11-18-daily#1〕 | Neon $3/$15〔2026-11-18-daily#1〕；订阅主要经 [Antigravity]({{ '/wiki/antigravity/' | relative_url }})〔2026-10-25-daily#4〕 | 4 代之前[跑分]({{ '/wiki/benchmark/' | relative_url }})好看体感差〔2026-05-19-daily#4〕；10 月起写作被多位夸〔2026-11-16-daily#9〕 | Neon 成为几位群友主力，多用来定方向、review〔2026-11-29-daily#2〕〔2026-12-01-daily#1〕；12 月中旬发布比 Hydrogen 更快更便宜的 Helium〔2026-12-18-daily#9〕 |
| [Grok]({{ '/wiki/grok/' | relative_url }}) | xAI；群里拿来干量大的脏活和 Claude 拒绝的任务〔2026-09-21-daily#5〕〔2026-09-09-daily#9〕 | 4.7 为 $2/$6〔2026-09-21-daily#5〕；订阅额度大〔2026-07-30-daily#1〕 | 额度大、快、限制松都有人提到〔2026-08-16-daily#1〕〔2026-09-09-daily#9〕〔2026-10-29-daily#3〕；终端编程落后 Fable〔2026-09-21-daily#5〕 | Grok 4.7；11 月初几位吐槽[降智]({{ '/wiki/model-regression/' | relative_url }})卡顿〔2026-11-07-daily#3〕 |

## 档位与价格

三家都按档位出型号，下表按 2026 年 12 月下旬的现行版本，从便宜到贵大致对齐。各家档位的划分和定价不同，对齐只是大致的：OpenAI 的 Sol 在 GPT-6 起降为次一档〔2026-09-22-daily#3〕；Google 的 Carbon 是官方说的最强模型〔2026-11-10-daily#11〕，放在旗舰行，但它的价格和 Opus 5.6 相同，主力行 Google 一格空着。

| 档位 | Anthropic | OpenAI | Google |
|---|---|---|---|
| 轻量 | Haiku 5.5〔2026-10-07-daily#3〕 | GPT-6 Luna〔2026-09-22-daily#3〕 | 4 Hydrogen〔2026-11-18-daily#1〕；12 月中旬起有更便宜的 Helium〔2026-12-18-daily#9〕 |
| 中档 | Sonnet 5.6〔2026-12-21-daily#1〕 | GPT-6.1 Terra〔2026-10-26-daily#7〕 | 4 Neon〔2026-11-18-daily#1〕 |
| 主力 | Opus 5.6〔2026-12-21-daily#1〕 | GPT-6.2 Sol〔2026-11-24-daily#3〕 | — |
| 旗舰 | Fable 5.2〔2026-11-09-daily#1〕 | GPT-6.3 Astra〔2026-12-11-daily#1〕 | 4 Carbon〔2026-11-10-daily#11〕 |

Neon 的定位在 Hydrogen 和 Carbon 之间〔2026-11-18-daily#1〕；4 Argon 被群里认为已被架空或被 Carbon 取代，没有列入〔2026-11-18-daily#1〕。

主力和旗舰档的现行 API 牌价如下。OpenAI 现行的 6.2 Sol 日报没记具体单价，表中给出 GPT-6 Sol 的发布价作参照。

| 模型 | 输入 / 输出（$/百万 token） | 生效 |
|---|---|---|
| Opus 5.6 | $4 / $20 | 2026-12-21 起，与 5.5 相同〔2026-12-21-daily#1〕 |
| Fable 5.2 | $8 / $40 | 2026-11-09 起，比 5.1 便宜 20%〔2026-11-09-daily#1〕 |
| GPT-6 Sol | $2 / $10 | 9 月 22 日发布价〔2026-09-22-daily#3〕 |
| GPT-6 Astra | $10 / $50 | 9 月发布价〔2026-09-03-daily#2〕 |
| GPT-6.3 Astra | $8 / $40 | 2026-12-11 起，与 6.2 相同〔2026-12-11-daily#1〕 |
| 4 Carbon | $4 / $20 | 11 月 30 日后；此前 $2 / $10〔2026-11-10-daily#11〕〔2026-11-18-daily#1〕 |

各家完整的模型阵容、旧版本和历史价格见 [Anthropic]({{ '/wiki/anthropic/' | relative_url }})、[OpenAI]({{ '/wiki/openai/' | relative_url }})、[Google]({{ '/wiki/google/' | relative_url }}) 三个公司页。

## 选型与分工

下表按时期列出群里出现过的分工做法，各行多是一两位群友的个例，不代表全群。负责规划的模型 6–8 月多是 Fable，9 月有人换成 Astra，11 月有人换成 Neon。

| 时期 | 分工 | 谁在这么用 |
|---|---|---|
| 4 月 | coding 用 GPT，写作和深度思考用 Opus | 多位群友〔2026-04-15-daily#3〕〔2026-04-16-daily#11〕 |
| 6–7 月 | 主 agent 用 Opus，卡住时请 Fable 当顾问 | 一位群友提出〔2026-06-10-daily#2〕；7 月官方推荐 Sonnet 5 执行、Fable 5 做 Advisor〔2026-07-07-daily#3〕 |
| 7 月 | Fable 做规划，5.6 Sol 执行 | 两位群友〔2026-07-10-daily#1〕〔2026-07-25-daily#4〕；另一位让 Fable 规划和验收、codex xhigh 干活〔2026-07-09-daily#2〕 |
| 8 月 | Fable 设计 → Opus 编排 → Sonnet 执行 → Fable 检查 | 一位群友〔2026-08-14-daily#10〕 |
| 9 月 | Astra 写 plan，Terra 或 Luna 执行 | 一位群友提出，另一位认可〔2026-09-12-daily#1〕〔2026-09-16-daily#3〕〔2026-09-24-daily#8〕 |
| 9–10 月 | Astra 思考和派活，Opus 5.5 干活 | 两位群友〔2026-09-30-daily#9〕〔2026-10-13-daily#5〕；另一位让 Opus 当中层、Sonnet 和 Sol 当劳工〔2026-10-13-daily#5〕 |
| 10–11 月 | Claude 写指令或调度，Gemini、Sol 干活 | 一位群友〔2026-10-16-daily#5〕〔2026-11-13-daily#6〕 |
| 11–12 月 | Neon 做计划、带队、对接人或 review，Astra 或 GPT 执行、开荒；有人再加 Claude 做第三方 review | 几位群友〔2026-11-29-daily#2〕〔2026-11-30-daily#3〕〔2026-12-01-daily#1〕〔2026-12-11-daily#3〕 |
| 12 月下旬 | Neon 当主控，Astra 先做只读勘察，Neon 起草任务文件后交给 Opus 5.6 接着做第二阶段 | 一位群友〔2026-12-24-daily#6〕 |

按场景，群里提到的选择（注明时期和人数）：

- **写作**：4 月多位群友认为 Opus 写作好〔2026-04-16-daily#11〕；7 月底一位群友的排位是 Gemini 最强、GPT 蛮差〔2026-07-30-daily#4〕；10–11 月多位群友夸 Gemini 4 写作，有人最后都让 Gemini 把关重写〔2026-11-16-daily#9〕〔2026-11-23-daily#5〕。GPT 写报告处处免责，是 11 月几位群友的共同抱怨〔2026-11-13-daily#6〕。
- **长任务放手跑**：6 月一位群友用 GPT-5.5 一个目标跑几十小时〔2026-06-06-daily#3〕；7 月一位群友说用 GPT-5.6 时可以 set and forget，用 Claude 或 Gemini 干超过半小时就会焦虑〔2026-07-31-daily#17〕。
- **急活、排障**：10 月一位群友的 Web 应用在福建打不开，Astra 查不出、Opus 5.5 很快查明是域名被屏蔽，另一位附议它处理 incident 更强〔2026-10-01-daily#7〕；11 月一位群友说 Opus 干苦力活「又快又准」，Astra 适合不盯着的时候用〔2026-11-17-daily#2〕。
- **写清楚的大活**：一位群友把苦力活完整写进 markdown 再整个交给 Astra〔2026-11-17-daily#2〕；另一位日常用 6.1 Sol high，审核和设计方案用 Astra〔2026-11-16-daily#8〕；12 月初一位群友认为只要说得清什么是对的，Astra 就是最好的选择，需要发挥时先让 Neon 发挥，再把细节写成「什么是对的」交给 Astra〔2026-12-01-daily#1〕。
- **前端审美**：10 月一位群友认为 Gemini 4 做网站「远远不如 opus 5.5」〔2026-10-14-daily#1〕；11 月底换到 Neon 的群友也承认前端还是 Opus 5.5 好〔2026-11-29-daily#2〕。
- **守规则的细活**：12 月初一位群友在文档里写明 comment 必须锚定原文，Opus 和 Fable 从没出错，Neon 一上来就把 comment 删了；另一位也说 Neon 干细活会出错〔2026-12-01-daily#1〕。
- **写代码与复合型工作**：12 月初一位群友认为 coding 还是 Opus「独一份儿」，带 research 的复合型工作用 Astra 6，Fable 好但太贵〔2026-12-01-daily#1〕。
- **开放式科研优化**：12 月初群里转的一篇文章介绍，一个天文团队让编程 agent 反复改写海王星外天体搜索程序，同样设置下 Fable 5.2 第 3 轮就超过 Opus 5.5 跑 152 轮的最好成绩；两种方案的总账面成本分别是 238 美元（Fable）和 630 美元（Opus）〔2026-12-03-daily#3〕。
- **简单活图速度**：7 月一位群友简单任务用 Gemini 3.5 Flash，难任务用 Opus，因为「一次能完工不返工」〔2026-07-07-daily#18〕；8 月他把简单活交给 Grok fast 和 Gemini Flash，大活才上 Sol xhigh〔2026-08-22-daily#7〕。

几条跨模型的经验：

- **plan 用最好的，执行可以低两档**：8 月两位群友这样总结 effort 分档〔2026-08-10-daily#8〕。
- **执行模型不能太差**：7 月一位群友认为执行总会遇到意料之外的事〔2026-07-21-daily#1〕；9 月有群友说 Astra 规划、Terra 执行能跑十几小时，7 月那位群友补充前提是执行时没有意外〔2026-09-16-daily#3〕。
- **分工未必省钱**：7 月转来的一篇博客实测称，Opus 写计划交给 Gemini Flash 实现，比 Opus 单干还贵 14%，因为便宜模型要把代码再读一遍；群里有人提醒真伪未知〔2026-07-23-daily#10〕。
- **订阅是主力，API 补量**：9 月一位群友认为只需订一两家 SOTA 的 Coding Plan，其余走 API〔2026-09-14-daily#6〕；11 月日报介绍的一篇长文把四家订阅排成 Opus 5.5 智能上限最高、OpenAI 额度厚、Gemini 能扛日常开发、Grok 落后半个身位但补贴率高〔2026-11-23-daily#8〕。
- **永远备一个**：6 月 Fable 断供后有群友总结「不要依赖会随时断供的东西」〔2026-06-14-daily#12〕；7 月 Codex 深夜宕机后另一位说「永远要有第二个模型」〔2026-07-26-daily#6〕；12 月讨论额度用完怎么办时，有人给每个 session 配一份模型顺序，一个额度用完就自动切到下一个〔2026-12-26-daily#6〕。

## 争议与分歧

### OpenAI 和 Anthropic 谁更靠得住

7 月起，群里反复拿两家的「性格」作比较：GPT 系偏谨慎、过度工程，Claude 系偏发散、会偷懒〔2026-07-31-daily#17〕〔2026-08-31-daily#3〕。分歧在哪种毛病更能忍。

- **认为 GPT 更可托付的一方**：一位群友让两边同时审计税表和租房流水，都是 Codex 挑出更多问题〔2026-07-31-daily#17〕；8 月有群友说 Sol 很听话，Claude 经常不知道要干啥〔2026-08-30-daily#13〕；一位群友的说法是 over-engineering 是作风问题、好解决，偷懒是态度问题、不好解决〔2026-08-31-daily#3〕；12 月 24 日一位群友担心核心代码被 Claude 改坏、要弃用它，觉得 6.3 Astra 配 Neon 效果很好，另一位宣布弃用 Claude、主力换成同一组合，还有一位嫌它不知道什么时候降智、排查成本太高〔2026-12-24-daily#1〕。
- **认为 Claude 更好用的一方**：8 月一位群友让三家跑类似的 goal 任务，Claude 和 Grok 十小时内完工，Codex 跑了 48 小时，把 10 个 issue 膨胀成 80 个〔2026-08-24-daily#1〕；11 月一位群友说 Claude 两三轮就能和仓库历史 context 对齐，Astra 是「靠智商硬上」〔2026-11-16-daily#8〕；另一位被封号后从 Claude 换成 [GLM]({{ '/wiki/glm/' | relative_url }})、Codex 和 [DeepSeek]({{ '/wiki/deepseek/' | relative_url }})，同样的 token 只干完一半左右的活〔2026-11-10-daily#9〕。

### 智能是不是已经溢出

- **认为溢出的一方**：9 月一位群友说 90% 以上的任务都在用便宜模型，10 月又说 95% 以上，只有长时间自主或一点错都不能犯的任务才需要强模型〔2026-09-02-daily#4〕〔2026-10-13-daily#5〕；11 月又有至少四位群友说智能已经溢出或够大多数行业用〔2026-11-16-daily#8〕〔2026-11-24-daily#3〕。
- **认为不够的一方**：一位群友说几年前的一句话 TODO 至今仍要扩写 100 倍 AI 才能干好〔2026-11-13-daily#6〕；另一位认为 Astra 这一级也常犯错，尤其是视觉类的活〔2026-11-16-daily#8〕。

12 月初还有一位群友换了个角度：模型能力普遍到了一个阶段，各家的特色比能力水平更重要〔2026-12-01-daily#2〕。

### 榜单能不能信

9 月底到 12 月初的几份排名，除社区 Tier List 外都有群友质疑或追问。AA 指数换版后分数会变：同是 Neon，v5.0.2 是 62，v5.1 是 59，跨版本的分数不宜直接比〔2026-12-02-daily#3〕〔2026-12-21-daily#1〕。

| 榜单 | 结果 | 群里的反应 |
|---|---|---|
| 社区 Tier List（9 月） | Opus 5.5 独占 SSS，Astra SS〔2026-09-27-daily#1〕 | 同期有群友降级 OpenAI 续费〔2026-09-27-daily#1〕 |
| 群友自测（9 月底） | Astra 当裁判时 6.1 Sol 第一，换 GLM 当裁判 Opus 5.5 第一〔2026-09-30-daily#9〕 | 有群友怀疑 Astra 裁判不中立〔2026-09-30-daily#9〕 |
| AA 指数 v5.0（10 月底） | Opus 5.5 58，Astra 57，Fable 5.1 只有 49〔2026-10-29-daily#3〕 | 一位群友称「完全扯淡」〔2026-10-29-daily#3〕 |
| GDPx 软件工程（11 月） | Fable 5.2 24.4% 断档，6.2 Astra 13.3%〔2026-11-26-daily#1〕 | 只有 15 题，两位群友不信〔2026-11-26-daily#1〕 |
| AA 指数 v5.0.2（12 月初） | Fable 5.2 65，6.2 Astra 与 Neon 并列 62〔2026-12-02-daily#3〕 | 有群友问为何 Astra 用起来更笨，另一位答榜单题目说得清楚，Astra 怕模糊任务〔2026-12-02-daily#3〕 |
| AA 指数 v5.1（12 月下旬，引自 Anthropic 官方对比表） | Opus 5.6 65，6.3 Astra 61，Sonnet 5.6 与 Neon 并列 59〔2026-12-21-daily#1〕 | 一位群友注意到 Sonnet 5.6 和 Neon 同分〔2026-12-21-daily#1〕 |

日报摘录的这份官方对比表里，Opus 5.6 各项都高于 6.3 Astra，但不是全部第一：AutomationBench 1.5 上 Gemini 4 Neon 以 71.0% 居首，Opus 5.6 是 63.0%〔2026-12-21-daily#1〕。

### 谁领先谁

11 月中旬，两位群友给出了相反的排序〔2026-11-15-daily#1〕。

- **Anthropic 领先**：一位群友认为 OpenAI 落后 Anthropic 约 3 个月，依据是相同 prompt 的游戏 demo 对比中 Opus 5.5 明显强于 Astra。
- **OpenAI 领先**：另一位认为 Anthropic 落后 OpenAI，依据是 GPT-6 Pro 9 月就几乎复刻了完整的 Minecraft，Fable 做后端「也有点拉」；前一位回应比较必须在相同环境下做。

## 格局变化

| 月份 | 主要变化 |
|---|---|
| 2026-04 | 多位群友 coding 用 GPT、写作用 Opus〔2026-04-15-daily#3〕〔2026-04-16-daily#11〕 |
| 2026-06 | Opus 4.8 口碑退潮，有群友转向 Codex〔2026-06-04-daily#2〕；Fable 5 发布三天后被纳入[出口管制]({{ '/wiki/export-control/' | relative_url }})断供，6 月 30 日解除〔2026-06-12-daily#2〕〔2026-06-30-daily#3〕 |
| 2026-07 | 5.6 Sol 以 Fable 一半的价格发布〔2026-07-09-daily#2〕；Opus 5 以一半价格接近 Fable 5〔2026-07-24-daily#1〕 |
| 2026-08 | Grok 订阅折扣引来一轮薅羊毛，热度被比作御三家〔2026-08-16-daily#1〕 |
| 2026-09 | Astra（3 日）和 Opus 5.5（22 日）相继发布，一位群友统计的体感领先从 Fable 换到 Astra 再到 Opus 5.5〔2026-09-28-daily#6〕 |
| 2026-10 | Gemini 4 Argon 13 日起可用〔2026-10-13-daily#1〕，写作口碑起来〔2026-10-25-daily#4〕；Carbon 在 AA 指数上拿到 59 分〔2026-10-28-daily#1〕 |
| 2026-11 | Fable 5.2 降价 20%〔2026-11-09-daily#1〕，6.2 Astra、Sol 上线〔2026-11-17-daily#1〕；几位群友从 Opus 换到 Neon〔2026-11-29-daily#2〕；29 日 OpenRouter 上 Google 模型花费今年首次超过 Anthropic〔2026-12-01-daily#2〕 |
| 2026-12 | GPT-6.3 Astra（11 日）和 Opus 5.6、Sonnet 5.6（21 日）相继上线，API 价格都没变〔2026-12-11-daily#1〕〔2026-12-21-daily#1〕；OpenAI 推出 GPT-Ada，不对公众开放，只给经过审查的企业和研究机构〔2026-12-21-daily#3〕；24 日两位群友表示弃用 Claude，看好 6.3 Astra 配 Neon〔2026-12-24-daily#1〕 |
