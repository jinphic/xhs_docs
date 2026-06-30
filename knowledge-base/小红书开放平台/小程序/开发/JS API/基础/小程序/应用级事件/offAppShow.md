---
title: xhs.offAppShow
source_id: DO992163
directory_id: DC114331
update_time: 2025-04-10 15:29:25
path: 小红书开放平台 > 小程序 > 开发 > JS API > 基础 > 小程序 > 应用级事件 > offAppShow
---

> 以Promise风格调用： 不支持

取消监听小程序切前台事件。
<br/>
## 参数
**function callback**
<br/>
小程序切前台事件的回调函数

## 实例代码
``` js
// 定义一个回调函数
function onAppShowCallback(res) {
  console.log('小程序切前台:', res);
}

// 监听小程序切前台事件
xhs.onAppShow(onAppShowCallback);

// 取消监听小程序切前台事件
xhs.offAppShow(onAppShowCallback);

console.log('已取消小程序切前台事件的监听');
```
