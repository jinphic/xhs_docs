---
title: xhs.createInnerAudioContext
source_id: DO886394
directory_id: DC806216
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 媒体 > 音频 > createInnerAudioContext
---

创建内部 audio 上下文 [InnerAudioContext](/api/InnerAudioContext) 对象。

## 返回值

### [InnerAudioContext](/api/InnerAudioContext)

## 示例代码

```
const innerAudioContext = xhs.createInnerAudioContext()
innerAudioContext.src = 'http://ws.stream.qqmusic.qq.com/M500001VfvsJ21xFqb.mp3?guid=ffffffff82def4af4b12b3cd9337d5e7&uin=346897220&vkey=6292F51E1E384E061FF02C31F716658E5C81F5594D561F2E88B854E81CAAB7806D5E4F103E55D33C16F3FAC506D1AB172DE8600B37E43FAD&fromtag=46'

innerAudioContext.play() // 播放

innerAudioContext.pause() // 暂停

innerAudioContext.stop() // 停止
```
