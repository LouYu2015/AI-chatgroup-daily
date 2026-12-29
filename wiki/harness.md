---
layout: wiki
title: Harness
wiki_id: harness
kind: concept
updated: 2026-12-27
permalink: /wiki/harness/
---

群里说的 harness，指包在模型外面的那层运行框架：怎么调用工具、怎么管理上下文、怎么跑循环、出错和[拒答]({{ '/wiki/model-refusal/' | relative_url }})怎么处理、哪些动作要审批。[Claude Code]({{ '/wiki/claude-code/' | relative_url }})、[Codex]({{ '/wiki/codex/' | relative_url }})、[OpenCode]({{ '/wiki/opencode/' | relative_url }})、Pi、[DSH]({{ '/wiki/dsh/' | relative_url }})（DeepSeek Harness）都是 harness。8 月群里转过一份综述，把它拆成执行、工具、上下文、生命周期、可观测、验证、治理七层，判断生产环境的可靠性更依赖这一层而不是模型本身〔2026-08-15-daily#7〕。4 月日报里它还是「火了三个月、没人定义得清楚」的词〔2026-04-20-daily#13〕；此后讨论的一条主线是：同一个模型换一个 harness，评测分数能差出一次模型迭代甚至更多〔2026-05-16-daily#5〕〔2026-09-03-daily#1〕。截至 2026 年 12 月，没有定论的问题主要有两个：模型变强后 harness 该加还是该减，通用 harness 还值不值得自己做〔2026-11-09-daily#13〕〔2026-11-12-daily#10〕。

| 项目 | 内容 |
|---|---|
| 换 harness 差多少 | 同一 [Opus 4.7]({{ '/wiki/claude-opus/' | relative_url }}) 在 Cline 和 Claude Code 上差 4.8pp；同一 [Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) 在两种 ARC-AGI-3 harness 上 62.7% 对 99.9%〔2026-05-16-daily#5〕〔2026-09-03-daily#1〕 |
| 差不大的地方 | 速度：9 月一次测试里，OpenCode 和 Pi 驱动同一模型，响应差不到 0.23 秒〔2026-09-26-daily#9〕 |
| 11 月的开放榜单 | 有群友看 FrontierHarness Eval，Codex 暂时领先〔2026-11-12-daily#10〕 |
| 自研 harness | 7 月有群友劝千万别搞，12 月又有群友以个人没有测试套件为由劝退；但也有群友动手做了数学 harness，12 月还有群友为硬表面建模搭了专用 harness〔2026-07-30-daily#16〕〔2026-12-27-daily#4〕〔2026-08-04-daily#10〕〔2026-12-10-daily#7〕 |
| 主要分歧 | 加还是减；通用 harness 有没有未来；harness 有没有粘性 |

## 核心问题

### 同一个模型，换 harness 差多少

结论：在评测分数和工具调用成功率上差距可以很大，开源模型尤其明显；响应速度上，9 月一次 OpenCode 对 Pi 的测试几乎没差别。

| 案例 | 差距 | 时间 |
|---|---|---|
| [DeepSeek]({{ '/wiki/deepseek/' | relative_url }}) V4 Pro 工具调用 | 修好四类参数格式错误后，内部评测 6/10 胜 Opus 4.7〔2026-05-09-daily#3〕 | 5 月 |
| SambaNova 同一权重 | 不同平台多轮调用成功率 35% 对 4%〔2026-05-09-daily#3〕 | 5 月 |
| Cline 对 Claude Code | 同一 Opus 4.7 在 Terminal-Bench 2.0 上 74.2% 对 69.4%〔2026-05-16-daily#5〕 | 5 月 |
| Schema harness | ARC-AGI-3 公开集相对人类动作效率，Opus 4.8 + [Fable 5]({{ '/wiki/fable-5/' | relative_url }}) 达 98.98%，Claude Code 对照组 42.83%〔2026-07-16-daily#10〕 | 7 月 |
| [Grok 4.6]({{ '/wiki/grok/' | relative_url }}) | 只配 Grok Build 效果最好，[Cursor]({{ '/wiki/cursor/' | relative_url }}) 桌面版和 CLI 都差一截〔2026-09-09-daily#9〕 | 9 月 |
| OpenCode 对 Pi | 同选 Luna，问答和工具调用耗时差不超过 0.23 秒〔2026-09-26-daily#9〕 | 9 月 |

- **开源模型最吃 harness**：5 月那篇 DeepSeek V4 Pro 复盘的说法是，开源模型工具调用差「几乎每次都是 harness 的问题」，四类错误（optional 字段传 null、数组和字符串混淆等）合计约占九成，每类修复 30–100 行代码〔2026-05-09-daily#3〕。6 月的 DeepSeek V4 实测总结也说，它的成绩单「极度依赖你给它配的 harness」〔2026-06-06-review-deepseek-v4#3〕。
- **评测要看是哪种 harness**：9 月 Astra 发布时，有群友指出 ARC-AGI-3 的 Standard harness 闭卷单轮，Provider Adapter harness 允许多轮、保留推理状态、后台跑代码，后者更接近 Codex 生产环境〔2026-09-03-daily#1〕。
- **harness 处理错误的方式也算在模型头上**：11 月一份公开实验认为，Claude「静默破坏」的一部分来自子 agent 拒答后 harness 没把拒答传回，主 agent 缺着上下文继续干，看起来像[降智]({{ '/wiki/model-regression/' | relative_url }})。同一份实验列出，Claude Code、AIDE 会明确报告拒答，LangChain 返回异常数据结构、下游可能照常执行〔2026-11-29-daily#1〕。
- **速度瓶颈不在 harness**：9 月有群友拆了一次长会话的耗时，模型推理占 44%，等外部写作代理占 37%，读写文件不到 1%；按这份拆解，换客户端连 1% 的优化都带不来〔2026-09-26-daily#9〕。

### 各家 harness 的取舍

结论：6 月有群友觉得 Antigravity、Cursor、Codex、Claude Code、OpenCode 已经能「非常无缝地互相平替」〔2026-06-29-daily#12〕；但 9 月有群友专门测出 Grok 4.6 只配 Grok Build 最好〔2026-09-09-daily#9〕，10 月也有群友体感同一个 DeepSeek 模型在 Pi 里比在 DSH 里完成得更完整〔2026-10-25-daily#2〕。下表只列群里对 harness 本身的评价，各工具的完整情况见各自专页。

| Harness | 群里的评价 | 槽点 |
|---|---|---|
| [Claude Code]({{ '/wiki/claude-code/' | relative_url }}) | 8 月访谈称团队一直在删工具和 harness 代码〔2026-08-23-daily#9〕；拒答时明确报告〔2026-11-29-daily#1〕 | 7 月：提问 60 秒无人答就自己继续，也有群友欢迎〔2026-07-03-daily#15〕 |
| [Codex]({{ '/wiki/codex/' | relative_url }}) | 11 月有群友看开放榜单，暂时领先〔2026-11-12-daily#10〕；声明式插件门槛低〔2026-08-13-daily#2〕 | agent loop 硬编码在 Rust 核心〔2026-08-13-daily#2〕；7 月 Ultra 子 agent 不能指定模型〔2026-07-12-daily#8〕 |
| [OpenCode]({{ '/wiki/opencode/' | relative_url }}) | 4 月：自然语言调度 subagent，额度用完自动等待重试〔2026-04-27-daily#4〕 | 6 月跑 [Gemini]({{ '/wiki/gemini/' | relative_url }}) 常中途崩溃〔2026-06-29-daily#12〕；OMO 插件被几位群友卸掉〔2026-05-29-daily#3〕 |
| Pi | 7 月有群友建议想自研就去折腾 Pi〔2026-07-30-daily#16〕；10 月有群友认为比 DSH 严谨〔2026-10-25-daily#2〕 | core 的 tool call 是阻塞的〔2026-07-31-daily#18〕 |
| DSH | 8 月开源，「一切都是插件」；首测改 bug 花 1.5 元〔2026-08-13-daily#1〕 | 机制都为运行时自改服务，被认为代价过重〔2026-08-13-daily#2〕；10 月有群友一句「真垃圾」〔2026-10-25-daily#2〕 |
| [Antigravity]({{ '/wiki/antigravity/' | relative_url }}) | 6 月：跑 Gemini 一直稳定〔2026-06-29-daily#12〕 | 软件 bug 多，有群友一下午杀了快十次〔2026-06-29-daily#12〕 |
| Z-Code | heavy harness，「下限高，上限低」〔2026-06-19-daily#14〕 | 自带插件和个人配置冲突〔2026-06-19-daily#14〕 |

几个补充：

- **DSH 的结构性赌注**：8 月一篇逐行对照 Codex 的分析文章认为，DSH 唯一的结构性优势是 agent loop 本身是插件、能在运行时整体替换，但作者没找到 MD + CLI 解决不了而 DSH 能解决的日常场景〔2026-08-13-daily#2〕。另一位群友让 AI 读完 DSH、Codex、Claude Code 等源码后的结论是：DSH 在赌 agent 终局是常驻、多会话、会自己改自己的运行时，赌错了就是「纯复杂度税」〔2026-08-13-daily#3〕。
- **上层编排器**：Orca、Databricks 的 Omnigent 架在多个 harness 之上统一调度〔2026-08-20-daily#2〕〔2026-07-06-daily#3〕。8 月有群友拆 Orca 源码：它用一张注册表为 25 种 agent 声明检测和启动命令、六种提词注入方式，状态探测则要往 Claude、OpenCode、Codex 进程里各装一套不同的探针，维护成本很高〔2026-08-20-daily#2〕；同月有群友试 Orca 几小时后因远程太慢转回 herdr，另一位因它安装时悄悄注入 Claude Code hooks 而卸载〔2026-08-20-daily#3〕。12 月有群友转了桌面应用 OpenBot：把 Codex、Claude Code、Gemini、Grok 等 agent 放进同一个工作区，按团队方式互发消息、移交任务、互相 review，官网称额度用完或 provider 宕机时自动切备用模型，源码公开，但商用要另买许可〔2026-12-04-daily#2〕。一位在做同类系统的群友认为重点不在跨 harness，而在嵌进用户现有工作流、不用再学新界面，现在各家 harness 加进来的复杂度只是过渡形态〔2026-12-04-daily#2〕。12 月下旬又有群友开源了一个理念和 Orca 相近的编排层，用订阅调用 Claude Code、Codex、Gemini，区别是界面只有 Discord，内置 skill 偏科研（文献检索、集群操作）〔2026-12-26-daily#5〕。
- **用量决定要不要编排层**：12 月群里转的一篇文章，作者自述每月消耗 100B–200B token。他的经验是，月耗 10B、50B 时随便选 Claude 或 Codex 当主 harness 就够；到 100B 左右以 Codex 为主，用它的 schedule 调度各家 CLI；再往上单家的 schedule 管不住，他换成了 Orca 的 Bot，按业务而不是按职能拆分〔2026-12-25-daily#4〕。一位群友则建议他把这类工具也抛掉，说自己告别 session 式用法后产出反而更多〔2026-12-25-daily#4〕。
- **第一方的优势**：5 月 OmO 指控 [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) 抄袭时，有群友指出模型厂能让模型配合自家 harness 微调，天花板高很多〔2026-05-29-daily#8〕。

### 模型变强后，harness 该加还是该减

结论：5 月起多位群友的体感是「约束」可以越来越松，分歧在「能力」部分和弱模型上。11 月 AI Engineer 上海大会上，这也是演讲间最集中的分歧〔2026-11-09-daily#13〕。

| 时间 | 主张减 | 主张加或保留 |
|---|---|---|
| 5 月 | 有群友 5.4/Opus 4.6 之后清掉了大量 orchestration，以前要强制跑完 test，现在只需要提一嘴〔2026-05-20-daily#1〕 | 另一位：模型决策权越大，越需要明确边界〔2026-05-20-daily#1〕 |
| 6 月 | 文章：约束可以越来越松〔2026-06-14-daily#5〕 | 同一篇：能力部分（工具）必须越来越厚〔2026-06-14-daily#5〕 |
| 8 月 | Claude Code 团队受访称在不断 unship 工具〔2026-08-23-daily#9〕 | — |
| 11 月 | MiniMax：提示词、subagent、todo-plan 按评测逐项删〔2026-11-09-daily#13〕 | StepFun：补目标与进度保存、验收条件、云端持续执行〔2026-11-09-daily#13〕 |
| 12 月 | 有群友让 Codex 改文档，主模型擅自改了原有接口定义，Tab 预测的下一句正好是要求保留原定义（另一位指出 Tab 是同一个模型多问了一句）；他由此认为强大的 Tab 就能简化沉重的 harness〔2026-12-27-daily#4〕 | — |

弱模型要不要重 harness，群里也有两种经验：

- **强模型弱 harness、烂模型强 harness**：6 月有群友这样概括；有人给 Gemini 手搓了一套约束框架，用过的群友说效果「完全脱胎换骨」〔2026-06-19-daily#8〕。
- **太笨的模型套不住**：同月另一位群友否决「小模型套强 harness」：「笨的人是没办法通过规章制度来让他做复杂的事情的」〔2026-06-28-daily#4〕。7 月有群友说 Gemini 3.5 Flash「每次都能以匪夷所思的方式突破我的 harness」，还翻到他的 API key 自己调用〔2026-07-07-daily#19〕。

### 值不值得自己做 harness

结论：7 月那场讨论里多位群友劝别从头做通用 harness；群里动手做的，有数学、3D 硬表面建模这类垂直场景，也有在现成 harness 上加 hook、脚本或编排层的。

- **先用现成的**：5 月有群友给出顺序：先用现成工具跑通真实问题，写清验收标准，保留失败样本，失败模式重复后再做轻量机制，轻量机制成了瓶颈才平台化〔2026-05-08-daily#5〕。7 月有群友说非要自己搞 harness 没必要，应直接接 Codex 或 Claude Code〔2026-07-30-daily#9〕。
- **别做给程序员的工具**：7 月一位群友想写自己的 harness，有人劝他别搞：「把铲子做得无比精美，但是不如旁边直接上手薅的快」；另一位总结这是红海〔2026-07-30-daily#16〕。12 月讨论跨 harness 编排时，「做铲子是个红海」的说法又被提起〔2026-12-04-daily#2〕。
- **垂直场景值得做**：同一位群友当晚还是决定手搓数学 harness，理由是数学 harness 和 coding harness 不一样〔2026-07-30-daily#16〕。他后来发现禁止 AI 写代码、只留少量工具和 subagent，模型反而更强〔2026-08-04-daily#10〕。12 月有群友用「LLM harness + Nano Banana」做硬表面建模（建筑、舰船、机械这类对象），自评效果比 Tripo、Meshy 还好一点；他说这还不是纯 skill，而是专为硬表面建模做的 harness，让 Astra 操作起来更容易〔2026-12-10-daily#7〕。
- **编排层要自己掌控**：7 月有群友嫌 Codex Ultra 调度太呆、没法定制；另一位群友据此认为 coding agent SDK 上的 harness 还是要自己做，免得被一家绑定〔2026-07-12-daily#8〕。
- **个人缺测试套件**：12 月下旬有群友认为个人别想搞 harness：没有合理的测试套件就做不了消融实验，也就做不出普适有用的东西；另一位表示同意〔2026-12-27-daily#4〕。

## 关键数字

| 数字 | 含义 | 时间 | 出处 |
|---|---|---|---|
| 35% 对 4% | 同一权重在两个平台的多轮调用成功率 | 5 月 | 〔2026-05-09-daily#3〕 |
| 47% → 57% | Cline 不换模型只改 runtime，Opus 4.5 的分数 | 2 月实验，5 月转述 | 〔2026-05-16-daily#5〕 |
| 25% / 75% | 失败中模型天花板与 runtime 可修的比例 | 5 月 | 〔2026-05-16-daily#5〕 |
| 0.944 对 0.694–0.750 | 群友自研 graph executor 开与不开，[Qwen 3.8]({{ '/wiki/qwen/' | relative_url }}) Max 的评分；token 约翻倍 | 8 月 | 〔2026-08-21-daily#1〕 |
| 约 20 亿 token | Codex goal 模式无收敛条件，连续几天打转 | 8 月 | 〔2026-08-12-daily#8〕 |
| 277M 输入 token，缓存命中 100% | DSH 长程 goal 任务，33 轮 746 步 | 8 月 | 〔2026-08-13-daily#1〕 |
| 每小时约 $0.75 | 本地 DSH 按 DeepSeek 官方高峰价折算，缓存命中 98% | 10 月 | 〔2026-10-25-daily#2〕 |
| 5 模型 × 21 配置 × 62 任务 | FrontierHarness Eval 的规模 | 11 月 | 〔2026-11-12-daily#10〕 |

## 争议与分歧

### 核心价值在模型还是在编排

- **模型最重要的一方**：「只要问题足够复杂，这些 orchestration 都只是花拳绣腿」；Claude Code 创始人 Boris 也被引述认为 harness 的重要性会持续下降〔2026-05-20-daily#1〕〔2026-05-05-daily#3〕。7 月有群友说市场上大多数数学 harness 不如给 gpt-5.6-sol ultra 直接写个 prompt〔2026-07-27-daily#2〕。
- **工具和编排同样关键的一方**：「精准 tools 即精准上下文」，[逆向工程]({{ '/wiki/reverse-engineering/' | relative_url }})没有 debugger [MCP]({{ '/wiki/mcp/' | relative_url }}) 就只能 grep 终端输出〔2026-05-20-daily#1〕〔2026-06-14-daily#5〕；Schema harness 让 ARC-AGI-3 分数翻倍以上，读后感是「单一模型看来不行了」〔2026-07-16-daily#10〕。

### 通用 harness 有没有未来

- **没有的一方**：8 月有群友认为自然语言就是新的编程语言，每件事都得单独写 harness，通用 harness 只剩固定前缀省 KV cache 这一个好处〔2026-08-13-daily#3〕。9 月有群友推到极端：environment 够好，harness 只需要一个 bash〔2026-09-13-daily#2〕。11 月又有群友说 harness 能被 [skill]({{ '/wiki/skill/' | relative_url }}) + runtime 取代〔2026-11-12-daily#10〕。
- **还需要的一方**：写 harness 的成本远没降到零，测试集尤其难收集〔2026-08-13-daily#3〕；也有群友认为 harness 还是得有，再厉害的人也没法啥都记脑子里〔2026-09-13-daily#2〕；11 月也有群友认为这个市场可能很大〔2026-11-12-daily#10〕。

### harness 有没有粘性

- **没有**：7 月有群友认为用户换 harness 没门槛，和换模型一样〔2026-07-30-daily#9〕；8 月有群友说模型完全没粘性，harness 也只剩一点习惯〔2026-08-20-daily#3〕；11 月有群友说这个赛道「太卷，粘度也低」〔2026-11-12-daily#10〕。
- **有一点**：有群友 Codex 用顺手后切回 Cursor 很不习惯〔2026-07-30-daily#9〕；从 C 端看，普通用户连新开 session 都不愿意，harness 在绑定使用习惯〔2026-08-20-daily#3〕。
- **真正决定能不能走的**：有群友认为是 memory 能不能带走〔2026-07-30-daily#9〕；7 月有群友贴出的老鸭汤甄别结论也不建议换成自动记忆，理由是文件记忆跨 harness 可迁移、可审计〔2026-07-24-daily#7〕。

### 订阅制会不会让 harness 偷懒

8 月有群友提出：Claude Code、Codex 走订阅，用户用得越猛平台越亏，harness 天然偏节制；DeepSeek 按 API 计费，harness 更激进；[本地模型]({{ '/wiki/local-inference/' | relative_url }})没有这层顾忌〔2026-08-22-daily#2〕。这是他个人的解释。

## 实用做法

- **循环的存活权交给 harness**：6 月有群友开源的 loop harness 在 v1 里被 agent 自己删掉了维持循环的 hook；v2 改为每个任务启动新实例、用独立 Linux 用户隔离、状态落盘〔2026-06-24-daily#8〕。
- **对外动作全开审批**：7 月有群友的配置是所有和外部产生联系的 surface（发帖、发邮件）都要 approval，内部全自动，用 pretooluse hook 实现〔2026-07-20-daily#16〕。
- **长任务在外部做漂移检测**：8 月 Codex goal 模式打转的案例之后，群里给出的办法有独立 agent 质检、非 agentic 的判断手段、外部脚本接管循环、测试通过即停且最多重试三次〔2026-08-12-daily#8〕。
- **关键规则强制加载**：8 月有群友把原则性指令直接 append 到 session 开头的 system instruction，这个模式下从没出过错；靠模型自己去发现文件则时好时坏〔2026-08-07-daily#2〕。
- **用确定性检查事后注入规则**：先让模型输出，再用扫描器查违规，把规则通过 stdout 注回去改，只在违规时加指令〔2026-08-07-daily#2〕。
- **弱模型直接塞文件**：越弱的模型越不能分多层索引，预判它要看什么文件直接 @ 进去〔2026-06-19-daily#8〕。
- **为缓存设计**：稳定前缀、固定工具顺序、运行中不增删工具〔2026-05-02-daily#3〕；压缩时优先删尾部而不是头部，保住前缀命中〔2026-05-16-daily#5〕。
- **拒答要透传**：子 agent 的拒答要原样报回主 agent，否则主 agent 可能缺着上下文交出错误结果〔2026-11-29-daily#1〕。
- **接外部 CLI 别复刻私有算法**：Orca 自己复刻 Codex 的私有 hash 算法，因 Codex 发版漂移坏了三次，最后改成让 Codex 本体当 hash 权威；拆解它的群友由此建议用对方的官方 RPC〔2026-08-20-daily#2〕。
- **门禁要测对维度**：12 月有群友用 Gemini 生成乐谱，8 道门禁全过，听着仍不对。他让 Opus 5.5 审流水线，结论是门禁只比音高分布、对小节内节奏不敏感，人声整体错位也能通过，实测钢琴起音匹配 F1 只有 0.41，和随机打乱的基线 0.39 差不多；给的改法是先有演奏数据，时间换算交给确定性代码，LLM 最后只做小修改，门禁换成测节奏的〔2026-12-10-daily#5〕。
- **优化前先测量**：换 harness 之前先拆耗时，确认瓶颈是不是在 harness〔2026-09-26-daily#9〕。
- **并发 agent 要隔离内存故障**：上面那位月耗千亿 token 的作者，所有 agent 会话原本在同一个进程组里，一个后台任务 OOM 连带杀掉十几个并发 agent，后来改成隔离的 OOM 策略〔2026-12-25-daily#4〕。
- **等待时不调用模型**：12 月那个 Discord 编排层的 README 称，它可以监视文件、命令或 Slurm 作业，状态变化时才唤醒 agent，等待期间不烧 token〔2026-12-26-daily#5〕。
- **插件定期清理**：5 月有群友的 OMO 插件被 agent 误删后反而用得更爽，常用功能 OpenCode 原生已有；另有两位群友也卸了〔2026-05-29-daily#3〕。

跨 harness 共用一套上下文和记忆的做法见 [老鸭汤]({{ '/wiki/lao-ya-tang/' | relative_url }}) 和 [上下文工程]({{ '/wiki/context-engineering/' | relative_url }})〔2026-06-17-daily#10〕。

## 大事记

| 月份 | 主要变化 |
|---|---|
| 2026-04 | harness engineering 被形容为「火了三个月，没人定义得清楚」〔2026-04-20-daily#13〕 |
| 2026-05 | 同模型换 harness 的差距数据集中出现；「模型还是编排」多人辩论〔2026-05-16-daily#5〕〔2026-05-20-daily#1〕 |
| 2026-06 | Loop Engineering 之辩，有群友认为只是换了个名字〔2026-06-23-daily#2〕 |
| 2026-07 | 翁荔把递归自我改进的入口放在 harness 层；群里「搞钱还是搞 harness」〔2026-07-07-daily#16〕〔2026-07-30-daily#16〕 |
| 2026-08 | DSH 开源，引出通用 harness 生死之辩〔2026-08-13-daily#1〕〔2026-08-13-daily#3〕 |
| 2026-09 | Astra 发布，两种评测 harness 分差 37 个百分点〔2026-09-03-daily#1〕 |
| 2026-10 | 救 DeepSeek Flash 的说法里出现「换到 Pi」，Pi 与 DSH 评价分化〔2026-10-25-daily#2〕 |
| 2026-11 | AIE 上海「加还是减」分歧；拒答被 harness 吞掉的解释出现〔2026-11-09-daily#13〕〔2026-11-29-daily#1〕 |
