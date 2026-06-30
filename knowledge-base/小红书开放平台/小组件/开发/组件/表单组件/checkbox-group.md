---
title: checkbox-group
source_id: DO002034
directory_id: DC646521
update_time: 2025-12-09 15:33:53
path: 小红书开放平台 > 小组件 > 开发 > 组件 > 表单组件 > checkbox-group
---

## checkbox-group
多项选择器，内部由多个checkbox组成

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|bindchange|eventHandle|||checkbox-group中选中项发生改变时触发 change 事件，detail = {value:[选中的checkbox的value的数组]}|

### 组件示例

::CodeGroup

```xhsml
<view class="container">
  <showbox title="基础样式">
    <box>
      <view class="_ui-space">
        <view class="_dflex _jc_space-between _ai_center">
          <text>大</text>
          <view class="select-base select-base-large">
            <view>
              <radio value="1" checked="{{radio1Checked}}" style="--dd04dc74: flex;" bindtap="handleRadio1Checked"  color="#FF2442" /> 未选中
            </view>
            <view>
              <radio  checked="{{radio2Checked}}" style="--dd04dc74: flex;" color="#FF2442" bindtap="handleRadio2Checked"/> 选中
            </view>
            <view>
              <radio style="--dd04dc74: flex;" disabled color="#FF2442" /> 禁用
            </view>
          </view>
        </view>
  
        <view class="_dflex _jc_space-between _ai_center">
          <text>中</text>
          <view class="select-base">
            <view>
              <radio value="1" checked="{{radio1Checked}}" style="--dd04dc74: flex;" bindtap="handleRadio1Checked"  color="#FF2442" /> 未选中
            </view>
            <view>
              <radio  checked="{{radio2Checked}}" style="--dd04dc74: flex;" color="#FF2442" bindtap="handleRadio2Checked"/> 选中
            </view>
            <view>
              <radio style="--dd04dc74: flex;" disabled color="#FF2442" /> 禁用
            </view>
          </view>
        </view>
  
        <view class="_dflex _jc_space-between _ai_center">
          <text>小</text>
          <view class="select-base select-base-small">
            <view>
              <radio value="1" checked="{{radio1Checked}}" style="--dd04dc74: flex;" bindtap="handleRadio1Checked"  color="#FF2442" /> 未选中
            </view>
            <view>
              <radio  checked="{{radio2Checked}}" style="--dd04dc74: flex;" color="#FF2442" bindtap="handleRadio2Checked"/> 选中
            </view>
            <view>
              <radio style="--dd04dc74: flex;" disabled color="#FF2442" /> 禁用
            </view>
          </view>
        </view>
      </view>
      
    </box>
  </showbox>

  <showbox title="推荐展示样式">
    <box>
      <view class="_ui-space">
        <view class="select-suppose">
          <text>标题描述</text>
          <view>
            <radio-group>
              <radio value="1" style="--dd04dc74: flex;" checked color="#FF2442" /> 单选
              <radio value="2" class="xhs-a-radio" style="--dd04dc74: flex;"  color="#FF2442" /> 单选
            </radio-group>
          </view>
        </view>
  
        <view class="select-suppose">
          <view class="_dflex _fd_column">
            <text style="font-size: 14px;line-height: 18px;">标题描述</text>
            <text style="font-size: 12px; color: #33333366;line-height: 20px;">可添加二级描述文本</text>
          </view>
          <view>
            <radio checked="{{r1}}" style="--dd04dc74: flex;" color="#FF2442" bindtap="handelR1"/> 复选
            <radio checked="{{r2}}" style="--dd04dc74: flex;" color="#FF2442" bindtap="handelR2"/> 复选
            <radio checked="{{r3}}" style="--dd04dc74: flex;" color="#FF2442" bindtap="handelR3"/> 复选
          </view>
        </view>
      </view>
    </box>
  </showbox>

  <showbox title="点击同意按钮再继续">
    <box>
      <radio-group bindchange="changeAgree">
        <radio value="isagree" style="--dd04dc74: flex;" color="#FF2442" checked="{{isAgree}}" bindtap="changeisAgree"/> 您需要同意再继续
      </radio-group>

      <button bindtap="continue">点击同意再继续</button>
    </box>
  </showbox>
</view>


```

```css
._dflex > * {
  font-size: 14px;
}

.checkbox {
  margin-right: 10px;
}

.select-base {
  display: flex;
}


.select-base > view {
  display: flex;
  margin-right: 10px;
  align-items: center;
}

.select-suppose {
  display: flex;
  justify-content: space-between;
  align-items: center;
}

.select-base-large  radio {
  transform: scale(1.15);
}

.select-base-small  radio {
  transform: scale(0.8);
}
```

```js
const __templateJs = require("./templates.js");
const __mergePageOptions = require("../../util/mergePageOptions.js");
Page(__mergePageOptions({
  onShareAppMessage() {
    return {
      title: 'checkbox',
      path: 'page/component/pages/checkbox/checkbox'
    };
  },
  data: {
    items: [{
      value: 'USA',
      name: '美国'
    }, {
      value: 'CHN',
      name: '中国',
      checked: 'true'
    }, {
      value: 'BRA',
      name: '巴西'
    }, {
      value: 'JPN',
      name: '日本'
    }, {
      value: 'ENG',
      name: '英国'
    }, {
      value: 'FRA',
      name: '法国'
    }],
    curValue: '',
    checked: true,
    disabled: false,
    color: 'red',
    radio1Checked: false,
    radio2Checked: true,
    r1: true,
    r2: true,
    r3: true,
    isAgree: false
  },
  changeAgree(e) {
    xhs.showToast({
      icon: 'none',
      title: '您第一次点击同意'
    });
    console.log('changeAgree', e);
    // this.setData({
    //   isAgree: !this.data.isAgree
    // })
  },

  continue() {
    if (this.data.isAgree) {
      xhs.showToast({
        icon: 'none',
        title: '您已同意'
      });
    } else {
      xhs.showToast({
        icon: 'none',
        title: '您还没有点击同意'
      });
    }
  },
  changeisAgree() {
    this.setData({
      isAgree: !this.data.isAgree
    });
  },
  checkboxChange(e) {
    const items = this.data.items;
    const values = e.detail.value;
    for (let i = 0, lenI = items.length; i < lenI; ++i) {
      items[i].checked = false;
      for (let j = 0, lenJ = values.length; j < lenJ; ++j) {
        if (items[i].value === values[j]) {
          items[i].checked = true;
          break;
        }
      }
    }

    // 这里 this.setData({items}) 没有反应
    console.log(this.data.items);
    this.setData({
      curValue: e.detail.value.join(',')
    });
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
  handleRadio1Checked() {
    this.setData({
      radio1Checked: !this.data.radio1Checked
    });
  },
  handleRadio2Checked() {
    this.setData({
      radio2Checked: !this.data.radio2Checked
    });
  },
  handelR1() {
    this.setData({
      r1: !this.data.r1
    });
  },
  handelR2() {
    this.setData({
      r2: !this.data.r2
    });
  },
  handelR3() {
    this.setData({
      r3: !this.data.r3
    });
  }
}, __templateJs));
```

```json
{
    "navigationBarTitleText": "单项/多项选择器",
    "usingComponents": {
        "showbox": "../../common/component/showbox/index",
        "box": "../../common/component/container/index"
    }
}
```

::
