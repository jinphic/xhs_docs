---
title: xhs.fillText
source_id: DO827495
directory_id: DC639716
update_time: 2024-11-13 19:05:32
path: 小红书开放平台 > 小组件 > 开发 > JS API > 画布 > CanvasContext > fillText
---

在画布上绘制被填充的文本。



## 参数

Number alpha



| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| text |	String	|  | 是 | 在画布输出的文本 |
| x |	Number	|  | 是 | 绘制文本的左上角 x 坐标位置 |
| y |	Number	|  | 是 | 绘制文本的左上角 y 坐标位置 |


## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');

        canvasContext.setFontSize(20);
        canvasContext.fillText('Hello', 20, 20);
        canvasContext.fillText('World', 100, 100);

        canvasContext.draw();
    }
});


```
