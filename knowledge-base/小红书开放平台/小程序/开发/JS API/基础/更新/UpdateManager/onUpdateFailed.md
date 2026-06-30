---
title: xhs.onUpdateFailed
source_id: DO545740
directory_id: DC848794
update_time: 2025-04-10 15:29:06
path: 小红书开放平台 > 小程序 > 开发 > JS API > 基础 > 更新 > UpdateManager > onUpdateFailed
---

> 以Promise风格调用： 不支持

监听小程序更新失败事件。小程序有新版本，客户端主动触发下载（无需开发者触发），下载失败（可能是网络原因等）后回调
<br/>
## 参数
**function callback**
<br/>

#### 参数
****
<br/>
小程序更新失败事件的回调函数

## 实例代码

``` js
App({
  onLaunch() {
    // 此处仅为效果展示，建议在app.js中的OnLaunch()中调用
    const updateManager = xhs.getUpdateManager();
    updateManager.onUpdateFailed((err) => {
      console.log("版本更新失败原因", err);
      xhs.showToast({
        title: "版本更新失败，请重试",
        icon: "none",
      });
    });
  },
});
```
