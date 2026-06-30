---
title: xhs.SocketTask-onMessage
source_id: DO428503
directory_id: DC786443
update_time: 2025-04-10 16:00:51
path: 小红书开放平台 > 小程序 > 开发 > JS API > 网络 > WebSocket > SocketTask事件 > SocketTask-onMessage
---

监听 WebSocket 接收到服务器的消息事件

## 参数

### function listener

WebSocket 接收到服务器的消息事件的监听函数

#### 参数

##### Object res

| 属性 | 类型 | 说明 |
| --- | --- | --- |
| data | string/ArrayBuffer | 服务器返回的消息 |

## 实例代码

``` js
// 创建 WebSocket 连接
const socketTask = xhs.connectSocket({
  url: 'wss://example.com/socket'
});

// 监听 WebSocket 接收到服务器消息事件
socketTask.onMessage((res) => {
  console.log('收到服务器消息:', res.data);

  // 判断消息类型并处理
  if (typeof res.data === 'string') {
    console.log('收到文本消息:', res.data);
  } else if (res.data instanceof ArrayBuffer) {
    console.log('收到二进制消息:', new Uint8Array(res.data));
  }
});
```
