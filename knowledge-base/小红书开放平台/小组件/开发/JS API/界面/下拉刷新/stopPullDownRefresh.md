---
title: xhs.stopPullDownRefresh
source_id: DO125731
directory_id: DC359725
update_time: 2025-04-10 15:38:05
path: 小红书开放平台 > 小组件 > 开发 > JS API > 界面 > 下拉刷新 > stopPullDownRefresh
---

> 以Promise风格调用： 支持

停止当前页面下拉刷新。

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
// 调用 stopPullDownRefresh 停止下拉刷新
xhs.stopPullDownRefresh({
  success: (res) => {
    console.log('停止下拉刷新成功:', res.errMsg);
  },
  fail: (err) => {
    console.error('停止下拉刷新失败:', err.errMsg);
  },
  complete: () => {
    console.log('stopPullDownRefresh 调用结束');
  }
});
```
