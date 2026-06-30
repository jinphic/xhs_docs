---
title: qwen-image-edit 的模型介绍
source_id: DO329114
directory_id: DC618903
update_time: 2026-02-05 17:00:30
path: 小红书开放平台 > 智能体 > 模型服务 > 模型列表 > 图片编辑&人像风格 > qwen-image-edit 的模型介绍
---

## 模型介绍

::Tag{color="blue"}
图片生成
::

通义千问系列图像编辑Plus模型，在首版Edit模型基础上进一步优化了推理性能与系统稳定性，大幅缩短图像生成与编辑的响应时间；支持单次请求返回多张图片，显著提升用户体验。

### 模型效果演示

<img src="https://xhs-doc.xhscdn.com/1040025031ohqun8m200c4la6ic?imageView2/format/webp/q/90/ignore-error/1/minsize/1" alt="" style="width: 100%;">

更多效果演示详见：[图像编辑-通义千问](https://bailian.console.aliyun.com/?spm=5176.29619931.J__Z58Z6CX7MY__Ll8p1ZOR.1.74cd521cwByZ0R&tab=doc#/doc/?type=model&url=2977275)

### 适用场景
- 图像编辑
- 图片生成

## 模型出入参
::Banner{type="info"}
通用采样/控制参数未展示，参见<a href='https://miniapp.xiaohongshu.com/doc/DC619387 ' target=_blank>通用参数</a>
::


### 请求参数（标准调用入参）

| 字段名 | 字段类型 | 是否必传 | 字段默认值 | 字段说明 |
|--------|---------|---------|-----------|---------|
| messages | Array<{ role: "user"; content: Array<Text\|ImageUrl> }> | 是 | - | 标准多模态消息；需至少包含一张图片与一个文本编辑指令 |
| messages[].role | "user" | 是 | - | 仅支持 `user` |
| messages[].content | Array<Text \| ImageUrl> | 是 | - | 多模态内容数组：文本或图片 URL |
| content[type=text] | { type: "text"; text: string } | 是（至少一项） | - | 编辑说明/指令（可多条） |
| content[type=image_url] | { type: "image_url"; image_url: { url: string } } | 是（至少一项） | - | 待编辑的输入图片 URL（可多张） |
| parameters | QwenImageEditParameters | 否 | - | 模型参数对象 |
| parameters.negative_prompt | string | 否 | - | 负面提示词，用于排除不希望出现的元素 |
| parameters.watermark | boolean | 否 | false | 是否添加水印 |

输入要求：
- 至少一张输入图片与一条文本编辑指令
- 支持多图输入（参考图、风格图等）与多文本输入（分步骤描述编辑需求）
- 图片格式：jpg、png、webp 等

更多通用采样/控制参数见 `../COMMON_PARAMS.md`。

## 请求参数（直连 API 入参）

| 字段名 | 字段类型 | 是否必传 | 字段默认值 | 字段说明 |
|--------|---------|---------|-----------|---------|
| model | string | 是 | qwen-image-edit | 模型名称 |
| input | object | 是 | - | 输入对象 |
| input.messages | Array<{ role: "user"; content: Array<{ image?: string; text?: string }> }> | 是 | - | 用户消息；`content` 中使用 `image` 传图片 URL、`text` 传编辑指令 |
| parameters | QwenImageEditParameters | 否 | - | 参数同上（negative_prompt、watermark） |

## 响应参数（出参）

后端原始响应（QwenImageEditAPIResponse）：

| 字段名 | 字段类型 | 是否必传 | 字段默认值 | 字段说明 |
|--------|---------|---------|-----------|---------|
| async | boolean | 否 | - | 是否为异步任务标记（部分返回包含） |
| output | object | 是 | - | 结果对象；可能为异步任务信息或同步图片结果 |
| output.choices | Array<{ finish_reason: string; message: { role: "assistant"\|"user"; content: ContentItem[] } }> | 否 | - | 同步结果时返回；`content[0].image` 为图片 URL |
| output.task_status | string | 否 | - | 异步任务状态（如存在） |
| output.task_id | string | 否 | - | 异步任务 ID（如存在） |
| output.task_metric | { TOTAL: number; FAILED: number; SUCCEEDED: number } | 否 | - | 任务统计信息（如存在） |
| usage | { width?: number; height?: number; image_count?: number } | 否 | - | 生成图片相关信息（像素/数量） |
| request_id | string | 否 | - | 请求 ID |
| id | string | 否 | - | 响应 ID |
| model | string | 否 | - | 使用的模型名 |
| created | number | 否 | - | 时间戳（秒） |
| object | string | 否 | - | 对象类型 |
| code | number | 否 | 0 | 错误码 |
| error | string | 否 | "" | 错误信息 |

ContentItem（部分字段）：

| 字段名 | 字段类型 | 是否必传 | 字段默认值 | 字段说明 |
|--------|---------|---------|-----------|---------|
| image | string | 否 | - | 图片 URL（常用返回位） |
| url | string | 否 | - | 备用 URL |
| image_url | string \| { url: string } | 否 | - | 图片字段的另一种表示 |
| b64_json | string | 否 | - | Base64 图片内容（如返回） |

标准化输出（SDK 适配后）说明：
- 若后端返回异步任务（存在 `task_status` 和 `task_id`），SDK 会返回一条 `type = "async_task"` 的消息，`content` 为任务信息 JSON 字符串，可配合任务查询接口获取图片结果。
- 若为同步生成结果，SDK 返回 `type = "image"` 的消息，`content` 为图片 URL。

## 使用示例
### qwen-image-edit 基础 Agent 调用示例

下面示例展示了如何通过自定义 Agent 接入 `qwen-image-edit` 模型，实现**图像编辑 / 多图合成**能力。

```javascript
async sendMessage(message) {
  try {
    const images =
      Array.isArray(message?.files)
        ? message.files.filter(f => f?.type === 'image' && f?.url)
        : [];

    // 至少需要 1 张图片
    if (!images.length) {
      return {
        code: -1,
        msg: '请上传待编辑的图片'
      };
    }

    const contentParts = images.map(img => ({
      type: 'image_url',
      image_url: { url: img.url }
    }));

    contentParts.push({
      type: 'text',
      text: message?.msg || '请根据描述对图片进行编辑'
    });

    // 创建 qwen-image-edit 模型
    const model = this.createModel('qwen-image-edit');
    const modelResponse = await model.streamText({
      messages: [
        {
          role: 'user',
          content: contentParts,
        },
      ],
      parameters: {
        negative_prompt: '模糊, 低质量, 变形, 失真, 多余的手指, 比例不良',
        watermark: false
      }
    });

    // 流式返回编辑后的图片结果
    for await (const chunk of modelResponse) {
      this.sseSender.send({ data: chunk });
    }
    this.sseSender.end();
  } catch (error) {
    console.error('qwen-image-edit stream error:', error);
    this.sseSender.end();
  }
}
```
