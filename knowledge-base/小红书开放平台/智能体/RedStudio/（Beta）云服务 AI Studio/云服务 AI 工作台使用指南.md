---
title: 云服务 AI 工作台使用指南
source_id: DO531598
directory_id: DC431239
update_time: 2026-03-23 14:38:17
path: 小红书开放平台 > 智能体 > RedStudio > （Beta）云服务 AI Studio > 云服务 AI 工作台使用指南
---

AI 工作台为智能体开发提供一站式的本地开发与发布环境。我们的定位是**辅助你更高效地开发智能体**：你用自然语言描述要做的能力、当前遇到的问题或期望的改动，AI 会结合当前工作区**直接协助你编写/修改代码**并以 diff 形式呈现，你再通过 Keep / Reject 等确认机制按需采纳与调整；而不是把开发变成流程化的“一键自动出码”。
## AI工作台界面一览
|亮色|暗色|
|-|-|
|![亮色](https://xhs-doc.xhscdn.com/104004dg31u21gst91g03v4a76s?imageView2/format/webp/q/90/ignore-error/1/minsize/1)|![暗色](https://xhs-doc.xhscdn.com/104004dg31u21hptjgs00717sdk?imageView2/format/webp/q/90/ignore-error/1/minsize/1)|

## 先看视频：功能介绍与全流程演示

下面这个视频会用一条完整链路，快速带你过一遍 AI 工作台的核心能力与典型工作流（从启动、编码协作、调试到发布）。

<video
      src="https://xhs-doc.xhscdn.com/stream/68/193/258/01e9b77053c5e22a440608019cf492a149_258.mp4?v=2"
      style="width: 95%; height: 100%; display: block;  margin: 20px auto;"
      controls="{{ false }}"
      autoplay="{{ false }}"
      loop="{{ true }}"
      muted="{{ true }}"
      object-fit="cover"
      show-center-play-btn="{{ false }}"
      show-play-btn="{{ false }}"
      show-progress="{{ false }}"
      show-fullscreen-btn="{{ false }}"
    />

## 功能一览

- **内置 AI 工作台**  
  一条命令即可在浏览器中打开开发环境，**可以帮助你**无需额外配置即可开始编码——左侧文件树、中间代码编辑器、右侧 AI 与模拟器同屏呈现/可切换，开发与调试在同一界面完成。

- **内置智能体编码助手**  
  基于自然语言的 AI 对话，**可以帮助你**把需求、报错、改动目标直接说清楚，AI 会结合当前工作区给出代码建议与修改方案，并支持多轮对话与上下文延续。你可以把它理解成“结对开发助手”，而不是替你独立完成全部开发的黑盒。

- **内置 Keep / Reject 与操作确认**  
  AI 给出的代码变更以 diff 形式展示，**可以帮助你**逐块选择保留或撤销（支持一键「全部保留」或「全部撤销」）；在执行部分操作前会等待你的确认，**可以帮助你**在发布或改文件前做最后确认，避免误操作。

- **内置 Agent 模拟器**  
  在 AI 工作台内即可模拟用户与智能体的对话，**可以帮助你**快速验证对话流程、多轮上下文与工具调用是否符合预期，无需真机或正式环境。

- **内置发布能力**  
  在 AI 工作台顶部点击「发布」或在编码助手中用自然语言说「帮我发布」，**可以帮助你**一键完成打包与上传为开发版，无需记忆命令行。

**整体上**，你可以：在终端执行 CLI 命令 → 在浏览器中打开 AI 工作台 → 用编码助手协作开发与修复 Bug → 用 Agent 模拟器调试 → 用发布功能或自然语言完成发布

## 核心能力详解

### 1) 一条命令打开工作区

在智能体项目根目录执行：
```bash
rcb agent dev -d . -o --use-ide
```

![终端界面](https://xhs-doc.xhscdn.com/104004dg31thiu7k55e0cc698ps?imageView2/format/webp/q/90/ignore-error/1/minsize/1)

即可在本地智能体项目目录启动服务，AI 工作台会以浏览器界面加载当前工作区：左侧文件树、中间代码编辑器、右侧 AI 面板与调试面板，让“写代码、看效果、改问题”在同一个工作台里完成。

![整体布局](https://xhs-doc.xhscdn.com/104004dg31tsog1rvgo09tdsl14?imageView2/format/webp/q/90/ignore-error/1/minsize/1) 

### 2) 智能体编码助手：协助你编写/修改代码

编码助手是你在工作台里与 AI 结对开发的入口：你描述目标、贴出报错、指出要改的文件或函数，AI 会基于当前工作区给出代码改动并以 diff 呈现，方便你审查与采纳。

![编码助手提示](https://xhs-doc.xhscdn.com/104004dg31tsrv08a18085iurd0?imageView2/format/webp/q/90/ignore-error/1/minsize/1)

你可以这样提问：

- **做能力**：我想做一个「文生图」智能体：用户输入要求，返回 2 张图片。请补齐路由/参数校验/错误处理，并给出可运行的实现。  
- **修 Bug**：我在模拟器里遇到超时/报错（贴日志），请定位原因并修改相关代码。  
- **改行为**：把回复从“直接给结论”改成“先澄清再执行”，并补充工具调用的兜底提示语。

#### 2.1 用「Add to Chat」把代码/日志一键带上下文

在真实开发里，最耗时的往往不是“怎么提问”，而是“怎么把上下文贴全”。AI 工作台支持把你选中的代码片段、日志片段快速追加到对话输入框中，让 AI 直接在正确上下文里分析与改动。

常见用法：

- **从代码到对话**：在编辑器中选中一段函数/报错相关代码 → 触发 **Add to Chat** → 在输入框补一句「这段逻辑为什么会空指针？请给出修复并用 diff 展示」。  
- **从日志到对话**：在终端/日志区域选中报错栈或关键日志 → **Add to Chat** → 让 AI 先定位文件与行号，再给出修改建议。  
- **从文件树到对话**：在文件树中选中目标文件并添加到对话上下文 → **Add to Chat** → 让 AI 结合该文件内容进行分析、修改或重构建议。

![代码到对话](https://xhs-doc.xhscdn.com/104004dg31tss0ttp0s027ta1pc?imageView2/format/webp/q/90/ignore-error/1/minsize/1)
![终端到对话](https://xhs-doc.xhscdn.com/104004dg31tss2tm10s0kqa8b44?imageView2/format/webp/q/90/ignore-error/1/minsize/1)
![文件树到对话](https://xhs-doc.xhscdn.com/104004dg31tss4cbkh603a4otlk?imageView2/format/webp/q/90/ignore-error/1/minsize/1)

#### 2.2 「历史会话回放」：一键恢复对话上下文并续接开发

AI 编码助手默认会在工作区内为每次对话生成 session。为了避免“刷新页面/重新打开后上下文丢失”，AI 工作台提供**历史会话回放**能力：

- **查看历史会话列表**：在 AI 面板顶栏点击「☰」历史按钮，展开下拉列表，按时间倒序展示历史 session 摘要（首条用户消息摘要、最后更新时间、消息数量等）。  
- **一键恢复历史会话**：点击某条历史 session 后，AI 面板会填充该 session 的历史消息，让你可以继续基于原上下文追问与迭代代码。  
- **续接而非重放执行**：历史恢复是**纯 UI 展示**，不会重新触发一次 agent run；但后续你继续发送新消息时，会自动带上该 sessionId，实现“在旧对话上继续聊”。

![AI 面板顶栏的「☰ 历史会话」入口](https://xhs-doc.xhscdn.com/104004dg31tss56msha08vvn1qk?imageView2/format/webp/q/90/ignore-error/1/minsize/1)

### 3) Keep / Reject：把“人在回路”落到每一次变更上

为了避免误改、误执行，AI 工作台会把改动拆成可审查的块，让你按需确认：

- **逐块 Keep / Reject（代码 diff）**：每个改动块可以单独保留或撤销（快捷键：**⌘Y / Ctrl+Y** 保留当前块，**⌘N / Ctrl+N** 撤销当前块）。  
  ![逐块 Keep / Reject](https://xhs-doc.xhscdn.com/104004dg31thj3a93l60fo8rmo0?imageView2/format/webp/q/90/ignore-error/1/minsize/1)
- **Keep All / Undo All**：适合“全部采纳 / 全部撤销”的场景。  
  ![一键 Keep All / Undo All](https://xhs-doc.xhscdn.com/104004dg31thj4k28la0dahk0jg?imageView2/format/webp/q/90/ignore-error/1/minsize/1)
- **工具执行确认**：当 AI 要写文件、跑命令、发布时，会先给出确认卡片，你决定“通过 / 跳过”，避免误操作。

### 4) Agent 模拟器：在工作台内联调对话与工具调用

你可以在右侧切换到 **Agent 模拟器**，模拟真实用户对话，验证：

- 多轮上下文是否符合预期  
- 工具调用是否触发、参数是否正确  
- 错误与兜底话术是否完善

![Agent模拟器界面](https://xhs-doc.xhscdn.com/104004dg31thklpmm560a0omt28?imageView2/format/webp/q/90/ignore-error/1/minsize/1)

如果希望“边聊边改边测”，可以用 **「迁出」** 把 AI 面板固定成独立侧栏，让模拟器与助手并排展示：

![迁出按钮位置](https://xhs-doc.xhscdn.com/104004dg31thkvc2l5a04ri89fg?imageView2/format/webp/q/90/ignore-error/1/minsize/1)

![双列展示效果](https://xhs-doc.xhscdn.com/104004dg31tsog1rvgo09tdsl14?imageView2/format/webp/q/90/ignore-error/1/minsize/1)

### 5) 发布：按钮发布或一句话发布

工作台提供两种发布方式，都是在“确认后再执行”的前提下完成打包与上传：

| 方式 | 说明 | 适用场景 |
|------|------|----------|
| **AI 工作台顶部「发布」按钮** | 点击发布，在弹窗中填写版本号（version，semver）和发布说明（desc），确认后执行打包并上传为开发版 | 人工操作、一次性发布 |
| **在编码助手中用自然语言** | 在 AI 面板输入如「请帮我发布当前 Agent，版本 1.0.1，说明：修复对话超时」，AI 会代为执行打包与上传 | 用一句话完成发布，无需记命令 |

![Description](https://xhs-doc.xhscdn.com/104004dg31thkt5tn5e02aqpqok?imageView2/format/webp/q/90/ignore-error/1/minsize/1)

## 结语

AI 工作台的核心价值是让你在同一界面里完成“开发、调试、发布”的闭环，并始终由你掌控每一次关键改动与执行确认！
快来使用AI工作台开发属于你自己的智能体吧！  
如需查看完整的 CLI 安装与命令说明，请前往 [小红书CLI工具](DC467878)。
