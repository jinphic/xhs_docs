---
title: xhs.base64ToArrayBuffer(废弃)
source_id: DO106448
directory_id: DC343624
update_time: 2025-12-03 10:34:44
path: 小红书开放平台 > 小组件 > 开发 > JS API > 基础 > xhs.base64ToArrayBuffer
---

> 开发者请勿使用。

将 Base64 字符串转成 ArrayBuffer 对象

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|base64String|string||是|要转化成 ArrayBuffer 对象的 Base64 字符串|





## 返回值
### Object res
|属性|类型|说明|
|----|----|----|
|arrayBuffer|ArrayBuffer|ArrayBuffer 对象|


## 实例代码
```js
const base64 = 'CxYh'
const arrayBuffer = xhs.base64ToArrayBuffer(base64)
```
