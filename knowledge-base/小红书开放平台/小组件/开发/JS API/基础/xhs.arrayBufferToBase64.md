---
title: xhs.arrayBufferToBase64(废弃)
source_id: DO932335
directory_id: DC058933
update_time: 2025-12-03 10:34:43
path: 小红书开放平台 > 小组件 > 开发 > JS API > 基础 > xhs.arrayBufferToBase64
---

> 开发者请勿使用。

将 ArrayBuffer 对象 转成Base64字符串

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|base64String|ArrayBuffer||是|要转化成 Base64 字符串 的 ArrayBuffer 对象|





## 返回值
### Object res
|属性|类型|说明|
|----|----|----|
|arrayBuffer|string|返回值|


## 实例代码
```js
const arrayBuffer = new Uint8Array([11, 22, 33])
const base64 = xhs.arrayBufferToBase64(arrayBuffer)
```
