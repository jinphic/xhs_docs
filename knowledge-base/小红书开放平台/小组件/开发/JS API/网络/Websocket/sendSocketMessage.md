---
title: xhs.sendSocketMessage
source_id: DO136991
directory_id: DC792391
update_time: 2024-11-27 20:12:06
path: 小红书开放平台 > 小组件 > 开发 > JS API > 网络 > Websocket > sendSocketMessage
---

> 以Promise风格调用： 支持

通过 WebSocket 连接发送数据

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|data|string,arraybuffer||是|需要发送的内容|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||


#### xhs.sendSocketMessage(Object object)
::Banner
推荐使用 [SocketTask](DC108523) 的方式去管理 webSocket 链接，每一条链路的生命周期都更加可控，同时存在多个 webSocket 的链接的情况下使用 xhs 前缀的方法可能会带来一些和预期不一致的情况。  

**以 Promise 风格 调用**：支持  

通过 WebSocket 连接发送数据。需要先 xhs.connectSocket，并在 xhs.onSocketOpen 回调之后才能发送。
::

## 参数

### Object object

| 属性 | 类型 | 默认值 | 必填 | 说明 |
| --- | --- | --- | --- | --- |
| data | string/ArrayBuffer |  | 是 | 需要发送的内容 |
| success | function |  | 否 | 接口调用成功的回调函数 |
| fail | function |  | 否 | 接口调用失败的回调函数 |
| complete | function |  | 否 | 接口调用结束的回调函数（调用成功、失败都会执行） |

## 示例代码

```js
let socketOpen = false
let socketMsgQueue = []
xhs.connectSocket({
  url: 'test.php'
})

xhs.onSocketOpen(function(res) {
  socketOpen = true
  for (let i = 0; i < socketMsgQueue.length; i++){
    sendSocketMessage(socketMsgQueue[i])
  }
  socketMsgQueue = []
})

function sendSocketMessage(msg) {
  if (socketOpen) {
    xhs.sendSocketMessage({
      data:msg
    })
  } else {
    socketMsgQueue.push(msg)
  }
}
```
