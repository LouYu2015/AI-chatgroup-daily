---
layout: wiki
title: Skill
wiki_id: skill
kind: concept
updated: 2026-11-29
permalink: /wiki/skill/
---

Skill 是 [Claude Code]({{ '/wiki/claude-code/' | relative_url }})、[Codex]({{ '/wiki/codex/' | relative_url }}) 等 coding agent 的能力扩展方式：一份 Markdown 说明（常见文件名 `SKILL.md`），可以配脚本和参考文档〔2026-06-07-daily#3〕〔2026-10-31-daily#3〕；描述写何时使用，agent 据此判断要不要调用〔2026-07-01-daily#12〕〔2026-09-12-daily#3〕。有文章把它看作沉淀经验的办法：AI 没有记忆，踩过的坑写成 skill 下次就不用从零开始〔2026-05-26-daily#1〕。4 月起陆续有人开源 skill〔2026-04-23-daily#17〕〔2026-04-24-daily#9〕，也反复讨论怎么写、装多少、能不能分享和卖〔2026-04-24-daily#13〕。截至 2026 年 11 月，几位群友提到的问题是：装太多会挤占上下文、互相抢活，为旧模型写的规则会拖累新模型〔2026-06-23-daily#3〕〔2026-09-15-daily#1〕；有群友发现 AI 已很少建议他抽新 skill，常用的多是工具型〔2026-11-03-daily#6〕。

| 项目 | 内容 |
|---|---|
| 它是什么 | 给 agent 读的说明书加工具：描述写何时用〔2026-07-01-daily#12〕〔2026-09-12-daily#3〕，正文写目标和坑，脚本固定确定性步骤〔2026-05-26-daily#1〕〔2026-05-08-daily#11〕 |
| 群里拿它做什么 | 搜索、转写、剪视频、写作去 AI 味、填表、[多 agent]({{ '/wiki/multi-agent/' | relative_url }}) 调度等，见下方案例表 |
| 主要坑 | 装太多吃上下文、互相抢活；旧规则让新模型加活；skill 写了不读、读了不做〔2026-06-23-daily#3〕〔2026-07-21-daily#13〕〔2026-10-09-daily#5〕 |
| 主要分歧 | 写步骤还是写目标；用 skill 格式还是一个 AGENTS.md；团队共享是否可行；skill 能不能卖 |
| 目前状况 | 11 月有群友观察：模型自己选 skill，新 skill 越抽越少，高频的是工具型〔2026-11-03-daily#6〕 |

## 核心问题

### Skill 和 CLAUDE.md、AGENTS.md、MCP 是什么关系

结论：群里没有统一定义，用法从「严格按 Claude skill 格式」到「一个文件夹 + 索引文件」都有。7 月一篇文章认为文件格式已经统一，各家 [harness]({{ '/wiki/harness/' | relative_url }}) 仍各自为政〔2026-07-31-daily#13〕。

- **标准格式**：一个 `SKILL.md`，超出的知识放在 references 文件夹按需加载。拆解 [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) 开源的 Design 插件，设计工作被拆成六个独立 `SKILL.md`，每份 1500–2000 词〔2026-06-07-daily#3〕。以一个开源的备课 skill 为例，装法是把文件夹放进 `~/.claude/skills/` 或 `~/.codex/skills/`〔2026-10-31-daily#3〕。
- **松散写法**：一种做法是建 Skills 文件夹，把 index.md 写进 AGENTS.md，agent 启动时自动加载〔2026-05-26-daily#1〕；有开源 skill 的集成方式是在 AGENTS.md 里加一条指针〔2026-06-06-daily#10〕，也有 skill 是把 repo URL 扔给 agent 安装〔2026-05-25-daily#4〕。一位群友说[老鸭汤]({{ '/wiki/lao-ya-tang/' | relative_url }})的 skill 本来就不符合 Claude skill 的定义，脚本甚至不和 skill 放在一起〔2026-06-10-daily#11〕。
- **和 Rules 的分工**：一份飞书 AI 开发实践总结建议 Rules 只放硬约束，流程经验沉淀成 Skills〔2026-04-26-daily#19〕。
- **和 [MCP]({{ '/wiki/mcp/' | relative_url }})**：4 月有群友建议把 MCP 说明直接转成 skill〔2026-04-26-daily#20〕；7 月一位群友让 agent 删掉全部 MCP、换成 skill〔2026-07-31-daily#13〕。
- **跨 harness**：7 月 31 日有群友在群里说 cc 在主推 openskill 标准，却自己带头不遵守，并贴出一篇 7 月 20 日的文章，观点是文件格式已统一、各家 harness 仍各自为政〔2026-07-31-daily#13〕。

### 怎么写一个好用的 skill

结论：群里多人主张写目标和验收标准，不写死步骤；7 月一篇文章说模型越强越该如此。反例是只顾写约束、不教真正用法的 skill。

| 原则 | 说法 | 出处 |
|---|---|---|
| 三要素 | 成功标准、已知的坑（只记 AI 真犯过的错）、确定性工具 | 〔2026-05-26-daily#1〕 |
| 目标而非 SOP | 「meta skill」：基于目标，不严控 SOP | 〔2026-04-15-daily#4〕〔2026-04-15-daily#5〕 |
| 给强模型写责任 | 模型越弱越要写步骤，越强越该交代职责 | 〔2026-07-28-daily#15〕 |
| 描述写何时触发 | 列出负触发条件，配路由 eval | 〔2026-07-01-daily#12〕 |
| 只写看不出来的 | 模型会读 CI 脚本，instruction 写「什么时候该用」 | 〔2026-06-12-daily#9〕 |
| 每条禁令配替代动作 | 同一约束只写一处（微信官方规范） | 〔2026-06-08-daily#3〕 |
| 写标准不写坐标 | 写死字幕坐标，在一条竖屏里挡住了脸 | 〔2026-10-31-daily#2〕 |

反例来自 10 月：一位群友骂 [Opus 5.5]({{ '/wiki/claude-opus/' | relative_url }})「skill 写了不读，读了不做」，查下来是之前让 [GPT-5.6 Sol]({{ '/wiki/gpt-sol/' | relative_url }}) 写的 skill 把笔墨花在 governance、禁令和检测脚本上，真正的调用逻辑藏在脚本里；agent 从没学会怎么用 Firecrawl，脚本没有 key 静默运行也没人察觉。他的反省是「怪我太久没仔细看 skill 内容」〔2026-10-09-daily#5〕。一个仓库的作者也记录了类似教训：v2 走重治理路线，4 个月发了 36 版，skills 目录从 0.8 MB 涨到 1.9 MB，5 个真实仓库没有一个收敛〔2026-11-29-daily#5〕。

### 装多了为什么反而变差

结论：skill 的描述会进上下文，数量一多就挤占窗口、降低触发准确率，还会把无关内容带进每一轮对话。6 月起一位群友多次抱怨，7、9 月又有抢活和误触风控的例子。

- **吃上下文**：一位群友说公司 monorepo 随便放 skills，Claude Code 一打开吃掉 70k context，「Sonnet 根本没法干活」〔2026-06-10-daily#11〕；他后来又说打开 CC 近 80K 被 skills header 占掉，他估计一个 skill 约 100 token，「架不住各种垃圾 skill 都在那」〔2026-06-23-daily#3〕。
- **抢活**：一位群友全局装了飞书 CLI，官方向导一条命令写入 26 个 lark-* skills，做网页、转 PDF 时总跳出来抢他自己 skill 的活；溯源发现安装指令是他 6 月自己下的，全量安装的建议很可能是文档先诱导 agent 提出的〔2026-07-21-daily#13〕。
- **优先级**：4 月有群友用 Claude Code 驱动 team skills 时发现，系统 skill 会优先于个人 skill 被触发，他直接删了冲突的系统 skill〔2026-04-30-daily#2〕。
- **污染上下文触发风控**：一个进攻型安全技能包有 40 个子技能，描述每轮注入；会话里 exploit 出现 845 次，把一个干净的 3DGS 实验 repo 推进了 cybersecurity 审查〔2026-09-07-daily#10〕。
- **外部数据**：一篇转述的文章称 skill 库扩到 202 个时 agent 通过率最多降 21%，Vercel 的受控评测里 56% 的案例 skill 从未被触发〔2026-07-28-daily#15〕。[OpenAI]({{ '/wiki/openai/' | relative_url }}) 9 月的博客说 skill 描述太长或太多时 Codex 会截短描述，模型更难判断何时调用〔2026-09-12-daily#3〕。

### 为旧模型写的 skill 会拖累新模型

结论：skill 有保质期。模型升级后，提醒类的规则会变成多余的约束，甚至驱动模型加活；群里 5 月就有人定期瘦身；9 月 [GPT-6 Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) 上线后，OpenAI 博客、一位群友的加活经历和一篇迁移文章都指向这个问题。

- **5 月：瘦身**：一位群友转述 Cat Wu 播客，称 Anthropic 每次新模型发布会通读 system prompt，删掉模型已经会做的段落；他自己在模型升级时也清了不少 skills〔2026-05-28-daily#8〕。
- **9 月：Astra 加活**：有群友让 Astra 复查三个问题，它自行启动完整 PR review 再补一堆测试。另一位群友诊断根源大概率是项目里积累的 skill、instruction 和 memory，第三位检查后确认旧 memory 和共享 workflow 保留着更宽的要求〔2026-09-15-daily#1〕。OpenAI 博客同期提醒：给 Sol 或 Luna 写的指导可能过度约束 Astra，「记得跑测试」会制造多余测试〔2026-09-12-daily#3〕。
- **跨模型迁移**：一篇从 Claude 迁到 GPT-6 + Codex 的踩坑文章说，给 Claude 写的规则直接搬到 GPT-6 上会过度约束模型，AGENTS.md 应做路由器而非百科全书；一位群友感慨「Prompts 基本上没有可移植性」〔2026-09-22-daily#9〕。
- **被模型内化**：8 月有群友认为 grillme、Superpowers 这类流程 skill 退潮，是因为模型自己把这些步骤内化了〔2026-08-08-daily#7〕；也有群友说省 token 的 Caveman 已被最新模型内化〔2026-08-22-daily#6〕。

### 团队能不能共享 skill

结论：4 月起多人尝试，推动都不顺；分歧在于共享的是通用规范还是个人 skill。

- **推不动**：一位群友实现了 team skill 却推不动；另一位直言已放弃，共享目录就够了；还有群友认为维护 skill 离业绩指标太远，大家没动机〔2026-04-28-daily#9〕。
- **一发布就不好用**：一位群友说 personal skill 一发布就变 generic；同一讨论里提到，有公司专门设组做适配，但跨工具兼容导致约 10–20% 的 skill 出奇怪问题〔2026-06-23-daily#3〕。
- **换个定位**：另一位群友认为 team context infra 应是发现和分享个人 skill 的地方，不必强调通用性，适配交给 AI〔2026-06-23-daily#3〕。
- **工具化**：9 月腾讯开源 TeamAI CLI，用共享 Git 仓库管理 Skills、Rules 等，会话开始自动同步，个人改动走合并请求；有群友问 skills 会不会相互影响，另一位确认有可能〔2026-09-11-daily#9〕。

### 模型变强后 skill 还剩什么

结论：11 月几位群友各有说法，提到的是工具、具体业务经验和方便分发，没有统一结论。

- **用得越来越少**：@冷静的麋鹿 说最近一两个月 AI 几乎没再建议他抽新 skill，模型自己选，他没看出选错过。他按会话读取次数排的前五里，第一是 `tavily_search`，其余是视频配乐、Markdown 转音频、交接和 TDD；他也说定时任务多，工具类被抬高了〔2026-11-03-daily#6〕。
- **从给标准到给评测工具**：同一位群友观察到，另一位群友的 skill 半年来从给标准、给好案例，变成把评测工具一起交给 AI 定量检查〔2026-10-30-daily#4〕。

## Skill 案例

群里开源或推荐过的 skill 很多，下面按用途挑出有具体数据或设计细节的。

### 工程与 agent

| Skill | 做什么 | 看点 |
|---|---|---|
| UFO 档案 skill | 把 2.5GB 解密档案变成十分钟可读的报告 | 4 个幂等脚本 + 3 份 reference；eval 带 skill 97%、裸跑 74%〔2026-05-08-daily#11〕 |
| intake-skill | Voice Memos 本地转写成日报和纪要 | MLX [Qwen3]({{ '/wiki/qwen/' | relative_url }}) ASR + Codex CLI；设计给 agent 自装〔2026-05-25-daily#4〕〔2026-05-30-daily#6〕 |
| firewalla-local-skill | SSH 进家用路由器审日志 | 严格只读，报告可匿名化 IP/MAC〔2026-06-24-daily#7〕 |
| logto-management-skill | 用户和角色管理 | 凭证走 1Password，删除两阶段确认〔2026-06-26-daily#4〕 |
| 代码改动可视化 skill | 用手绘 SVG 页面展示代码改动 | 目标是 review PR 时看图〔2026-06-13-daily#3〕 |
| Codex 子任务分发 skill | 把子任务派给独立 Codex worker | 每任务可定模型和沙箱；写路径须声明；alpha〔2026-07-19-daily#9〕 |
| workflow_astra_coordinator | 让 Astra 当多 agent 协调者 | 两个条件同时满足才激活；按成本路由〔2026-11-03-daily#2〕 |
| reverse-skill | 调度 jadx、Frida、Ghidra 做逆向 | 10.8k 星；一位群友逆向了血糖仪 APK〔2026-08-03-daily#9〕 |
| DINOv3 Classifier | 从标注、训练到单片机部署的视觉分类 | 蒸馏到 0.9M 参数，20 元单片机 4.2fps〔2026-08-05-daily#5〕 |
| Caveman | 让 agent 用极简语言回复省 token | 配套的 input proxy 压缩上下文，54 次基准省 33.2% 输入 token〔2026-08-22-daily#6〕 |
| 仓库上下文 skill | 用纯 Markdown 管仓库长期上下文 | 已确认的人类决策 agent 不得改写〔2026-11-29-daily#5〕 |

### 内容与生活

| Skill | 做什么 | 看点 |
|---|---|---|
| 程序化视频 + TTS 克隆 | 逐帧渲染画面、MIDI 配乐、克隆旁白 | 一位群友用两个 skill 做出 57 秒、1,717 帧视频〔2026-09-26-daily#7〕〔2026-09-27-daily#5〕 |
| kdb-talking-head-short-production | 口播短视频剪辑、字幕、封面、文案 | 两个半月剪了 105 条；上传仍不稳〔2026-10-31-daily#2〕 |
| vlog-skill | 口播之外的剪辑、配乐、字幕全交给 Opus | 最终合成未进 CLI，质检未实跑〔2026-11-05-daily#6〕 |
| voice-lora / human-writing | 去 AI 味 | 前者用 Qwen LoRA 改写；后者靠规则，1.1 版改禁「动作」而非字面句式〔2026-09-29-daily#7〕 |
| 孙割写作 / 童锦程 skill | 蒸馏某个人的文风或思维方式 | 文章坦承学到皮学不到魂；后者由造 skill 的 skill 生成〔2026-08-27-daily#2〕〔2026-10-05-daily#9〕 |
| 网文创作 skill | 选材到发布六种模式 | 10 章后启用 RAG 防设定漂移〔2026-05-07-daily#4〕 |
| 备课 skill | 先出课程大纲，再生成 Google Slides | 两个 skill 串行；MIT〔2026-10-31-daily#3〕 |
| 游戏和书籍推荐 skill | 基于 Steam、Goodreads 推荐 | 结果可以是「什么都不用买」〔2026-11-27-daily#7〕 |
| 填表组合 | 搜索 + Outlook + docx 三个 skill 填报名表 | 15–20 分钟的表半分钟交代完〔2026-06-05-daily#7〕 |

### Skill 集合与分发

| 集合 | 规模 | 备注 |
|---|---|---|
| Claude for Small Business | 31 个预制 skill | 覆盖财务、销售、招聘等六类〔2026-05-25-daily#2〕 |
| 老鸭汤 skill 目录 | 三十多个，开源 | 按输入→分析→输出组织〔2026-06-27-daily#5〕 |
| 一个开源 skill 合集 | 7 月 560+ star | 质量标准六项，113 条路由评测〔2026-07-01-daily#12〕〔2026-07-15-daily#13〕 |
| Superlinear Skill Registry | 67 个 skill | 面向会员；定位为给 AI 看的种子库〔2026-08-06-daily#5〕 |
| mattpocock/skills | 19 万星（文章引用） | 一位群友让 AI 评估整套，结论是只有 grillme 值得试〔2026-07-28-daily#15〕〔2026-08-08-daily#7〕 |

## 关键数字

| 数字 | 含义 | 时间 | 出处 |
|---|---|---|---|
| 约 100 token / 个 | 一位群友估算的 Claude Code 里每个 skill header 成本 | 6 月 | 〔2026-06-23-daily#3〕 |
| 70K–80K | 一位群友打开 CC 被 skills 占掉的上下文 | 6 月 | 〔2026-06-10-daily#11〕〔2026-06-23-daily#3〕 |
| 21% → 95% → 65% | Anthropic 内部数据分析：无 skill、有 skill、停维护一月（文章转述） | 6–7 月 | 〔2026-06-07-daily#8〕〔2026-07-16-daily#14〕 |
| 202 个 / 降 21% | skill 库规模与通过率（文章引用） | 7 月 | 〔2026-07-28-daily#15〕 |
| 56% | Vercel 评测中 skill 从未被触发的比例（文章引用） | 7 月 | 〔2026-07-28-daily#15〕 |
| 26 个 / 6.5MB | 飞书 CLI 一条命令装入的 skills | 7 月 | 〔2026-07-21-daily#13〕 |
| 845 次 | 安全技能包让 exploit 出现在会话里的次数 | 9 月 | 〔2026-09-07-daily#10〕 |
| 1,351 次 | 一个 251 KB 入口文件 15 天内触发的截断 | 11 月 | 〔2026-11-29-daily#5〕 |

Anthropic 那组数字，第二篇文章的解释是业务数据模型在变、Skill 文档没同步，把两者放进同一仓库强制同步后才拉回〔2026-07-16-daily#14〕。

## 争议与分歧

### 写成 skill，还是一个 AGENTS.md 就够

- **不用 skill 格式的一方**：一位群友 7 月说连 skill 都不用了，三级目录写在 Markdown 里让 AI 自己发现〔2026-07-31-daily#13〕，9 月的日报说他长期不装 skill 和 MCP、指令只通过 agents.md 下发〔2026-09-12-daily#3〕；另一位说自己「已经退化成一个普通的 prompt 文件了」〔2026-06-10-daily#11〕。
- **用 skill 的一方**：一位群友把 MCP 全换成 skill〔2026-07-31-daily#13〕；另一位强制所有 skill 跨 agent 通用、写多版本，「就是怕什么时候某个工具用不了了」〔2026-06-10-daily#11〕。
- **用 slash command 还是一句话**：9 月有群友想用 `/deposit` 沉淀内容，另一位转述别人的说法：slash command「太 engineering」，并建议直接说「把当前 session 沉淀一下」到处都能用〔2026-09-11-daily#12〕。

### 写步骤还是写目标

- **写目标的一方**：见上文「怎么写」；7 月有群友观察到，不加限制时 Codex 和 Claude 都倾向直接写代码、把决策写死〔2026-07-28-daily#15〕。
- **步骤有它的位置**：4 月有群友说公司里可分发的 skill 只能是 SOP 或操作某个工具的〔2026-04-17-daily#9〕；10 月一位群友说 [Gemini]({{ '/wiki/gemini/' | relative_url }}) 这类较弱的模型，指令要写得更详细，让 agent 机械执行〔2026-10-09-daily#5〕。
- **写了步骤模型也不一定照做**：7 月有群友想用 skill 引导模型先看高层设计再看细节，另一位说模型的思考不会真按写的步骤来，问题没有结论〔2026-07-25-daily#13〕。

### 流行 skill 值不值得装

- **推荐**：7 月一位群友推荐 grillme，说它会揪着你把没说清的地方说清〔2026-07-22-daily#12〕。
- **不推荐**：8 月另一位试了一周，经常十个问题看不完、最后选默认；另一位直接卸了 Superpowers，「一个简单的事情交代下去，第二天看到他在问我问题」〔2026-08-08-daily#7〕。转述的文章称 grill-me 作者本人也降级停用了它〔2026-07-28-daily#15〕。

### Skill 能不能卖

4 月的长讨论起点是：付费下载可转发、卖托管等于转售云、卖 API 得先有赚钱的 API，三条路都难〔2026-04-24-daily#13〕。

| 主张 | 理由 | 出处 |
|---|---|---|
| 卖结果（AI Agent BPO） | 单卖工具难衡量好坏 | 〔2026-04-25-daily#7〕 |
| 订阅 + 个人品牌 | 卖 skill 和卖文本质一样 | 〔2026-04-25-daily#7〕 |
| Skills + MCP | 关键卖点放 MCP，不易被抄 | 〔2026-04-25-daily#7〕 |
| 不该卖 | 能拿到 alpha 的配方为何要卖 | 〔2026-04-25-daily#7〕 |
| 平台分成不可靠 | 平台容易把能力内化 | 〔2026-04-25-daily#7〕 |

8 月的 Superlinear Skill Registry 走的是会员制〔2026-08-06-daily#5〕。11 月有群友讨论 taste 能否打包卖，一位认为要打包就得打包整套个人上下文，不是一个 skill〔2026-11-29-daily#6〕。

## 实用做法

- **安装时把仓库链接直接交给 agent**：几个开源 skill 的装法都是把 GitHub URL 或 skill 名告诉 agent〔2026-05-25-daily#4〕〔2026-06-29-daily#15〕。
- **装别人的 skill 前先设防**（7 月，各一位群友）：只装一个 router skill、先问有没有漏洞；或把别人的 skill 让 AI 重写一遍再用；或改成渐进式加载。有群友提醒，全局 skills 目录被悄悄放进一条，用户很难发现〔2026-07-21-daily#13〕。
- **根文档做路由器**：描述只说何时使用，多工作流 skill 的根文档做成最小路由器，细节按需加载〔2026-09-12-daily#3〕。
- **模型升级时清一遍**：不满意时先去掉一两个 skill 看效果，比给每个 skill 配 eval 门槛低〔2026-05-28-daily#8〕；有群友开源了 tare 让模型判断每个 scaffold 还在解决什么问题〔2026-05-28-daily#8〕。
- **用会话记录更新 skill**：一位群友让 AI 扫最近半年一两万个 session，找出 skill 要改的地方〔2026-09-06-daily#5〕；他说要找的是 consistent failure pattern，单个 session 多是噪音〔2026-07-23-daily#16〕。
- **定期亲自读 skill 内容**：尤其是让模型代写的，见上文 governance 反例〔2026-10-09-daily#5〕。
- **开销大的 skill 开子进程跑**：用脚本包一层，单独起 `claude -p` 执行，不污染主 agent 上下文〔2026-05-12-daily#3〕。
- **先建 eval 再写 skill**：一位群友的排序是先做 eval、再写 skills〔2026-07-04-daily#3〕；把评测工具一并交给 AI〔2026-10-30-daily#4〕。
- **坑：模型只读摘要**：10 月 Opus 只看了 `SKILL.md` 摘要就写了 21 页大纲交给 builder，子文件挨骂后才读；主 agent 的说明与 skill 冲突时，builder 听主 agent〔2026-10-30-daily#6〕。
- **坑：agent 把 skill 写错目录**：一位群友常遇到 agent 把 skill 写进 Codex 或 opencode 自己的 `skills/` 目录，得去清理〔2026-11-09-daily#6〕。
- **坑：执行跳步**：6 月 Codex 执行四步 skill 时跳过了第二步，事后自己承认没按 skill 执行〔2026-06-27-daily#8〕。

## 大事记

| 月份 | 主要变化 |
|---|---|
| 2026 年 4 月 | 群里开始讨论「meta skill」写法；skill 变现和团队共享两场长讨论，都没找到好路〔2026-04-15-daily#4〕〔2026-04-25-daily#7〕〔2026-04-28-daily#9〕 |
| 5 月 | 博文《先写Skill再执行》；有群友开始提模型升级时给 skill 瘦身〔2026-05-26-daily#1〕〔2026-05-28-daily#8〕 |
| 6 月 | 一位群友抱怨 skill 太多，打开 CC 被占掉 70–80K 上下文；老鸭汤三十多个 skill 开源〔2026-06-23-daily#3〕〔2026-06-27-daily#5〕 |
| 7 月 | 飞书 CLI 26 个 skill 抢活；「强模型该写职责而非步骤」的说法出现〔2026-07-21-daily#13〕〔2026-07-28-daily#15〕 |
| 8 月 | 一位群友弃用 grillme，另一位卸了 Superpowers；第三位认为这类步骤已被模型内化〔2026-08-08-daily#7〕 |
| 9 月 | OpenAI 发 Astra 下的 skill 瘦身指南；旧指令让 Astra 加活〔2026-09-12-daily#3〕〔2026-09-15-daily#1〕 |
| 10 月 | 一位群友让模型代写的 governance 型 skill 静默失效〔2026-10-09-daily#5〕 |
| 11 月 | 有群友发现新 skill 越抽越少、高频的是工具型〔2026-11-03-daily#6〕 |
