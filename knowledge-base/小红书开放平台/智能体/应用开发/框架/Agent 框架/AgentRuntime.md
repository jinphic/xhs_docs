---
title: 使用 @vectorx/agent-runtime 对接平台 AI 能力
source_id: DO996180
directory_id: DC054214
update_time: 2026-03-20 15:02:22
path: 小红书开放平台 > 智能体 > 应用开发 > 框架 > Agent 框架 > AgentRuntime
---

::Banner{type="warning" title="注意"}
@vectorx/functions-framework ，以下简述：**agent-framework**
@vectorx/agent-runtime，以下简述：**agent-runtime**
::

## 框架特性版本分布

|特性|最低支持版本|详情链接|
|-|-|-|
|「多模态」能力|>= **0.3.0**|[querytasks API 说明](DC476923#anchorId-_6querytasks)|


## 一、 @vectorx/functions-framework  与 @vectorx/agent-runtime 关系
<img src="https://xhs-doc.xhscdn.com/1040025031j2cquks0s01bn412c?imageView2/format/webp/q/90/ignore-error/1/minsize/1" alt="描述" style="width: 80%;margin: auto;" />

- @vectorx/functions-framework  是一个函数式代码运行框架，提供了标准的 云函数 加载策略，并提供 context 上下文管理、日志、服务发现、SSE 网络请求等 AI 开发的核心能力。其内部包含对开放平台「鉴权」、「用户身份」识别等核心能力，拥有：
  - 原生面向 HTTP，支持本地、线上环境运行
  - 支持热重启，易于在本地开发与调试
  - 提供面向用户的多层次、结构化日志输出
  - 提供开放平台鉴权、身份识别等核心能力
  - 支持标准的 SSE 长链、http 等能力
- @vectorx/agent-runtime 是一套面向开放平台的 agent 开发范式，提供开放平台的模型库、知识库、数据库、工具集、长/短期记忆等核心能力，是一套开平 Agent 开发能力的 NodeJS 实现。其拥有：
  - 模型库、知识库、数据库、工具集调用能力
  - 标准化的接口 Agent 对话能力
  - 历史消息与会话管理能力
  - 对话信息长期记忆能力
  - Tools 工具调用能力

关于 @vectorx/functions-framework  与 @vectorx/agent-runtime 的关系，可参考：[如何基于开放平台开发 「函数式 Agent 智能体」](DC783288#anchorId-%E4%B8%89%E5%87%BD%E6%95%B0%E5%BC%8F-agent-%E5%BC%80%E5%8F%91%E6%9E%B6%E6%9E%84%E6%9E%84%E6%88%90)

## 二、@vectorx/functions-framework  与 @vectorx/agent-runtime  使用与安装
::Banner{type="success" title="前置准备"}
开始之前，请先使用云开发 Cli 工具或 IDE 创建一个新的 agent 项目工程[使用 @vectorx/xhs-cloud-cli 工具开发智能体](DC341455)
::
> 以下是一个标准的 NodeJS 范式 agent 开发目录与各目录的介绍

```json
weather-agent/
├── src/             ---------------------------------- ## 项目根目录
│   └── index.js     ---------------------------------- ## agent 云函数所在目录
├── dist/            ---------------------------------- ## agent 构建产物所在地址（cli 可通过参数自行指定，参考 rcb build -h）
│   └── agent.zip
├── logs/            ---------------------------------- ## 本地服务日志目录
├── node_modules/    ---------------------------------- ## 项目依赖包
├── .gitignore       ---------------------------------- ## .gitignore
├── agent-cloudbase-functions.json  ------------------- ## agent 函数配置目录
├── package.json     ---------------------------------- ## package.json 依赖声明
└── project.config.json ------------------------------- ## 项目配置文件
```

> 有关于 agent-cloudbase-functions.json 、project.config.json 项目配置，可参考: 

借助云开发提供的AI智能体开发框架 agent-framework ，仅几行代码，即可快速实现一个基于 函数型 Agent 的智能体搭建，以下为一个简单的 函数型 AI 智能体 示例代码，可将下列的函数代码写入的 src/index.js 下：

> 📢 注：推荐使用 IDE 或者 cli 工具初始化项目模板，在集成化的环境下进行开发，可参考：[使用 @vectorx/xhs-cloud-cli 工具开发智能体](DC341455)

```ts
const { AgentRuntime, AgentDriver } = require("@vectorx/agent-runtime");
 
const test_answer = "hi，我是开放平台智能体，我可以帮你做很多事情！";
 
/**
 * @typedef {import('@vectorx/agent-runtime').IAgent} IAgent
 *
 * @class
 * @implements {IAgent}
 */
class MyAgent extends AgentRuntime {
  async sendMessage() {
    return new Promise((res) => {
      const charArr = test_answer.split("");
      const interval = setInterval(() => {
        const char = charArr.shift();
 
        if (typeof char === "string") {
          // 返回标准的结构定义 
          this.sseSender.send({ 
            data: {
              choices: [
                {
                  message: {
                    role: "assistant",
                    type: "answer",
                    content: char
                  },
                },
              ],
            },
           });
        } else {
          clearInterval(interval);
          this.sseSender.end();
          res();
        }
      }, 50);
    });
  }
}
 
// 基于云函数进行发布
exports.main = function (event, context) {
  return AgentDriver.run(event, context, new MyAgent(context));
};
 
```
使用 npm/pnpm/yarn 安装依赖：
```bash
npm i @vectorx/agent-runtime -S // 或指定 latest 
npm i @vectorx/functions-framework -S // 或指定 latest
```

在项目中引入依赖，按照标准开发范式进行 agent 开发：

```ts
const { AgentRuntime, AgentDriver } = require("@vectorx/agent-runtime");
 
// 继承 AgentRuntime 基类，获取 开平 AI 核心能力
class MyAgent extends AgentRuntime {
    ...
}
 
// 基于「云函数」的方式注册智能体，agent 服务框架（ @vectorx/functions-framework ）会自动加载函数 
exports.main = function (event, context) {
  return AgentDriver.run(event, context, new MyAgent(context));
};
```
在项目根目录 package.json 中，声明相关依赖：
```json
{
  "version": "1.0.0",
  "description": "智能体模板",
  "scripts": {
    "start": "rcb-ff" // 通过 functions-framework 启动函数式框架
  },
  "dependencies": {
    "@vectorx/agent-runtime": "^0.0.1",
    "@vectorx/functions-framework": "^0.0.1"
  }
}
 
```

运行 npm run start，即可唤起 agent 
<img src="https://xhs-doc.xhscdn.com/1040025031jpu050k2001apncik?imageView2/format/webp/q/90/ignore-error/1/minsize/1" alt="描述" style="width: 80%;margin: auto;" />

## 三、@vectorx/agent-runtime  能力介绍
::Banner{type="info"}
函数型智能体框架提供了 IAgent 接口，开发者只要实现一个满足 IAgent 的类，结合云函数服务框架  @vectorx/functions-framework  就可以部署起相应的服务，IAgent 拥有的平台能力如下：
::

### Agent 方法

> IAgent 完整的方法定义及对应的服务如下：

#### 1、sendMessage()
1. **函数签名**  sendMessage(input: SendMessageInput): Promise <void>
2. **服务 URI**  POST  /v1/aiagent/agents/:agentId/send-message

与 Agent 问答对话接口实现，接口内需要通过 this.sseSender 发送 Server-Sent Events 给客户端
SendMessageInput 参数数据结构：
|字段|描述|是否必传|
|-|-|-|
|msg|消息|是|
|histroy|历史消息|是(可传`[]`)|

#### 2、createModel()
1. **函数签名**  createModel(model: string): models.ReactModel 
2. 服务 URI  【不支持外部调用】


`createModel` 会返回统一的 `ReactModel` 实例。根据模型类型不同，可调用的方法分为三类：

|能力类型|常用方法|说明|
|-|-|-|
|文本/多模态|`streamText()`、`generateText()`|用于对话、文档理解、图像理解/生成等|
|（**Beta中**）语音合成（TTS）|`generateSpeech()`、`streamSpeech()`|用于文本转语音|
|统一模型入口|`createModel(modelName)`|同一入口创建不同模型实例|

`ReactModel` 典型调用方式如下：

**1）streamText（流式文本）**
```ts
const model = this.createModel("deepseek-r1");
const stream = await model.streamText({
  messages: [
    { role: "system", content: "你是一个助手" },
    { role: "user", content: [{ type: "text", text: input.msg }] },
  ],
});

for await (const chunk of stream) {
  this.sseSender.send({ data: chunk });
}
this.sseSender.end();
```

**2）generateText（非流式文本）**
```ts
const model = this.createModel("deepseek-r1");
const result = await model.generateText({
  messages: [
    { role: "system", content: "你是一个助手" },
    { role: "user", content: [{ type: "text", text: input.msg }] },
  ],
});
```

**3）generateSpeech（非流式语音）**
```ts
const ttsModel = this.createModel("cosyvoice-v3-flash");
const result = await ttsModel.generateSpeech({
  text: "你好，欢迎使用语音服务",
  voice: "longanyang",
  format: "mp3",
});
```

**4）streamSpeech（流式语音）**
```ts
const ttsModel = this.createModel("cosyvoice-v3-flash");
const stream = await ttsModel.streamSpeech({
  text: "这是一段较长文本，用于流式语音合成",
  voice: "longanyang",
  format: "mp3",
});

for await (const chunk of stream) {
  // chunk.audio / chunk.event
}
```

> 说明：TTS 业务侧仅通过 SDK 方法调用，不支持直连下游 API。
>
> 详细文档可参考：
> - [`generateSpeech`](./generateSpeech.md)
> - [`streamSpeech`](./streamSpeech.md)
> - [`Agent 模拟器调试 TTS 智能体`](./agent-simulator-tts-debug.md)


#### 3、getAgentInfo()
1. **函数签名**  getAgentInfo(): Promise <void>
2. **服务 URI**  GET  /v1/aiagent/agents/:agentId/info

获取当前智能体的信息

#### 4、createRecordPair()
1. **函数签名** createRecordPair(params: CreateRecordPairParams): Promise <void>
2. **服务 URI** 【不支持外部调用】

创建对话记录

CreateRecordPairParams 入参结构
|字段名|字段描述&类型|
|-|-|
|conversation_id| 会话 ID string |
|user_input| 消息内容 content: z.string()、** 角色 role: z.string()|
|assistant_output|内容content: z.string().optional()、角色 role: z.string().optional()、推理内容 reasoning_content: z.string().optional(),、类型type: z.string().optional(),|

#### 5、getHistoryMessages
- **函数签名**  getHistoryMessages(params: GetHistoryMessagesParams): Promise <GetHistoryMessagesResponse>
- **服务 URI**  GET  /v1/aiagent/agents/:agentId/messages

创建对话记录
GetHistoryMessagesParams 入参结构
|-|字段描述及类型|
|-|-|
|conversation_id| 会话 ID string |
|cursor| 消息内容 content: z.string(),请求的游标 cursor: z.string()|
|count| 类型 number|
|sort| 排序 'desc'、'asc'|

#### 6、queryTasks
- **函数签名** queryTasks(taskId: string): Promise <QueryTasksData>
- **服务 URI** GET  /v1/aiagent/agents/:agentId/query-tasks?task_id=[taskId]
::Banner{type="info"}
用于「 多模态 」任务，异步查询能力
::
queryTasks 入参结构
|-|字段描述及类型|
|-|-|
|taskId| 任务 ID string |

queryTasks 出参结构
|-|字段描述及类型|
|-|-|
|request_id| 请求 ID string |
|output| 任务输出信息 Object: <br/>任务ID task_id: string<br/>任务状态 task_status: <br/>"PENDING" \| "RUNNING" \| "SUCCEEDED" \| "FAILED" \| "CANCELED" \| "UNKNOWN"<br/>请求结果 results?: Array<{url?: string;[key: string]: any;}><br/>结果指标 task_metrics?: <br/>TOTAL: number;SUCCEEDED: number; FAILED: number|
|usage|输出信息 Object:<br/>image_count?: number|

### 云开发框架配置文件 - agent-cloudbase-functions.json 
> 用于在 云函数 框架启动阶段加载，支持定义 "函数式智能体" 加载入口 及 触发路径
以如下目录为例：
```json
├── node_modules  # 项目依赖
├── src  # 函数 echo
│   └── index.js  # 默认函数入口文件 
├── package.json
├── cloudbase-functions.json  # 多函数配置文件
├── project.config.json  # 项目配置文件
```
在 cloudbase-functions.json 配置文件中，需要对 默认函数（index.js）函数进行声明和路由，配置文件如下：
```json
{
  "functionsRoot": "./src",
  "functions": [
    {
      "triggerPath": "/",
      "name": "main",
      "directory": "./",
      "source": "index.js"
    }
  ]
}
```
| 字段 | 子字段 | 描述 |
|------|------|------|
| functionsRoot | - | 函数根目录 |
| functions | triggerPath | 函数触发路径 |
| 同上 | name | 函数名称 |
| 同上 | directory | 函数源码目录，相对于函数 functionsRoot 的路径 |
| 同上 | source | 函数源码目录 |

### 项目配置文件 - project.config.json

::Banner{type="warning" title="warning"}
注意，project.config.json 内 agentId、version 配置会在 开发（dev）、打包（build）过程中，自动合并到  cloudbase-functions.json 中，请确保 agentId、version 版本的正确性！
::
|字段|描述|
|-|-|
|agentId|当前智能体 id |
|version|当前智能体 版本号（需符合 https://semver.org/  规范 ）|
|其他字段|IDE 内消费|

### 日志场景分类

<div style="width: 100%; display: flex">
  <div
    style="
      flex: 1;
      display: flex;
      justify-content: center;
      align-items: center;
      flex-direction: column;
      gap: 10px;
    "
  >
    模拟器使用
    <img
      src="https://xhs-doc.xhscdn.com/1040025031jlq799a2009pbuo90?imageView2/format/webp/q/90/ignore-error/1/minsize/1"
      alt="描述"
      style="width: 80%; margin: auto"
    />
  </div>

  <div
    style="
      flex: 1;
      display: flex;
      justify-content: center;
      align-items: center;
      flex-direction: column;
      gap: 10px;
    "
  >
    系统日志分组
    <img
      src="https://xhs-doc.xhscdn.com/1040025031jlq7nu72006t9j3i4?imageView2/format/webp/q/90/ignore-error/1/minsize/1"
      alt="描述"
      style="width: 80%; margin: auto"
    />
  </div>

  <div
    style="
      flex: 1;
      display: flex;
      justify-content: center;
      align-items: center;
      flex-direction: column;
      gap: 10px;
    "
  >
    业务云函数异常日志
    <img
      src="https://xhs-doc.xhscdn.com/1040025031jlq8auqi00ffv9nt0?imageView2/format/webp/q/90/ignore-error/1/minsize/1"
      alt="描述"
      style="width: 80%; margin: auto"
    />
  </div>
</div>
