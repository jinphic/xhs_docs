---
title: xhs.exitMiniProgram
source_id: DO013176
directory_id: DC324097
update_time: 2025-04-10 15:28:52
path: 小红书开放平台 > 小程序 > 开发 > JS API > 跳转 > exitMiniProgram
---

> 以Promise风格调用： 支持

退出当前小程序。

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||

## 实例代码

``` js
// 调用 exitMiniProgram 退出当前小程序
xhs.exitMiniProgram({
  success: (res) => {
    console.log('小程序退出成功:', res.errMsg);
  },
  fail: (err) => {
    console.error('小程序退出失败:', err.errMsg);
  },
  complete: () => {
    console.log('exitMiniProgram 调用结束');
  }
});
```
