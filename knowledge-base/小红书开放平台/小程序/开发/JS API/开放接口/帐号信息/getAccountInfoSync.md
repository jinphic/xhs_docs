---
title: xhs.getAccountInfoSync
source_id: DO970994
directory_id: DC830436
update_time: 2024-11-13 19:05:30
path: 小红书开放平台 > 小程序 > 开发 > JS API > 开放接口 > 帐号信息 > getAccountInfoSync
---

> 以Promise风格调用： 不支持。

获取当前帐号信息。线上小程序版本号仅支持在正式版小程序中获取，开发版和体验版中无法获取


## 返回值
### Object res
|属性|类型|说明|
|----|----|----|
|miniProgram|object|小程序帐号信息|

### miniProgram
|属性|类型|说明|
|----|----|----|
|appId|string|小程序 appId|
|envVersion|string|小程序版本|
|version|string|线上小程序版本号，仅在 release 下才会返回小程序版本号|



## 实例代码
```
const accountInfo = xhs.getAccountInfoSync();
console.log(accountInfo.miniProgram.appId) // 小程序 appId
```
