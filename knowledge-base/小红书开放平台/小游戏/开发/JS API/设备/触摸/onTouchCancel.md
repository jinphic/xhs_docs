---
title: xhs.onTouchCancel
source_id: DO976873
directory_id: DC664464
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 设备 > 触摸 > onTouchCancel
---

监听触点失效事件

## 参数

### function listener

触点失效事件的监听函数

#### 参数

##### Object res

| 属性 | 类型 | 说明 |
| --- | --- | --- |
| touches | Array.<[Touch](/api/Touch)\> | 当前所有触摸点的列表 |
| changedTouches | Array.<[Touch](/api/Touch)\> | 触发此次事件的触摸点列表 |
| timeStamp | number | 事件触发时的时间戳 |
