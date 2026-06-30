---
title: canvas
source_id: DO579495
directory_id: DC767749
update_time: 2025-12-09 15:42:35
path: 小红书开放平台 > 小组件 > 开发 > 组件 > 画布 > canvas
---

## canvas
canvas组件 （3.116.2之后开始支持）

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|canvas-id|string|||canvas 组件的唯一标识符|
|disable-scroll|boolean|false||当在 canvas 中移动时且有绑定手势事件时，禁止屏幕滚动以及下拉刷新|
|bindtouchstart|eventhandle|||手指触摸动作开始|
|bindtouchmove|eventhandle|||手指触摸后移动|
|bindtouchend|eventhandle|||手指触摸动作结束|
|bindtouchcancel|eventhandle|||手指触摸动作被打断，如来电提醒，弹窗|
|bindlongtap|eventhandle|||手指长按 500ms 之后触发，触发了长按事件后进行移动不会触发屏幕的滚动|
|binderror|eventhandle|||当发生错误时触发 error 事件，detail = {errMsg}|


::Banner{title="Bug & Tip"}

1. tip: canvas在基础库3.116.2版本及以后开始支持，请注意使用的基础库版本是否正确
2. tip：同一页面中的 canvas-id 不可重复，如果使用一个已经出现过的 canvas-id，该 canvas 标签对应的画布将被隐藏并不再正常工作
::

### 组件示例

::CodeGroup

```xhsml
  <view class="container">
  <showbox title="基础Canvas">
    <box class="canvas-box">
      <canvas
        id="{{canvasId}}"
        canvas-id="{{canvasId}}"
        disable-scroll="{{disableScroll}}"
        class="canvas"
        bindtouchstart="onTouchStart"
        bindtouchmove="onTouchMove"
        bindtouchend="onTouchEnd"
        bindtouchcancel="onTouchCancel"
        bindlongtap="onLongTap"
        binderror="onCanvasError">
      </canvas>

      <view class="canvas-info">
        <text class="info-text">画笔颜色: {{brushColor}}</text>
        <text class="info-text">画笔大小: {{brushSize}}px</text>
        <text class="info-text">绘制结果: {{drawResult}}</text>
        <text class="info-text">触摸信息: {{touchInfo}}</text>
      </view>
    </box>
  </showbox>

  <showbox title="画笔设置">
    <box class="brush-config">
      <!-- 颜色选择 -->
      <view class="config-row">
        <text class="config-label">颜色:</text>
        <view class="color-palette">
          <view
            class="color-item {{brushColor === '#ff0000' ? 'selected' : ''}}"
            style="background-color: #ff0000"
            data-color="#ff0000"
            bindtap="selectColor">
          </view>
          <view
            class="color-item {{brushColor === '#00ff00' ? 'selected' : ''}}"
            style="background-color: #00ff00"
            data-color="#00ff00"
            bindtap="selectColor">
          </view>
          <view
            class="color-item {{brushColor === '#0000ff' ? 'selected' : ''}}"
            style="background-color: #0000ff"
            data-color="#0000ff"
            bindtap="selectColor">
          </view>
          <view
            class="color-item {{brushColor === '#ffff00' ? 'selected' : ''}}"
            style="background-color: #ffff00"
            data-color="#ffff00"
            bindtap="selectColor">
          </view>
          <view
            class="color-item {{brushColor === '#ff00ff' ? 'selected' : ''}}"
            style="background-color: #ff00ff"
            data-color="#ff00ff"
            bindtap="selectColor">
          </view>
          <view
            class="color-item {{brushColor === '#00ffff' ? 'selected' : ''}}"
            style="background-color: #00ffff"
            data-color="#00ffff"
            bindtap="selectColor">
          </view>
          <view
            class="color-item {{brushColor === '#000000' ? 'selected' : ''}}"
            style="background-color: #000000"
            data-color="#000000"
            bindtap="selectColor">
          </view>
          <view
            class="color-item {{brushColor === '#ffffff' ? 'selected' : ''}}"
            style="background-color: #ffffff; border: 1px solid #ccc;"
            data-color="#ffffff"
            bindtap="selectColor">
          </view>
        </view>
      </view>

      <!-- 画笔大小 -->
      <view class="config-row">
        <text class="config-label">大小:</text>
        <slider
          class="brush-slider"
          min="1"
          max="20"
          value="{{brushSize}}"
          bindchange="changeBrushSize"
          show-value
          activeColor="{{brushColor}}"
        />
      </view>
    </box>
  </showbox>

  <showbox title="Canvas操作">
    <view class="button-group">
      <button class="_ui-button" bindtap="testDraw">🧪 测试绘制</button>
      <button class="_ui-button-transparent" bindtap="redrawSample">重绘示例</button>
      <button class="_ui-button-gray" bindtap="clearCanvas">清空画布</button>
      <button class="_ui-button-transparent-gray" bindtap="toggleDisableScroll">
        {{disableScroll ? '启用' : '禁用'}}滚动
      </button>
    </view>
  </showbox>

  <showbox title="触摸交互说明">
    <box class="instruction-box">
      <view class="instruction-item">
        <text class="instruction-title">• 单击触摸:</text>
        <text class="instruction-desc">显示触摸坐标</text>
      </view>
      <view class="instruction-item">
        <text class="instruction-title">• 拖动触摸:</text>
        <text class="instruction-desc">绘制连续线条轨迹</text>
      </view>
      <view class="instruction-item">
        <text class="instruction-title">• 长按:</text>
        <text class="instruction-desc">绘制大圆点</text>
      </view>
      <view class="instruction-item">
        <text class="instruction-title">• 禁用滚动:</text>
        <text class="instruction-desc">触摸时不会滚动页面</text>
      </view>
    </box>
  </showbox>

  <showbox title="Canvas属性说明">
    <box class="property-box">
      <view class="property-item">
        <text class="property-name">canvas-id:</text>
        <text class="property-desc">Canvas组件的唯一标识符</text>
      </view>
      <view class="property-item">
        <text class="property-name">disable-scroll:</text>
        <text class="property-desc">禁止屏幕滚动和下拉刷新</text>
      </view>
      <view class="property-item">
        <text class="property-name">触摸事件:</text>
        <text class="property-desc">支持touchstart、touchmove、touchend等</text>
      </view>
      <view class="property-item">
        <text class="property-name">错误处理:</text>
        <text class="property-desc">binderror事件处理Canvas错误</text>
      </view>
    </box>
  </showbox>
</view>



```

```css
.container {
  padding: 20rpx;
  background-color: #f5f5f5;
}

.canvas-box {
  display: flex;
  flex-direction: column;
  align-items: center;
  background: white;
  border-radius: 12rpx;
  padding: 20rpx;
}

.canvas {
  width: 600rpx;
  height: 600rpx;
  border: 2rpx solid #e0e0e0;
  border-radius: 8rpx;
  background: white;
  margin-bottom: 20rpx;
}

.canvas-info {
  width: 100%;
  background: #f8f9fa;
  border-radius: 8rpx;
  padding: 15rpx;
}

.info-text {
  display: block;
  font-size: 28rpx;
  color: #666;
  margin-bottom: 8rpx;
  line-height: 1.4;
}

.info-text:last-child {
  margin-bottom: 0;
}

/* 画笔配置样式 */
.brush-config {
  background: white;
  border-radius: 12rpx;
  padding: 20rpx;
}

.config-row {
  display: flex;
  align-items: center;
  margin-bottom: 20rpx;
  min-height: 60rpx;
}

.config-row:last-child {
  margin-bottom: 0;
}

.config-label {
  font-size: 28rpx;
  color: #333;
  font-weight: 500;
  min-width: 80rpx;
  margin-right: 20rpx;
}

.color-palette {
  display: flex;
  flex-wrap: wrap;
  gap: 15rpx;
  flex: 1;
}

.color-item {
  width: 50rpx;
  height: 50rpx;
  border-radius: 50%;
  border: 3rpx solid transparent;
  cursor: pointer;
  transition: all 0.3s;
}

.color-item.selected {
  border-color: #333;
  transform: scale(1.1);
  box-shadow: 0 0 10rpx rgba(0,0,0,0.3);
}

.brush-slider {
  flex: 1;
  margin: 0 20rpx;
}

.button-group {
  display: flex;
  flex-wrap: wrap;
  gap: 20rpx;
  justify-content: center;
  padding: 24rpx;
}

.button-group button {
  min-width: 300rpx;
}

.instruction-box,
.property-box {
  background: white;
  border-radius: 12rpx;
  padding: 20rpx;
}

.instruction-item,
.property-item {
  display: flex;
  margin-bottom: 15rpx;
  align-items: flex-start;
}

.instruction-item:last-child,
.property-item:last-child {
  margin-bottom: 0;
}

.instruction-title,
.property-name {
  font-size: 28rpx;
  color: #333;
  font-weight: 500;
  min-width: 160rpx;
  margin-right: 10rpx;
}

.instruction-desc,
.property-desc {
  font-size: 28rpx;
  color: #666;
  flex: 1;
  line-height: 1.4;
}

/* 按钮样式覆盖 */
._ui-button,
._ui-button-transparent,
._ui-button-gray,
._ui-button-transparent-gray {
  font-size: 28rpx !important;
  border-radius: 8rpx !important;
}
```

```json
{
    "navigationBarTitleText": "画布",
    "usingComponents": {
        "showbox": "../../common/component/showbox/index",
        "box": "../../common/component/container/index"
    },
    "skeleton": {
      "path": "./canvas.skeleton.xhsml",
      "options": {
          "background": "#eee",
          "animation": "shine"
      }
    }
}
```

::
