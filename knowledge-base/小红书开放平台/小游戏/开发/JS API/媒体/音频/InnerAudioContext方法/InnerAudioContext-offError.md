---
title: xhs.InnerAudioContext-offError
source_id: DO427942
directory_id: DC820887
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 媒体 > 音频 > InnerAudioContext方法 > InnerAudioContext-offError
---

移除音频播放错误事件的监听函数

## 参数

### function listener

onError 传入的监听函数。不传此参数则移除所有监听函数。

## 示例代码

```
const listener = function (res) { console.log(res) }

InnerAudioContext.onError(listener)
InnerAudioContext.offError(listener) // 需传入与监听时同一个的函数对象
```
