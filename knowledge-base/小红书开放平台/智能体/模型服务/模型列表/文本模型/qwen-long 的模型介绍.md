---
title: qwen-long 的模型介绍
source_id: DO851182
directory_id: DC648306
update_time: 2025-11-06 20:20:50
path: 小红书开放平台 > 智能体 > 模型服务 > 模型列表 > 文本模型 > qwen-long 的模型介绍
---

## 模型介绍
::Tag{color="pink"}
文本生成
::
Qwen-Long是在通义千问针对超长上下文处理场景的大语言模型，支持中文、英文等不同语言输入，支持最长1000万tokens(约1500万字或1.5万页文档)的超长上下文对话。配合同步上线的文档服务，可支持文本文件（ TXT、DOCX、PDF、XLSX、EPUB、MOBI、MD、CSV）和图片文件（BMP、PNG、JPG/JPEG、GIF 以及PDF扫描件）的解析和对话。说明：通过HTTP直接提交请求，支持1M tokens长度，超过此长度建议通过文件方式提交。
### 模型效果演示
<img src="https://fe-platform.xhscdn.com/platform/104101l031ohus1t86g06hlfjlojko000000000428f4ue" alt="" style="width: 80%; display: block; margin: 0 auto" />

### 适用场景
- 内容创作：生成新闻报道、商品介绍及短视频脚本。

- 客户服务：驱动聊天机器人提供全天候支持，解答常见问题。

- 文本翻译：实现跨语言的快速精准转换。

- 摘要生成：提炼长文、报告及邮件的核心内容。

- 法律文档编写：生成合同模板、法律意见书的基础框架。
## 模型出入参
::Banner{type="info"}
通用采样/控制参数未展示，参见<a href='https://miniapp.xiaohongshu.com/doc/DC619387 ' target=_blank>通用参数</a>
::

### 请求参数（入参）

| 字段名 | 字段类型 | 是否必传 | 字段默认值 | 字段说明 |
|--------|---------|---------|-----------|---------|
| model | string | 否 | 当前实例模型名 | 模型名称，SDK 内部会自动设置为当前实例的 `modelName` |
| messages | `Array<{ role: "system"\|"user"\|"assistant"; content: string }>` | 是 | - | 对话消息数组，支持多轮对话 |
| messages[].role | "system" \| "user" \| "assistant" | 是 | - | 消息角色 |
| messages[].content | string | 是 | - | 文本内容（问题、指令或上下文） |
| platform_tools | `Array<object>` | 否 | [] | 平台工具列表（函数/工具调用） |
| knowledge_base | `Array<object>` | 否 | [] | 知识库列表（检索增强） |



说明：
- SDK 在发送请求前会合并默认值与入参；非流式时会强制 `stream=false`，流式时强制 `stream=true`。

## 响应参数（出参）

非流式响应（DoGenerateOutput，标准格式）：

| 字段名 | 字段类型 | 是否必传 | 字段默认值 | 字段说明 |
|--------|---------|---------|-----------|---------|
| id | string | 否 | - | 请求/响应 ID |
| object | string | 否 | - | 对象类型，一般为 `chat.completion` |
| created | number | 否 | - | 时间戳（秒） |
| model | string | 否 | - | 实际使用的模型名 |
| log_id | string | 否 | - | 日志跟踪 ID |
| error | string | 否 | "" | 错误信息 |
| code | number | 否 | 0 | 错误码 |
| choices | Array<{ index: number; message: { id: string; role: "assistant"\|"user"; type: string; content: string; reasoning_content: string }; finish_reason: string }> | 否 | - | 生成结果列表 |
| usage | { prompt_tokens: number; completion_tokens: number; knowledge_tokens: number; reasoning_tokens: number; total_tokens: number } | 否 | - | Token 统计信息 |

流式响应（BaseDoStreamOutputChunk，标准格式）：

| 字段名 | 字段类型 | 是否必传 | 字段默认值 | 字段说明 |
|--------|---------|---------|-----------|---------|
| id | string | 否 | - | 同上 |
| object | string | 否 | `chat.completion.chunk` | 流片段对象类型 |
| created | number | 否 | - | 时间戳（秒） |
| model | string | 否 | - | 模型名 |
| log_id | string | 否 | - | 日志跟踪 ID |
| error | string | 否 | "" | 错误信息 |
| code | number | 否 | 0 | 错误码 |
| choices | Array<{ index: number; message: { id: string; role: "assistant"; type: string; content: string; reasoning_content: string }; finish_reason: string\|null }> | 否 | - | 生成的增量内容 |
| usage | 同上 | 否 | - | 一般在最后一个片段返回 |

## 使用示例

```javascript
{
  "messages": [
    { "role": "system", "content": "你是一个有用的AI助手。" },
    { "role": "user", "content": "请帮我写一篇关于人工智能的文章" }
  ],
  "max_tokens": 1000,
  "temperature": 0.7,
  "top_p": 1.0,
  "frequency_penalty": 0,
  "presence_penalty": 0,
  "stream": true,
  "knowledge_base": [],
  "enable_thinking": false,
  "enable_search": false
}
```
