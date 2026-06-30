---
title: xhs.getMenuButtonBoundingClientRect
source_id: DO318430
directory_id: DC404011
update_time: 2024-11-28 20:11:14
path: 小红书开放平台 > 小程序 > 开发 > JS API > 界面 > 菜单 > getMenuButtonBoundingClientRect
---

> 以Promise风格调用： 不支持。

获取菜单按钮（右上角胶囊按钮）的布局位置信息。坐标信息以屏幕左上角为原点。


## 返回值
### Object res
|属性|类型|说明|
|----|----|----|
|width|number|宽度，单位：px|
|height|number|高度，单位：px|
|top|number|上边界坐标，单位：px|
|right|number|右边界坐标，单位：px|
|bottom|number|下边界坐标，单位：px|
|left|number|左边界坐标，单位：px|



## 示例代码

```js
const res = xhs.getMenuButtonBoundingClientRect()

console.log(res.width)
console.log(res.height)
console.log(res.top)
console.log(res.right)
console.log(res.bottom)
console.log(res.left)
```
