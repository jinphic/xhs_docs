---
title: xhs.bezierCurveTo
source_id: DO099864
directory_id: DC221438
update_time: 2024-11-13 19:05:32
path: 小红书开放平台 > 小程序 > 开发 > JS API > 画布 > CanvasContext > bezierCurveTo
---

创建三次方贝塞尔曲线路径。


## 参数

| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| cp1x |	Number	|  | 是 | 第一个贝塞尔控制点的 x 坐标 |
| cp1y | Number |  | 是 | 第一个贝塞尔控制点的 y 坐标 |	
| cp2x | Number |  | 是 | 第二个贝塞尔控制点的 x 坐标 |
| cp2y | Number |  | 是 | 第二个贝塞尔控制点的 y 坐标 |
| x | Number |  | 是 | 结束点的 x 坐标 |
| y | Number |  | 是 | 结束点的 y 坐标 |



## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');
        // Draw quadratic curve
        canvasContext.beginPath();
        canvasContext.moveTo(20, 20);
        canvasContext.bezierCurveTo(20, 100, 200, 100, 200, 20);
        canvasContext.setStrokeStyle('black');
        canvasContext.stroke();
        canvasContext.draw();
    }
});

```

```js

Page({
    onLoad() {
        const ctx = xhs.createCanvasContext('myCanvas')
        // Draw points
        ctx.beginPath()
        ctx.arc(20, 20, 2, 0, 2 * Math.PI)
        ctx.setFillStyle('red')
        ctx.fill()

        ctx.beginPath()
        ctx.arc(200, 20, 2, 0, 2 * Math.PI)
        ctx.setFillStyle('lightgreen')
        ctx.fill()

        ctx.beginPath()
        ctx.arc(20, 100, 2, 0, 2 * Math.PI)
        ctx.arc(200, 100, 2, 0, 2 * Math.PI)
        ctx.setFillStyle('blue')
        ctx.fill()

        ctx.setFillStyle('black')
        ctx.setFontSize(12)

        // Draw guides
        ctx.beginPath()
        ctx.moveTo(20, 20)
        ctx.lineTo(20, 100)
        ctx.lineTo(150, 75)

        ctx.moveTo(200, 20)
        ctx.lineTo(200, 100)
        ctx.lineTo(70, 75)
        ctx.setStrokeStyle('#AAAAAA')
        ctx.stroke()

        // Draw quadratic curve
        ctx.beginPath()
        ctx.moveTo(20, 20)
        ctx.bezierCurveTo(20, 100, 200, 100, 200, 20)
        ctx.setStrokeStyle('black')
        ctx.stroke()

        ctx.draw()
    }
});

```
