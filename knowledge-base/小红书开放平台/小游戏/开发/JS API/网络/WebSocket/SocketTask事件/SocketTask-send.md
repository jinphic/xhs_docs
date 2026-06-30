---
title: xhs.SocketTask-send
source_id: DO740609
directory_id: DC672187
update_time: 2024-11-14 11:47:47
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 网络 > WebSocket > SocketTask事件 > SocketTask-send
---

> **以 Promise 风格 调用**：不支持

通过 WebSocket 连接发送数据

## 参数

### Object object

| 属性 | 类型 | 默认值 | 必填 | 说明 |
| --- | --- | --- | --- | --- |
| data | string/ArrayBuffer |  | 是 | 需要发送的内容 |
| success | function |  | 否 | 接口调用成功的回调函数 |
| fail | function |  | 否 | 接口调用失败的回调函数 |
| complete | function |  | 否 | 接口调用结束的回调函数（调用成功、失败都会执行） |
