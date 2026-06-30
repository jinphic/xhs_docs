---
title: movable-area
source_id: DO611371
directory_id: DC699060
update_time: 2025-12-09 14:53:47
path: 小红书开放平台 > 小组件 > 开发 > 组件 > 视图容器 > movable-area
---

## movable-area
movable-view的可移动区域。

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|scale-area|boolean|false||当里面的movable-view设置为支持双指缩放时，设置此值可将缩放手势生效区域修改为整个movable-area|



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
