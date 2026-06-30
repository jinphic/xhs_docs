---
title: xhs.stopLocationUpdate
source_id: DO860001
directory_id: DC530734
update_time: 2025-04-11 11:02:46
path: 小红书开放平台 > 小组件 > 开发 > JS API > 位置 > stopLocationUpdate
---

> 以Promise风格调用： 支持

关闭监听实时位置变化，前后台都停止消息接收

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
// 示例代码：以 Promise 风格调用 stopLocationUpdate
function stopLocationUpdate() {
  return new Promise((resolve, reject) => {
    xhs.stopLocationUpdate({
      success: (res) => resolve(res),
      fail: (err) => reject(err),
    });
  });
}

// 调用示例
stopLocationUpdate()
  .then((res) => {
    console.log('位置更新监听关闭成功:', res.errMsg);
  })
  .catch((err) => {
    console.error('位置更新监听关闭失败:', err);
  });
```
