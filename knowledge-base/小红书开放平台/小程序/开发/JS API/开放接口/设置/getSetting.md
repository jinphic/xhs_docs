---
title: xhs.getSetting
source_id: DO342646
directory_id: DC488408
update_time: 2025-04-11 17:00:51
path: 小红书开放平台 > 小程序 > 开发 > JS API > 开放接口 > 设置 > getSetting
---

> 以Promise风格调用： 支持

获取用户的当前设置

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
function getSetting() {
  return new Promise((resolve, reject) => {
    xhs.getSetting({
      success: (res) => {
        console.log('获取用户设置成功:', res);
        resolve(res); // 返回用户设置信息
      },
      fail: (err) => {
        console.error('获取用户设置失败:', err);
        reject(err); // 返回错误信息
      },
      complete: () => {
        console.log('获取用户设置操作完成');
      }
    });
  });
}

// 调用示例
getSetting()
  .then((res) => {
    console.log('用户授权设置:', res.authSetting);
  })
  .catch((err) => {
    console.error('操作失败:', err);
  });
```
