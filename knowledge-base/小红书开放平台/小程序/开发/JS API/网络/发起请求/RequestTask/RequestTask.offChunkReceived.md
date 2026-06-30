---
title: RequestTask.offChunkReceived
source_id: DO220051
directory_id: DC259168
update_time: 2026-01-05 16:15:45
path: 小红书开放平台 > 小程序 > 开发 > JS API > 网络 > 发起请求 > RequestTask > RequestTask.offChunkReceived
---

## RequestTask.offChunkReceived(function listener)
基础库 3.133.0 开始支持，低版本需做兼容处理。

## 功能描述

移除 Transfer-Encoding Chunk Received 事件的监听函数

## 参数
function listener

onChunkReceived 传入的监听函数。不传此参数则移除所有监听函数。

## 示例代码
```
const listener = function (res) { console.log(res) }

RequestTask.onChunkReceived(listener)
RequestTask.offChunkReceived(listener) // 需传入与监听时同一个的函数对象
```
