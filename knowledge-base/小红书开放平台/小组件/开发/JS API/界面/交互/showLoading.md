---
title: xhs.showLoading
source_id: DO395598
directory_id: DC047973
update_time: 2024-11-28 20:07:45
path: 小红书开放平台 > 小组件 > 开发 > JS API > 界面 > 交互 > showLoading
---

> 以Promise风格调用： 支持

显示 loading 提示框。需主动调用 xhs.hideLoading 才能关闭提示框

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|title|string||是|提示的内容|
|mask|boolean|false|否|是否显示透明蒙层，防止触摸穿透|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||





## 实例代码
```js
xhs.showLoading({
  title: '加载中',
})

setTimeout(function () {
  xhs.hideLoading()
}, 2000)
```

## 注意
- xhs.showLoading 和 xhs.showToast 同时只能显示一个
- xhs.showLoading 应与 xhs.hideLoading 配对使用
