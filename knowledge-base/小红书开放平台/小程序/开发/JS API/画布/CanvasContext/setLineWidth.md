---
title: xhs.setLineWidth
source_id: DO490898
directory_id: DC526321
update_time: 2025-12-09 10:59:10
path: 小红书开放平台 > 小程序 > 开发 > JS API > 画布 > CanvasContext > setLineWidth
---

设置线条的宽度。

## 参数

Number lineWidth

### lineWidth 参数说明

| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| lineWidth |	Number	|  | 是 | 线条的宽度（单位：px ）|

## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');
        canvasContext.beginPath();
        canvasContext.moveTo(30, 10);
        canvasContext.lineTo(200, 10);
        canvasContext.stroke();

        canvasContext.beginPath();
        canvasContext.setLineWidth(5);
        canvasContext.moveTo(50, 30);
        canvasContext.lineTo(200, 30);
        canvasContext.stroke();

        canvasContext.beginPath();
        canvasContext.setLineWidth(10);
        canvasContext.moveTo(70, 50);
        canvasContext.lineTo(200, 50);
        canvasContext.stroke();

        canvasContext.beginPath();
        canvasContext.setLineWidth(15);
        canvasContext.moveTo(90, 70);
        canvasContext.lineTo(200, 70);
        canvasContext.stroke();

        canvasContext.draw();
    }
});

```
