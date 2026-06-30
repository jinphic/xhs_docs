---
title: checkbox
source_id: DO911479
directory_id: DC317708
update_time: 2025-12-09 11:36:18
path: 小红书开放平台 > 小程序 > 开发 > 组件 > 表单组件 > checkbox
---

## checkbox
多选项目

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|value|string|||checkbox标识，选中时触发checkbox-group的 change 事件，并携带 checkbox 的 value|
|disabled|boolean|false||是否禁用|
|checked|boolean|false||当前是否选中，可用来设置默认选中|
|color|string|#09BB07||checkbox的颜色，同css的color|



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/cfc7bce3204e5950d7bda3e691f03f7d6931f96c/xhsdiscoverminiapp649bcf45be816d0051838458pagescomponentcheckboxcheckbox.png" width="200" height="200">

### 组件示例

<img src="https://picasso-static.xiaohongshu.com/fe-platform/0bfa255c0e51af6e5dfc92ea976d385f5513379d.jpg" width="411">

::CodeGroup

```xhsml
  <view class="page-body">
    <view class="page-section">
      <view class="page-section-title">checkbox-group</view>
      <view class="weui-cells weui-cells_after-title">
        <view>当前选择value: {{curValue}}</view>
        <checkbox-group bindchange="checkboxChange">
          <label class="weui-cell weui-check__label" xhs:for="{{items}}" xhs:key="{{item.value}}">
            <view class="weui-cell__hd">
              <checkbox value="{{item.value}}" checked="{{item.checked}}"/>
            </view>
            <view class="weui-cell__bd">{{item.name}}</view>
          </label>
        </checkbox-group>
      </view>
    </view>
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
