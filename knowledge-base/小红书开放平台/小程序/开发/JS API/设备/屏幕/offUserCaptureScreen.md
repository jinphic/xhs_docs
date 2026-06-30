---
title: xhs.offUserCaptureScreen
source_id: DO035025
directory_id: DC599080
update_time: 2025-04-11 19:06:56
path: 小红书开放平台 > 小程序 > 开发 > JS API > 设备 > 屏幕 > offUserCaptureScreen
---

> 以Promise风格调用： 不支持

用户主动截屏事件。取消事件监听。
<br/>
## 参数
**function callback**
<br/>
用户主动截屏事件的回调函数

## 实例代码
``` js
// 定义截屏事件的回调函数
function onUserCaptureScreenCallback(res) {
  console.log('用户主动截屏事件触发:');
  console.log('事件类型:', res.type);
  console.log('事件状态:', res.status);
}

// 注册截屏事件监听
xhs.onUserCaptureScreen(onUserCaptureScreenCallback);

// 取消截屏事件监听
xhs.offUserCaptureScreen(onUserCaptureScreenCallback);

console.log('已取消用户主动截屏事件的监听');
```
