---
title: movable-view
source_id: DO032418
directory_id: DC813353
update_time: 2025-12-09 14:56:23
path: 小红书开放平台 > 小程序 > 开发 > 组件 > 视图容器 > movable-view
---

## movable-view
可移动的视图容器，在页面中可以拖拽滑动。movable-view必须在 movable-area 组件中，并且必须是直接子节点，否则不能移动

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|direction|string|none||movable-view的移动方向，属性值有all、vertical、horizontal、none|
|inertia|boolean|false||movable-view是否带有惯性|
|out-of-bounds|boolean|false||超过可移动区域后，movable-view是否还可以移动|
|x|number,string|||定义x轴方向的偏移，如果x的值不在可移动范围内，会自动移动到可移动范围；改变x的值会触发动画；单位支持px（默认）|
|y|number,string|||定义y轴方向的偏移，如果y的值不在可移动范围内，会自动移动到可移动范围；改变y的值会触发动画；单位支持px（默认）|
|damping|number|20||阻尼系数，用于控制x或y改变时的动画和过界回弹的动画，值越大移动越快|
|friction|number|2||摩擦系数，用于控制惯性滑动的动画，值越大摩擦力越大，滑动越快停止；必须大于0，否则会被设置成默认值|
|disabled|boolean|false||是否禁用|
|scale|boolean|false||是否支持双指缩放，默认缩放手势生效区域是在movable-view内|
|scale-min|number|0.5||定义缩放倍数最小值|
|scale-max|number|10||定义缩放倍数最大值|
|scale-value|number|1||定义缩放倍数，取值范围为 0.5 - 10|
|animation|boolean|true||是否使用动画|
|bindchange|eventhandle|||拖动过程中触发的事件，event.detail = {x, y, source}, 其中 source 表示产生移动的原因，值可为 touch（拖动）|
|bindscale|eventhandle|||缩放过程中触发的事件，event.detail = {x, y, scale}，x和y字段在2.1.0之后支持|
|htouchmove|eventhandle|||初次手指触摸后移动为横向的移动时触发，如果catch此事件，则意味着touchmove事件也被catch|
|vtouchmove|eventhandle|||初次手指触摸后移动为纵向的移动时触发，如果catch此事件，则意味着touchmove事件也被catch|



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/b150663cb2c0299bc55e2c8044ba858537f88d85/xhsdiscoverminiapp63e30be6f5674e00017a4576component-casemovable-areamovable-area.png" width="200" height="200">

### 组件示例

::CodeGroup

``` xhsml
  <view class="container">

    <showbox title="movable-view区域小于movable-area">
      <box>
        <movable-area>
            <movable-view x="{{x1}}" y="{{y1}}" damping="20" disabled="false" direction="all">text</movable-view>
        </movable-area>
        <button bindtap="move" class="_ui-button _mt8" hover-class="_ui-button-hover">点击移动到 (50px, 50px)</button>
      </box>
    </showbox>

    <showbox title="movable-view区域大于movable-area">
      <box>
        <movable-area>
            <movable-view x="{{x}}" y="{{y}}" class="bigger-area" direction="all">text</movable-view>
        </movable-area>
      </box>
    </showbox>

    <showbox title="只可以横向移动">
      <box>
        <movable-area htouchmove>
            <movable-view x="{{x}}" y="{{y}}" direction="horizontal">text</movable-view>
        </movable-area>
      </box>
    </showbox>

    <showbox title="只可以纵向移动">
      <box>
        <movable-area vtouchmove>
            <movable-view x="{{x}}" y="{{y}}" direction="vertical">text</movable-view>
        </movable-area>
      </box>
    </showbox>

    <showbox title="可超出边界">
      <box>
        <movable-area>
            <movable-view x="{{x}}" y="{{y}}" direction="all" out-of-bounds>text</movable-view>
        </movable-area>
      </box>
    </showbox>

    <showbox title="带有惯性">
      <box>
        <movable-area>
            <movable-view x="{{x}}" y="{{y}}" direction="all" inertia friction="1">text</movable-view>
        </movable-area>
      </box>
    </showbox>


    <showbox title="可放缩">
      <box>
        <movable-area scale-area="true">
            <movable-view
                x="{{x}}"
                y="{{y}}"
                scale
                scale-min="0.5"
                scale-max="4"
                scale-value="{{scale}}"
                direction="all"
                animation="false"
                bindchange="onChange"
                bindscale="onScale">
               text
            </movable-view>
        </movable-area>

        <button bind:tap="scale" class="_ui-button _mt8" hover-class="_ui-button-hover" type="warn">点击放大3倍</button>
      </box>
    </showbox>
</view>
```

```css
movable-area {
  width: 100%;
  height: 218px;
  background-color: #fff;
  overflow: hidden;
  margin: 0;
  border: 1px solid #ddd;
}

movable-view {
  background-color: rgba(255, 36, 65);
  color: #fff;
  border-radius: 5px;
  display: flex;
  align-items: center;
  justify-content: center;
  width: 46px;
  height: 46px;
}

.bigger-area {
  width: 480px;
  height: 280px;
}

.move-button {
  margin: 20px;
  height: 40px;
}
```

```js
Page({
  data: {
    x: 0,
    y: 0,
    x1: 30,
    y1: 30,
  },
  move() {
    this.setData({
      x1: 50,
      y1: 50,
    });
  },
  scale() {
    this.setData({
      scale: 3,
    });
  },
  onChange(e) {
    console.log(e.detail);
  },
  onScale(e) {
    console.log(e.detail);
  },
});
```

```json
{
  "navigationBarTitleText": "可移动视图区域",
  "usingComponents": {
    "showbox": "../../common/component/showbox/index",
    "box": "../../common/component/container/index"
}
}
```

::
