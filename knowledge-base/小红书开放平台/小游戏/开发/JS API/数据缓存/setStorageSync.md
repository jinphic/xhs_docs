---
title: xhs.setStorageSync
source_id: DO012917
directory_id: DC880701
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 数据缓存 > setStorageSync
---

> 以Promise风格调用： 不支持。

同步设置 storage

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|key|string||是|key|
|data|number,string,boolean,object,array,null||是|任意可被序列化的值|






## 实例代码
```
try {
  xhs.setStorageSync('key', 'value')
} catch (e) { }
```
