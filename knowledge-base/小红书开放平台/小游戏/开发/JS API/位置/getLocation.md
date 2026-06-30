---
title: xhs.getLocation
source_id: DO735549
directory_id: DC602894
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 位置 > getLocation
---

> 以Promise风格调用： 支持

获取当前的地理位置、速度。当用户离开小程序后，此接口无法调用。开启高精度定位，接口耗时会增加，可指定 highAccuracyExpireTime 作为超时时间。地图相关使用的坐标格式应为 gcj02。高频率调用会导致耗电，如有需要可使用持续定位接口 xhs.onLocationChange

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|type|string|wgs84|否|wgs84 返回 gps 坐标，gcj02 返回可用于 xhs.openLocation 的坐标。iOS支持|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|latitude|number|纬度，范围为 -90~90，负数表示南纬|
|longitude|number|经度，范围为 -180~180，负数表示西经|
|speed|number|速度，单位 m/s|
|accuracy|number|位置的精确度|
|altitude|number|高度，单位 m|
|verticalAccuracy|number|垂直精度，单位 m（Android 无法获取，返回 0）|
|horizontalAccuracy|number|水平精度，单位 m（iOS 无法获取，返回 0）|
|errMsg|string||
