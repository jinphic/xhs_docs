---
title: RequestTask.onHeadersReceived
source_id: DO876277
directory_id: DC820751
update_time: 2026-01-05 16:15:47
path: 小红书开放平台 > 小程序 > 开发 > JS API > 网络 > 发起请求 > RequestTask > RequestTask.onHeadersReceived
---

## RequestTask.onHeadersReceived(function listener)
基础库 3.133.0 开始支持，低版本需做兼容处理。

## 功能描述
监听 HTTP Response Header 事件。会比请求完成事件更早

## 参数
function listener
HTTP Response Header 事件的监听函数

## Object res
|属性|类型|说明|
|-|-|-|
|header|Object|开发者服务器返回的 HTTP Response Header|
|statusCode|Number|开发者服务器返回的 HTTP 状态码 （目前开发者工具上不会返回 statusCode 字段，可用真机查看该字段，后续将会支持）|
|cookies|Array.<string>|开发者服务器返回的 cookies，格式为字符串数组|
