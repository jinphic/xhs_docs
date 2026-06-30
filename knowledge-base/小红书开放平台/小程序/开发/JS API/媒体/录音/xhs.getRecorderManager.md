---
title: xhs.getRecorderManager
source_id: DO303327
directory_id: DC940547
update_time: 2026-04-10 18:00:18
path: 小红书开放平台 > 小程序 > 开发 > JS API > 媒体 > 录音 > xhs.getRecorderManager
---

> **基础库 3.151.0 开始支持。**

获取**全局唯一**的录音管理器 RecorderManager。

多次调用返回同一实例，同一时间只允许一路录音。

## 返回值

RecorderManager

## 示例代码

```js
const recorderManager = xhs.getRecorderManager()
```
