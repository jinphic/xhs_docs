---
title: xhs.closeSocket
source_id: DO490130
directory_id: DC679677
update_time: 2024-11-14 11:47:47
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 网络 > WebSocket > closeSocket
---

> 以Promise风格调用： 支持

关闭 WebSocket 连接

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|code|number|1000|否|一个数字值表示关闭连接的状态号，表示连接被关闭的原因。|
|reason|string||否|一个可读的字符串，表示连接被关闭的原因|
|protocols|array||否|子协议数组|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||





# xhs.closeSocket(Object object)

> 推荐使用 [SocketTask](/api/SocketTask) 的方式去管理 webSocket 链接，每一条链路的生命周期都更加可控，同时存在多个 webSocket 的链接的情况下使用 xhs 前缀的方法可能会带来一些和预期不一致的情况。

> **以 Promise 风格 调用**：支持

关闭 WebSocket 连接。

## 参数

### Object object

| 属性 | 类型 | 默认值 | 必填 | 说明 |
| --- | --- | --- | --- | --- |
| code | number | 1000（表示正常关闭连接） | 否 | 一个数字值表示关闭连接的状态号，表示连接被关闭的原因。 |
| reason | string |  | 否 | 一个可读的字符串，表示连接被关闭的原因。这个字符串必须是不长于 123 字节的 UTF-8 文本（不是字符）。 |
| success | function |  | 否 | 接口调用成功的回调函数 |
| fail | function |  | 否 | 接口调用失败的回调函数 |
| complete | function |  | 否 | 接口调用结束的回调函数（调用成功、失败都会执行） |

## 示例代码

```
xhs.connectSocket({
  url: 'test.php'
})

//注意这里有时序问题，
//如果 xhs.connectSocket 还没回调 xhs.onSocketOpen，而先调用 xhs.closeSocket，那么就做不到关闭 WebSocket 的目的。
//必须在 WebSocket 打开期间调用 xhs.closeSocket 才能关闭。
xhs.onSocketOpen(function() {
  xhs.closeSocket()
})

xhs.onSocketClose(function(res) {
  console.log('WebSocket 已关闭！')
})
```
