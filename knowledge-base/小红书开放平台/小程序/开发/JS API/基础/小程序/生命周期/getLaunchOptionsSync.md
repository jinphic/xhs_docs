---
title: xhs.getLaunchOptionsSync
source_id: DO768887
directory_id: DC742608
update_time: 2025-04-10 15:30:09
path: 小红书开放平台 > 小程序 > 开发 > JS API > 基础 > 小程序 > 生命周期 > getLaunchOptionsSync
---

> 以Promise风格调用： 不支持。

获取小程序启动时的参数。与 App.onLaunch 的回调参数一致。

## 返回值
### Object res
|属性|类型|说明|
|----|----|----|
|path|string|启动小程序的路径 (代码包路径)|
|query|object|启动小程序的 query 参数|
|scene|string|启动小程序的场景值|
|shopId|string|启动小程序的POI来源|

## 实例代码
``` js
try {
  const res = xhs.getLaunchOptionsSync()
  console.log(res.query)
} catch (e) {
  // Do something when catch error
}```
