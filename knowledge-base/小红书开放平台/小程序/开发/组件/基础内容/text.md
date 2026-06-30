---
title: text
source_id: DO876315
directory_id: DC687592
update_time: 2025-12-09 15:39:26
path: 小红书开放平台 > 小程序 > 开发 > 组件 > 基础内容 > text
---

## text
文本

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|user-select|boolean|false||文本是否可选，该属性会使文本节点显示为 inline-block|
|space|string|||显示连续空格|
|decode|boolean|false||是否解码|



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/08979feef9aa3afff4119bd9e2a5297192a2ac24/xhsdiscoverminiapp63e30be6f5674e00017a4576component-casetexttext.png" width="200" height="200">

### 组件示例

<img src="https://picasso-static.xiaohongshu.com/fe-platform/b3de9fa3247254c722a4677ba66176fbfc3673e0.jpg" width="411">


::CodeGroup

```xhsml
<view class="container">
  <showbox title="基础展示">
    <box>
      <view class="_ui-space">
        <view >
          <text>{{spaceText}}</text>
        </view>
  
        <view >
          <text style="color: #ff2442;">{{spaceText}}</text>
        </view>
  
        <view >
          <text style="font-weight: bold;">{{spaceText}}</text>
        </view>
  
        <view>
          <text style="font-style: italic;">{{spaceText}}</text>
        </view>
      </view>
    </box>
  </showbox>

  <showbox title="文本可选">
    <box>
      <view class="_ui-space">
        <view >
          <text user-select>{{spaceText}}</text>
        </view>
      </view>
    </box>
  </showbox>

  <showbox title="显示连续空格">
    <box>
      <view class="_ui-space">
        <view >
          <text space="emsp">小红书    小程序    官方demo</text>
        </view>
      </view>
    </box>
  </showbox>

  <showbox title="转义文本">
    <box>
      <view class="_ui-space">
        <view>
          <text decode>{{decodeText}}</text>
        </view>
        <view>
          <text>{{decodeText}}</text>
        </view>
      </view>
    </box>
  </showbox>
</view>
```

```css
@import '../../common/global.css';

button{
  margin: 20px 0;
}
.text-box-f{
  margin-bottom: 35px;
  padding: 20px 0;
  display: flex;
  min-height: 150px;
  background-color: #FFFFFF;
  justify-content: center;
  align-items: center;
  text-align: center;
  font-size: 15px;
  color: #353535;
  line-height: 2em;
}

.text-box view {
  padding: 10px 0;
}
```

```js
const __templateJs = require("./templates.js");
const __mergePageOptions = require("../../util/mergePageOptions.js");
const texts = ['2011年1月，微信1.0发布', '同年5月，微信2.0语音对讲发布', '10月，微信3.0新增摇一摇功能', '2012年3月，微信用户突破1亿', '4月份，微信4.0朋友圈发布', '同年7月，微信4.2发布公众平台', '2013年8月，微信5.0发布微信支付', '2014年9月，企业号发布', '同月，发布微信卡包', '2015年1月，微信第一条朋友圈广告', '2016年1月，企业微信发布', '2017年1月，小程序发布', '......'];
Page(__mergePageOptions({
  onShareAppMessage() {
    return {
      title: 'text',
      path: 'page/component/pages/text/text'
    };
  },
  data: {
    text: '',
    canAdd: true,
    canRemove: false,
    spaceText: '小红书小程序官方demo',
    decodeText: '&nbsp;&ensp;&emsp;&quot;&apos;&amp;&lt;&gt;'
  },
  extraLine: [],
  add() {
    this.extraLine.push(texts[this.extraLine.length % 12]);
    this.setData({
      text: this.extraLine.join('\n'),
      canAdd: this.extraLine.length < 12,
      canRemove: this.extraLine.length > 0,
      spaceText: '小红书小程序官方demo',
      decodeText: '<  > " \' &'
    });
    setTimeout(() => {
      this.setData({
        scrollTop: 99999
      });
    }, 0);
  },
  remove() {
    if (this.extraLine.length > 0) {
      this.extraLine.pop();
      this.setData({
        text: this.extraLine.join('\n'),
        canAdd: this.extraLine.length < 12,
        canRemove: this.extraLine.length > 0
      });
    }
    setTimeout(() => {
      this.setData({
        scrollTop: 99999
      });
    }, 0);
  }
}, __templateJs));
```

```json
{
    "navigationBarTitleText": "文本",
    "usingComponents": {
        "showbox": "../../common/component/showbox/index",
        "box": "../../common/component/container/index"
    }
}
```

::
