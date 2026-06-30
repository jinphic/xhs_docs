---
title: xhs.offTouchStart
source_id: DO228060
directory_id: DC494779
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 设备 > 触摸 > offTouchStart
---

移除开始触摸事件的监听函数

## 参数

### function listener

onTouchStart 传入的监听函数。不传此参数则移除所有监听函数。

## 示例代码

```
const listener = function (res) { console.log(res) }

xhs.onTouchStart(listener)
xhs.offTouchStart(listener) // 需传入与监听时同一个的函数对象
```
