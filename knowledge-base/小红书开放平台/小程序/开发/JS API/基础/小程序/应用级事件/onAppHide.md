---
title: xhs.onAppHide
source_id: DO230430
directory_id: DC732598
update_time: 2025-04-10 15:30:24
path: 小红书开放平台 > 小程序 > 开发 > JS API > 基础 > 小程序 > 应用级事件 > onAppHide
---

> 以Promise风格调用： 不支持

监听小程序切后台事件。该事件与 App.onHide 的回调时机一致
<br/>
## 参数
**function callback**
<br/>
小程序切后台事件的回调函数

## 实例代码

``` js
// 监听小程序切后台事件
xhs.onAppHide(() => {
  console.log('小程序切后台');

  // 处理逻辑，例如记录切后台的时间
  const timestamp = Date.now();
  console.log('切后台时间戳:', timestamp);

  // TODO
});

```
