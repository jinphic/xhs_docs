---
title: xhs.createLinearGradient
source_id: DO342119
directory_id: DC494198
update_time: 2025-12-09 10:58:06
path: 小红书开放平台 > 小组件 > 开发 > JS API > 画布 > CanvasContext > createLinearGradient
---

创建一个线性的渐变颜色。


## 参数

| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| x0 |	Number	|  | 是 | 起点的 x 坐标 |
| y0 |	Number	|  | 是 | 起点的 y 坐标 |
| x1 |	Number	|  | 是 | 终点的 x 坐标 |
| y1 |	Number	|  | 是 | 终点的 y 坐标 |

## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');

        const grd = canvasContext.createLinearGradient(0, 0, 200, 0);
        grd.addColorStop(0, 'blue');
        grd.addColorStop(1, 'red');

        canvasContext.setFillStyle(grd);
        canvasContext.fillRect(30, 30, 150, 80);
        canvasContext.draw();
    }
});

```
