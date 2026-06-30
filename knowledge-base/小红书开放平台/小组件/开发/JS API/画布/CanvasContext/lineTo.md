---
title: xhs.lineTo
source_id: DO519339
directory_id: DC330102
update_time: 2025-12-09 11:04:27
path: 小红书开放平台 > 小组件 > 开发 > JS API > 画布 > CanvasContext > lineTo
---

lineTo 方法增加一个新点，然后创建一条从上次指定点到目标点的线。


## 参数

| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| x |	Number	|  | 是 | 目标位置的 x 坐标 |
| y |	Number	|  | 是 | 目标位置的 y 坐标 |

## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');
        canvasContext.moveTo(10, 10);
        canvasContext.rect(10, 10, 100, 50);
        canvasContext.lineTo(110, 60);
        canvasContext.stroke();
        canvasContext.draw();
    }
});

```

```js

Page({
    onLoad() {
        const canvasContext = swan.createCanvasContext('myCanvas');
        canvasContext.moveTo(20, 20);
        canvasContext.lineTo(20, 100);
        canvasContext.lineTo(70, 100);
        canvasContext.stroke();
        canvasContext.draw();
    }
});

```
