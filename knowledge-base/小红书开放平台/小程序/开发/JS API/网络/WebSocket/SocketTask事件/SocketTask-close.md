---
title: xhs.SocketTask-close
source_id: DO943774
directory_id: DC431889
update_time: 2025-04-10 15:55:48
path: 小红书开放平台 > 小程序 > 开发 > JS API > 网络 > WebSocket > SocketTask事件 > SocketTask-close
---

> **以 Promise 风格 调用**：不支持

关闭 WebSocket 连接

## 参数

### Object object

| 属性 | 类型 | 默认值 | 必填 | 说明 |
| --- | --- | --- | --- | --- |
| code | number | 1000（表示正常关闭连接） | 否 | 一个数字值表示关闭连接的状态号，表示连接被关闭的原因。 |
| reason | string |  | 否 | 一个可读的字符串，表示连接被关闭的原因。这个字符串必须是不长于 123 字节的 UTF-8 文本（不是字符）。 |
| success | function |  | 否 | 接口调用成功的回调函数 |
| fail | function |  | 否 | 接口调用失败的回调函数 |
| complete | function |  | 否 | 接口调用结束的回调函数（调用成功、失败都会执行） |

## 实例代码
``` js
// 创建 WebSocket 连接
const socketTask = xhs.connectSocket({
  url: 'wss://example.com/socket'
});

// 关闭 WebSocket 连接
socketTask.close({
  code: 1000, // 可选，关闭状态码，默认值为 1000（正常关闭）
  reason: '正常关闭连接', // 可选，关闭原因
  success: (res) => {
    console.log('WebSocket 关闭成功:', res.errMsg);
  },
  fail: (err) => {
    console.error('WebSocket 关闭失败:', err.errMsg);
  },
  complete: () => {
    console.log('SocketTask.close 调用结束');
  }
});
```
