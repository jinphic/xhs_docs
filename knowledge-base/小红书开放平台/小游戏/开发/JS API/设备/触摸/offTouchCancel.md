---
title: xhs.offTouchCancel
source_id: DO755799
directory_id: DC346120
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 设备 > 触摸 > offTouchCancel
---

移除触点失效事件的监听函数

## 参数

### function listener

onTouchCancel 传入的监听函数。不传此参数则移除所有监听函数。

## 示例代码

```
const listener = function (res) { console.log(res) }

xhs.onTouchCancel(listener)
xhs.offTouchCancel(listener) // 需传入与监听时同一个的函数对象
```
