---
title: xhs.SocketTask-onOpen
source_id: DO191304
directory_id: DC878363
update_time: 2025-04-10 16:01:51
path: 小红书开放平台 > 小程序 > 开发 > JS API > 网络 > WebSocket > SocketTask事件 > SocketTask-onOpen
---

监听 WebSocket 连接打开事件

## 参数

### function listener

WebSocket 连接打开事件的监听函数

## 实例代码
``` js
// 创建 WebSocket 连接
const socketTask = xhs.connectSocket({
  url: 'wss://example.com/socket'
});

// 监听 WebSocket 连接打开事件
socketTask.onOpen(() => {
  console.log('WebSocket 连接已打开');

  // 在连接打开后可以发送数据
  socketTask.send({
    data: JSON.stringify({ message: 'Hello, WebSocket!' }),
    success: () => {
      console.log('消息发送成功');
    },
    fail: (err) => {
      console.error('消息发送失败:', err.errMsg);
    }
  });
});
```
