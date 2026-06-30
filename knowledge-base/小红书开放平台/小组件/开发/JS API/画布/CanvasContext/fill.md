---
title: xhs.fill
source_id: DO095383
directory_id: DC084221
update_time: 2025-12-09 11:02:31
path: 小红书开放平台 > 小组件 > 开发 > JS API > 画布 > CanvasContext > fill
---

对当前路径中的内容进行填充。默认的填充色为黑色。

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
        canvasContext.fill();
        canvasContext.draw();
    }
});


```
