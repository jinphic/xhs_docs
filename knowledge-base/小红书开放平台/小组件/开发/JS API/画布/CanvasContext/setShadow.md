---
title: xhs.setShadow
source_id: DO305376
directory_id: DC148847
update_time: 2025-12-09 10:57:48
path: 小红书开放平台 > 小组件 > 开发 > JS API > 画布 > CanvasContext > setShadow
---

#### 使用顺序：setShadow(offsetX, offsetY, blur, color)。

设置阴影样式。

## 参数

| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| offsetX |	Number	|  | 是 | 阴影相对于形状在水平方向的偏移 |
| offsetY |	Number	|  | 是 | 阴影相对于形状在竖直方向的偏移 |
| blur |	Number	|  | 是 | 阴影的模糊级别，数值越大越模糊，范围：0 ~ 100 |
| color |	Color	|  | 是 | 阴影的颜色 |

## 示例代码

```js

Page({
    onLoad() {
        const canvasContext = xhs.createCanvasContext('myCanvas');
        canvasContext.setFillStyle('blue');
        canvasContext.setShadow(15, 15, 15, 'red');
        // 也可以写为canvasContext.setShadow(15, 15, 15, '#999');
        canvasContext.fillRect(30, 30, 150, 75);
        canvasContext.draw();
    }
});

```
