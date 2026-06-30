---
title: xhs.createCanvasContext
source_id: DO611676
directory_id: DC040179
update_time: 2024-11-13 19:05:31
path: 小红书开放平台 > 小组件 > 开发 > JS API > 画布 > createCanvasContext
---

创建绘图上下文。在 Page 中，推荐使用this.createCanvasContext(canvasId)，因为在使用 xhs.createCanvasContext(canvasId) 进行创建时，并非在执行所在的 Page 对象中使用 canvasId 进行查找，而是在用户当前可视的 Page 中使用 canvasId 进行查找。

## 参数

#### string id
canvas 组件的 id

## 返回值
CanvasContext

```
Page({
    onReady() {
        this.canvasContext = xhs.createCanvasContext('canvas');
        // 创建出画布实例，使用详见 CanvasContext
    }
})
```
