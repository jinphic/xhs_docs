---
title: xhs.clearRect
source_id: DO951364
directory_id: DC401740
update_time: 2025-12-09 11:02:06
path: 小红书开放平台 > 小组件 > 开发 > JS API > 画布 > CanvasContext > clearRect
---

清除画布上在该矩形区域内的内容。

## 参数

| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| x |	Number	|  | 是 | 矩形路径左上角的 x 坐标|
| y |	Number	|  | 是 | 矩形路径左上角的 y 坐标 |
| width |	Number	|  | 是 | 矩形路径的宽度|
| height |	Number	|  | 是 | 矩形路径的高度|

## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');
        canvasContext.setFillStyle('blue');
        canvasContext.fillRect(0, 0, 250, 150);
        canvasContext.clearRect(20, 20, 150, 75);
        canvasContext.draw();
    }
});

```
