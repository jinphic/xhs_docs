---
title: xhs.setTextAlign
source_id: DO074112
directory_id: DC321145
update_time: 2024-11-13 19:05:32
path: 小红书开放平台 > 小组件 > 开发 > JS API > 画布 > CanvasContext > setTextAlign
---

用于设置文字的对齐。



## 参数

Number alpha



| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| align |	String	|  | 是 | 有效值 'left' 、 'center' 、 'right' |


## 示例代码

```js

Page({
    onLoad() {
       const canvasContext = xhs.createCanvasContext('myCanvas');

        canvasContext.setStrokeStyle('red');
        canvasContext.moveTo(150, 20);
        canvasContext.lineTo(150, 170);
        canvasContext.stroke();

        canvasContext.setFontSize(15);
        canvasContext.setTextAlign('left');
        canvasContext.fillText('textAlign=left', 150, 60);

        canvasContext.setTextAlign('center');
        canvasContext.fillText('textAlign=center', 150, 80);

        canvasContext.setTextAlign('right');
        canvasContext.fillText('textAlign=right', 150, 100);

        canvasContext.draw();
    }
});


```
