---
title: label
source_id: DO344386
directory_id: DC128557
update_time: 2025-12-09 15:34:56
path: 小红书开放平台 > 小组件 > 开发 > 组件 > 表单组件 > label
---

## label
用来改进表单组件的可用性。 使用for属性找到对应的id，或者将控件放在该标签下，当点击时，就会触发对应的控件。 for优先级高于内部控件，内部有多个控件的时候默认触发第一个控件。 目前可以绑定的控件有：button, checkbox, radio, switch。 

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|for|string|||绑定控件的 id|



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/f067c47d9203483f0c710b4f8a8a4e3d05370386/xhsdiscoverminiapp649bcf45be816d0051838458pagescomponentlabellabel.png" width="200" height="200">

### 组件示例

<img src="https://picasso-static.xiaohongshu.com/fe-platform/d0a0d8e46dc9762b4e06bc782775e86b3f4e1815.jpg" width="411">

::CodeGroup

```xhsml
  <view class="container">
  <showbox title="表单组件在label内">
    <box>
      <checkbox-group class="group" bindchange="checkboxChange">
        <view class="label-1" xhs:for="{{checkboxItems}}">
          <label class="red">
            <checkbox value="{{item.name}}" checked="{{item.checked}}" color="red"></checkbox>
            <text class="label-1-text">{{item.value}}</text>
          </label>
        </view>
      </checkbox-group>
    </box>
  </showbox>

  <showbox title="label用for标识表单组件">
    <box>
      <radio-group class="group" bindchange="radioChange" data-for="forLabel">
        <view class="label-2" xhs:for="{{radioItems}}">
          <radio id="{{item.name}}" value="{{item.name}}" checked="{{item.checked}}" color="red"></radio>
          <label class="label-2-text" for="{{item.name}}"><text>{{item.name}}</text></label>
        </view>
      </radio-group>
    </box>
  </showbox>

  <showbox title="label内有多个时选中第一个">
    <box>
      <label class="label-3">
        <checkbox class="checkbox-3" color="red">选项一</checkbox>
        <checkbox class="checkbox-3" color="red">选项二</checkbox>
        <view class="label-3-text">点击该label下的文字默认选中第一个checkbox</view>
      </label>
    </box>
  </showbox>

  <showbox title="分享">
    <box>
      <view class="page-section page-section-gap">
        <button id="share" open-type="share" style="display:none"></button>
        <label class="label-3" for="share">
          分享
        </label>
      </view>
    </box>
  </showbox>
</view>


```

```css
.label-1, .label-2{
  margin: 15px 0;
}
.label-3-text{
  color: #576B95;
  font-size: 14px;
}
.checkbox-3{
  display: block;
  margin: 15px 0;
}
```

```js
const __templateJs = require("./templates.js");
const __mergePageOptions = require("../../util/mergePageOptions.js");
Page(__mergePageOptions({
  onShareAppMessage() {
    return {
      title: 'label',
      path: 'page/component/pages/label/label'
    };
  },
  data: {
    checkboxItems: [{
      name: 'USA',
      value: '美国'
    }, {
      name: 'CHN',
      value: '中国',
      checked: 'true'
    }],
    radioItems: [{
      name: 'USA',
      value: '美国'
    }, {
      name: 'CHN',
      value: '中国',
      checked: 'true'
    }],
    hidden: false
  },
  checkboxChange(e) {
    const checked = e.detail.value;
    const changed = {};
    for (let i = 0; i < this.data.checkboxItems.length; i++) {
      if (checked.indexOf(this.data.checkboxItems[i].name) !== -1) {
        changed[`checkboxItems[${i}].checked`] = true;
      } else {
        changed[`checkboxItems[${i}].checked`] = false;
      }
    }
    this.setData(changed);
  },
  radioChange(e) {
    const checked = e.detail.value;
    const changed = {};
    for (let i = 0; i < this.data.radioItems.length; i++) {
      if (checked.indexOf(this.data.radioItems[i].name) !== -1) {
        changed[`radioItems[${i}].checked`] = true;
      } else {
        changed[`radioItems[${i}].checked`] = false;
      }
    }
    this.setData(changed);
  },
  tapEvent() {
    console.log('按钮被点击');
  }
}, __templateJs));
```

```json

{
    "navigationBarTitleText": "label",
    "usingComponents": {
        "showbox": "../../common/component/showbox/index",
        "box": "../../common/component/container/index"
    }
}
```

::
