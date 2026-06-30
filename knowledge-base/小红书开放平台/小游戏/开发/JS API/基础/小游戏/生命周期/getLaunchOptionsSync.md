---
title: xhs.getLaunchOptionsSync
source_id: DO866561
directory_id: DC472891
update_time: 2024-12-03 12:03:19
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 基础 > 小游戏 > 生命周期 > getLaunchOptionsSync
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
