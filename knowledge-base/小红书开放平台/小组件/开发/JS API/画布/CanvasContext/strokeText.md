---
title: xhs.strokeText
source_id: DO515599
directory_id: DC103478
update_time: 2024-11-13 19:05:32
path: 小红书开放平台 > 小组件 > 开发 > JS API > 画布 > CanvasContext > strokeText
---

给定的(x, y)位置绘制文本描边的方法。


## 参数

| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| text |	Number	|  | 是 | 要绘制的文本 |
| x |	Number	|  | 是 | 文本起始点的x轴坐标 |
| y |	Number	|  | 是 | 文本起始点的y轴坐标|
| maxWidth |	Number	|  | 是 | 需要绘制的最大宽度，可选 |

## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');
        canvasContext.setFontSize(50);
        canvasContext.fillText('50', 90, 90);
        canvasContext.strokeText('默认字样', 50, 50);
        canvasContext.draw();
    }
});


```
