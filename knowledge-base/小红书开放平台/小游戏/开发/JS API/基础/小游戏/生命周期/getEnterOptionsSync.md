---
title: xhs.getEnterOptionsSync
source_id: DO282765
directory_id: DC018692
update_time: 2024-11-20 11:03:55
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 基础 > 小游戏 > 生命周期 > getEnterOptionsSync
---

> 以Promise风格调用： 不支持。

获取本次小程序启动时的参数。如果当前是冷启动，则返回值与 App.onLaunch 的回调参数一致；如果当前是热启动，则返回值与 App.onShow 一致。


## 返回值
### Object res
|属性|类型|说明|
|----|----|----|
|path|string|启动小程序的路径 (代码包路径)|
|query|object|启动小程序的 query 参数|
