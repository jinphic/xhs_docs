---
title: RequestTask.onChunkReceived
source_id: DO340406
directory_id: DC473265
update_time: 2026-01-05 16:15:51
path: 小红书开放平台 > 小程序 > 开发 > JS API > 网络 > 发起请求 > RequestTask > RequestTask.onChunkReceived
---

## RequestTask.onChunkReceived(function listener)
基础库 3.133.0 开始支持，低版本需做兼容处理。


## 功能描述
监听 Transfer-Encoding Chunk Received 事件。当接收到新的chunk时触发。

## 参数
function listener

Transfer-Encoding Chunk Received 事件的监听函数

## Object res
|属性|类型|说明|
|-|-|-|
|data| utf-8 string |返回的chunk string|
