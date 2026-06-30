---
title: xhs.createVideoContext
source_id: DO431596
directory_id: DC123235
update_time: 2025-04-10 16:17:36
path: 小红书开放平台 > 小组件 > 开发 > JS API > 媒体 > 视频 > createVideoContext
---

> 创建 video 上下文 VideoContext 对象。建议使用 xhs.createSelectorQuery 获取 context 对象。

## 参数
string videoId
video 组件的 id

Object this
在自定义组件下，当前组件实例的this，以操作组件内 map 组件

## 返回值
VideoContext

## 实例代码
``` js
// 创建 video 上下文对象
const videoContext = xhs.createVideoContext('myVideo'); // 'myVideo' 是 video 组件的 id
```
