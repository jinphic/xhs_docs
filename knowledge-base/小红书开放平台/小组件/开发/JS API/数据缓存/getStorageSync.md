---
title: xhs.getStorageSync
source_id: DO177885
directory_id: DC991729
update_time: 2024-11-13 19:05:29
path: 小红书开放平台 > 小组件 > 开发 > JS API > 数据缓存 > getStorageSync
---

> 以Promise风格调用： 不支持。

同步获取当前storage的相关信息

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|key|string||否|key|





## 返回值
### Object res
|属性|类型|说明|
|----|----|----|
|data|any|value|


## 实例代码
```
try {
  var value = xhs.getStorageSync('key')
  if (value) {
    // Do something with return value
  }
} catch (e) {
  // Do something when catch error
}
```
