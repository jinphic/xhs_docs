---
title: xhs.closePath
source_id: DO115280
directory_id: DC451792
update_time: 2025-12-09 11:03:19
path: 小红书开放平台 > 小组件 > 开发 > JS API > 画布 > CanvasContext > closePath
---

关闭一个路径。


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
        canvasContext.closePath();
        canvasContext.stroke();
        canvasContext.draw();
    }
});

```
