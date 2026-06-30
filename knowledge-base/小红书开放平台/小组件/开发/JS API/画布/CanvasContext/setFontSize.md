---
title: xhs.setFontSize
source_id: DO299198
directory_id: DC047931
update_time: 2024-11-13 19:05:32
path: 小红书开放平台 > 小组件 > 开发 > JS API > 画布 > CanvasContext > setFontSize
---

设置字体的字号。



## 参数

Number fontSize



| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| fontSize |  Number	|  | 是 | 字体的字号 |


## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');
        canvasContext.setFontSize(20);
        canvasContext.fillText('20', 20, 20);
        canvasContext.setFontSize(30);
        canvasContext.fillText('30', 40, 40);
        canvasContext.setFontSize(40);
        canvasContext.fillText('40', 60, 60);
        canvasContext.setFontSize(50);
        canvasContext.fillText('50', 90, 90);
        canvasContext.draw();
    }
});


```
