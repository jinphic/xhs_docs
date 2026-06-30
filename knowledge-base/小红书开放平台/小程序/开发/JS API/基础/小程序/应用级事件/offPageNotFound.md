---
title: xhs.offPageNotFound
source_id: DO584478
directory_id: DC170845
update_time: 2025-04-10 15:34:22
path: 小红书开放平台 > 小程序 > 开发 > JS API > 基础 > 小程序 > 应用级事件 > offPageNotFound
---

> 以Promise风格调用： 不支持

取消监听小程序要打开的页面不存在事件
<br/>
## 参数
**function callback**
<br/>
小程序要打开的页面不存在事件的回调函数

## 实例代码

``` js
// 定义一个回调函数
function onPageNotFoundCallback(res) {
  console.log('页面不存在:', res);
}

// 监听页面不存在事件
xhs.onPageNotFound(onPageNotFoundCallback);

// 取消监听页面不存在事件
xhs.offPageNotFound(onPageNotFoundCallback);

console.log('已取消页面不存在事件的监听');
```
