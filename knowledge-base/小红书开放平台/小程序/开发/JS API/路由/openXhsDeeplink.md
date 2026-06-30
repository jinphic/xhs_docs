---
title: xhs.openXhsDeeplink
source_id: DO024169
directory_id: DC211043
update_time: 2025-08-25 19:26:26
path: 小红书开放平台 > 小程序 > 开发 > JS API > 路由 > openXhsDeeplink
---

> 以Promise风格调用： 支持

跳小红书站内deeplink(只允许小红书内部小程序使用)

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|link|string||否|deeplink|
|closeMP|boolean|false|否|是否关闭小程序|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||



## 实例代码
``` js
// 调用 openXhsDeeplink 跳转到指定的 Deeplink
xhs.openXhsDeeplink({
  closeMP: false,
  link: 'xhsdiscover://page?type=note&id=1234567890', // 替换为实际的 Deeplink
  success: (res) => {
    console.log('跳转成功:', res.errMsg);
  },
  fail: (err) => {
    console.error('跳转失败:', err.errMsg);
  },
  complete: () => {
    console.log('openXhsDeeplink 调用结束');
  }
});
```
