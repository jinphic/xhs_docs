---
title: xhs.InnerAudioContext-offSeeking
source_id: DO212843
directory_id: DC552315
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 媒体 > 音频 > InnerAudioContext方法 > InnerAudioContext-offSeeking
---

移除音频进行跳转操作的事件的监听函数

## 参数

### function listener

onSeeking 传入的监听函数。不传此参数则移除所有监听函数。

## 示例代码

```
const listener = function (res) { console.log(res) }

InnerAudioContext.onSeeking(listener)
InnerAudioContext.offSeeking(listener) // 需传入与监听时同一个的函数对象
```
