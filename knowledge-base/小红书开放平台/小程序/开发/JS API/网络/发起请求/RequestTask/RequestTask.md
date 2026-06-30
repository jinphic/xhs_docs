---
title: RequestTask
source_id: DO016893
directory_id: DC188885
update_time: 2026-01-05 16:15:53
path: 小红书开放平台 > 小程序 > 开发 > JS API > 网络 > 发起请求 > RequestTask > RequestTask
---

## RequestTask

基础库 3.133.0 开始支持，低版本需做兼容处理。

网络请求任务对象

## 方法

RequestTask.abort()
中断请求任务

RequestTask.onHeadersReceived(function listener)
监听 HTTP Response Header 事件。会比请求完成事件更早

RequestTask.offHeadersReceived(function listener)
移除 HTTP Response Header 事件的监听函数

RequestTask.onChunkReceived(function listener)
监听 Transfer-Encoding Chunk Received 事件。当接收到新的chunk时触发。

RequestTask.offChunkReceived(function listener)
移除 Transfer-Encoding Chunk Received 事件的监听函数

## 示例代码
```
const requestTask = wx.request({
  url: 'test.php', //仅为示例，并非真实的接口地址
  data: {
    x: '' ,
    y: ''
  },
  header: {
    'content-type': 'application/json'
  },
  success (res) {
    console.log(res.data)
  }
})
requestTask.abort() // 取消请求任务
```
