---
title: xhs.setStrokeStyle
source_id: DO262932
directory_id: DC069660
update_time: 2024-11-13 19:05:32
path: 小红书开放平台 > 小组件 > 开发 > JS API > 画布 > CanvasContext > setStrokeStyle
---

设置边框颜色。


## 参数
Color color



## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = this.createCanvasContext('myCanvas');
        canvasContext.setStrokeStyle('blue');
        canvasContext.strokeRect(30, 30, 150, 75);
        canvasContext.draw();
    }
});

```
