---
title: xhs.setNavigationBarColor
source_id: DO239497
directory_id: DC483587
update_time: 2024-11-28 20:10:30
path: 小红书开放平台 > 小程序 > 开发 > JS API > 界面 > 导航栏 > setNavigationBarColor
---

> 以Promise风格调用： 支持

设置页面导航条颜色

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|frontColor|string||是|前景颜色值，包括按钮、标题、状态栏的颜色，仅支持 #ffffff 和 #000000|
|backgroundColor|string||是|背景颜色值，有效值为十六进制颜色|
|animation|object||否|动画效果|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||





## 实例代码
```js
xhs.setNavigationBarColor({
  frontColor: '#ffffff',
  backgroundColor: '#ff0000',
  animation: {
    duration: 400,
    timingFunc: 'easeIn'
  }
})
```
