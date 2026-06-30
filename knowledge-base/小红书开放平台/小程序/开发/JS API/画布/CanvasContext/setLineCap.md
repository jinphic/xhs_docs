---
title: xhs.setLineCap
source_id: DO033553
directory_id: DC649549
update_time: 2025-12-09 10:59:52
path: 小红书开放平台 > 小程序 > 开发 > JS API > 画布 > CanvasContext > setLineCap
---

设置线条的端点样式。


## 参数

String lineCap

### lineCap 参数说明
| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| lineCap |	String	|  | 是 | 线条的结束端点样式 |

### lineCap 的合法值

| 属性 | 类型 |
| ----- | ----- |
| butt | 向线条的每个末端添加平直的边缘 |
| round | 向线条的每个末端添加圆形线帽 |
| square | 向线条的每个末端添加正方形线帽 |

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
        canvasContext.setLineCap('butt');
        canvasContext.setLineWidth(10);
        canvasContext.moveTo(50, 30);
        canvasContext.lineTo(200, 30);
        canvasContext.stroke();

        canvasContext.beginPath();
        canvasContext.setLineCap('round');
        canvasContext.setLineWidth(10);
        canvasContext.moveTo(70, 50);
        canvasContext.lineTo(200, 50);
        canvasContext.stroke();

        canvasContext.beginPath();
        canvasContext.setLineCap('square');
        canvasContext.setLineWidth(10);
        canvasContext.moveTo(90, 70);
        canvasContext.lineTo(200, 70);
        canvasContext.stroke();

        canvasContext.draw();
    }
});

```
