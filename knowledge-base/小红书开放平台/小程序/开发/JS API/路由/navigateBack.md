---
title: xhs.navigateBack
source_id: DO493001
directory_id: DC331925
update_time: 2024-11-27 20:05:43
path: 小红书开放平台 > 小程序 > 开发 > JS API > 路由 > navigateBack
---

> 以Promise风格调用： 支持

关闭当前页面，返回上一页面或多级页面。可通过 getCurrentPages 获取当前的页面栈，决定需要返回几层。

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|delta|number|1|否|返回的页面数，如果 delta 大于现有页面数，则返回到首页。|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||





## 实例代码
```js
// 注意：调用 navigateTo 跳转时，调用该方法的页面会被加入堆栈，而 redirectTo 方法则不会。见下方示例代码

// 此处是A页面
xhs.navigateTo({
  url: 'B?id=1'
})

// 此处是B页面
xhs.navigateTo({
  url: 'C?id=1'
})

// 在C页面内 navigateBack，将返回A页面
xhs.navigateBack({
  delta: 2
})
```
