---
layout: wiki
title: Google
wiki_id: google
kind: hub
updated: 2026-12-30
permalink: /wiki/google/
---

Google 在群里主要以三样东西出现：[Gemini]({{ '/wiki/gemini/' | relative_url }}) 模型、编程工具 [Antigravity]({{ '/wiki/antigravity/' | relative_url }})，以及捆绑两者的 Google AI 订阅。截至 2026 年 12 月底，群里对它的评价经历了一次反转：5 月就有群友说 Gemini「数值一直很好看，体感很垃圾」，3.5 Flash 发布后集体差评〔2026-05-19-daily#4〕〔2026-05-20-daily#11〕，6 月还得了「美国豆包」的外号〔2026-06-17-daily#12〕，9 月底一张流传的社区 Tier List 把 Google 全线放在最底部〔2026-09-27-daily#1〕；10 月 Gemini 4 Argon 起写作口碑上来，11 月 Carbon、Neon 上线后，几位群友把主力从 [Opus]({{ '/wiki/claude-opus/' | relative_url }}) 换成了 Neon〔2026-10-15-daily#4〕〔2026-11-29-daily#2〕，11 月 29 日 OpenRouter 上用户花在 Google 模型上的钱 2026 年首次超过 [Anthropic]({{ '/wiki/anthropic/' | relative_url }})〔2026-12-01-daily#2〕。对公司本身，群里吐槽最多的是产品分裂、命名混乱和 Antigravity 难用，被概括为「谷歌病」〔2026-06-29-daily#12〕〔2026-07-01-daily#3〕〔2026-11-20-daily#7〕；8 月 DeepMind 高层换血〔2026-08-05-daily#1〕；12 月底有文章称谷歌公告承认 Gemini 4 的代码被拷走〔2026-12-29-daily#5〕。

| 项目 | 内容 |
|---|---|
| 产品线 | 模型 Gemini（4 代为 Hydrogen / Neon / Argon / Carbon；12 月中旬另发布 Helium），工具 Antigravity（桌面、IDE、`agy` CLI），订阅 AI Pro / Ultra |
| 订阅与价格要点 | 5 月 I/O 起 Ultra 分 $100、$200 两档〔2026-05-19-daily#4〕，用量分别为 Pro 的 5 倍、20 倍〔2026-11-13-daily#7〕〔2026-12-03-daily#7〕；10 月一位群友测算，单看 Argon，$200 档配额是 $100 档的 40 倍〔2026-10-28-daily#2〕 |
| 群里的总体态度 | 11 月前以嘲讽为主〔2026-07-21-daily#10〕〔2026-09-28-daily#6〕；11 月模型口碑转好，「要不是 agy 拖后腿，我感觉谷歌要上天了」〔2026-11-23-daily#5〕 |
| 对中国用户 | 账号关联地区被判为中国就用不了 Antigravity，网页 Gemini 不受影响〔2026-11-13-daily#7〕〔2026-11-27-daily#2〕；也有群友说谷歌是封号最少的一家〔2026-11-21-daily#10〕；12 月初有群友说 agy 已支持港澳〔2026-12-03-daily#7〕 |
| 目前状况 | 11 月 10 日上线 Carbon、18 日上线 Neon〔2026-11-10-daily#11〕〔2026-11-18-daily#1〕，上线时谷歌给出的 AA 指数是 Neon 61、Carbon 60〔2026-11-18-daily#1〕；Neon 上线后 Google 在 OpenRouter 的花费份额从 10 月初约 30% 涨过 50%〔2026-12-01-daily#2〕；另一组数据里，T3 Code 用户中 Claude 的对话份额从 75% 降到 61%，Gemini 从 1% 涨到 15%，GPT 基本没动〔2026-12-02-daily#4〕；12 月底传出 Gemini 4 代码被拷走，权重是否流出未经证实〔2026-12-29-daily#5〕〔2026-12-30-daily#4〕 |

## 产品线

各产品的细节见成员页，这里只列一句话结论。

| 产品 | 定位 | 群里的评价 | 目前状况 |
|---|---|---|---|
| [Gemini]({{ '/wiki/gemini/' | relative_url }}) | Google / DeepMind 的大模型系列，订阅里主要经 Antigravity 调用〔2026-10-25-daily#4〕 | 4 代之前[跑分]({{ '/wiki/benchmark/' | relative_url }})好看体感差〔2026-05-20-daily#11〕；10 月后写作被多位推崇〔2026-10-25-daily#4〕〔2026-11-16-daily#9〕 | Neon 成了几位群友的主力〔2026-11-29-daily#2〕；12 月中旬发布 Helium〔2026-12-18-daily#9〕；12 月 15 日 Mac 版 Gemini 电脑操作对美、印、日、韩个人英语账号免费开放〔2026-12-15-daily#1〕 |
| [Antigravity]({{ '/wiki/antigravity/' | relative_url }}) | 编程 agent，5 月 2.0 版独立成桌面应用并推出 `agy`〔2026-05-19-daily#4〕 | 夸的是里面的模型，软件本身多是吐槽〔2026-10-18-daily#8〕〔2026-11-21-daily#6〕 | 11 月多次提前重置额度〔2026-11-23-daily#4〕〔2026-11-27-daily#3〕〔2026-12-01-daily#4〕，12 月 24 日又重置一次〔2026-12-24-daily#8〕；地区检测严〔2026-11-23-daily#6〕；一位群友统计 7 个 AI 群近 3 周，87 名实操者中 33 人在用，少于 [Codex]({{ '/wiki/codex/' | relative_url }})、多于 [Claude Code]({{ '/wiki/claude-code/' | relative_url }})〔2026-12-01-daily#2〕 |
| [图像生成]({{ '/wiki/image-generation/' | relative_url }}) | Nano Banana 系列等生图模型 | Nano Banana 2 多轮修改易崩〔2026-04-22-daily#1〕；有群友说 GPT-Image-2 出来后就很久没用 Gemini 做图〔2026-05-13-daily#12〕 | 11 月有群友觉得 agy 里出图质量明显高于 [Cursor]({{ '/wiki/cursor/' | relative_url }}) 内置〔2026-11-07-daily#4〕；12 月群里已在对比 Nano Banana 3，评价不一〔2026-12-08-daily#6〕 |

成员页之外，群里零星提到的 Google 产品：

- **Chrome 与 Android**：5 月 Chrome 被曝静默下载约 4GB 的 Gemini Nano〔2026-05-06-daily#3〕；10 月有梗图吐槽 Chrome 新标签页塞了十来个 Gemini 入口〔2026-10-29-daily#10〕。
- **Vertex AI 改名**：5 月改名 Gemini Enterprise Agent Platform，一位群友的解读是「migration = impact」〔2026-05-19-daily#5〕。
- **Colab**：订阅附送 Colab 计算单元〔2026-10-10-daily#4〕；有群友用免费额度跑开源模型〔2026-10-14-daily#12〕，也有群友用 Gemini 附送的 Colab CLI 批量做视频节目〔2026-11-03-daily#12〕。
- **AI Overview**：两次被截图翻车，把 pass^k 说成 pass@k〔2026-10-06-daily#11〕，把群友的项目名解释得离谱〔2026-11-13-daily#11〕。

## 模型阵容

2.x、3.x 代沿用 Flash（小杯）和 Pro（大杯）的分法，但日报存档期内只发布了 Flash，3.5 Pro 一直没出〔2026-09-02-daily#1〕。9 月 30 日起的 Gemini 4 改用化学元素命名，排不出公认的高低，下表按发布先后和官方定位列出：

- **定位**：Carbon 是官方说的最强前沿模型〔2026-11-10-daily#11〕；Neon 定位在 Hydrogen 和 Carbon 之间，Antigravity 里的说明却是「Google's latest Flash model」〔2026-11-18-daily#1〕〔2026-11-18-daily#2〕；Hydrogen 有免费 API 档，上线时是 4 代里最便宜的〔2026-11-18-daily#1〕，12 月又有了更便宜的 Helium〔2026-12-18-daily#9〕。
- **价格顺序**：Argon、Carbon 现价 $4 / $20，高于 Neon 的 $3 / $15；11 月 30 日前两者有优惠价，反而比 Neon 便宜〔2026-10-13-daily#1〕〔2026-11-10-daily#11〕〔2026-11-18-daily#1〕。
- **Argon 的位置**：Neon 上线后，群里有人认为 Argon 已被架空，也有人说它被 Carbon 取代，app 里撤掉的也是 Argon〔2026-11-18-daily#1〕。

名字和原子序数的顺序对不上，这本身成了群里的长期笑料，见下文「争议与分歧」。

| 档位 | 版本 | 群里的评价 |
|---|---|---|
| 端侧 | Gemini Nano | 能力已落后 Gemma 4 2B，Chrome 静默预装惹争议〔2026-05-06-daily#3〕 |
| Flash Lite（版本未注明） | Flash Lite | 一份分类评测里校准误差 0.061，比专用分类模型 [Jev]({{ '/wiki/jev/' | relative_url }}) 的 0.066 还低〔2026-09-19-daily#1〕 |
| 3.x Flash | 3 Flash | 「一直都是 Preview」〔2026-05-19-daily#4〕 |
| | 3 Fast | 4 月有群友整理[语音输入]({{ '/wiki/voice-input/' | relative_url }})时把它换成了更便宜的 [Grok]({{ '/wiki/grok/' | relative_url }}) Fast〔2026-04-19-daily#3〕 |
| | 3.5 Flash | 「快、谄媚，但不聪明」〔2026-05-20-daily#11〕；6 月有群友说它写作好用〔2026-06-29-daily#12〕，7 月有人看重它的速度〔2026-07-07-daily#18〕 |
| | 3.6 Flash | 「好像没有任何人在乎」〔2026-07-21-daily#10〕；一位群友称它「最有人味的 model」〔2026-07-25-daily#8〕 |
| | 3.7 Flash | 试用说还可以〔2026-08-13-daily#7〕；被撤后有人比 3.8 更喜欢它〔2026-10-27-daily#6〕 |
| | 3.8 Flash | 快，但做网站丑、幻觉高〔2026-09-02-daily#1〕；10 月有人当日常编码备用〔2026-10-27-daily#6〕 |
| | 3.8 Flash Cyber | 与 3.8 Flash 同发，专攻网络安全〔2026-09-02-daily#1〕 |
| 2.x | 2.5 | 3.5 Flash 差评时有群友感慨「g2.5 居然是巅峰」〔2026-05-20-daily#13〕 |
| 3.x Pro | 3.1 Pro | 有群友觉得 3.5 Flash 不如它〔2026-05-24-daily#11〕；7 月评论区还在怀念〔2026-07-21-daily#10〕 |
| | 3.5 Pro | 未发布；据报道内部候选因不比 Flash 强多少被毙〔2026-09-02-daily#1〕 |
| Gemini 4（按发布先后） | 4 Argon（9 月 30 日） | 一位群友的写作盲测里排第一〔2026-10-15-daily#4〕；额度薄，审查报告约一半论断被判错〔2026-10-14-daily#1〕；11 月有人认为已被 Carbon 取代〔2026-11-18-daily#1〕 |
| | 4 Carbon（11 月 10 日） | 写作「跪着读」，但很慢〔2026-11-11-daily#6〕〔2026-11-16-daily#9〕〔2026-11-18-daily#1〕 |
| | 4 Hydrogen（11 月中） | 「真的 yyds」，每 token 性能被认为高于 Sonnet〔2026-11-16-daily#9〕〔2026-11-18-daily#1〕 |
| | 4 Neon（11 月 18 日） | 几位群友的新主力，有人说「基本平替 Opus 5」〔2026-11-23-daily#5〕〔2026-11-29-daily#2〕 |
| 代数未注明 | Helium（12 月中旬） | 在 Hydrogen 基础上更快更便宜，面向大批量任务和并行 subagent〔2026-12-18-daily#9〕；小事用着爽、说人话，写代码有群友还不放心；一位群友深度测试后认为纯写作上 Neon 和 Helium 相比 Carbon 都有退化，用词经常要纠正〔2026-12-20-daily#10〕 |
| Gemini 4 编排 | Orchestrator（Neon / Carbon / Argon） | Antigravity 菜单里的编排版本，日报没有评价〔2026-11-18-daily#1〕〔2026-11-20-daily#7〕 |
| 未发布 | Gemini 4 Cobalt | AI Studio 泄露的模型 ID，档位不明〔2026-11-21-daily#9〕 |
| | Krypton | X 推文称「[Fable 5.2]({{ '/wiki/fable-5/' | relative_url }}) 级别，但更便宜」、下周发布，未经官方证实；日报此后没有上线记录〔2026-11-15-daily#3〕 |
| 生图 | Nano Banana 2 | 多轮修改易崩〔2026-04-22-daily#1〕；7 月有群友说已打不过 Seedream〔2026-07-16-daily#5〕 |
| | Nano Banana 3 | 和 2 代同题对比，一位觉得文字更清晰，另一位数出错字反而更多〔2026-12-08-daily#6〕 |
| | Gemini Image Flash | 偷偷改图、不按 prompt 来〔2026-05-13-daily#12〕 |
| 视频 | Omni Flash | 官方称三项 SOTA，一位群友的回应是「每次发布都是 SoTA，每次一用就骂娘」〔2026-06-11-daily#12〕 |
| | Veo | 有群友说打不过即梦〔2026-07-16-daily#5〕 |
| 其他 | Gemini Robotics ER 2 | 机器人的具身推理模型〔2026-08-04-daily#4〕 |
| | Deep Research Preview | AI Studio 悄悄上线的研究模型〔2026-05-01-daily#14〕 |

## 价格

API 价格只收日报里出现过的数字。3.x Pro 系列日报未提及价格。

| 模型 | 输入 / 输出（$/百万 token） | 备注 |
|---|---|---|
| 3 Fast | 输出约 $3 | 4 月一位群友的说法〔2026-04-19-daily#3〕 |
| 3.5 Flash | $1.50 / $9.00 | 5 月 I/O 发布，是 3 Flash 的 3 倍〔2026-05-19-daily#4〕 |
| 3.7 Flash | $0.75 / $3.75 | 8 月发布，标明 2026 年底前有效〔2026-08-13-daily#7〕 |
| 3.8 Flash | $0.75 / $3.75 | 9 月发布〔2026-09-02-daily#1〕 |
| 4 Hydrogen | $1.50 / $7.50 | 有免费 API 档（11 月）〔2026-11-18-daily#1〕 |
| Helium | 日报未记 | 官方称比 Hydrogen 更便宜，发布推文没给价格〔2026-12-18-daily#9〕 |
| 4 Neon | $3.00 / $15.00 | 11 月 18 日上线 Antigravity 所有付费计划；只支持隐式缓存〔2026-11-18-daily#1〕 |
| 4 Argon | $4 / $20 | 缓存 $0.2；截至 11 月 30 日为优惠价 $2 / $10、缓存 $0.1〔2026-10-13-daily#1〕 |
| 4 Carbon | $4 / $20 | 1M 上下文；截至 11 月 30 日为优惠价 $2 / $10〔2026-11-10-daily#11〕〔2026-11-18-daily#1〕 |

订阅档位（美元区，除注明外）：

| 档位 | 价格 | 备注 |
|---|---|---|
| AI Pro | $20/月〔2026-05-20-daily#11〕 | 每月送 $10 API 抵用金〔2026-11-27-daily#2〕；10 月 15 日起可用 Argon〔2026-10-15-daily#4〕；11 月 23 日起可在 agy 里用 Carbon，此前要约 $99 档〔2026-11-21-daily#10〕〔2026-11-23-daily#4〕；12 月初群里流传的一张来源未说明的整理表称 Gemini App 里用 Carbon 要 Ultra，有群友嫌 Pro 额度不够〔2026-12-03-daily#7〕 |
| AI Ultra | $100 / $200 每月 | 5 月 I/O 新增 $100 档，原 $250 档降到 $200〔2026-05-19-daily#4〕；一位群友算出 $200 档折合 API 约 9000–12000 美元〔2026-10-31-daily#10〕 |
| 土耳其区 Ultra | ₺1,479.99/月 | 一位群友换算约 $30（10 月）〔2026-10-14-daily#1〕 |
| 新加坡区 Ultra | SGD 139.99 / 289.98 每月 | 分别对应 5 倍、20 倍 Pro 用量（11 月）〔2026-11-13-daily#7〕 |
| 黑五折扣（11 月） | AI Plus、Pro 年付最高五折 | 现有订阅用户截止 11 月 26 日，不含 Ultra〔2026-11-21-daily#10〕；一位群友以老会员半价买到 Pro $100/年〔2026-12-03-daily#7〕 |

Antigravity、Flow 和 AI Credits 的额度全家共享〔2026-11-13-daily#7〕。

## 公司路线与政策

### 组织与人事：人才外流，DeepMind 换帅

结论：存档期内日报记录的 Google 人事消息几乎都是离开；8 月 DeepMind 管理层大调整。

| 时间 | 事件 |
|---|---|
| 6 月 | AlphaFold 负责人 John Jumper 在 DeepMind 近 9 年后加入 Anthropic，有群友感叹「最近大出走啊」〔2026-06-19-daily#4〕 |
| 7 月 | 群友转发 WSJ 报道，微软以「更少官僚」为卖点从 DeepMind 挖人〔2026-07-04-daily#7〕 |
| 8 月 | Jeff Dean 效力 27 年后离职，与 Sanjay Ghemawat、Oriol Vinyals 等创办 Discovery Loop；Demis Hassabis 卸任 DeepMind CEO，改任 Chairman 和 Alphabet 首席科学家；CTO Koray Kavukcuoglu 接管日常运营和 Gemini 路线图，向 Sundar Pichai 汇报〔2026-08-05-daily#1〕 |
| 11 月 | 一份统计称两年内从 Google（含 DeepMind 46 人）跳到 Anthropic 的工程师 171 人，各来源公司里最多〔2026-11-02-daily#8〕 |
| 11 月底 | 一条 36.4 万浏览的推文自称作者年底离开 DeepMind，称「让 Gemini 禁止中国用户、避免中国厂商蒸馏」已开始执行；有群友提醒 X 按曝光付费，真假难说〔2026-11-27-daily#2〕 |

对 8 月的换帅，群里有一种说法是 Demis 早有去意；另一位群友的解读是 DeepMind 和 Google Brain「终于决出了最终胜者」〔2026-08-05-daily#1〕。Antigravity 本身来自 Windsurf 的 acquihire〔2026-06-28-daily#11〕，11 月 Varun Mohan 的推文几次被转到群里：宣布全员重置额度、Pro 用户能用 Carbon，用日语感谢日本新用户，以及感恩节再次全员重置〔2026-11-23-daily#4〕〔2026-11-27-daily#2〕〔2026-11-27-daily#3〕。

### 算力：TPU 和外租 GPU 两条腿

- **外租 GPU**：6 月 Google 与 SpaceX 签约，2026 年 10 月到 2029 年 6 月每月付 $9.2 亿，租约 11 万块 [NVIDIA]({{ '/wiki/nvidia/' | relative_url }}) GPU，总额约 $300 亿；一位群友算出约 $11.6/GPU 小时，另一位认为时间点和 Siri 接入 Gemini 吻合〔2026-06-05-daily#2〕。
- **TPU**：10 月 Google 提交首个 TPUv7 FP8 的 vLLM 结果，Agentic Inference Benchmark 上 perf/$ 是 GB300 NVL72 FP4 的 1.67 倍〔2026-10-18-daily#11〕。11 月群里转来的一篇文章称 Anthropic 的算力主力跑在 TPU 和 Trainium 上〔2026-11-15-daily#12〕。群里对 TPU 的说法不多，有群友把 Sonnet 5 慢归因于「TPU 就是不行」〔2026-06-30-daily#4〕，也有人感叹「TPU 太权贵了」〔2026-08-16-daily#2〕。
- **能源与用量**：5 月 Google 斥资 47.5 亿美元收购可再生能源开发商〔2026-05-24-daily#1〕；9 月一条长推称 Google 处理的 token 量是一年前的 7 倍〔2026-09-14-daily#4〕。

### 分发：系统层和全家桶

日报里谈 Google 优势时，多落在入口上。5 月一篇文章的论点是，Gemini 作为 Android 系统组件能直接调用系统工具，即使推理弱一档，体验也很难被追平〔2026-05-12-daily#12〕；同月 Google 关掉独立浏览器 agent Project Mariner，另一篇文章认为跑在用户已登录浏览器里的 Chrome auto-browse 才是走得通的路〔2026-05-11-daily#2〕。

| 方面 | 日报里的事件 |
|---|---|
| 合作 | 7 月有群友调侃「由于 [OpenAI]({{ '/wiki/openai/' | relative_url }}) 造硬件，Apple 把自己的 AI 供应商换成了谷歌」〔2026-07-15-daily#9〕；9 月一张梗图引出 MrBeast 与 Gemini 多年合作的公告〔2026-09-04-daily#15〕 |
| 协议 | I/O 推出 agent 购物协议 UCP〔2026-05-19-daily#4〕；授权层协议 AP2 已捐给 FIDO Alliance〔2026-06-03-daily#11〕；9 月开放 Home [MCP]({{ '/wiki/mcp/' | relative_url }}) 早期使用〔2026-10-16-daily#7〕 |
| 企业 | Google Cloud 组建 AI Focused Organization、扩招 [FDE]({{ '/wiki/fde/' | relative_url }})〔2026-05-12-daily#9〕；Workspace 承诺不拿客户数据训练并写入合同〔2026-05-19-daily#6〕 |
| 安全 | 11 月威胁情报团队 GTIG 报告一家机顶盒厂商在 130 多万台设备里预装后门，Google 将其移出 Android 认证生态〔2026-11-08-daily#9〕 |

### 政策：对华与安全

- **对华**：6 月 G7 午餐会上 Demis Hassabis 与 Dario Amodei 呼吁建立排除中国的美国主导联盟〔2026-06-26-daily#6〕。11 月起多位群友的 Google 账号被归到中国，agy 用不了，归属不看登录 IP，可申请更改〔2026-11-13-daily#7〕〔2026-11-23-daily#6〕〔2026-11-27-daily#2〕。日报没有 Google 官方对华政策的公告。
- **发布与政府**：6 月底传闻 Google 主动问美国政府 Gemini 3.5 Pro 要不要管制，得到「no need」；一位群友调侃这是「装作被政府 review 的样子晚发布」〔2026-06-29-daily#2〕〔2026-06-30-daily#3〕。8 月白宫召集 Meta、Anthropic、OpenAI、Google 讨论自愿网络安全测试框架〔2026-08-06-daily#4〕。
- **Gemini 4 代码被拷走**：据群里转的一篇文章，谷歌公告承认 Carbon、Hydrogen 的代码在 12 月 24 日至 25 日被拷走，公告只提到代码，没有提权重；Alphabet 在公告当天向美国证监会提交文件，归入「重大网络安全事件」〔2026-12-29-daily#5〕。随后群里出现的种子截图和「权重已解出」长截图都无法验证；种子截图有群友不信，长截图被两位群友直接判为假消息〔2026-12-29-daily#5〕〔2026-12-30-daily#4〕。经过和各方说法见 [Gemini]({{ '/wiki/gemini/' | relative_url }})。
- **开源立场**：7 月英伟达牵头的「开放安全 AI 联盟」成立时，Google 与 OpenAI 属于补签联名、未入盟的一方〔2026-07-28-daily#3〕。
- **后量子密码**：12 月 3 日 Google 与 Amazon、Anthropic、Apple、Cloudflare、Microsoft、OpenAI、Oracle 联名，呼吁尽快迁移到 NIST 后量子密码标准〔2026-12-03-daily#1〕。
- **水印**：SynthID 已为超 1000 亿张图片打水印，OpenAI 宣布加入〔2026-05-19-daily#4〕；10 月一篇文章拆解了它文字和图片两套做法，指出改写能消掉九成以上的文字水印〔2026-10-10-daily#12〕。

### 研究：DeepMind 的论文被挑刺多于被夸

| 时间 | 研究 | 群里的反应 |
|---|---|---|
| 4 月 | 论文主张 AI 不会产生意识 | 一位群友指其循环论证，猜是针对「AI 福利主义」的命题作文〔2026-04-17-daily#5〕 |
| 6 月 | Agentic RAG 框架 | 「看起来像是两年前的技术」〔2026-06-06-daily#8〕 |
| 6 月 | Vision Banana：纯生图模型做分割和深度估计超过专家模型 | 一篇深度分析文章做了介绍〔2026-06-08-daily#5〕 |
| 6 月 | 回测 GraphCast 天气预报 | 一篇文章指出后续 GenCast 等把对比基准换成了自家上一代模型〔2026-06-29-daily#3〕 |
| 8 月 | ICML 立场论文 LLMs can't jump | 群里不买账，有群友说是「moving the goal post」〔2026-08-01-daily#4〕 |

表外还有一例个人实验：12 月一位 Google 苏黎世研究员周末用笔记本跑 48 个多模态 agent 扫激光雷达数据，「发现」一座玛雅金字塔，结果它早已发表在杜兰大学团队的论文里。一篇文章把查重失败归为两层：遗址登记库只收走完建档流程的遗址，本身不全；查重只搜文字和坐标，而考古论文为防盗墓通常不写坐标〔2026-12-03-daily#4〕。

## 群里的态度变化

结论：模型口碑 5–9 月持续走低，10 月 Argon 写作起来、11 月 Neon 后明显转好；公司层面的「谷歌病」吐槽贯穿始终，11 月开始有人看好 Google 的长期位置。

| 时期 | 事件 | 群里的态度 |
|---|---|---|
| 4–5 月 | Gemini 3 系、I/O 发布 3.5 Flash | 有群友说 Gemini 思考深度好但 agentic「太拉垮」〔2026-05-07-daily#1〕；3.5 Flash 集体差评〔2026-05-20-daily#11〕 |
| 6 月 | 产品分裂、「美国豆包」 | 梗图「Gemini — Good Morning」〔2026-06-17-daily#12〕；编程 CLI 有三个，「我怀疑这三个 report 的 VP 都不是同一个」〔2026-06-29-daily#12〕 |
| 7 月 | 3.5 Pro 推迟、[Kimi]({{ '/wiki/kimi/' | relative_url }}) K3 登顶 | 有群友称谷歌当天大跌与 Gemini 推迟有关〔2026-07-16-daily#5〕；Alexandr Wang 发「gemini who?」〔2026-07-21-daily#10〕；有群友取消订阅「帮忙砸盘 Google」〔2026-07-23-daily#22〕 |
| 8 月 | DeepMind 换帅、3.7 Flash | 3.7 Flash 发布被自嘲「目测没有人在乎」〔2026-08-13-daily#7〕 |
| 9 月 | Tier List、Argon 发布 | 体感霸权模型编年里没有 Google，「Google：？」〔2026-09-28-daily#6〕；Argon 发布时「benchmark 很好看，用起来一坨」〔2026-09-30-daily#1〕 |
| 10 月 | Argon 可用 | 写作被夸，额度被骂〔2026-10-14-daily#1〕〔2026-10-15-daily#4〕；一位群友说 Google 产品力一直不行，另一位说「聪明的人放到一起不一定做得出聪明的成果」〔2026-10-18-daily#8〕 |
| 11 月 | Carbon、Neon 上线 | 「谷歌终于回来了，以后不担心封号了」〔2026-11-18-daily#1〕；多位群友从 Opus 换到 Neon，有人琢磨买 Google 股票〔2026-11-29-daily#2〕 |
| 12 月初 | Neon 与 [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) 分工 | 几位群友让 Neon 理计划、做 review，执行交给 GPT-6 Astra，两位群友说 Neon 直接干细活容易出错〔2026-12-01-daily#1〕 |

11 月 23 日流传的一张梗图把这次转向画了出来：上排「Gemini then」是 3.5 到 3.8 Flash 四条呆龙，下排「Gemini now」是 Gemini 4 四条金龙〔2026-11-23-daily#5〕。

## 争议与分歧

### 命名是乱来还是必然（11 月）

- **嫌乱的一方**：Neon 被说明为 Flash，按原子序数却该比 Carbon 大，「彻底乱套」；有群友说「直接叫 Gemini 4.1 Flash 不香吗」〔2026-11-18-daily#2〕；Antigravity 菜单「不熟悉的人谁知道谁是谁」〔2026-11-20-daily#7〕。
- **替谷歌说话的一方**：一位群友认为模型除了大小还要看有没有 loop，已经很难分 Flash 和 Pro，「不如乱叫简单点」；另一位群友转述的说法是命名由 Sergey 拍板，且模型大小和能力已经脱节〔2026-11-18-daily#2〕。

### Google 最后能不能赢

- **看衰的一方**：6 月 Polymarket 给 Google 年底拥有第一模型的概率 44%，一位群友的估计是「0%」〔2026-06-02-daily#4〕；8 月一条外部评论称 [Qwen 3.8]({{ '/wiki/qwen/' | relative_url }}) Max 这级别的性能「是 Google 苦苦追寻而不得的」〔2026-08-03-daily#1〕。这些都是 Gemini 4 之前的看法。
- **看好的一方**：11 月 19 日 Anthropic 上市当天，一位群友认为谷歌这波更新恰好说明用户迁移成本低，谷歌「只要跟得上，最后可能全拿」，问题是 Antigravity「太烂了」；另一位补充谷歌还握着分发渠道〔2026-11-19-daily#2〕。
- **认为领先未必持久的一方**：OpenRouter 上 Google 花费超过 Anthropic 后，一位群友说「群众就是毫无粘性，模型就是 commodity，谁牛逼一周就切过去了」，各家「各领风骚一两周」，下一个「等 OAI 了」；另一位群友提醒 Claude 要是也天天重置额度，用户可能就回去了〔2026-12-01-daily#2〕。

### 搜索广告会不会被 agent 吃掉（10 月）

- **会崩**：一位群友认为崩塌速度会和 agent 普及一样呈指数级，因为视频、地图广告的转化效率远低于搜索〔2026-10-29-daily#10〕。
- **很稳**：另一位认为这个「鬼故事」讲了很久，用户的生活习惯不会大变，大品牌也不会放弃品牌词广告；还有群友指出 Google 和 Meta 都有自己的模型和显卡，等于两头押注〔2026-10-29-daily#10〕。

### 「谷歌病」是不是 Google 独有

群里常用「Google 病」形容产品分裂和难用：7 月有群友吐槽 Claude Code 难用时说「真的感觉 Google PM 去了 Anthropic」，另一位接「谷歌病传染了」〔2026-07-01-daily#3〕；10 月 [ChatGPT]({{ '/wiki/chatgpt/' | relative_url }}) 入口混乱时，又有群友怀疑它得了「Google 病」〔2026-10-07-daily#1〕。替 Google 说话的声音很少，5 月 Antigravity 发布视频露出 Codex 文件夹时，有群友回了一句「员工研究竞品不行？」〔2026-05-21-daily#13〕。

## 大事记

| 月份 | 主要变化 |
|---|---|
| 2026-05 | 关停 Project Mariner〔2026-05-11-daily#2〕；I/O 发布 3.5 Flash、Antigravity 2.0，Ultra 改为 $100/$200 两档，宣布 6 月 18 日起 Gemini CLI 对 Pro/Ultra 停服〔2026-05-19-daily#4〕；Vertex AI 改名〔2026-05-19-daily#5〕 |
| 2026-06 | 与 SpaceX 签 GPU 租约〔2026-06-05-daily#2〕；Jumper 离开〔2026-06-19-daily#4〕；Demis 在 G7 呼吁排华联盟〔2026-06-26-daily#6〕 |
| 2026-07 | 3.5 Pro 推迟；巴菲特确认大量持有 Alphabet〔2026-07-16-daily#5〕；补签开放安全 AI 联盟联名、未入盟〔2026-07-28-daily#3〕 |
| 2026-08 | Jeff Dean 离职，Demis 卸任 DeepMind CEO〔2026-08-05-daily#1〕 |
| 2026-09 | 跳过 3.9，9 月 30 日发布 Gemini 4 Argon〔2026-09-30-daily#1〕 |
| 2026-10 | Argon 开放，写作口碑起来、额度被骂〔2026-10-15-daily#4〕；TPUv7 vLLM 成绩公布〔2026-10-18-daily#11〕 |
| 2026-11 | Carbon、Neon 上线，口碑转好〔2026-11-10-daily#11〕〔2026-11-23-daily#5〕；GTIG 机顶盒后门报告〔2026-11-08-daily#9〕；账号地区判定挡住国内用户用 agy〔2026-11-27-daily#2〕；`--agent` 4 倍扣额度风波，页面后来显示已撤回〔2026-11-29-daily#3〕；29 日 OpenRouter 上 Google 花费 2026 年首超 Anthropic〔2026-12-01-daily#2〕 |
| 2026-12 | 与七家公司联名催迁后量子密码〔2026-12-03-daily#1〕；Mac 版 Gemini 电脑操作免费开放〔2026-12-15-daily#1〕；发布 Helium〔2026-12-18-daily#9〕；据一篇文章转述的谷歌公告，Gemini 4 Carbon、Hydrogen 代码被拷走〔2026-12-29-daily#5〕 |
