---
title: xhs.SocketTask
source_id: DO732989
directory_id: DC761385
update_time: 2024-11-13 19:05:29
path: 小红书开放平台 > 小组件 > 开发 > JS API > 网络 > Websocket > SocketTask > SocketTask
---

WebSocket 任务，可通过 xhs.connectSocket() 接口创建返回

## 方法
> SocketTask.send(Object object)
通过 WebSocket 连接发送数据。用法同`xhs.sendSocketMessage`

> SocketTask.close(Object object)
关闭 WebSocket 连接。用法同`xhs.closeSocket`

> SocketTask.onOpen(function callback)
监听 WebSocket 连接打开事件。用法同`xhs.onSocketOpen`

> SocketTask.onClose(function callback)
监听 WebSocket 连接关闭事件。用法同`xhs.onSocketClose`

> SocketTask.onError(function callback)
监听 WebSocket 错误事件。用法同`xhs.onSocketError`

> SocketTask.onMessage(function callback)
监听 WebSocket 接受到服务器的消息事件。用法同`xhs.onSocketMessage`
