---
title: xhs.offMemoryWarning
source_id: DO271726
directory_id: DC585128
update_time: 2025-04-11 19:01:42
path: 小红书开放平台 > 小组件 > 开发 > JS API > 设备 > 内存 > offMemoryWarning
---

> 取消监听内存不足告警事件。


## 参数
#### function callback
内存不足告警事件的回调函数~~删除线~~

## 实例代码

``` js
// 定义内存告警回调函数
function onMemoryWarningCallback(res) {
  console.log('内存告警触发:', res);
  if (res.level !== undefined) {
    console.log('内存告警等级:', res.level); // 仅 Android 有此字段
  }
}

// 开始监听内存不足告警事件
xhs.onMemoryWarning(onMemoryWarningCallback);

// 取消监听内存不足告警事件
xhs.offMemoryWarning(onMemoryWarningCallback);

console.log('已取消内存不足告警事件的监听');
```
