---
title: progress
source_id: DO446346
directory_id: DC840183
update_time: 2025-12-09 15:38:22
path: 小红书开放平台 > 小组件 > 开发 > 组件 > 基础内容 > progress
---

## progress
进度条。组件属性的长度单位默认为px

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|percent|number|||百分比0~100|
|show-info|boolean|false||在进度条右侧显示百分比|
|border-radius|number,string|0||圆角大小|
|font-size|number,string|16||右侧百分比字体大小|
|stroke-width|number,string|6||进度条线的宽度|
|color|string|#09BB07||进度条颜色（请使用activeColor）|
|active-color|string|#09BB07||已选择的进度条的颜色|
|background-color|string|#EBEBEB||未选择的进度条的颜色|
|active|boolean|false||进度条从左往右的动画|
|active-mode|string|backwards||backwards: 动画从头播；forwards：动画从上次结束点接着播|
|duration|number|30||进度增加1%所需毫秒数|
|bindactiveend|eventhandle|||动画完成事件|



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/8517b1bdc26a0f61c642c8685ad8c8eb08a69f43/xhsdiscoverminiapp63e30be6f5674e00017a4576component-caseprogressprogress.png" width="200" height="200">

### 组件示例

<img src="https://picasso-static.xiaohongshu.com/fe-platform/13ea92e376f26d614fcbe14ccf8c2662b585e70e.jpg" width="411">

::CodeGroup

```xhsml
    <view class="container">
  <showbox title="基础使用">
    <box>
      <view class="_ui-space">
        <view>
          <progress percent="20" active stroke-width="3" active-color="red"/>
        </view>
        <view>
          <progress percent="40" active stroke-width="3" active-color="red"/>
        </view>
        <view>
          <progress percent="60" active stroke-width="3" active-color="red"/>
        </view>

        <view>
          <progress percent="80"  active stroke-width="3" active-color="red"/>
        </view>
      </view>
    </box>
  </showbox>
  
  <showbox title="显示进度">
    <box>
      <view style="height: 20px; overflow: hidden;display: flex;align-items: center;">
        <progress percent="20" show-info stroke-width="3" active-color="red"/>
      </view>
    </box>
  </showbox>

  <showbox title="显示图标">
    <box>
      <view class="progress-box">
        <progress percent="40" active stroke-width="3" active-color="red"/>
        <icon class="progress-cancel" type="cancel"></icon>
      </view>
    </box>
  </showbox>
</view>


```

```css

.progress-box{
  display: flex;
}
.progress-cancel{
  margin-left: 20px;
}
.progress-container {
  overflow: hidden;
}
.progress-container > view {
  margin: 20px 0;
}
```

```js
const __templateJs = require("./templates.js");
const __mergePageOptions = require("../../util/mergePageOptions.js");
Page(__mergePageOptions({
  onShareAppMessage() {
    return {
      title: 'progress',
      path: 'page/component/pages/progress/progress'
    };
  },
  data: {
    percent: 20,
    tmpPercent: 20,
    showInfo: false,
    borderRadius: 0,
    fontSize: 16,
    strokeWidth: 6,
    activeColor: 'red',
    backgroundColor: '#EBEBEB',
    active: false,
    activeMode: false,
    // false:backwards true: forwards
    duration: 30,
    activeend: ''
  },
  changeTmpPercent({
    detail
  }) {
    this.setData({
      tmpPercent: detail.value
    });
  },
  confirmChangePercent() {
    this.setData({
      percent: this.data.tmpPercent
    });
  },
  changeShowInfo() {
    this.setData({
      showInfo: !this.data.showInfo
    });
  },
  changeBorderRadius({
    detail
  }) {
    this.setData({
      borderRadius: parseInt(detail.value, 10)
    });
  },
  changeFontSize({
    detail
  }) {
    this.setData({
      fontSize: parseInt(detail.value, 10)
    });
  },
  changeStrokeWidth({
    detail
  }) {
    this.setData({
      strokeWidth: parseInt(detail.value, 10)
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
  changeActive() {
    this.setData({
      active: !this.data.active
    });
  },
  changeActiveMode() {
    this.setData({
      activeMode: !this.data.activeMode
    });
  },
  changeDuration({
    detail
  }) {
    this.setData({
      duration: parseInt(detail.value, 10)
    });
  },
  changeActiveend(e) {
    this.setData({
      activeend: JSON.stringify(e, null, 2)
    });
  }
}, __templateJs));
```

```json
{
    "navigationBarTitleText": "进度条",
    "usingComponents": {
        "showbox": "../../common/component/showbox/index",
        "box": "../../common/component/container/index"
    }
}
```

::
