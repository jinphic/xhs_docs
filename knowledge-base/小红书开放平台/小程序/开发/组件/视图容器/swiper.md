---
title: swiper
source_id: DO523310
directory_id: DC451839
update_time: 2025-12-09 15:41:02
path: 小红书开放平台 > 小程序 > 开发 > 组件 > 视图容器 > swiper
---

## swiper
滑块视图容器。其中只可放置swiper-item组件，否则会导致未定义的行为。

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|indicator-dots|boolean|false||是否显示面板指示点|
|indicator-color|string|rgba(0, 0, 0, .3)||指示点颜色|
|indicator-active-color|string|#000000||当前选中的指示点颜色|
|autoplay|boolean|false||是否自动切换|
|current|number|0||当前所在滑块的 index|
|interval|number|5000||自动切换时间间隔|
|duration|number|500||滑动动画时长|
|circular|boolean|false||是否采用衔接滑动|
|vertical|boolean|false||滑动方向是否为纵向|
|previous-margin|string|0px||前边距，可用于露出前一项的一小部分，接受 px 和 rpx 值|
|next-margin|string|0px||后边距，可用于露出后一项的一小部分，接受 px 和 rpx 值|
|bindchange|eventhandle|||current 改变时会触发 change 事件，event.detail = {current, source}|



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/6f274994128d1bb4950b9ef86ec01689adbc3b73/xhsdiscoverminiapp63e30be6f5674e00017a4576component-caseswiperswiper.png" width="200" height="200">

### 组件示例

<img src="https://picasso-static.xiaohongshu.com/fe-platform/c1be932176161f64bda849e9c10227b2defe5b59.jpg" width="411">

::CodeGroup

```xhsml
  <view class="container">
  <showbox title="基础展示">
    <swiper
      indicator-dots="{{indicatorDots}}"
      autoplay="{{autoplay}}"
      current="{{current}}"
      vertical="{{vertical}}"
      interval="{{interval}}"
      duration="{{duration}}"
      circular="{{circular}}"
      indicator-color="{{indicatorColor}}"
      indicator-active-color="{{indicatorActiveColor}}"
      previous-margin="10px"
      next-margin="10px"
      bindchange="onChange"
    >
      <block xhs:for="{{background}}" xhs:key="*this">
        <swiper-item>
          <view class="swiper-item {{item}}">{{item}}</view>
        </swiper-item>
      </block>
    </swiper>
  </showbox>

  <showbox title="可控制swiper">
    <swiper
      indicator-dots="{{indicatorDots}}"
      autoplay="{{autoplay}}"
      current="{{current}}"
      vertical="{{vertical}}"
      interval="{{interval}}"
      duration="{{duration}}"
      circular="{{circular}}"
      indicator-color="{{indicatorColor}}"
      indicator-active-color="{{indicatorActiveColor}}"
      previous-margin="10px"
      next-margin="10px"
      bindchange="onChange"
    >
      <block xhs:for="{{background}}" xhs:key="*this">
        <swiper-item>
          <view class="swiper-item {{item}}">{{item}}</view>
        </swiper-item>
      </block>
    </swiper>
    <view class="control-container">
      <view class="control-line split-line-bottom">
        <view class="control-line-text">指示点</view>
        <view class="control-line-button">
          <switch checked="{{indicatorDots}}" bindchange="changeIndicatorDots" color="red"/>
        </view>
      </view>

      <view class="control-line split-line-bottom">
        <view class="control-line-text">自动播放</view>
        <view class="control-line-button">
          <switch checked="{{autoplay}}" bindchange="changeAutoplay" color="red"/>
        </view>
      </view>

      <view class="control-line split-line-bottom">
        <view class="control-line-text">是否循环播放</view>
        <view class="control-line-button">
          <switch checked="{{circular}}" bindchange="changeCircular" color="red"/>
        </view>
      </view>

      <view class="control-line">
        <view class="control-line-text">是否垂直</view>
        <view class="control-line-button">
          <switch checked="{{vertical}}" bindchange="changeVertical" color="red"/>
        </view>
      </view>
    </view>
  </showbox>
</view>

```

```css
button {
  margin-bottom: 15px;
}
button:last-child {
  margin-bottom: 0;
}
.page-section-title {
  padding: 0;
}
.swiper-item {
  display: flex;
  height: 150px;
  justify-content: center;
  align-items: center;
  color: white;
}
.page-section-title {
  margin-top: 30px;
  position: relative;
}
.info {
  position: absolute;
  right: 0;
  color: #353535;
  font-size: 15px;
}
.page-foot {
  margin-top: 25px;
}

.control-line {
  display: flex;
  justify-content: space-between;
  align-items: center;
  padding: 10px;
}

.slider-outer {
  padding: 10px;
}

.demo-text-1 {
  background-color: rgba(255, 36, 65);
}

.demo-text-2 {
  background-color: rgba(255, 36, 65, 0.7);
}

.demo-text-3 {
  background-color: rgba(255, 36, 65, 0.5);
}
```

```js
Page({
  onShareAppMessage() {
    return {
      title: 'swiper',
      path: 'page/component/pages/swiper/swiper',
    };
  },

  data: {
    background: ['demo-text-1', 'demo-text-2', 'demo-text-3'],
    indicatorDots: true,
    indicatorColor: 'gray',
    indicatorActiveColor: 'yellow',
    vertical: false,
    autoplay: false,
    circular: true,
    current: 0,
    interval: 2000,
    duration: 500,
    src: '',
    nextMargin: '40rpx',
  },

  onReady() {
    setTimeout(() => {
      this.setData({
        src: 'https://b.bdstatic.com/searchbox/icms/searchbox/images/demo.webp',
      });

      this.setData({
        height: 180,
      });
    }, 1000);
  },

  changeIndicatorDots() {
    this.setData({
      indicatorDots: !this.data.indicatorDots,
    });
  },

  changeAutoplay() {
    this.setData({
      autoplay: !this.data.autoplay,
    });
  },

  changeVertical() {
    this.setData({
      vertical: !this.data.vertical,
    });
  },

  changeCircular() {
    this.setData({
      circular: !this.data.circular,
    });
  },

  changeCurrent({ detail }) {
    this.setData({
      current: parseInt(detail.value, 10),
    });
  },

  changeIndicatorColor({ detail }) {
    this.setData({
      indicatorColor: detail.value,
    });
  },

  changeIndicatorActiveColor({ detail }) {
    this.setData({
      indicatorActiveColor: detail.value,
    });
  },

  intervalChange(e) {
    this.setData({
      interval: e.detail.value,
    });
  },

  durationChange(e) {
    this.setData({
      duration: e.detail.value,
    });
  },

  onChange(e) {
    console.log('swiper bindChange', e);
  },
});
```

```json
{
    "navigationBarTitleText": "滑块视图容器",
    "usingComponents": {
        "showbox": "../../common/component/showbox/index"
    }
}
```

::
