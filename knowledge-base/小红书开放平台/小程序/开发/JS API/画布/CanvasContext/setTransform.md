---
title: xhs.setTransform
source_id: DO908445
directory_id: DC090500
update_time: 2024-11-13 19:05:33
path: 小红书开放平台 > 小程序 > 开发 > JS API > 画布 > CanvasContext > setTransform
---

使用矩阵重新设置（覆盖）当前变换的方法

## 参数

| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
| ----- | ----- | ----- | ----- | ----- | ----- |
| scaleX |	Number	|  | 是 | 水平缩放 |
| skewX | Number |  | 是 | 水平倾斜 |	
| skewY | Number |  | 是 | 垂直倾斜 |
| scaleY | Number |  | 是 | 垂直缩放 |
| translateX | Number |  | 是 | 水平移动 |
| translateY | Number |  | 是 | 垂直移动 |


## 示例代码

```js
Page({
    onLoad() {
        const canvasContext = this.createCanvasContext('myCanvas');
        canvasContext.setFillStyle('blue');
        canvasContext.fillRect(30, 30, 150, 75);
        canvasContext.setTransform(1, 0.5, -0.5, 1, 30, 10);
        canvasContext.setFillStyle('red');
        canvasContext.fillRect(30, 30, 150, 75);
        canvasContext.setTransform(1, 0.5, -0.5, 1, 30, 10);
        // 此方法与transform()方法的唯一区别是setTransform()方法会重置前面的矩阵，然后再绘制出一个新的矩阵；transform()方法则不会重置前面的矩阵，而是在前面的基础上继续进行缩放、位移或者旋转。
        canvasContext.draw();    
    }
});
```
