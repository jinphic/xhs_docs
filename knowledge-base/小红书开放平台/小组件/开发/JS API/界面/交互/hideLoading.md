---
title: xhs.hideLoading
source_id: DO922662
directory_id: DC015292
update_time: 2025-04-10 15:28:43
path: 小红书开放平台 > 小组件 > 开发 > JS API > 界面 > 交互 > hideLoading
---

> 以Promise风格调用： 支持

隐藏 loading 提示框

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
// 调用 hideLoading 隐藏 loading 提示框
xhs.hideLoading({
  success: (res) => {
    console.log('隐藏 loading 成功:', res.errMsg);
  },
  fail: (err) => {
    console.error('隐藏 loading 失败:', err.errMsg);
  },
  complete: () => {
    console.log('hideLoading 调用结束');
  }
});
```
