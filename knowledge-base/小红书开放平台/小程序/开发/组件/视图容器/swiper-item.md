---
title: swiper-item
source_id: DO382749
directory_id: DC690711
update_time: 2025-12-09 15:41:28
path: 小红书开放平台 > 小程序 > 开发 > 组件 > 视图容器 > swiper-item
---

## swiper-item
仅可放置在swiper组件中，宽高自动设置为100%。

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|item-id|string|||该 swiper-item 的标识符|



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/6f274994128d1bb4950b9ef86ec01689adbc3b73/xhsdiscoverminiapp63e30be6f5674e00017a4576component-caseswiperswiper.png" width="200" height="200">

### 组件示例

::CodeGroup

``` xhsml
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
