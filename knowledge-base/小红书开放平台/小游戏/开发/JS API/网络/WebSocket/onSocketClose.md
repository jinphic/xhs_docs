---
title: xhs.onSocketClose
source_id: DO967390
directory_id: DC824319
update_time: 2024-11-14 11:47:47
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 网络 > WebSocket > onSocketClose
---

> 推荐使用 [SocketTask](/api/SocketTask) 的方式去管理 webSocket 链接，每一条链路的生命周期都更加可控，同时存在多个 webSocket 的链接的情况下使用 xhs 前缀的方法可能会带来一些和预期不一致的情况。

监听 WebSocket 连接关闭事件。

## 参数

### function listener

WebSocket 连接关闭事件的监听函数

#### 参数

##### Object res

| 属性 | 类型 | 说明 |
| --- | --- | --- |
| code | number | 一个数字值表示关闭连接的状态号，表示连接被关闭的原因。 |
| reason | string | 一个可读的字符串，表示连接被关闭的原因。 |
