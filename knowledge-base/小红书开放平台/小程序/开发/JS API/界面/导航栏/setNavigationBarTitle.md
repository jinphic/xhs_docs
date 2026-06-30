---
title: xhs.setNavigationBarTitle
source_id: DO768079
directory_id: DC102222
update_time: 2024-11-28 20:10:46
path: 小红书开放平台 > 小程序 > 开发 > JS API > 界面 > 导航栏 > setNavigationBarTitle
---

> 以Promise风格调用： 支持

动态设置当前页面的标题

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|title|string||是|页面标题|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||





## 实例代码
```js
xhs.setNavigationBarTitle({
  title: '当前页面'
})
```
