---
title: button
source_id: DO041252
directory_id: DC192066
update_time: 2026-01-19 16:38:09
path: 小红书开放平台 > 小组件 > 开发 > 组件 > 表单组件 > button
---

## button
button组件

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|size|string|default||按钮的大小|
|type|string|default||按钮的样式类型|
|plain|boolean|false||按钮是否镂空，背景色透明|
|disabled|boolean|false||是否禁用|
|loading|boolean|false||名称前是否带 loading 图标|
|form-type|string|||用于 form 组件，点击分别会触发 form 组件的 submit/reset 事件|
|open-type|string|||小红书开放能力|
|contact-type|string|||客服类型，默认值 seller|
|contact-id|string|||contact-type 对应的key。contact-type 为 seller 时非必传；goods 时第三方商品 id；order时第三方订单 id。open-type=contact时有效|
|hover-class|string|button-hover||指定按钮按下去的样式类。当 hover-class=&#39;none&#39; 时，没有点击态效果|
|hover-stop-propagation|boolean|false||指定是否阻止本节点的祖先节点出现点击态|
|hover-start-time|number,string|20||按住后多久出现点击态，单位毫秒|
|hover-stay-time|number,string|70||手指松开后点击态保留时间，单位毫秒|
|bindgetuserinfo|eventhandle|||用户点击该按钮时，会返回获取到的用户信息，回调的detail数据与xhs.getUserInfo返回的一致，open-type=&#39;getUserInfo&#39;时有效|
|bindgetphonenumber|eventhandle|||获取用户手机号回调，open-type=getPhoneNumber时有效|
|bindopensetting|eventhandle|||在打开授权设置页后回调，open-type=openSetting时有效|
|bindcontact|eventhandle|||进入客服会话回调，open-type=contact时有效|

### size 的合法值
|值|说明|
|----|----|
|default|默认大小|
|mini|小尺寸|

### type 的合法值
|值|说明|
|----|----|
|primary|绿色|
|default|白色|
|warn|红色|

### form-type 的合法值
|值|说明|
|----|----|
|submit|提交表单|
|reset|重置表单|

### open-type 的合法值
|值|说明|
|----|----|
|share|触发用户转发, 使用前建议先阅读 [使用指引](DC835356#anchorId-%E9%A1%B5%E9%9D%A2%E5%86%85%E5%94%A4%E8%B5%B7%E5%88%86%E4%BA%AB)|
|getPhoneNumber|获取用户手机号，可以从 bindgetphonenumber 回调中获取到用户信息, [具体说明](DC319047) |
|getUserInfo|获取用户信息，可以从bindgetuserinfo 回调中获取到用户信息|
|openSetting|打开授权设置页|
|contact|打开客服会话|

### contact-type 的合法值
|值|说明|
|----|----|
|seller|等于 seller 时，contact-id 非必传|
|goods|等于 goods 时，contact-id 是第三方商品 id|
|order|等于 order 时，contact-id 是第三方订单 id|



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/50d29114c5122182a1943746476c03f15d76c2c6/xhsdiscoverminiapp63e30be6f5674e00017a4576component-casebuttonbutton.png" width="200" height="200">

### 组件示例

::CodeGroup
```xhsml
<view class="container">
  <showbox title="一级按钮">
    <box class="box">
      <view>
        <button class="_ui-button" hover-class="_ui-button-hover">
          一级按钮 Normal
        </button>
  
        <button class="button_disabled _mt8" disabled>
          一级按钮 Disabled
        </button>
      </view>

      <view class="_mt8">
        <button class="_ui-button _px10" size="mini" hover-class="_ui-button-hover">
          一级按钮
        </button>

        <button class="button_disabled _px10 _ml8" disabled size="mini">
          一级按钮
        </button>
      </view>
    </box>
  </showbox>

  <showbox title="二级按钮">
    <box class="box">
      <view>
        <button class="_ui-button-transparent">
          二级按钮 Normal
        </button>
  
        <button class="_ui-button-transparent-disabled  _mt8" disabled>
          二级按钮 Disabled
        </button>
      </view>

      <view class="_mt8">
        <button class="_ui-button-transparent  _px10" size="mini">
          二级按钮
        </button>

        <button class="_ui-button-transparent-disabled  _px10 _ml8" disabled size="mini">
          二级按钮
        </button>
      </view>
    </box>
  </showbox>

  <showbox title="三级按钮">
    <box class="box">
      <view>
        <button class="_ui-button-gray" hover-class="none">
          三级按钮 Normal
        </button>
  
        <button class=" _mt8" disabled>
          三级按钮 Disabled
        </button>
      </view>

      <view class="_mt8">
        <button class="_ui-button-gray _px10" size="mini" hover-class="none">
          三级按钮
        </button>

        <button class="_px10 _ml8" disabled size="mini">
          三级按钮
        </button>
      </view>
    </box>
  </showbox>

  <showbox title="四级按钮">
    <box class="box">
      <view>
        <button class="_ui-button-transparent-gray" hover-class="none">
          四级按钮 Normal
        </button>
  
        <button class="_ui-button-transparent-disabled  _mt8" disabled>
          四级按钮 Disabled
        </button>
      </view>

      <view class="_mt8">
        <button class="_ui-button-transparent-gray _px10" size="mini" hover-class="none">
          四级按钮
        </button>

        <button class="_ui-button-transparent-disabled  _px10 _ml8" disabled size="mini">
          四级按钮
        </button>
      </view>
    </box>
  </showbox>

  <showbox title="加载状态">
    <box>
      <button loading="{{loading}}" class="_ui-button" hover-class="_ui-button-hover" bindtap="changeLoading">
        点击切换按钮loading状态
      </button>
    </box>
  </showbox>
</view>
```

```js
 const __templateJs = require("./templates.js");
const __mergePageOptions = require("../../util/mergePageOptions.js");
const types = ['default', 'primary', 'warn'];
const pageObject = {
  data: {
    size: 'default',
    type: 'default',
    plain: false,
    disabled: false,
    loading: false,
    formType: '',
    hoverClass: 'button-hover',
    hoverStopPropagation: false,
    hoverStartTime: 20,
    hoverStayTime: 70
  },
  onShareAppMessage() {
    return {
      title: 'button',
      path: 'page/component/pages/button/button'
    };
  },
  onLoad() {
    setTimeout(() => {
      this.removeSkeleton?.();
    }, 1000);
  },
  onShow() {
  },
  onReady() {
  },
  onHide() {
  },
  onUnload() {
  },
  onTabItemTap(item) {
    console.log('====component:', item);
  },
  setDisabled() {
    this.setData({
      disabled: !this.data.disabled
    });
  },
  setPlain() {
    this.setData({
      plain: !this.data.plain
    });
  },
  setLoading() {
    this.setData({
      loading: !this.data.loading
    });
  },
  handleContact(e) {
    console.log(e.detail);
  },
  handleGetPhoneNumber(e) {
    console.log('handleGetPhoneNumber: ', e.detail);
  },
  handleGetUserInfo(e) {
    console.log('handleGetUserInfo', e.detail);
  },
  handleOpenSetting(e) {
    console.log(e.detail.authSetting);
  },
  changeSize({
    detail
  }) {
    this.setData({
      size: detail.value
    });
  },
  changeType({
    detail
  }) {
    this.setData({
      type: detail.value
    });
  },
  changePlain() {
    this.setData({
      plain: !this.data.plain
    });
  },
  changeDisabled() {
    this.setData({
      disabled: !this.data.disabled
    });
  },
  changeLoading() {
    this.setData({
      loading: !this.data.loading
    });
  },
  changeHoverStopPropagation() {
    this.setData({
      hoverStopPropagation: !this.data.hoverStopPropagation
    });
  },
  changeHoverStartTime({
    detail
  }) {
    this.setData({
      hoverStartTime: detail.value
    });
  },
  changeHoverStayTime({
    detail
  }) {
    this.setData({
      hoverStayTime: detail.value
    });
  }
};
for (let i = 0; i < types.length; ++i) {
  (function (type) {
    pageObject[type] = function () {
      const key = `${type}Size`;
      const changedData = {};
      changedData[key] = this.data[key] === 'default' ? 'mini' : 'default';
      this.setData(changedData);
    };
  })(types[i]);
}
Page(__mergePageOptions(pageObject, __templateJs));
```

```css

.radio-group-container {
  display: flex;
  flex: 1;
  justify-content: space-around;
}

.button_bg_red {
  background-color: red;
}

.button_group {
  display: flex;
  flex-direction: column;
}

.button_group button {
  margin: 10px 0;
}

.mini_button_group {
  display: flex;
  justify-content: space-around;
}

.button_disabled {
  height: 40px;
  border-radius: 1000px;
  background-color: rgba(255, 36, 66, 0.2);
  font-size: 16px;
  font-weight: 500;
  color: white;
  line-height: 40px;
}

._ui-button-transparent {
  background-color: white;
  border: 1px solid #ff2442;
  color: rgba(255, 36, 66, 1);
}

._ui-button-transparent-disabled {
  background-color: white;
  border: 1px solid rgba(51, 51, 51, 0.1);
}

._ui-button-gray {
  background-color: rgba(51, 51, 51, 0.05);
  color: black;
}
._ui-button-transparent-gray {
  background-color: white;
  border: 1px solid rgba(51, 51, 51, 0.2);
  color: black;
}

```

```json
{
    "navigationBarTitleText": "按钮",
    "usingComponents": {
        "showbox": "../../common/component/showbox/index",
        "box": "../../common/component/container/index"
    },
    "skeleton": {
      "path": "./button.skeleton.xhsml",
      "options": {
          "background": "#eee",
          "animation": "shine"
      }
    }
}
```
::
