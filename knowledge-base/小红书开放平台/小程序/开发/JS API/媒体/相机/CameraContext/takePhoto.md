---
title: takePhoto
source_id: DO181761
directory_id: DC475037
update_time: 2026-03-19 17:32:46
path: 小红书开放平台 > 小程序 > 开发 > JS API > 媒体 > 相机 > CameraContext > takePhoto
---

> 以Promise风格调用： 支持

## takePhoto
拍摄照片。需要先通过 `xhs.createCameraContext()` 获取 camera 组件的上下文对象，再调用此方法。

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|quality|string|original|否|成像质量|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|

#### quality 的合法值
|值|说明|
|----|----|
|low|低质量|
|normal|普通质量|
|original|原图质量|
|high|高质量|

#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|tempImagePath|string|照片临时文件路径，为 xhsfile:// 协议路径|
|errMsg|string||

## 实例代码
```js
xhs.createCameraContext().takePhoto({
  quality: 'normal', // 成像质量：low / normal / original / high
  success: (res) => {
    console.log('拍照成功:', res);
    console.log('照片路径:', res.tempImagePath); // xhsfile:// 协议的临时路径
  },
  fail: (err) => {
    console.error('拍照失败:', err.errMsg);
  },
  complete: () => {
    console.log('takePhoto 调用结束');
  }
});
```
