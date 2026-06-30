---
title: xhs.openUserProfile
source_id: DO266835
directory_id: DC072664
update_time: 2025-04-11 18:39:03
path: 小红书开放平台 > 小程序 > 开发 > JS API > 开放接口 > 专业号 > openUserProfile
---

> 以Promise风格调用： 支持

打开小程序商家专业号主页。（注：只支持打开小程序对应商家的专业号主页，不支持跳转打开其他专业号的主页）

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
function openUserProfile() {
  return new Promise((resolve, reject) => {
    xhs.openUserProfile({
      success: (res) => {
        console.log('打开商家专业号主页成功:', res);
        resolve(res); // 返回成功信息
      },
      fail: (err) => {
        console.error('打开商家专业号主页失败:', err);
        reject(err); // 返回错误信息
      },
      complete: () => {
        console.log('打开商家专业号主页操作完成');
      }
    });
  });
}

// 调用示例
openUserProfile()
  .then((res) => {
    console.log('操作成功:', res.errMsg);
  })
  .catch((err) => {
    console.error('操作失败:', err);
  });
```
