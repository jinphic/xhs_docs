---
title: xhs.getEnterOptionsSync
source_id: DO816270
directory_id: DC571938
update_time: 2025-04-10 15:30:12
path: 小红书开放平台 > 小程序 > 开发 > JS API > 基础 > 小程序 > 生命周期 > getEnterOptionsSync
---

> 以Promise风格调用： 不支持。

获取本次小程序启动时的参数。如果当前是冷启动，则返回值与 App.onLaunch 的回调参数一致；如果当前是热启动，则返回值与 App.onShow 一致。


## 返回值
### Object res
|属性|类型|说明|
|----|----|----|
|path|string|启动小程序的路径 (代码包路径)|
|query|object|启动小程序的 query 参数|
|scene|object|启动小程序的场景值|
|shopId|object|启动小程序的POI来源|

## 实例代码
``` js
try {
  const res = xhs.getEnterOptionsSync()
  console.log(res.query)
} catch (e) {
  // Do something when catch error
}```
