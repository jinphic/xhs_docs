---
title: xhs.hideShareMenu
source_id: DO479088
directory_id: DC278170
update_time: 2025-04-10 15:28:48
path: 小红书开放平台 > 小程序 > 开发 > JS API > 转发 > hideShareMenu
---

> 以Promise风格调用： 支持

隐藏当前页面的转发按钮。

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|shareTypes|string||是|隐藏菜单的选项,可选值: normal、wx_friends、wx_moments，如需传多个，请用英文逗号分割，比如需要隐藏站内转发和朋友圈，传入&#39;normal,wx_moments&#39;|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||

## 实例代码
``` js
// 调用 hideShareMenu 隐藏转发按钮
xhs.hideShareMenu({
  shareTypes: 'normal,wx_moments', // 隐藏站内转发和朋友圈转发
  success: (res) => {
    console.log('隐藏转发按钮成功:', res.errMsg);
  },
  fail: (err) => {
    console.error('隐藏转发按钮失败:', err.errMsg);
  },
  complete: () => {
    console.log('hideShareMenu 调用结束');
  }
});
```
