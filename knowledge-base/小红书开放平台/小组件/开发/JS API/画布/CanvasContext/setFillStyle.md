---
title: xhs.setFillStyle
source_id: DO272695
directory_id: DC109347
update_time: 2024-11-13 19:05:32
path: 小红书开放平台 > 小组件 > 开发 > JS API > 画布 > CanvasContext > setFillStyle
---

设置填充色。

## 参数

Color color


## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = this.createCanvasContext('myCanvas');
        canvasContext.setFillStyle('blue');
        canvasContext.fillRect(0, 0, 50, 50);
        // 使用十六进制函数
        canvasContext.setFillStyle('#ffff00');
        canvasContext.fillRect(70, 0, 50, 50);
        // 使用 rgba()函数
        canvasContext.setFillStyle('rgba(255,255,0, 0.3)');
        canvasContext.fillRect(140, 0, 50, 50);
        canvasContext.draw();
    }
});

```
