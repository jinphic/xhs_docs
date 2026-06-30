---
title: slider
source_id: DO940874
directory_id: DC399005
update_time: 2025-12-15 16:54:16
path: 小红书开放平台 > 小程序 > 开发 > 组件 > 表单组件 > slider
---

## slider
滑动选择器

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|min|number|0||最小值|
|max|number|100||最大值|
|step|number|1||步长，取值必须大于 0，并且可被(max - min)整除|
|disabled|boolean|false||是否禁用|
|value|number|0||当前取值|
|active-color|string|#1aad19||已选择的颜色|
|background-color|string|#e9e9e9||背景条的颜色|
|block-size|number|28||滑块的大小，取值范围为 12 - 28|
|block-color|string|#ffffff||滑块的颜色|
|show-value|boolean|false||是否显示当前 value|
|bindchange|eventhandle|||完成一次拖动后触发的事件，event.detail = {value}|
|bindchanging|eventhandle|||拖动过程中触发的事件，event.detail = {value}|



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/754c02d5a7cd5df7563d7c87872dfd736624cebf/xhsdiscoverminiapp649bcf45be816d0051838458pagescomponentsliderslider.png" width="200" height="200">

### 组件示例

<img src="https://picasso-static.xiaohongshu.com/fe-platform/77c4ce48b29824d5dcfa10f440356ea44a524c82.jpg" width="411">


::CodeGroup

```xhsml
<view class="container">
  <showbox>
    <box>
      <view class="_ui-space">
        <view>
          <text>基础样式</text>
          <slider value="50" bindchange="slider3change" activeColor="#ff2442"/>
        </view>
        <view>
          <text>带数据样式</text>
          <slider value="50" bindchange="slider3change" show-value activeColor="#ff2442"/>
        </view>
      </view>
    </box>
  </showbox>

  <showbox title="设置步长">
    <box>
      <view class="_ui-space">
        <view>
          <text>步长20</text>
          <slider value="20" bindchange="slider2change" step="20" activeColor="#ff2442" show-value/>
        </view>
        <view>
          <text>步长10</text>
          <slider value="40" bindchange="slider2change" step="10" activeColor="#ff2442" show-value/>
        </view>
        <view>
          <text>步长5</text>
          <slider value="60" bindchange="slider2change" step="5" activeColor="#ff2442" show-value/>
        </view>
      </view>
    </box>
  </showbox>

  

  <showbox title="设置最大/最小值">
    <box>
      <view class="_ui-space">
        <view>
          <text>最小值50</text>
          <slider value="70" bindchange="slider4change" min="50" max="200" show-value activeColor="#ff2442"/>
        </view>
        <view>
          <text>最大值200</text>
          <slider value="200" bindchange="slider4change" min="50" max="200" show-value activeColor="#ff2442"/>
        </view>
      </view>
    </box>
  </showbox>
</view>

```

```css

slider {
  margin: 0;
}


.slider-container > view {
  margin: 20px 0;
}
```

```js
const __templateJs = require("./templates.js");
const __mergePageOptions = require("../../util/mergePageOptions.js");
const pageData = {
  onShareAppMessage() {
    return {
      title: 'slider',
      path: 'page/component/pages/slider/slider'
    };
  },
  data: {
    min: 0,
    max: 100,
    step: 1,
    disabled: false,
    value: 0,
    color: '#e9e9e9',
    selectedColor: '#1aad19',
    activeColor: '#1aad19',
    backgroundColor: 'transparent',
    blockSize: 28,
    blockColor: '#fff',
    showValue: false,
    onChangeValue: '',
    onChangeingValue: ''
  },
  changeMin({
    detail
  }) {
    this.setData({
      min: detail.value
    });
  },
  changeMax({
    detail
  }) {
    this.setData({
      max: detail.value
    });
  },
  changeStep({
    detail
  }) {
    this.setData({
      step: detail.value
    });
  },
  changeDisabled() {
    this.setData({
      disabled: !this.data.disabled
    });
  },
  changeValue({
    detail
  }) {
    this.setData({
      value: detail.value
    });
  },
  changeActiveColor({
    detail
  }) {
    this.setData({
      activeColor: detail.value
    });
  },
  changeBackgroundColor({
    detail
  }) {
    this.setData({
      backgroundColor: detail.value
    });
  },
  changeBlockSize({
    detail
  }) {
    this.setData({
      blockSize: detail.value
    });
  },
  changeBlockColor({
    detail
  }) {
    this.setData({
      blockColor: detail.value
    });
  },
  changeShowValue() {
    this.setData({
      showValue: !this.data.showValue
    });
  },
  onChange({
    detail
  }) {
    this.setData({
      onChangeValue: detail.value
    });
  },
  onChangeing({
    detail
  }) {
    this.setData({
      onChangeingValue: detail.value
    });
  }
};
for (let i = 1; i < 5; ++i) {
  (function (index) {
    pageData[`slider${index}change`] = function (e) {
      console.log(`slider${index}发生change事件，携带值为`, e.detail.value);
    };
  })(i);
}
Page(__mergePageOptions(pageData, __templateJs));

```

```json
{
    "navigationBarTitleText": "滑动选择器",
    "usingComponents": {
        "showbox": "../../common/component/showbox/index",
        "box": "../../common/component/container/index"
    }
}
```

::
