---
title: xhs.openClipLegalPolicy
source_id: DO804140
directory_id: DC836961
update_time: 2025-07-30 18:05:21
path: 小红书开放平台 > 小组件 > 开发 > JS API > 开放接口 > 跳转 AI 能力法务协议 > openClipLegalPolicy
---

::Banner{type="warning"}
小组件中涉及大模型、智能体相关功能时，需要申明法务协议，调用此API拉起法务协议面板
::
::Banner{type="warning"}
该API只可以在小组件中使用，客户端版本 >=8.95
::

> 以Promise风格调用： 支持

## openClipLegalPolicy
通过调用openClipLegalPolicy API，拉起小组件法务协议页面

### 传参说明
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|


### 效果演示
<video style="width: 300px; margin: auto" controls>
  <source src="https://xhs-doc.xhscdn.com/stream/68/193/258/01e889ce5fb5dea744060801985a4e4cae_258.mp4?v=2" type="video/mp4">
</video>

### 代码示例

```js
	openLegalPolicy() {
		try {
			xhs.openClipLegalPolicy();
		} catch (error) {
			xhs.showToast({
				title: `法务协议拉起失败: ${message}`,
				icon: 'none',
				duration: 1200,
			});
		}
	},
```
