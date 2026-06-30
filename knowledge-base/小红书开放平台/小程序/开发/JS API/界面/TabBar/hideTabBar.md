---
title: xhs.hideTabBar
source_id: DO271232
directory_id: DC226243
update_time: 2025-04-10 15:28:34
path: 小红书开放平台 > 小程序 > 开发 > JS API > 界面 > TabBar > hideTabBar
---

> 以Promise风格调用： 支持

隐藏 tabBar

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|animation|boolean||否|动画效果|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||

## 实例代码
``` js
// 调用 hideTabBar 隐藏 tabBar
xhs.hideTabBar({
  animation: true, // 是否使用动画效果
  success: (res) => {
    console.log('隐藏 tabBar 成功:', res.errMsg);
  },
  fail: (err) => {
    console.error('隐藏 tabBar 失败:', err.errMsg);
  },
  complete: () => {
    console.log('hideTabBar 调用结束');
  }
});
```
