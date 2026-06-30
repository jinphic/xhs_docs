---
title: xhs.createCircularGradient
source_id: DO244398
directory_id: DC408215
update_time: 2025-12-09 10:58:27
path: 小红书开放平台 > 小组件 > 开发 > JS API > 画布 > CanvasContext > createCircularGradient
---

创建一个圆形的渐变颜色。


## 参数

| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| x |	Number	|  | 是 | 圆心的 x 坐标|
| y |	Number	|  | 是 | 圆心的 y 坐标 |
| z |	Number	|  | 是 | 圆的半径 |

## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');

        // Create circular gradient
        const grd = canvasContext.createCircularGradient(75, 50, 50);
        grd.addColorStop(0, 'red');
        grd.addColorStop(1, 'blue');

        // Fill with gradient
        canvasContext.setFillStyle(grd);
        canvasContext.fillRect(30, 30, 150, 80);
        canvasContext.draw();
    }
});

```
