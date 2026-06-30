---
title: xhs.save
source_id: DO847797
directory_id: DC702331
update_time: 2024-11-13 19:05:32
path: 小红书开放平台 > 小程序 > 开发 > JS API > 画布 > CanvasContext > save
---

保存当前的绘图上下文。


## 参数

无


## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');
        // 保存默认填图样式
        canvasContext.setFillStyle('red');
        canvasContext.save();
        canvasContext.setFillStyle('blue');
        canvasContext.fillRect(10, 10, 150, 100);

        // 恢复之前保存的状态
        canvasContext.restore();
        canvasContext.fillRect(50, 50, 150, 100);

        canvasContext.draw();
    }
});


```
