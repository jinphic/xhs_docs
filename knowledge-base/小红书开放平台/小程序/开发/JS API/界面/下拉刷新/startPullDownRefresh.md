---
title: xhs.startPullDownRefresh
source_id: DO083827
directory_id: DC978867
update_time: 2025-04-10 15:36:50
path: 小红书开放平台 > 小程序 > 开发 > JS API > 界面 > 下拉刷新 > startPullDownRefresh
---

> 以Promise风格调用： 支持

开始下拉刷新。调用后触发下拉刷新动画，效果与用户手动下拉刷新一致。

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
// 调用 startPullDownRefresh 开始下拉刷新
xhs.startPullDownRefresh({
  success: (res) => {
    console.log('下拉刷新开始成功:', res.errMsg);
  },
  fail: (err) => {
    console.error('下拉刷新开始失败:', err.errMsg);
  },
  complete: () => {
    console.log('startPullDownRefresh 调用结束');
  }
});
```
