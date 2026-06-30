---
title: xhs.setTabBarStyle
source_id: DO700131
directory_id: DC708048
update_time: 2024-11-28 20:08:55
path: 小红书开放平台 > 小程序 > 开发 > JS API > 界面 > TabBar > setTabBarStyle
---

> 以Promise风格调用： 支持

动态设置 tabBar 的整体样式

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|color|string||否|tab 上的文字默认颜色，HexColor|
|selectedColor|string||否|tab 上的文字选中时的颜色，HexColor|
|backgroundColor|string||否|tab 的背景色，HexColor|
|borderStyle|string||否|tabBar上边框的颜色， 仅支持 black/white|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||





## 实例代码
```js
xhs.setTabBarStyle({
  color: '#FF0000',
  selectedColor: '#00FF00',
  backgroundColor: '#0000FF',
  borderStyle: 'white'
})
```
