---
title: icon
source_id: DO967124
directory_id: DC272894
update_time: 2025-12-09 15:38:01
path: 小红书开放平台 > 小组件 > 开发 > 组件 > 基础内容 > icon
---

## icon
图标。组件属性的长度单位默认为px

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|type|string|||icon的类型，有效值：success, success_no_circle, info, warn, waiting, cancel, download, search, clear|
|size|number,string|23||icon的大小|
|view-box|number|1024|||
|color|string|||icon的颜色，同css的color|



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/bc5e94694eb17cfdcfc4fea4f8b3c7c4e7f2729e/xhsdiscoverminiapp63e30be6f5674e00017a4576component-caseiconicon.png" width="200" height="200">

### 组件示例

<img src="https://picasso-static.xiaohongshu.com/fe-platform/256b73d16e5a7832b6ad37591ce3264dbc0491ab.png" width="411">

<img src="https://picasso-static.xiaohongshu.com/fe-platform/cb4629d6cc8228aff5b11adc140e9db2bde204c8.jpg" width="411">

::CodeGroup

```xhsml
 <view class="container">
  <showbox title="标志性图标">
    <view class="icon-container">
      <view class="icon-box" xhs:for="{{iconList}}">
        <icon class="icon-box-img" type="{{item.type}}" size="20"></icon>
        <view class="icon-box-text">
          {{item.text ?? item.type}}
        </view>
      </view>
    </view>
  </showbox>

  <showbox title="自定义icon的大小">
    <view class="icon-container">
      <view class="icon-box" xhs:for="{{iconSize}}">
        <icon class="icon-box-img" type="success" size="{{item}}"></icon>
        <view class="icon-box-text">
          {{item + 'px'}}
        </view>
      </view>
    </view>
  </showbox>
</view>

```

```css
.container {
  display: block;
}

.icon-container {
  display: flex;
  flex-wrap: wrap;
  padding: 15px;
}

.icon-box{
  display: flex;
  flex-direction: column;
  align-items: center;
  width: 25%;
  padding: 10px 0;
}

.icon-box-text{
  word-break: break-all;
  padding: 0 5px;
}
.icon-box-title{
  font-size: 17px;
}
.icon-box-desc{
  margin-top: 6px;
  font-size: 13px;
  color: #888;
}

.icon-small-wrp{
  margin-right: 28px;
  width: 93px;
  height: 93px;
  display: flex;
  align-items: center;
  justify-content: center;
}
```

```js
const __templateJs = require("./templates.js");
const __mergePageOptions = require("../../util/mergePageOptions.js");
Page(__mergePageOptions({
  onShareAppMessage() {
    return {
      title: 'icon',
      path: 'page/component/pages/icon/icon'
    };
  },
  data: {
    color: 'red',
    size: 30,
    type: 'success',
    iconList: [{
      type: 'success',
      title: '成功',
      text: 'success',
      description: '用于表示操作顺利完成<'
    }, {
      type: 'info',
      text: 'info'
    }, {
      type: 'warn'
    }, {
      type: 'waiting'
    }, {
      type: 'success_no_circle'
    }, {
      type: 'circle'
    }, {
      type: 'download'
    }, {
      type: 'info_circle'
    }, {
      type: 'cancel'
    }, {
      type: 'search'
    }],
    iconSize: ['40', '34', '30', '24', '20', '18', '16']
  },
  changeType({
    detail
  }) {
    this.setData({
      type: detail.value
    });
  },
  changeColor({
    detail
  }) {
    this.setData({
      color: detail.value
    });
  },
  changeSize({
    detail
  }) {
    this.setData({
      size: detail.value
    });
  }
}, __templateJs));
```

```json
{
    "navigationBarTitleText": "图标",
    "usingComponents": {
        "showbox": "../../common/component/showbox/index",
        "box": "../../common/component/container/index"
    }
}
```

::
