---
title: xhs.connectSocket
source_id: DO799039
directory_id: DC161514
update_time: 2024-11-13 19:05:29
path: 小红书开放平台 > 小程序 > 开发 > JS API > 网络 > WebSocket > connectSocket
---

> 以Promise风格调用： 支持

创建一个 WebSocket 连接

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|url|string||是|开发者服务器 wss 接口地址|
|header|object||否|HTTP Header，Header 中不能设置 Referer|
|protocols|array||否|子协议数组|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||





# xhs.connectSocket(Object object)

> 推荐使用 [SocketTask](/api/SocketTask) 的方式去管理 webSocket 链接，每一条链路的生命周期都更加可控，同时存在多个 webSocket 的链接的情况下使用 xhs 前缀的方法可能会带来一些和预期不一致的情况。

> **以 Promise 风格 调用**：不支持

创建一个 WebSocket 连接。

## 参数

### Object object

| 属性 | 类型 | 默认值 | 必填 | 说明 |
| --- | --- | --- | --- | --- |
| url | string |  | 是 | 开发者服务器 wss 接口地址 |
| success | function |  | 否 | 接口调用成功的回调函数 |
| fail | function |  | 否 | 接口调用失败的回调函数 |
| complete | function |  | 否 | 接口调用结束的回调函数（调用成功、失败都会执行） |

## 返回值

###  [SocketTask](/api/SocketTask)

WebSocket 任务

## 示例代码

```
xhs.connectSocket({
  url: 'wss://example.qq.com',
  header:{
    'content-type': 'application/json'
  }
})
```
