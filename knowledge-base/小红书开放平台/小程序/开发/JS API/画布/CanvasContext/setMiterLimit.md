---
title: xhs.setMiterLimit
source_id: DO244126
directory_id: DC348241
update_time: 2025-12-09 11:00:54
path: 小红书开放平台 > 小程序 > 开发 > JS API > 画布 > CanvasContext > setMiterLimit
---

设置最大斜接长度，斜接长度指的是在两条线交汇处内角和外角之间的距离。当 setLineJoin() 为 miter 时，该设置才有效。超过最大倾斜长度的，连接处将以 lineJoin 为 bevel 来显示。

## 参数

Number miterLimit

### miterLimit 参数说明

| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| miterLimit |	Number	|  | 是 | 最大斜接长度 |

## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');
        canvasContext.beginPath();
        canvasContext.setLineWidth(10);
        canvasContext.setLineJoin('miter');
        canvasContext.setMiterLimit(1);
        canvasContext.moveTo(10, 10);
        canvasContext.lineTo(100, 50);
        canvasContext.lineTo(10, 90);
        canvasContext.stroke();

        canvasContext.beginPath();
        canvasContext.setLineWidth(10);
        canvasContext.setLineJoin('miter');
        canvasContext.setMiterLimit(2);
        canvasContext.moveTo(50, 10);
        canvasContext.lineTo(140, 50);
        canvasContext.lineTo(50, 90);
        canvasContext.stroke();

        canvasContext.beginPath();
        canvasContext.setLineWidth(10);
        canvasContext.setLineJoin('miter');
        canvasContext.setMiterLimit(3);
        canvasContext.moveTo(90, 10);
        canvasContext.lineTo(180, 50);
        canvasContext.lineTo(90, 90);
        canvasContext.stroke();

        canvasContext.beginPath();
        canvasContext.setLineWidth(10);
        canvasContext.setLineJoin('miter');
        canvasContext.setMiterLimit(4);
        canvasContext.moveTo(130, 10);
        canvasContext.lineTo(220, 50);
        canvasContext.lineTo(130, 90);
        canvasContext.stroke();

        canvasContext.draw();
    }
});

```
