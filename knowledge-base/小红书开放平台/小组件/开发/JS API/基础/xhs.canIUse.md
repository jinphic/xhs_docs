---
title: xhs.canIUse
source_id: DO284458
directory_id: DC773546
update_time: 2024-11-13 21:03:27
path: 小红书开放平台 > 小组件 > 开发 > JS API > 基础 > xhs.canIUse
---

> 以Promise风格调用： 不支持。

判断小程序的API，回调，参数，组件等是否在当前版本可用

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|canIUseString|string||是|使用 ${API}.${method}.${param}.${option} 或者 ${component}.${attribute}.${option} 方式来调用|






## data参数说明
- `${API}` 代表 API 名字
- `${method}` 代表调用方式，有效值为return, success, object, callback
- `${param}` 代表参数或者返回值
- `${option}` 代表参数的可选值或者返回值的属性
- `${component}` 代表组件名字
- `${attribute}` 代表组件属性
- `${option}` 代表组件属性的可选值


## 实例代码
```js
xhs.canIUse('request')
```
