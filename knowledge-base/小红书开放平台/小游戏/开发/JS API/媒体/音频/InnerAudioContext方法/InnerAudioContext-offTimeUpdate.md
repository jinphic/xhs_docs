---
title: xhs.InnerAudioContext-offTimeUpdate
source_id: DO839263
directory_id: DC681983
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 媒体 > 音频 > InnerAudioContext方法 > InnerAudioContext-offTimeUpdate
---

移除音频播放进度更新事件的监听函数

## 参数

### function listener

onTimeUpdate 传入的监听函数。不传此参数则移除所有监听函数。

## 示例代码

```
const listener = function (res) { console.log(res) }

InnerAudioContext.onTimeUpdate(listener)
InnerAudioContext.offTimeUpdate(listener) // 需传入与监听时同一个的函数对象
```
