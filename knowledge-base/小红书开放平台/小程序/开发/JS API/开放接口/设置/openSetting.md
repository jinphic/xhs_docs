---
title: xhs.openSetting
source_id: DO933963
directory_id: DC732688
update_time: 2025-04-11 17:03:43
path: 小红书开放平台 > 小程序 > 开发 > JS API > 开放接口 > 设置 > openSetting
---

> 以Promise风格调用： 支持

调起客户端小程序设置界面，返回用户设置的操作结果。设置界面只会出现小程序已经向用户请求过的权限。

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
|authSetting|object|用户授权结果|

## 实例代码
``` js
function openSetting() {
  return new Promise((resolve, reject) => {
    xhs.openSetting({
      success: (res) => {
        console.log('打开设置界面成功:', res);
        resolve(res); // 返回用户设置的操作结果
      },
      fail: (err) => {
        console.error('打开设置界面失败:', err);
        reject(err); // 返回错误信息
      },
      complete: () => {
        console.log('打开设置界面操作完成');
      }
    });
  });
}

// 调用示例
openSetting()
  .then((res) => {
    console.log('用户授权设置:', res.authSetting);
  })
  .catch((err) => {
    console.error('操作失败:', err);
  });
```
