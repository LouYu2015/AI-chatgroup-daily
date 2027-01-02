---
layout: wiki
title: 上下文工程
wiki_id: context-engineering
kind: concept
updated: 2026-12-30
permalink: /wiki/context-engineering/
---

群里说的「上下文工程」，指的是决定 agent 在一次会话里能看到什么：入口文件（CLAUDE.md、AGENTS.md）里写什么、会话满了怎么压缩或换窗、读过的东西留不留、换会话时怎么交接。它反复被讨论，是因为同一个模型在不同上下文下表现差距很大：有群友把自己开源项目里积累的 code review 规则导进空白仓库后，[Astra]({{ '/wiki/gpt-6-astra/' | relative_url }}) 写出的 C++ 质量明显提升〔2026-09-14-daily#9〕。长期积累的个人或团队上下文体系见 [Context Infrastructure]({{ '/wiki/context-infrastructure/' | relative_url }})，群里常用的开源实现见 [老鸭汤]({{ '/wiki/lao-ya-tang/' | relative_url }})〔2026-05-04-daily#2〕〔2026-10-24-daily#1〕。截至 2026 年 12 月，讨论多集中在「少写、写对、让模型按需去取」：7 月 [Anthropic]({{ '/wiki/anthropic/' | relative_url }}) 发布 Claude 5 代上下文工程新规后，有群友让 AI 按这篇文章出方案，把每次会话自动加载的上下文从 30k 砍到 10k，他也承认清掉的不少是久未整理的冗余〔2026-07-29-daily#12〕，9 月 [OpenAI]({{ '/wiki/openai/' | relative_url }}) 也发布了给 Astra 的 skill 瘦身指南〔2026-09-12-daily#3〕；同时，规则写进文件后模型没读的情况在 10 月、11 月仍有群友遇到〔2026-10-18-daily#5〕〔2026-11-17-daily#8〕，12 月底又有群友讨论 GPT-6.3 Astra 在长会话里丢主线〔2026-12-27-daily#1〕。

| 项目 | 内容 |
|---|---|
| 入口文件 | 11 月群里分享的写法：共享规则写 AGENTS.md，CLAUDE.md 首行只写 `@AGENTS.md`〔2026-11-17-daily#8〕 |
| 常遇到的坑 | 规则写了但模型没读：[DeepSeek]({{ '/wiki/deepseek/' | relative_url }})、[GLM]({{ '/wiki/glm/' | relative_url }})、Claude 都被群友点名过〔2026-08-07-daily#2〕〔2026-07-07-daily#20〕〔2026-08-31-daily#6〕 |
| 上下文预算 | 有群友统计 skills 和 memory 启动即各占七八十 K；5 月已有人在模型升级时清 skill，7 月有人把自动加载量从 30k 砍到 10k〔2026-06-23-daily#3〕〔2026-05-28-daily#8〕〔2026-07-29-daily#12〕 |
| 长会话 | 手动挑压缩时机 5 月起被几位群友认为过时；长会话的代价转为缓存、流量、偷懒和丢主线〔2026-05-31-daily#5〕〔2026-07-21-daily#14〕〔2026-06-25-daily#8〕〔2026-12-27-daily#1〕 |
| 主要分歧 | 要不要 AGENTS.md；一个会话一直压缩还是常开新会话；长对话丢主线，要不要按话题分 session；why 当场写还是事后翻记录 |

## 核心问题

### 入口文件：AGENTS.md 还是 CLAUDE.md

结论：11 月群里分享的做法是 AGENTS.md 放共享规则、CLAUDE.md 只做一层导入；软链接和「删掉 CLAUDE.md 靠官方回退」都被指出不可靠〔2026-09-19-daily#4〕〔2026-11-17-daily#8〕。

| 时期 | 做法或变化 | 出处 |
|---|---|---|
| 4 月 | 有群友用 CLAUDE.md 软链接到 AGENTS.md、GEMINI.md，统一路由到 `.rules/` | 〔2026-04-26-daily#16〕 |
| 5 月 | 多人维护两套入口：AGENTS.md 给 [Cursor]({{ '/wiki/cursor/' | relative_url }})/OpenCode/Codex，CLAUDE.md 给 [Claude Code]({{ '/wiki/claude-code/' | relative_url }})，按模型偏好分别调整 | 〔2026-05-08-daily#4〕 |
| 5 月 | 一位群友的 CLAUDE.md 只有一句：去读 context 仓库的 AGENTS.md | 〔2026-05-27-daily#5〕 |
| 8 月 | Shopify CEO 因 Claude Code 只读 CLAUDE.md 导致 split brain，考虑在公司禁用 | 〔2026-08-26-daily#8〕 |
| 9 月 | Claude Code v2.1.277 起，目录里没有 CLAUDE.md 时回退读 AGENTS.md；`.agents/skills` 与 `.claude/skills` 仍是两套 | 〔2026-09-18-daily#8〕〔2026-09-19-daily#4〕 |
| 11 月 | CLAUDE.md 首行 `@AGENTS.md`，下面只写 Claude Code 专属内容；子目录同样处理 | 〔2026-11-17-daily#8〕 |

11 月那份说明列了几个坑〔2026-11-17-daily#8〕：

- `@AGENTS.md` 必须原样写在正文里，加引号、反引号或放进代码块都会让导入失效。
- 不建议软链接：在 `core.symlinks=false` 的检出环境里，软链接会变成 9 字节的普通文件。
- 启动目录或任一上级目录有 CLAUDE.md、.claude/CLAUDE.md 或 CLAUDE.local.md，Claude Code 就跳过 AGENTS.md 回退；用户全局的 ~/.claude/CLAUDE.md 不触发跳过。
- 根目录的导入不覆盖子包，要各放一份，再用 `/context all` 核对实际加载了什么。

### 写进去了，模型读不读

结论：入口文件只引用其他文件路径时，能不能读到全看模型和 [harness]({{ '/wiki/harness/' | relative_url }})。被点名不读的有 DeepSeek、GLM，也有群友说 Claude 不读。加粗强调有时管用（GLM），有时不管用（DeepSeek）；8 月同一段讨论里还提到把规则直接注入会话开头、或用代码事后检查〔2026-08-07-daily#2〕。

| 模型/工具 | 现象 | 出处 |
|---|---|---|
| DeepSeek | AGENTS.md 要求先读某文件，「打死都不读」；加粗写「绝无例外」照样不读 | 〔2026-05-08-daily#4〕〔2026-08-07-daily#2〕 |
| DeepSeek V4.1 Flash | 把五份规则文件塞进一条 `cat`，输出被截断，等于没读 | 〔2026-10-18-daily#5〕 |
| GLM-5.2 | 不展开 AGENTS.md 里的引用路径，GPT 会读；强调一下能解决 | 〔2026-07-07-daily#20〕 |
| Claude | 一位群友 8 月两次抱怨：自定义配置甚至 user.md 都不读，一骂就道歉补读；他怀疑与 5 系发布后的加载优化有关 | 〔2026-08-31-daily#6〕〔2026-08-22-daily#3〕 |
| [Codex]({{ '/wiki/codex/' | relative_url }})/GPT 5.5 | Claude 风格的 instruction 给它不爱读，得让 Codex 自己重写 | 〔2026-05-08-daily#4〕 |
| Astra | AGENTS.md 写了不要 browser use，照样打开浏览器 | 〔2026-09-20-daily#1〕 |

DeepSeek 的问题有一个结构性解释：@今天群内信息量极大 读论文后认为，它的压缩注意力对 prompt 前段只「大概记得」，最重要的指令应放在最后；但多轮对话会把这条指令逐渐挤到前面〔2026-10-29-daily#4〕。

### 上下文越厚越好吗

结论：不是。6 月就有群友抱怨启动即被吃掉一大块上下文；7 月以后 Anthropic、OpenAI 的官方指南和几组转述的数据都指向删减。Skill 本身的写法与瘦身见 [Skill]({{ '/wiki/skill/' | relative_url }})。

- **skills 和 memory 占预算**：一家公司的 monorepo 放任大家加 skill，Claude Code 一打开吃掉 70k，「Sonnet 根本没法干活」〔2026-06-10-daily#11〕；另一次统计是 skills header 近 80K、memory 70–80K〔2026-06-23-daily#3〕。
- **旧规则反噬新模型**：9 月 Astra 频繁给小任务加活，一位群友检查后确认是旧 memory 和共享 workflow 里更宽的要求在驱动〔2026-09-15-daily#1〕。@搞仁义毛义仁 的判断是：换了 Astra 而上下文还是给 Sonnet 设计的，它就会自由发挥、一路 over-engineering〔2026-09-20-daily#1〕。
- **记忆库也要清理**：12 月一位群友清掉老鸭汤记忆库里积累的无效上下文，自己跑的 benchmark 里 context 和轮数降了 30%–40%，表现没变；他建议定期清理〔2026-12-21-daily#6〕。
- **官方指南**：OpenAI 9 月的 Astra 指南说 skill 描述过长或过多时 Codex 会截短描述，建议描述只写何时使用、根文档做成最小路由器〔2026-09-12-daily#3〕；[Fable 5.1]({{ '/wiki/fable-5/' | relative_url }}) 指南建议删掉上一代的抑制类规则〔2026-09-23-daily#9〕。
- **对照数据**：skill 库扩到 202 个时 agent 通过率最多降 21%；Vercel 的受控评测里 56% 的案例中 skill 从未被触发（转述自一篇文章）〔2026-07-28-daily#15〕。据 AIE 上海大会的笔记，Agoda 回放生产 MR，去掉全部上下文和只保留精写的 AGENTS.md 完成率相同，带上下文反而多花 8%〔2026-11-13-daily#11〕。

反方向的证据也有：上文那个开源项目的上下文能让 Astra 直接写出自创的 XML 和脚本语言〔2026-09-14-daily#9〕。分歧见下文「要不要 AGENTS.md」。

### 压缩、换窗还是长跑

结论：随着窗口变大、自动压缩变频繁，手动挑压缩时机在 5 月就被几位群友认为过时〔2026-05-31-daily#5〕；现在的问题变成长会话的副作用（缓存、流量、偷懒、丢主线）和压缩之外的新机制。

| 时期 | 工具 | 情况 | 出处 |
|---|---|---|---|
| 4 月 | Codex | GPT-5.5 在 Codex 里实际只有 400K，非标称 1M | 〔2026-04-27-daily#6〕 |
| 5 月 | 通用 | 一位群友：标称 1M 的模型真正有效约 200K；另一位：CC 超过 85% 就不稳 | 〔2026-05-13-daily#7〕 |
| 8 月 | Codex | 可手动配 1M；[Sol]({{ '/wiki/gpt-sol/' | relative_url }}) 在 512K–1M 区间 MRCR 降到 73.8% | 〔2026-08-17-daily#7〕 |
| 9 月 | Codex | 实验模式「永不压缩」：模型自记笔记、跨窗口检索 | 〔2026-09-08-daily#8〕 |
| 10 月 | Codex | GPT-6.1 Sol 默认上下文从 272k 提到 500k，官方说法是减少压缩 | 〔2026-10-12-daily#1〕 |

几个长会话的副作用：

- **缓存前缀**：agent 为什么不卸载读过的文件？@飘逸的猎豹 的回答是前缀一变缓存就失效；另一位群友补充，各家做法不同，有的把结果存成文件再查，Codex 则靠压缩〔2026-11-19-daily#7〕；一篇文章也主张压缩时优先删尾部、保住前缀〔2026-05-16-daily#5〕。
- **流量与卡顿**：Codex 桌面版把截图和生成图以 base64 留在会话历史里，有人单个会话文件 2.1G〔2026-07-17-daily#15〕；超长会话每次 resume 都上传大量上下文，一位群友 24 小时上行至少 23GB〔2026-07-21-daily#14〕〔2026-08-01-daily#6〕。
- **感知长度后偷懒**：一位群友解释，Claude 能感知上下文用量，倾向于不触发压缩就收工；另一位用 1M 窗口才到 5% 就被建议缩小范围〔2026-06-25-daily#8〕。
- **丢主线**：12 月底一位群友说 GPT-6.3 Astra 过分看重最近的讨论，任务 A 中途插进 B、C、D 后再回到 A，开始时的构思已经忘了，让它回去重看会好一些；另一位也发现过分看重近期讨论的问题，还有一位在自己的任务上没遇到，但他的经验是开放性任务在多轮对话里要主动强调主线，否则容易跑偏〔2026-12-27-daily#1〕。

### 跨会话交接

结论：下面几种交接做法都是把状态写成文件或提交记录，不依赖工具自带的记忆；长期记忆体系怎么搭见 [Context Infrastructure]({{ '/wiki/context-infrastructure/' | relative_url }})。

- **压缩前先提取**：一位群友每到要压缩时先跑一遍上下文提取，再新开会话把结果 load 进去；提取出的内容基本只有 agent 自己用〔2026-10-18-daily#2〕。
- **失败也留档**：一位群友规定方案不 work 时先写检讨并 commit，Astra 有时会主动翻这些档案，「就能让他十几个小时一直干下去」〔2026-10-13-daily#7〕。
- **状态放在上下文外**：字节工程师开源的 LoopX 把目标、待办、权限、证据放到模型上下文之外，agent 每步写回，换会话或换模型都能续〔2026-08-03-daily#10〕。
- **自动记忆被关掉**：一位群友说 Claude Code 的 memory「经常瞎记」，已关闭〔2026-06-23-daily#3〕；另一位规定新记忆落到具体项目的 design doc，不存 CC 自己的 memory〔2026-07-19-daily#11〕。12 月谈到 6.3 Astra 聊天时反复提用户过往，有两位群友说已关掉 memory；另一位建议先查 Codex 的记忆摘要，看是不是旧上下文造成污染〔2026-12-27-daily#1〕。
- **跨项目要隔离**：有群友认为 coding agent 不应有跨项目记忆，需要时手动指向另一个项目〔2026-09-19-daily#9〕。

### 仓库级的上下文文件

结论：多仓库、多人共用规则时，群里见到的方案都落在 Git 仓库加 Markdown 上。团队层面放什么、怎么沉淀，见 [Context Infrastructure]({{ '/wiki/context-infrastructure/' | relative_url }})；腾讯 TeamAI CLI 一类共享仓库方案也在那里〔2026-09-11-daily#9〕。

| 方案 | 做法 | 出处 |
|---|---|---|
| 某大型产品团队 | 每个文件夹开 `.ai` 放 prompt，每人维护自己根目录的 AGENTS.md，不设项目级全局文件 | 〔2026-06-10-daily#11〕 |
| Home repo | Matt Pocock：skill 和 wiki 放一个 home repo，AGENTS.md 写其他仓库路径 | 〔2026-11-11-daily#10〕 |
| 一位群友开源的纯 Markdown 方案 | 一份 README 做路由，人确认过的决策 agent 不得改写 | 〔2026-11-29-daily#5〕 |

这个方案作者的实测里有一条反面教材：v2 走重治理路线，4 个月 36 版，skills 目录从 0.8 MB 涨到 1.9 MB，5 个仓库没有一个收敛〔2026-11-29-daily#5〕。

## 关键数字

| 数字 | 含义 | 时间 | 出处 |
|---|---|---|---|
| 67 秒 | 一次子代理创建加往返的端到端耗时 | 8 月 | 〔2026-08-31-daily#6〕 |
| 1.80 s vs 27.17 s | Codex 笔记机制与旧压缩的换窗耗时（单次测试） | 9 月 | 〔2026-09-08-daily#8〕 |
| 约 8 KB | [Antigravity]({{ '/wiki/antigravity/' | relative_url }}) 每轮重新注入的锚点上下文 | 11 月 | 〔2026-11-11-daily#10〕 |
| 少 88%，只快 4.5% | 删掉 DeepSeek 历史 reasoning 后的输入量与速度，正确率下降 | 11 月 | 〔2026-11-14-daily#7〕 |
| 251 KB / 1,351 次 | 一个仓库的入口文件大小，15 天触发的截断次数 | 11 月 | 〔2026-11-29-daily#5〕 |

## 争议与分歧

### 要不要 AGENTS.md

- **认为可以删的一方**：9 月有群友认为新模型只需要方向，可以删掉 AGENTS.md 让模型自行探索〔2026-09-23-daily#9〕；10 月另一位弃用 AGENTS.md 后「没有任何影响」〔2026-10-18-daily#5〕。
- **认为必须保留的一方**：@搞仁义毛义仁 把 AGENTS.md 当成文档目录和「customize Codex 的文本框」，自动 rebase 等规则就写在里面〔2026-09-23-daily#9〕；他也主张不装 skill 和 [MCP]({{ '/wiki/mcp/' | relative_url }})，所有指令只通过各文件夹的 AGENTS.md 下发〔2026-09-09-daily#12〕，并认为「对话框里面的输入都是不可靠的，你只能去引用文件」〔2026-08-22-daily#3〕。
- **旁证**：11 月 @坦荡的灰熊 觉得没有 AGENTS.md 的网页版给的建议显得更聪明；@优雅的荷兰猪 的解释是网页版没有项目知识、思路更 broad，项目里的 agent 偏「匠气」〔2026-11-10-daily#7〕。两人都没有主张删掉 AGENTS.md。

### 一个会话长跑，还是常开新会话

- **长跑派**：一位群友引用字节的 edgebench 论文，说一直 auto compact 比开新窗口好〔2026-07-06-daily#14〕；另一位让跑 workflow 的对话永不关闭，「一个 context window 就是一个同事」〔2026-08-01-daily#6〕；还有人说 Astra 压缩十遍也很少跑偏〔2026-10-16-daily#5〕。
- **新开派**：4 月有群友建议 [Opus]({{ '/wiki/claude-opus/' | relative_url }}) 1M 用到 70% 就人工压缩、新开任务〔2026-04-22-daily#8〕；Codex 用户因流量问题主张优先新开项目级会话〔2026-07-21-daily#14〕；同一位说 Astra 稳定的群友也认为每次 `/new` 仍有必要〔2026-10-16-daily#5〕；12 月 @蓝色大肥虞 的体感是 6.3 Astra 能撑一整天，之后注意力涣散，开新会话就恢复，他认为需要自动 handoff〔2026-12-23-daily#4〕。
- **Codex 和 Claude 谁压缩得好**：@敏锐的海狸 认为 Codex 不如 Claude；@搞仁义毛义仁 每个任务压缩好几遍，从没因此出问题〔2026-09-12-daily#2〕。

### 长对话丢主线，要不要按话题分 session

12 月底接着 6.3 Astra 丢主线的话题，两位群友在两点上意见相反：要不要按话题分 session，人能不能变强〔2026-12-28-daily#4〕。

- **不需要分 session**：@稳重的海豚 的解法是让 super agent 一直攥着任务 A，中途插进来的 C、D 派给两个用完即弃的子 agent。他认为不需要 session，直接用 Google Doc 或飞书就行，而且「人才是可以无限变强的」，以前只能管一个员工，现在可以管十个、二十个。
- **按话题分 session，界面围绕人的弱点设计**：@坚定的貂 说先忘掉 A 的是他自己。只用一个主 agent 时，对方还没回他就又说另一件事，回复没看到，过很久想起来再回头问。他的结论是 AI 可以任意强，人没法变强，所以界面要围绕人的弱点设计；他设想的是一个接入所有人的聊天工具，两个人之间可以按话题开多个 session。

### 决策的 why 存在哪

- **当场写**：@蓝色大肥虞 主张 why 立刻记进注释或 PR description，「diff → blame → PR」这条路 Astra 会自己去翻〔2026-11-29-daily#4〕。
- **事后查**：@坦荡的灰熊 认为 why 很难写全，应让 agent 去查当时开发的会话；他刚踩过坑：「当天最费劲的事情」变成了和 agent 一起找当初为什么写某条 ADR〔2026-11-29-daily#4〕。

## 实用做法

Skill 的写法与瘦身见 [Skill]({{ '/wiki/skill/' | relative_url }})，多 agent 之间如何分上下文见 [多 Agent]({{ '/wiki/multi-agent/' | relative_url }})。下表注明适用的工具和时期，只有一位群友提出的做法另行标出。

| 做法 | 怎么做 | 适用工具/时期 | 出处 |
|---|---|---|---|
| 手动压缩模板 | 只输出目标、已完成、改过的文件、阻塞、下一步，15 行内，拿去开新会话（一位群友） | Opus 1M，4 月 | 〔2026-04-22-daily#8〕 |
| 规则写进入口文件 | 据一位群友说，入口文件在压缩时会重新注入，可在里面指向 checklist | Claude Code，5 月 | 〔2026-05-13-daily#7〕 |
| 原则直接注入 | 把原则 append 到会话开头的 system instruction，不靠动态发现（一位群友） | herdr，8 月 | 〔2026-08-07-daily#2〕 |
| 事后 lint 注入 | 确定性扫描器查违规，再把规则通过 stdout 喂回去（一位群友） | 写作 skill，8–10 月 | 〔2026-08-07-daily#2〕〔2026-10-13-daily#7〕 |
| 重要指令放最后 | 关键要求放 prompt 末尾（一位群友读论文后的建议），或写进文档让模型去读（另一位） | DeepSeek，10 月 | 〔2026-10-29-daily#4〕 |
| 金丝雀 | CLAUDE.md 写一条显眼的称呼要求，不再照做就重置上下文（网传偏方） | Claude Code，7 月 | 〔2026-07-16-daily#27〕 |
| 重活放子进程 | 开销大的任务用 `claude -p` 或子 agent 跑；图片生成和分析交给子 agent，只回传路径 | Claude Code 5 月；Codex 桌面版 7 月 | 〔2026-05-12-daily#3〕〔2026-07-17-daily#15〕 |
| 规划与执行分会话 | 规划会话出 plan 和 verification checklist，执行会话照单做（一位群友） | Codex（Sol），9 月 | 〔2026-09-12-daily#2〕 |
| 1M 窗口分区 | 前 500K 当高可信区，500K–900K 当缓冲，关键约束写进文件（一位群友） | Codex/Sol，8 月 | 〔2026-08-17-daily#7〕 |
| 主线写进文件 | 一位群友主张写进每轮加载的专用 agents.md；另一位认为 agents.md 只是索引，主线靠项目下的 PRD、RFC 和 Working.md | GPT-6.3 Astra，12 月 | 〔2026-12-27-daily#1〕 |
| 插进来的子任务派出去 | 顶层 agent 把子任务派给下级，自己少占上下文（两位群友各自的框架） | 多 agent 框架，12 月 | 〔2026-12-27-daily#1〕 |
| 沟通方式写进全局规则 | 两条：需要人决策或汇报结果时优先用图表、前后对照或可交互 HTML；方案通常给 2–3 个有实质区别的，各讲利弊。一位群友用了一周，自述「体验提升特别明显」；另两位也加进了自己的规则，其中一位的 agent 又补了一条：AI 必须给出自己的推荐和理由 | 老鸭汤全局规则，12 月底 | 〔2026-12-30-daily#7〕 |
| 换模型先减规则 | 清旧 memory 和抑制类规则；把模型会 over-engineer 的点写成 goal/non-goal/design/verification | Astra、Fable 5.1，9 月 | 〔2026-09-15-daily#1〕〔2026-09-23-daily#9〕 |
| 按事故删规则 | 任务不满意时去掉一两个 skill 看效果，比给每个 skill 写 eval 门槛低（一位群友） | 通用，5 月 | 〔2026-05-28-daily#8〕 |
| 看清实际占用 | 用可视化工具看每次 tool call 占多少；工具作者发现大头是冗长 skill 和文件读取（一位群友） | Claude Code，8 月 | 〔2026-08-24-daily#9〕 |

## 大事记

| 月份 | 主要变化 |
|---|---|
| 2026-05 | 多人改为维护 AGENTS.md、CLAUDE.md 两套入口〔2026-05-08-daily#4〕；几位群友认为手动挑压缩时机已过时〔2026-05-31-daily#5〕 |
| 2026-06 | 有群友统计 skills header 和 memory 各占七八十 K，并关掉 Claude Code 的 memory〔2026-06-23-daily#3〕 |
| 2026-07 | Anthropic 发布 Claude 5 代上下文工程新规，有群友据此瘦身〔2026-07-24-daily#7〕〔2026-07-29-daily#12〕；Codex 长会话流量问题被定位〔2026-07-17-daily#15〕 |
| 2026-08 | 8 月 16 日 @今天群内信息量极大 因 Codex 可开 1M 上下文退订 Claude Code〔2026-08-17-daily#7〕；Shopify CEO 公开抱怨 split brain〔2026-08-26-daily#8〕 |
| 2026-09 | Claude Code 支持回退读 AGENTS.md〔2026-09-18-daily#8〕；OpenAI 发布 Astra 瘦身指南〔2026-09-12-daily#3〕；Astra 过度工程被多位群友吐槽，有群友归因于旧规则和旧上下文〔2026-09-15-daily#1〕〔2026-09-20-daily#1〕 |
| 2026-10 | Meta 发表让模型自己编辑上下文的 CLM 论文〔2026-10-09-daily#3〕；DeepSeek「指令放最后」的解释出现〔2026-10-29-daily#4〕 |
| 2026-11 | 群里分享「CLAUDE.md 只写 `@AGENTS.md`」的完整做法〔2026-11-17-daily#8〕；有群友开源纯 Markdown 的仓库上下文方案〔2026-11-29-daily#5〕 |
| 2026-12 | 几位群友讨论 GPT-6.3 Astra 长会话丢主线，解法集中在主线写进文件、子任务派出去〔2026-12-27-daily#1〕 |
