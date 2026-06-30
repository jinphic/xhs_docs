---
title: xhs.onSocketOpen
source_id: DO231372
directory_id: DC582935
update_time: 2025-04-10 15:48:36
path: 小红书开放平台 > 小组件 > 开发 > JS API > 网络 > Websocket > onSocketOpen
---

> 以Promise风格调用： 不支持

监听 WebSocket 连接打开事件
<br/>
## 参数
**function callback**
<br/>

#### 参数
|属性|类型|说明|
|----|----|----|
header|object|连接成功的 HTTP 响应 Header|
<br/>

## 实例代码
``` js
// 监听 WebSocket 连接打开事件
xhs.onSocketOpen((res) => {
  console.log('WebSocket 连接已打开');
  console.log('HTTP 响应 Header:', res.header);

  // 可以在连接打开后发送数据
  xhs.sendSocketMessage({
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
