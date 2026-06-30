---
title: xhs.onUnhandledRejection
source_id: DO472203
directory_id: DC436252
update_time: 2024-11-27 20:03:10
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 基础 > 小游戏 > 应用级事件 > onUnhandledRejection
---

> 以Promise风格调用： 不支持

监听未处理的 Promise 拒绝事件。该事件与 [App.onUnhandledRejection](DC401579#anchorId-onunhandledrejectionobject-object%E6%9A%82%E4%B8%8D%E6%94%AF%E6%8C%81) 的回调时机与参数一致。
<br/>
## 参数
**function callback**
<br/>
未处理的 Promise 拒绝事件的回调函数

#### 参数
|属性|类型|说明|
|----|----|----|
reason|string|拒绝原因，一般是一个 Error 对象|
promise|Promise&lt;any&gt;|被拒绝的 Promise 对象|
