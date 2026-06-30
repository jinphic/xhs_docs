---
title: xhs.previewImage
source_id: DO978358
directory_id: DC739591
update_time: 2024-11-13 19:05:29
path: 小红书开放平台 > 小组件 > 开发 > JS API > 媒体 > 图片 > previewImage
---

> 以Promise风格调用： 支持

在新页面中全屏预览图片。预览的过程中用户可以进行保存图片。

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|urls|array||是|需要预览的图片链接列表|
|showmenu|boolean|true|否|是否显示长按菜单。Android支持|
|current|string||否|当前显示图片的链接|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||





## 实例代码
```
xhs.previewImage({
  current: '', // 当前显示图片的http链接
  urls: [] // 需要预览的图片http链接列表
})
```
