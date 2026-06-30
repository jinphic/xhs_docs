---
title: xhs.InnerAudioContext-offSeeked
source_id: DO888186
directory_id: DC006882
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 媒体 > 音频 > InnerAudioContext方法 > InnerAudioContext-offSeeked
---

移除音频完成跳转操作的事件的监听函数

## 参数

### function listener

onSeeked 传入的监听函数。不传此参数则移除所有监听函数。

## 示例代码

```
const listener = function (res) { console.log(res) }

InnerAudioContext.onSeeked(listener)
InnerAudioContext.offSeeked(listener) // 需传入与监听时同一个的函数对象
```
