---
title: setZoom
source_id: DO924277
directory_id: DC820083
update_time: 2026-03-19 17:32:43
path: 小红书开放平台 > 小程序 > 开发 > JS API > 媒体 > 相机 > CameraContext > setZoom
---

> 以Promise风格调用： 支持
## setZoom
设置相机缩放级别。需要先通过 `xhs.createCameraContext()` 获取 camera 组件的上下文对象，再调用此方法。缩放级别的最大值 `maxZoom` 由 camera 组件的 `bindinitdone` 事件返回。

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|zoom|number||是|缩放级别，取值范围为 1.0 到 maxZoom|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|

#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|zoom|number|实际设置的缩放级别|
|errMsg|string||

## 实例代码
```js
xhs.createCameraContext().setZoom({
  zoom: 2.0, // 缩放级别，需 >= 1.0 且 <= maxZoom
  success: (res) => {
    console.log('设置缩放成功，实际缩放级别:', res.zoom);
  },
  fail: (err) => {
    console.error('设置缩放失败:', err.errMsg);
  },
  complete: () => {
    console.log('setZoom 调用结束');
  }
});
```
