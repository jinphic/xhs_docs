---
title: xhs.restartMiniProgram
source_id: DO915312
directory_id: DC636681
update_time: 2025-04-10 15:28:56
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 跳转 > restartMiniProgram
---

> 以Promise风格调用： 支持

重启当前小程序

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|path|string||否|打开的页面路径，path 中 ? 后面的部分会成为 query|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||

## 实例代码
``` js
// 调用 restartMiniProgram 重启当前小程序
xhs.restartMiniProgram({
  path: '/pages/index/index?foo=bar', // 可选，重启后打开的页面路径及 query 参数
  success: (res) => {
    console.log('小程序重启成功:', res.errMsg);
  },
  fail: (err) => {
    console.error('小程序重启失败:', err.errMsg);
  },
  complete: () => {
    console.log('restartMiniProgram 调用结束');
  }
});
```
