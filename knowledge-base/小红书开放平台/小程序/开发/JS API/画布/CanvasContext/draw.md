---
title: xhs.draw
source_id: DO705675
directory_id: DC468377
update_time: 2024-11-13 19:05:33
path: 小红书开放平台 > 小程序 > 开发 > JS API > 画布 > CanvasContext > draw
---

将之前在绘图上下文中的描述（路径、变形、样式）画到 canvas 中。

## 参数

| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| reserve |	Boolean	| false | 否 | 本次绘制是否接着上一次绘制，即 reserve 参数为 false ，则在本次调用 drawCanvas 绘制之前 native 层应先清空画布再继续绘制；若 reserver 参数为 true ，则保留当前画布上的内容，本次调用 drawCanvas 绘制的内容覆盖在上面 |
| callback | Function |  | 否 | 绘制完成后回调水平倾斜 |	


## 示例代码

```js
Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');
        canvasContext.setFillStyle('blue');
        canvasContext.fillRect(10, 10, 150, 100);
        canvasContext.draw();
        canvasContext.fillRect(30, 30, 150, 100);
        canvasContext.draw();
    }
});
```

```js
Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');
        canvasContext.setFillStyle('blue');
        canvasContext.fillRect(10, 10, 150, 100);
        canvasContext.draw();
        canvasContext.setFillStyle('red');
        canvasContext.fillRect(30, 30, 150, 100);
        canvasContext.draw(true);
    }
});
```
