---
title: xhs.beginPath
source_id: DO156059
directory_id: DC689802
update_time: 2025-12-09 11:03:02
path: 小红书开放平台 > 小程序 > 开发 > JS API > 画布 > CanvasContext > beginPath
---

开始创建一个路径，需要调用 fill 或者 stroke 才会使用路径进行填充或描边。


## 参数

无

## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');
        canvasContext.beginPath();
        canvasContext.setLineWidth(5);
        canvasContext.setStrokeStyle('blue');
        canvasContext.moveTo(0, 75);
        canvasContext.lineTo(250, 75);
        canvasContext.stroke();

        canvasContext.beginPath();
        canvasContext.setStrokeStyle('red');
        canvasContext.moveTo(50, 0);
        canvasContext.lineTo(150, 130);
        canvasContext.stroke();
        canvasContext.draw();
    }
});

```
