---
title: xhs.stopLocationUpdate
source_id: DO388725
directory_id: DC615900
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 位置 > stopLocationUpdate
---

> 以Promise风格调用： 支持

关闭监听实时位置变化，前后台都停止消息接收

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||
