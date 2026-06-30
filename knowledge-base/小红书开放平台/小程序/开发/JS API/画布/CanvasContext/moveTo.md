---
title: xhs.moveTo
source_id: DO352571
directory_id: DC147482
update_time: 2025-12-09 11:04:10
path: 小红书开放平台 > 小程序 > 开发 > JS API > 画布 > CanvasContext > moveTo
---

把路径移动到画布中的指定点，不创建线条。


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
        canvasContext.lineTo(100, 10);
        canvasContext.moveTo(10, 100);
        canvasContext.lineTo(100, 100);
        canvasContext.stroke();
        canvasContext.draw();
    }
});

```
