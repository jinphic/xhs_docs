---
title: xhs.stroke
source_id: DO391293
directory_id: DC788193
update_time: 2025-12-09 11:02:47
path: 小红书开放平台 > 小组件 > 开发 > JS API > 画布 > CanvasContext > stroke
---

画出当前路径的边框。默认颜色为黑色。


## 参数

无

## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');
        canvasContext.moveTo(100, 100);
        canvasContext.lineTo(10, 100);
        canvasContext.lineTo(10, 10);
        canvasContext.stroke();
        canvasContext.draw();
    }
});

```
