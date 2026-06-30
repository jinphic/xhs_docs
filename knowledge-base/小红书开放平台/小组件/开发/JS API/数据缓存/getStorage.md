---
title: xhs.getStorage
source_id: DO441523
directory_id: DC055480
update_time: 2024-11-13 19:05:29
path: 小红书开放平台 > 小组件 > 开发 > JS API > 数据缓存 > getStorage
---

> 以Promise风格调用： 支持

从本地缓存中异步获取指定 key 的内容

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|key|string||是|key|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||
|data|any|key对应的内容|





## 实例代码
```
xhs.getStorage({
  key: 'key',
  success (res) {
    console.log(res.data)
  }
})
```
