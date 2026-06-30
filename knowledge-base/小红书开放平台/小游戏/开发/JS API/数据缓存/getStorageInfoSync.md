---
title: xhs.getStorageInfoSync
source_id: DO484949
directory_id: DC058198
update_time: 2025-02-25 17:21:39
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 数据缓存 > getStorageInfoSync
---

> 以Promise风格调用： 不支持。

同步获取当前storage的相关信息


## 返回值
### Object res (安卓端会包裹在data中请做适配，iOS结果平铺在res中)
|属性|类型|说明|
|----|----|----|
|keys|array|当前 storage 中所有的 key|
|currentSize|number|当前占用的空间大小, 单位 KB|
|limitSize|number|限制的空间大小，单位 KB|


## 实例代码

```
try {
  const res = xhs.getStorageInfoSync()
  const data = res.data || res
  console.log(data.keys)
  console.log(data.currentSize)
  console.log(data.limitSize)
} catch (e) {
  // Do something when catch error
}
```
