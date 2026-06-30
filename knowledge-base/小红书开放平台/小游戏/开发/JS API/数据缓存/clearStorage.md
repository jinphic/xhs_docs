---
title: xhs.clearStorage
source_id: DO107438
directory_id: DC983805
update_time: 2024-11-14 11:47:47
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 数据缓存 > clearStorage
---

> 以Promise风格调用： 支持

异步清理本地数据缓存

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





## 实例代码
```
xhs.clearStorage()
```
