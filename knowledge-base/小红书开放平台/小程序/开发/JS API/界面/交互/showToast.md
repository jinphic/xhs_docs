---
title: xhs.showToast
source_id: DO520799
directory_id: DC037046
update_time: 2024-12-02 17:29:15
path: 小红书开放平台 > 小程序 > 开发 > JS API > 界面 > 交互 > showToast
---

> 以Promise风格调用： 支持

显示消息提示框

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|title|string||是|提示的内容|
|icon|string|success|否|图标('success' | 'error' | 'loading' | 'none')|
|image|string||否|自定义图标的本地路径，image 的优先级高于 icon|
|duration|number||否|提示的延迟时间|
|mask|boolean||否|是否显示透明蒙层，防止触摸穿透|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||





## 实例代码
```js
xhs.showToast({
  title: '成功',
  icon: 'success',
  duration: 2000
})
```
