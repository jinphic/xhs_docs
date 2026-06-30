---
title: xhs.makePhoneCall
source_id: DO455508
directory_id: DC733496
update_time: 2024-11-13 19:05:30
path: 小红书开放平台 > 小程序 > 开发 > JS API > 设备 > 电话 > makePhoneCall
---

> 以Promise风格调用： 支持

拨打电话

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|phoneNumber|string||是|需要拨打的电话号码|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||





## 实例代码
```
xhs.makePhoneCall({
  phoneNumber: '1340000' //仅为示例，并非真实的电话号码
})
```
