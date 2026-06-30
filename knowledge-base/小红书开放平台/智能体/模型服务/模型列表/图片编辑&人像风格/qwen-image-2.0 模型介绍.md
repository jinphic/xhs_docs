---
title: qwen-image-2.0 模型介绍
source_id: DO840525
directory_id: DC577944
update_time: 2026-03-24 11:42:11
path: 小红书开放平台 > 智能体 > 模型服务 > 模型列表 > 图片编辑&人像风格 > qwen-image-2.0 模型介绍
---

## 模型介绍
::Tag{color="green"}
图像生成与编辑
::

`qwen-image-2.0` 是 Qwen-Image-2.0 系列的加速版模型，在效果与速度之间做了更均衡的取舍，适合高并发、快速迭代的图像生成与编辑场景。模型支持文生图与图像编辑一体化调用，能够根据文本提示直接生成图像，也可基于参考图完成风格与内容调整。  

### 适用场景
- 批量内容生产：高并发生成营销图、活动图。
- 社媒快速出图：热点素材快速迭代与发布。
- 电商日常设计：模板化商品图更新与风格统一。
- 轻量编辑任务：基于参考图做背景替换和风格调整。
- A/B 创意实验：以较低成本进行多轮视觉方案对比。

## 模型出入参
::Banner{type="info"}
文档参数对齐 SDK 实现（`QwenImage20Model`）。模型底层走同步端点；SDK 的 `doStream` 为单帧标准流封装。
::

### 请求参数（入参）

| 字段名 | 字段类型 | 是否必传 | 字段默认值 | 字段说明 |
|--------|---------|---------|-----------|---------|
| model | string | 否 | `"qwen-image-2.0"` | 模型名称，SDK 会自动设置为当前模型实例的 `modelName` |
| messages | `Array<{ role: "user"; content: Array<{ type: "text"; text: string } \| { type: "image_url"; image_url: { url: string } } \| { type: "image"; image: string }> }>` | 是 | - | 输入消息数组；SDK 优先读取首条 user 消息 |
| messages[].role | `"user"` | 是 | - | 消息角色，当前仅支持 user |
| messages[].content | array | 是 | - | 内容数组，支持文本与图片混合输入 |
| messages[].content[].text | string | 是（至少 1 条） | - | 文本提示词；若传多段 text，SDK 会拼接为 1 条 prompt |
| messages[].content[].image_url.url | string | 否 | - | 输入图片 URL（图像编辑时传） |
| messages[].content[].image | string | 否 | - | 输入图片（与 image_url.url 二选一，兼容写法） |
| parameters | object | 否 | `{}` | 生成控制参数对象，SDK 会与默认值合并 |
| parameters.negative_prompt | string | 否 | `""` | 不希望出现的内容描述 |
| parameters.size | string | 否 | 下游默认 | 输出分辨率，格式 `宽*高`（如 `2048*2048`） |
| parameters.n | integer | 否 | `1` | 生成数量，推荐 1-6 |
| parameters.prompt_extend | boolean | 否 | `true` | 是否开启提示词智能扩写 |
| parameters.watermark | boolean | 否 | `false` | 是否添加水印 |
| parameters.seed | integer | 否 | 随机 | 随机种子，便于复现 |

说明：
- SDK 会自动将输入转换为下游格式：`input.messages[0].content = [...images, { text: prompt }]`（图片在前，文本在后）。
- `text` 为必填；缺失时会抛错：`QwenImage20 需要提供一个 text 提示词`。
- 图像编辑最多支持 3 张输入图；超过会抛错：`QwenImage20 图像编辑最多支持 3 张输入图`。
- 兼容根级 `negative_prompt`，若 `parameters.negative_prompt` 未设置会自动透传。
- SDK 请求层固定 `stream=false`（同步接口）；`doStream` 返回的是单帧标准化 chunk。

## 响应参数（出参）

非流式响应（SDK 标准化）：

| 字段名 | 字段类型 | 是否必传 | 字段默认值 | 字段说明 |
|--------|---------|---------|-----------|---------|
| id | string | 否 | - | 请求/响应 ID（优先取 `id`，回退 `request_id`） |
| object | string | 否 | `"chat.completion"` | 对象类型 |
| created | number | 否 | 当前时间戳 | 秒级时间戳 |
| model | string | 否 | 当前模型名 | 实际模型名 |
| log_id | string | 否 | 同 `id` | 日志追踪 ID |
| error | string | 否 | `""` | 错误信息 |
| code | number | 否 | `0` | 错误码 |
| choices | `Array<{ index: number; message: { role: "assistant"; type: "image"\|"error"; content: string }; finish_reason: string }>` | 是 | - | 结果列表；`content` 为首张图片 URL（或错误文本） |
| usage | `{ prompt_tokens: number; completion_tokens: number; knowledge_tokens: number; reasoning_tokens: number; total_tokens: number }` | 否 | 全 0 | SDK 统一 token 统计结构（图像模型当前固定 0） |

流式响应（SDK 标准化）：

| 字段名 | 字段类型 | 是否必传 | 字段默认值 | 字段说明 |
|--------|---------|---------|-----------|---------|
| object | string | 否 | `"chat.completion.chunk"` | 流片段对象类型 |
| choices | 同上（单条） | 是 | - | SDK 将同步结果包装为单帧 chunk 返回 |
| 其余字段 | 同非流式 | 否 | - | 含 `id/model/code/error/usage` 等一致字段 |

## 使用示例
### qwen-image-2.0 基础 Agent 调用示例

```javascript
async sendMessage(message) {
  try {
    if (!message?.msg) {
      return { code: -1, msg: "请输入图片描述" };
    }

    const model = this.createModel("qwen-image-2.0");
    const modelResponse = await model.streamText({
      messages: [
        {
          role: "user",
          content: [{ type: "text", text: message.msg }],
        },
      ],
      parameters: {
        size: "2048*2048",
        n: 1,
        prompt_extend: true,
        watermark: false,
      },
      negative_prompt: "模糊, 低质量, 变形, 失真",
    });

    for await (const chunk of modelResponse) {
      this.sseSender.send({ data: chunk });
    }
    this.sseSender.end();
  } catch (error) {
    console.error("qwen-image-2.0 stream error:", error);
    this.sseSender.end();
  }
}
```
