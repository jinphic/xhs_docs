---
title: xhs.scale
source_id: DO309856
directory_id: DC306987
update_time: 2024-11-13 19:05:32
path: 小红书开放平台 > 小程序 > 开发 > JS API > 画布 > CanvasContext > scale
---

在调用scale方法后，之后创建的路径其横纵坐标会被缩放。多次调用scale，倍数会相乘。


## 参数

Number rotate

| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| scaleWidth |	Number	|  | 是 | 横坐标缩放的倍数（ 1 = 100% ， 0.5 = 50% ， 2 = 200% ） |
| scaleHeigh |	Number	|  | 是 | 纵坐标轴缩放的倍数（ 1 = 100% ， 0.5 = 50% ， 2 = 200% ） |

## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');
        canvasContext.strokeRect(10, 10, 25, 15);
        canvasContext.scale(2, 2);
        canvasContext.strokeRect(10, 10, 25, 15);
        canvasContext.scale(2, 2);
        canvasContext.strokeRect(10, 10, 25, 15);
        canvasContext.draw();
    }
});


```
