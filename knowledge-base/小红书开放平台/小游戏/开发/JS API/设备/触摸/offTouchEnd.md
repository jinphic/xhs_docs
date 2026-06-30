---
title: xhs.offTouchEnd
source_id: DO369566
directory_id: DC719743
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 设备 > 触摸 > offTouchEnd
---

移除触摸结束事件的监听函数

## 参数

### function listener

onTouchEnd 传入的监听函数。不传此参数则移除所有监听函数。

## 示例代码

```
const listener = function (res) { console.log(res) }

xhs.onTouchEnd(listener)
xhs.offTouchEnd(listener) // 需传入与监听时同一个的函数对象
```
