---
title: xhs.openLocation
source_id: DO065065
directory_id: DC269110
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 位置 > openLocation
---

> 以Promise风格调用： 支持

使用小红书内置地图查看位置

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|latitude|number||是|纬度，范围为-90~90，负数表示南纬。使用 gcj02 国测局坐标系|
|longitude|number||是|经度，范围为-180~180，负数表示西经。使用 gcj02 国测局坐标系|
|scale|number|18|否|缩放比例|
|name|string||否|位置名|
|address|string||否|地址的详细说明|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||
