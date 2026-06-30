---
title: xhs.showActionSheet
source_id: DO876304
directory_id: DC358460
update_time: 2024-11-28 20:06:50
path: 小红书开放平台 > 小程序 > 开发 > JS API > 界面 > 交互 > showActionSheet
---

> 以Promise风格调用： 支持

显示操作菜单

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|alertText|string||否|警示文案|
|itemList|array||是|按钮的文字数组，数组长度最大为 6|
|itemColor|string|#333333|否|按钮的文字颜色|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||
|tapIndex|number|用户点击的按钮序号，从上到下的顺序，从0开始|





## 实例代码
```js
xhs.showActionSheet({
  itemList: ['A', 'B', 'C'],
  success (res) {
    console.log(res.tapIndex)
  },
  fail (res) {
    console.log(res.errMsg)
  }
})

```
