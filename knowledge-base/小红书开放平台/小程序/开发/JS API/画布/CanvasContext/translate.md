---
title: xhs.translate
source_id: DO200764
directory_id: DC252926
update_time: 2024-11-13 19:05:32
path: 小红书开放平台 > 小程序 > 开发 > JS API > 画布 > CanvasContext > translate
---

对当前坐标系的原点(0, 0)进行变换，默认的坐标系原点为页面左上角


## 参数


| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| x |	Number	|  | 是 | 水平坐标偏移量 |
| y |	Number	|  | 是 | 竖直坐标偏移量  |


## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');

        canvasContext.strokeRect(10, 10, 150, 100);
        canvasContext.translate(20, 20);
        canvasContext.strokeRect(10, 10, 150, 100);
        canvasContext.translate(20, 20);
        canvasContext.strokeRect(10, 10, 150, 100);

        canvasContext.draw();
    }
});

```
