---
title: xhs.setStorage
source_id: DO374664
directory_id: DC601578
update_time: 2024-11-13 19:05:29
path: 小红书开放平台 > 小程序 > 开发 > JS API > 数据缓存 > setStorage
---

> 以Promise风格调用： 支持

异步设置 storage

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|key|string||是|key|
|data|number,string,boolean,object,array,null||是|任意可被序列化的值|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||





## 实例代码
```
xhs.setStorage({
  key:"key",
  data:"value"
})
```
