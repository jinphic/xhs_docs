---
title: RequestTask.offHeadersReceived
source_id: DO619251
directory_id: DC879038
update_time: 2026-01-05 16:15:48
path: 小红书开放平台 > 小程序 > 开发 > JS API > 网络 > 发起请求 > RequestTask > RequestTask.offHeadersReceived
---

## RequestTask.offHeadersReceived(function listener)
基础库 3.133.0 开始支持，低版本需做兼容处理。

## 功能描述
移除 HTTP Response Header 事件的监听函数

## 参数
function listener
onHeadersReceived 传入的监听函数。不传此参数则移除所有监听函数。

## 示例代码
```
const listener = function (res) { console.log(res) }

RequestTask.onHeadersReceived(listener)
RequestTask.offHeadersReceived(listener) // 需传入与监听时同一个的函数对象
```
