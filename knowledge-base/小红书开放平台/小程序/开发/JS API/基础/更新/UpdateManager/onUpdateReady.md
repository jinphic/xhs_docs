---
title: xhs.onUpdateReady
source_id: DO301194
directory_id: DC288980
update_time: 2025-04-10 15:29:03
path: 小红书开放平台 > 小程序 > 开发 > JS API > 基础 > 更新 > UpdateManager > onUpdateReady
---

> 以Promise风格调用： 不支持

监听小程序有版本更新事件。客户端主动触发下载（无需开发者触发），下载成功后回调
<br/>
## 参数
**function callback**
<br/>

#### 参数
****
<br/>
小程序有版本更新事件的回调函数

## 实例代码
``` js
App({
  onLaunch() {
    // 此处仅为效果展示，建议在app.js中的OnLaunch()中调用
    const updateManager = tt.getUpdateManager();
    updateManager.onUpdateFailed((err) => {
      console.log("版本更新失败原因", err);
      tt.showToast({
        title: "版本更新失败，请重试",
        icon: "none",
      });
    });
  },
});
```
