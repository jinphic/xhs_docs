---
title: xhs.setLineDashOffset
source_id: DO906208
directory_id: DC864596
update_time: 2024-11-13 19:05:32
path: 小红书开放平台 > 小组件 > 开发 > JS API > 画布 > CanvasContext > setLineDashOffset
---

设置虚线偏移量的属性。


## 参数

| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| value |	Number	|  | 是 | 偏移量，初始值为 0 |


## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');

        canvasContext.beginPath();
        canvasContext.setLineDashOffset(400);
        canvasContext.moveTo(10, 20);
        canvasContext.lineTo(100, 20);
        canvasContext.setLineDash([10, 20], 5);
        canvasContext.moveTo(10, 100);
        canvasContext.lineTo(100, 100);
        canvasContext.closePath();
        canvasContext.stroke();
        canvasContext.draw();
    }
});


```
