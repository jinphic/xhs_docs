---
title: cosyvoice-v3-plus 模型介绍
source_id: DO079938
directory_id: DC347823
update_time: 2026-03-20 15:08:46
path: 小红书开放平台 > 智能体 > 模型服务 > 模型列表 > （Beta）TTS语音合成 > cosyvoice-v3-plus 模型介绍
---

## 模型介绍

`cosyvoice-v3-plus` 支持系统音色+复刻、SSML、Instruct、全语种、流式输入输出。  
适用于对韵律控制、语气控制和多语种能力有较高要求的场景。

## 适用场景

- 新闻播报 / 公告播报
- 多语种语音助手
- 高质量客服语音

## 模型出入参

### 调用方式

- `generateSpeech`：非流式，一次返回完整音频。
- `streamSpeech`：流式，按句子事件返回音频分片。

### 请求参数（业务侧调用 SDK）

参数名 | 类型 | 必填 | 适用方式 | 说明
--- | --- | --- | --- | ---
text | string | 是 | generateSpeech / streamSpeech | 待合成文本
voice | string | 是 | generateSpeech / streamSpeech | 音色 ID（需与 v3-plus 版本匹配）
format | "mp3" \| "wav" \| "pcm" \| "opus" | 否 | generateSpeech / streamSpeech | 输出音频格式，默认 `mp3`
sampleRate | 8000 \| 16000 \| 22050 \| 24000 \| 44100 \| 48000 | 否 | generateSpeech / streamSpeech | 采样率
volume | number | 否 | generateSpeech / streamSpeech | 音量（0~100），默认 `50`
rate | number | 否 | generateSpeech / streamSpeech | 语速（0.5~2.0），默认 `1.0`
pitch | number | 否 | generateSpeech / streamSpeech | 音调（0.5~2.0），默认 `1.0`
instruction | string | 否 | generateSpeech / streamSpeech | 风格/情感/角色控制指令（最长 100 字符）
languageHints | string[] | 否 | generateSpeech / streamSpeech | 语言提示

### 参数约束（v3-plus 版本）

- 必填：`text`、`voice`。
- v3-plus 支持 `instruction` 与 `opus`。
- `voice` 必须使用 v3 对应音色。

### 响应参数（SDK 统一输出）

`generateSpeech` 返回：

字段名 | 类型 | 说明
--- | --- | ---
audio | Buffer | 完整音频二进制
usage.characters | number | 字符计数

`streamSpeech` 返回 `AsyncIterable<TTSStreamChunk>`，每个 chunk 包含：

字段名 | 类型 | 说明
--- | --- | ---
audio | Buffer | 音频分片（begin/end 事件可能为空）
event | "sentence-begin" \| "sentence-synthesis" \| "sentence-end" | 句子事件类型
sentence.index | number | 句子序号
sentence.originalText | string | 原始句子文本（部分事件返回）

### 内部协议说明

底层由 SDK 内部通过 WebSocket 协议调用，业务侧无需也不支持直连下游 API。

## 使用示例

### cosyvoice-v3-plus 基础 Agent 调用示例

```javascript
const ttsModel = this.createModel("cosyvoice-v3-plus");
const result = await ttsModel.generateSpeech({
  text: "这是一条新闻播报示例。",
  voice: "longanyang",
  format: "mp3",
  instruction: "用正式播报语气朗读",
});
```
