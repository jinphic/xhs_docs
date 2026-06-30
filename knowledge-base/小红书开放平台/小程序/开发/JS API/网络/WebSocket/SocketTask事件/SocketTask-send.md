---
title: xhs.SocketTask-send
source_id: DO787885
directory_id: DC974123
update_time: 2026-02-04 15:05:33
path: 小红书开放平台 > 小程序 > 开发 > JS API > 网络 > WebSocket > SocketTask事件 > SocketTask-send
---

> **以 Promise 风格 调用**：不支持

通过 WebSocket 连接发送数据

## 参数

### Object object

| 属性 | 类型 | 默认值 | 必填 | 说明 |
| --- | --- | --- | --- | --- |
| data | string |  | 是 | 需要发送的内容 |
| success | function |  | 否 | 接口调用成功的回调函数 |
| fail | function |  | 否 | 接口调用失败的回调函数 |
| complete | function |  | 否 | 接口调用结束的回调函数（调用成功、失败都会执行） |

## 实例代码

``` js
// 创建 WebSocket 连接
const socketTask = xhs.connectSocket({
  url: 'wss://example.com/socket'
});

// 监听 WebSocket 连接打开事件
socketTask.onOpen(() => {
  console.log('WebSocket 连接已打开');

  // 通过 WebSocket 发送数据
  socketTask.send({
    data: JSON.stringify({ message: 'Hello, WebSocket!' }), // 发送 JSON 格式的字符串
    success: () => {
      console.log('消息发送成功');
    },
    fail: (err) => {
      console.error('消息发送失败:', err.errMsg);
    },
    complete: () => {
      console.log('SocketTask.send 调用结束');
    }
  });
});
```
