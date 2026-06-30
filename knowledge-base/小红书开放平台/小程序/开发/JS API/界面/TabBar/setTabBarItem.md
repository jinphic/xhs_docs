---
title: xhs.setTabBarItem
source_id: DO633801
directory_id: DC360269
update_time: 2024-11-28 20:08:39
path: 小红书开放平台 > 小程序 > 开发 > JS API > 界面 > TabBar > setTabBarItem
---

> 以Promise风格调用： 支持

动态设置 tabBar 某一项的内容

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|index|number||是|tabBar 的哪一项，从左边算起|
|text|string||否|tab 上的按钮文字|
|iconPath|string||否|图片路径，icon 大小限制为 40kb，建议尺寸为 81px * 81px，当 position 为 top 时，此参数无效|
|selectedIconPath|string||否|选中时的图片路径，icon 大小限制为 40kb，建议尺寸为 81px * 81px ，当 position 为 top 时，此参数无效|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||





## 实例代码
```js
xhs.setTabBarItem({
  index: 0,
  text: 'text',
  iconPath: '/path/to/iconPath',
  selectedIconPath: '/path/to/selectedIconPath'
})
```
