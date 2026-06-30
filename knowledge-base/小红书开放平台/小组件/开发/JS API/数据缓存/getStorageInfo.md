---
title: xhs.getStorageInfo
source_id: DO326722
directory_id: DC481552
update_time: 2025-02-25 17:21:38
path: 小红书开放平台 > 小组件 > 开发 > JS API > 数据缓存 > getStorageInfo
---

> 以Promise风格调用： 支持

异步获取当前storage的相关信息

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数(安卓端会包裹在data中请做适配，iOS结果平铺在res中)
|属性|类型|说明|
|----|----|----|
|errMsg|string||
|keys|array|当前 storage 中所有的 key|
|currentSize|number|当前占用的空间大小, 单位 KB|
|limitSize|number|限制的空间大小，单位 KB|





## 实例代码
```
xhs.getStorageInfo({
  success (res) {
    const data = res.data || res
    console.log(data.keys)
    console.log(data.currentSize)
    console.log(data.limitSize)
  }
})
```
