---
title: xhs.onUserCaptureScreen
source_id: DO049700
directory_id: DC402723
update_time: 2025-04-11 19:06:06
path: 小红书开放平台 > 小程序 > 开发 > JS API > 设备 > 屏幕 > onUserCaptureScreen
---

> 以Promise风格调用： 不支持

监听用户主动截屏事件。用户使用系统截屏按键截屏时触发，只能注册一个监听
<br/>
## 参数
**function callback**
<br/>
用户主动截屏事件的监听函数

#### 参数
|属性|类型|说明|
|----|----|----|
type|string|事件类型|
status|string|事件状态|
<br/>

## 实例代码
``` js
// 监听用户主动截屏事件
xhs.onUserCaptureScreen((res) => {
  console.log('用户主动截屏事件触发:');
  console.log('事件类型:', res.type);
  console.log('事件状态:', res.status);

  // 在此处可以执行相关逻辑，例如记录日志或保护敏感内容
  handleUserCaptureScreen(res);
});

// 示例：处理截屏事件的逻辑
function handleUserCaptureScreen(event) {
  console.log('处理截屏事件:', event);
  // 添加自定义逻辑，例如弹出提示或隐藏敏感内容
}
```
