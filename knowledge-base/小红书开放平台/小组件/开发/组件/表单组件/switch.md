---
title: switch
source_id: DO634829
directory_id: DC413800
update_time: 2025-12-09 15:37:02
path: 小红书开放平台 > 小组件 > 开发 > 组件 > 表单组件 > switch
---

## switch
开关选择器

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|checked|boolean|false||是否选中|
|disabled|boolean|false||是否禁用|
|type|string|switch||样式，有效值：switch, checkbox|
|color|string|#04BE02||switch 的颜色，同 css 的 color|
|bindchange|eventhandle|||checked 改变时触发 change 事件，event.detail={ value}|



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/83e57ef59e84fc6733ef462b5bc54ae77185b011/xhsdiscoverminiapp649bcf45be816d0051838458pagescomponentswitchswitch.png" width="200" height="200">

### 组件示例

<img src="https://picasso-static.xiaohongshu.com/fe-platform/f055e5cafd2b520905e6f4d48187514d0f82c78e.jpg" width="411">

::CodeGroup

```xhsml

<view class="container">

  <showbox title="基础样式">
    <box>
      <switch checked color="rgba(255, 36, 66, 1)" style="--a4abe58c: #777;"/>
      <switch class="_ml8" checked color="rgba(255, 36, 66, 0.4)" disabled/>
      <switch class="_ml8" checked="{{false}}" color="rgba(255, 36, 66, 1)"/>
      <switch class="_ml8"  color="rgba(255, 36, 66, 1)"/>
    </box>
  </showbox>

  <showbox title="推荐展示样式">
    <box pt="0" pb="0">
      <view class="_dflex _jc_space-between _py6 _ai_center"> 
        <text>
          标题描述
        </text>
        <switch checked color="rgba(255, 36, 66, 1)"/>
      </view>
      <view class="_dflex _jc_space-between _py6 _ai_center">
        <view>
          <view class="switch_font_title">
            标题描述
          </view>
          <view class="switch_font_sub">
            可添加二级描述文本
          </view>
        </view>
        <switch checked="{{false}}" color="rgba(255, 36, 66, 1)"/>
      </view>
    </box>
  </showbox>
</view>

```

```css

.switch_font_title {
  font-size: 14px;
}

.switch_font_sub {
  font-size: 12px;
  color: rgba(51, 51, 51, 0.4);
}
```

```js
const __templateJs = require("./templates.js");
const __mergePageOptions = require("../../util/mergePageOptions.js");
Page(__mergePageOptions({
  onShareAppMessage() {
    return {
      title: 'switch',
      path: 'page/component/pages/switch/switch'
    };
  },
  data: {
    checked: false,
    disabled: false,
    type: 'switch',
    color: '#09BB07',
    curValue: false
  },
  switch1Change(e) {
    console.log('switch1 发生 change 事件，携带值为', e.detail.value);
  },
  switch2Change(e) {
    console.log('switch2 发生 change 事件，携带值为', e.detail.value);
  },
  changeChecked() {
    this.setData({
      checked: !this.data.checked
    });
  },
  changeDisabled() {
    this.setData({
      disabled: !this.data.disabled
    });
  },
  changeColor({
    detail
  }) {
    this.setData({
      color: detail.value
    });
  },
  changeType({
    detail
  }) {
    this.setData({
      type: detail.value
    });
  },
  changeValue({
    detail
  }) {
    // 点击switch组件才会触发change
    this.setData({
      curValue: detail.value
    });
  }
}, __templateJs));
```

```json{
    "navigationBarTitleText": "开关",
    "usingComponents": {
        "showbox": "../../common/component/showbox/index",
        "box": "../../common/component/container/index"
    }
}
```

::
