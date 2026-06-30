---
title: xhs.applyUpdate
source_id: DO549314
directory_id: DC246954
update_time: 2025-04-10 15:29:13
path: 小红书开放平台 > 小程序 > 开发 > JS API > 基础 > 更新 > UpdateManager > applyUpdate
---

> 以Promise风格调用： 支持

强制小程序重启并使用新版本。在小程序新版本下载完成后（即收到 onUpdateReady 回调）调用。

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
// 获取全局唯一的版本更新管理器
const updateManager = xhs.getUpdateManager();

// 监听新版本下载完成的回调
updateManager.onUpdateReady(() => {
  console.log('新版本已下载完成');

  // 提示用户是否重启以应用新版本
  xhs.showModal({
    title: '更新提示',
    content: '新版本已准备好，是否重启应用？',
    success: (result) => {
      if (result.confirm) {
        // 用户确认后，强制小程序重启并使用新版本
        updateManager.applyUpdate({
          success: () => {
            console.log('小程序已成功重启并使用新版本');
          },
          fail: (err) => {
            console.error('重启失败:', err.errMsg);
          },
          complete: () => {
            console.log('applyUpdate 调用结束');
          }
        });
      }
    }
  });
});
```
