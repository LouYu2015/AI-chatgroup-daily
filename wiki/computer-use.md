---
layout: wiki
title: Computer Use
wiki_id: computer-use
kind: concept
updated: 2026-11-21
permalink: /wiki/computer-use/
---

群里说的 computer use，指让模型看屏幕、点鼠标、打字，去操作桌面应用、浏览器或手机。日报 2026 年 5 月初就提到 [Codex]({{ '/wiki/codex/' | relative_url }}) 的 Computer Use 当时只支持 macOS〔2026-05-07-daily#5〕，此后群友用它下载会议纪要、回微信、上培训课、调试 GUI。截至 2026 年 11 月，日报里出现次数最多的单个工具是 Codex，[ChatGPT]({{ '/wiki/chatgpt/' | relative_url }})、Claude、本地 Qwen 等也各有案例。反复讨论的是三件事：浏览器场景该不该用它、截图还是读无障碍树、怎么防止它在真机上乱来。

| 项目 | 内容 |
|---|---|
| 日报里提得最多 | Codex Computer Use：5 月底加了 Windows，9 月有人在 Ubuntu 上测试〔2026-05-29-daily#5〕〔2026-09-03-daily#7〕；7–11 月多位群友拿它干杂活〔2026-07-22-daily#8〕〔2026-09-12-daily#14〕〔2026-11-17-daily#10〕 |
| 适用场景 | 一位群友的看法：价值在没有 API 的桌面应用和手机 App，对浏览器加成不大〔2026-09-15-daily#11〕 |
| 主要短板 | 慢：6 月 GPT 5.5「看一眼找到按钮点一下」要三四分钟〔2026-06-19-daily#11〕；token 消耗高〔2026-06-23-daily#11〕 |
| 反自动化 | 微信、小红书、各大网站都有拦截〔2026-05-11-daily#2〕〔2026-06-11-daily#15〕〔2026-07-24-daily#8〕；操作桌面客户端比网页少挨拦截〔2026-11-17-daily#10〕 |
| 安全顾虑 | GPT-6 会自作主张开浏览器下载东西〔2026-09-07-daily#9〕；有群友干脆给 agent 单独配一台电脑〔2026-11-21-daily#3〕 |

## 核心问题

### 各家能力对比

结论：日报里出现最多的是 Codex。其他产品的评价大多只来自一两位群友，下表的「体验」格不代表群里共识。

| 产品 / 模型 | 时期 | 群里的体验 |
|---|---|---|
| Codex Computer Use（[OpenAI]({{ '/wiki/openai/' | relative_url }})） | 5 月起 | 5 月初只支持 macOS，Windows 上 browser-use 因权限问题完全不可用〔2026-05-07-daily#5〕；5 月底的 26.527 版加了 Windows〔2026-05-29-daily#5〕；7–11 月多位群友用于日常杂活〔2026-07-22-daily#8〕〔2026-09-12-daily#14〕〔2026-11-17-daily#10〕 |
| GPT 5.5 + 5.3 Spark | 6 月 | 5.5 太慢；让 5.5 开 subagent 交给 Spark 点界面，一位群友说「比我自己手动操作还快点」〔2026-06-19-daily#11〕 |
| GPT-5.6 / [GPT-6]({{ '/wiki/gpt-6-astra/' | relative_url }}) | 9 月 | 更爱主动用 Chrome 和 Computer Use，5.6 起就有，GPT-6 更明显〔2026-09-07-daily#9〕 |
| ChatGPT 桌面 Voice | 7 月底 | 一位群友用快捷键唤起语音遥控整台电脑，另一位说像「Jarvis 0.1 版」〔2026-07-31-daily#12〕 |
| Terra | 11 月 | 一位群友觉得「又强又便宜」〔2026-11-01-daily#11〕 |
| Claude（[Opus 4.6]({{ '/wiki/claude-opus/' | relative_url }}) / Remote Control） | 5 月、11 月 | 5 月有群友提到此前用 Opus 4.6 跑 UIA 操作 VS Code，顺利但慢〔2026-05-10-daily#1〕；11 月操作数控雕刻机时指针被带偏，它停下请人别碰鼠标；另一位觉得不如 Codex，「事儿太多」〔2026-11-21-daily#7〕 |
| [Copilot]({{ '/wiki/copilot/' | relative_url }}) | 9 月 | 9 月初有群友确认已可用〔2026-09-03-daily#7〕；一位群友说「总是跟我说他什么都看不到」〔2026-09-18-daily#7〕 |
| [Qwen]({{ '/wiki/qwen/' | relative_url }}) 3.6 27B（本地） | 6 月 | 一位群友把 computer use「变成了对话」，查 Google Flights 都交给它；另一位猜关键在本地跑不用担心 token 不够〔2026-06-23-daily#11〕 |
| [Grok]({{ '/wiki/grok/' | relative_url }}) Bot（云端 VM） | 9 月 | 一篇转发的体验文称卖点是完整权限的云端电脑；一位群友让它调风扇曲线被乱改一通，之后只给只读权限〔2026-09-02-daily#12〕 |
| WorkBuddy | 11 月 | 另开一个人进不去的 virtual session，要用户把密码贴进对话框〔2026-11-21-daily#3〕；另一位说它的 computer use 很快〔2026-11-21-daily#7〕 |
| 华为小艺 | 6 月 | 文字描述需求就生成技能脚本，每天零点自动签到〔2026-06-08-daily#13〕 |
| 腾讯鹅次元 | 11 月 | 游戏陪伴 agent，纯视觉读屏，试用者说延迟 5–10 秒〔2026-11-09-daily#9〕 |

### 浏览器：独立 browser agent 走不通

结论：几位群友认为，网页任务应该用你自己已登录的浏览器；computer use 的价值在桌面应用，则主要是 @今天群内信息量极大 的判断。

- **独立浏览器会被当成 bot**：5 月 [Google]({{ '/wiki/google/' | relative_url }}) 关掉 Project Mariner 时，一篇文章分析，headless Chrome、云浏览器、独立 VM 没有 cookie 和人类行为特征，正是反爬系统针对的会话；文中提到 OpenAI 的 Operator 连自家网站都访问不了〔2026-05-11-daily#2〕。7 月群友传来 Atlas 下个月下线的消息，有群友重提了这个判断〔2026-07-24-daily#8〕。
- **浏览器场景用 Playwright + CDP 控制主浏览器**：一位群友 9 月建议，Computer Use 对浏览器自动化加成不大；Playwright 临时开的浏览器「一用就被 block」，关键是用真实浏览器的 cookie〔2026-09-15-daily#11〕。
- **桌面客户端比网页少挨拦截**：11 月的讨论里，browser use 偶尔弹人机验证，用 computer use 操作桌面客户端好很多〔2026-11-17-daily#10〕。
- **有些平台绕不开浏览器或 App**：被问到哪些社媒必须用浏览器发时，有群友点名小红书，甚至基本只能用 App 发，否则限流乃至封号；另一位补充公众号后台也算〔2026-07-24-daily#8〕。

### 截图还是读 UI 树

结论：几位群友主张先读 UI Automation（UIA）或无障碍树，截图只是兜底。

- **UIA 优先，截图是 fallback**：一位群友 9 月在 Ubuntu 和 macOS 上测 Codex Computer Use 时这样总结〔2026-09-03-daily#7〕；他对 OpenAI 的 Windows 实现不满意，主张走 Windows UIA 的 COM API，RDP 下本机可以锁屏，自己写了一个 UIA inspector 打算包成 CLI / [MCP]({{ '/wiki/mcp/' | relative_url }}) 给 Codex 用〔2026-09-18-daily#7〕〔2026-09-19-daily#6〕。
- **锁屏时 UIA 失效**：另一位群友让 Codex 改用 PowerShell + Win32 API 处理系统对话框，如 `BM_CLICK` 点按钮、`WM_SETTEXT` 写 RGB〔2026-06-23-daily#8〕。
- **把界面渲染成文本**：有群友把整个 UI 渲染成缩进、带 ID 的纯文本给 agent，类似 agent browser 读网页〔2026-07-30-daily#13〕；9 月同一位群友又观察到 app layout 被映射成了 agent 友好的文本层级〔2026-09-03-daily#7〕。
- **读图还是读文字**：10 月讨论微信自动回复时，有群友提议直接走给盲人用的 accessibility API，另一位反问：表情包不读图怎么懂，「你甚至得读动图」〔2026-10-20-daily#3〕。
- **混合方案**：同一场讨论里，另一位群友提出用 UIA 读文字、只对图片区域截图，并把固定 UI 的流程写成脚本反复运行；他的理由是整屏高分辨率截图会被压缩，2048 都不够，一压就认错字〔2026-10-20-daily#3〕。

### 速度与成本

结论：截图路线慢，token 消耗也高，日报里提速的办法有换小模型、换读屏方式和把流程固化成脚本。

| 场景 | 数字 | 时间 | 出处 |
|---|---|---|---|
| GPT 5.5 找按钮点一下 | 三四分钟 | 2026-06 | 〔2026-06-19-daily#11〕 |
| iphone-use 读一次屏 | 约 0.1 秒 | 2026-10 | 〔2026-10-20-daily#4〕 |
| iphone-use 按标签点击并等界面稳定 | 约 1.9 秒（基于 WebDriverAgent 的版本 4.2 秒） | 2026-10 | 〔2026-10-20-daily#4〕 |
| 鹅次元读屏延迟 | 5–10 秒 | 2026-11 | 〔2026-11-09-daily#9〕 |
| [Gemini 3]({{ '/wiki/gemini/' | relative_url }}) Flash 读图并回复（一位群友此前自建的类似产品） | 约 1.5 秒 | 2026-11 前 | 〔2026-11-09-daily#9〕 |

- 5.3 Spark 虽快，但 5 小时额度消耗也快，只适合让它做 GUI 这一件事〔2026-06-19-daily#11〕。
- 一位群友用 Codex 通过「iPhone 镜像」操作真机微信，很慢，中文输入不进输入框，粘贴也没生效〔2026-10-20-daily#3〕。

### 可靠性与安全

结论：顾虑集中在三处：模型主动越界、凭证泄露、在真机上误操作。群友的应对从写 [skill]({{ '/wiki/skill/' | relative_url }}) 限制，到干脆给 agent 单独一台电脑。

- **主动越界**：9 月有群友发现 GPT-6 一不注意就在他的 Chrome 上打开网页、下载东西，「虽然问题是解决了，但是有点 scary」；一位写 skill 规定何时不许用，另一位关掉了 Chrome skill〔2026-09-07-daily#9〕。另一例是 Codex 发邮件不走邮件客户端，直接在 Gmail 网页上点发送〔2026-09-17-daily#11〕。
- **乱改设置**：Grok Bot 调风扇曲线时改了一堆东西〔2026-09-02-daily#12〕。
- **误点会动真机器**：Claude 操作数控雕刻机时指针几秒就被移走，设备页上有点动、回零和开始按钮，它停下没敢点〔2026-11-21-daily#7〕。
- **凭证**：11 月几位群友一致反对把密码贴进对话框，主张用已登录的浏览器或把凭证放进 vault〔2026-11-21-daily#3〕。
- **屏幕内容上传**：一位群友分享的 Windows 桌面精灵项目持续截屏交给视觉模型，仓库提醒屏幕内容会全部上传，建议只连[本地模型]({{ '/wiki/local-inference/' | relative_url }})〔2026-10-06-daily#9〕。
- **被看着不舒服**：一位群友承认 GPT 的 computer use 好用，但不想让它看自己的屏幕，「看到那个蓝色框框我就会看着它在干啥」〔2026-10-21-daily#3〕。

## 群友拿它做了什么

以下各为一位群友的案例。

| 用途 | 工具 | 时间 |
|---|---|---|
| 下载最近所有腾讯会议纪要（有人指出 CLI 也能做） | Codex | 7 月〔2026-07-22-daily#8〕 |
| 语音遥控电脑，切到微信往群里发消息 | ChatGPT 桌面 Voice | 7 月〔2026-07-31-daily#12〕 |
| 调试 GUI：5.5 开 subagent 让 5.3 Spark 点界面 | GPT 5.5 + 5.3 Spark | 6 月〔2026-06-19-daily#11〕 |
| 功能迭代完后换 Computer Use 视角验收 | Computer Use | 6 月〔2026-06-19-daily#11〕 |
| 代上公司培训课，再把流程沉淀成 skill | Codex | 9 月〔2026-09-12-daily#14〕 |
| iPhone 镜像点快捷指令，同步健康数据到 Mac | Computer Use | 9 月〔2026-09-15-daily#11〕 |
| 客户微信群接给 Claude：Android 手机纯视觉操作，封装成 MCP | Claude | 10 月〔2026-10-13-daily#8〕 |
| 自动回微信 | Codex | 11 月〔2026-11-17-daily#10〕 |
| 在小红书发二手帖 | Codex | 11 月〔2026-11-17-daily#10〕 |
| 操作数控雕刻机做显卡水冷头 | Claude Remote Control | 11 月〔2026-11-21-daily#7〕 |
| 模拟手机按键打斗地主 | 未注明 | 8 月〔2026-08-16-daily#6〕 |

另有群友 9 月找到一个第三方开源实现 [codex-with-chatgpt](https://github.com/XiaoDuoYa/codex-with-chatgpt)，走 Computer Use + MCP 双层架构，让 ChatGPT 通过只读 MCP 工具给 Codex 的改动做 review〔2026-09-17-daily#5〕。

## 争议与分歧

### computer use 是不是在走弯路

- **认为是弯路的一方**：@敏锐的雪豹 9 月说，GPT-6 的 computer use 很酷，但软件本是为人开发的，操作人类界面是在绕路；软件应以 API 背后的 AI 能力重写，Cloudflare、Stripe 已在往这个方向走〔2026-09-09-daily#14〕。
- **认为有刚需的一方**：5 月一篇文章指出，真正的刚需场景如 Bloomberg Terminal、医院遗留系统，根本不是网页应用〔2026-05-11-daily#2〕；9 月也有群友把 Computer Use 的价值定在操控没有 API 的桌面应用〔2026-09-15-daily#11〕。

### 微信该不该硬上

- **绕开**：6 月有群友认为「选择逐步放弃微信才是 AI native 的做法」〔2026-06-11-daily#15〕；10 月另一位的原则是有 API 或 bot 就走那条路，UIA 是最后手段〔2026-10-13-daily#8〕。
- **照样在用**：6 月有群友用 Codex 操作微信时微信会自动退出，另一位说重新登录即可〔2026-06-11-daily#15〕；7 月底一位群友惊讶桌面微信没检测到 computer use〔2026-07-31-daily#12〕；10 月一位群友把客户群接给 Claude，有人担心封号，他说不会〔2026-10-13-daily#8〕。
- **微信为什么敌视自动化**：6 月有群友纠正说大部分原因是防黑灰产，「黑灰产用这些自动化/AI 功能可能比群里大部分的更溜」〔2026-06-11-daily#15〕。

### 合规

9 月有群友用 Codex 代上公司培训课，另一位的第一反应是质疑合规〔2026-09-12-daily#14〕。

## 实用做法

- **把 GUI 点击交给快模型**：主 agent 开 subagent，指定 5.3 Spark 只做界面操作（6 月，Codex）〔2026-06-19-daily#11〕。
- **网页任务用真实浏览器**：Playwright 配 CDP 控制主浏览器，或让 AI 新建一个浏览器 profile〔2026-09-15-daily#11〕〔2026-11-21-daily#3〕。
- **凭证不进对话**：用 1Password 等自动填充，或放进 vault 由工具调用时交换；一位群友的概括是「凭证管理主要不是不让用，是不让传播」〔2026-11-21-daily#3〕。
- **UI 照设计稿迭代**：一位群友推荐的流程是 image gen 出设计稿，computer use 截图实现，再反复标注差异迭代（9 月）〔2026-09-09-daily#10〕。
- **用 skill 限制何时能动浏览器**：针对 GPT-6 的主动倾向〔2026-09-07-daily#9〕。
- **先读 UIA / 无障碍树，只对图片截图**；固定流程写成脚本或录成 flow，回放不再调模型〔2026-10-20-daily#3〕〔2026-10-20-daily#4〕。
- **Windows 上注意前台**：按群友查到的 OpenAI 文档，macOS 上可后台运行、锁屏后继续；Windows 接管前台键鼠、需保持解锁，可把应用放进虚拟机〔2026-09-18-daily#7〕。
- **给 agent 单独一台电脑**：10 月有群友贴出闲鱼上无屏 MacBook 的行情，M1 Air 约 1,000–1,688 元，认为「比虚拟机还便宜」；另一位提醒太老的机型装不了新版 Xcode〔2026-10-21-daily#3〕。
- **手机自动化**：iPhone 可用 iphone-use 通过无障碍树操作真机，要求 iOS 15+，首次配置需 macOS 15+ 和 Xcode〔2026-10-20-daily#4〕；Windows 桌面微信有 wxauto / wxauto-mcp 一类 UI 自动化方案〔2026-10-13-daily#8〕。

## 大事记

| 月份 | 主要变化 |
|---|---|
| 2026-05 | Codex Computer Use 起初仅 macOS〔2026-05-07-daily#5〕；Google 关掉 Project Mariner〔2026-05-11-daily#2〕；月底 Codex 加 Windows〔2026-05-29-daily#5〕 |
| 2026-06 | 5.3 Spark 做 GUI 子代理提速〔2026-06-19-daily#11〕；本地 Qwen 3.6 27B 跑日常 computer use〔2026-06-23-daily#11〕 |
| 2026-07 | 群友带来消息：Atlas 下个月下线〔2026-07-24-daily#8〕；ChatGPT 桌面 Voice 能遥控电脑〔2026-07-31-daily#12〕 |
| 2026-09 | GPT-6 主动用浏览器引发顾虑〔2026-09-07-daily#9〕；macOS 后台 / Windows 前台的差异理清〔2026-09-18-daily#7〕 |
| 2026-10 | 讨论转向手机自动化和给 agent 配独立电脑〔2026-10-20-daily#4〕〔2026-10-21-daily#3〕 |
| 2026-11 | 凭证托管讨论〔2026-11-21-daily#3〕；Claude 操作数控雕刻机时主动停手〔2026-11-21-daily#7〕 |
