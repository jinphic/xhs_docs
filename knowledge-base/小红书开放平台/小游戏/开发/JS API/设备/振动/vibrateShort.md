---
title: xhs.vibrateShort
source_id: DO110834
directory_id: DC007898
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 设备 > 振动 > vibrateShort
---

> 以Promise风格调用： 支持

使手机发生较短时间的振动(15 ms)。仅在 iPhone 7 / 7 Plus 以上及 Android 机型生效参数

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|type|string||否|震动强度类型，有效值为：heavy、medium、light|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||
