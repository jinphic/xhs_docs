---
title: xhs.offUnhandledRejection
source_id: DO874645
directory_id: DC896153
update_time: 2025-04-10 15:29:32
path: 小红书开放平台 > 小程序 > 开发 > JS API > 基础 > 小程序 > 应用级事件 > offUnhandledRejection
---

> 以Promise风格调用： 不支持

取消监听未处理的 Promise 拒绝事件
<br/>
## 参数
**function callback**
<br/>
未处理的 Promise 拒绝事件的回调函数

## 实例代码

``` js

const callback = (res) => {
  console.log("拒绝原因，一般是一个 Error 对象", res.reason);
  console.log("被拒绝的 Promise 对象", res.promise);
};
xhs.onUnhandledRejection(callback); // 启动监听
xhs.offUnhandledRejection(callback); // 取消监听
```
