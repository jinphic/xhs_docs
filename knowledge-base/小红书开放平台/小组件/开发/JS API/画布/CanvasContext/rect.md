---
title: xhs.rect
source_id: DO752889
directory_id: DC776677
update_time: 2025-12-09 11:01:15
path: 小红书开放平台 > 小组件 > 开发 > JS API > 画布 > CanvasContext > rect
---

创建一个矩形。


## 参数
| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| x |	Number	|  | 是 | 矩形路径左上角的 x 坐标 |
| y |	Number	|  | 是 | 矩形路径左上角的 y 坐标 |
| width |	Number	|  | 是 | 矩形路径的宽度 |
| height |	Number	|  | 是 | 矩形路径的高度 |

## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');
        canvasContext.rect(30, 30, 150, 75);
        canvasContext.stroke();
        canvasContext.draw();
    }
});

```
