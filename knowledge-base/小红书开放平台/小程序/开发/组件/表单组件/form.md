---
title: form
source_id: DO117923
directory_id: DC570569
update_time: 2025-12-09 14:19:37
path: 小红书开放平台 > 小程序 > 开发 > 组件 > 表单组件 > form
---

## form
表单。将组件内的用户输入的switch input checkbox slider radio picker 提交。当点击 form 表单中 form-type 为 submit 的 button 组件时，会将表单组件中的 value 值进行提交，需要在表单组件中加上 name 来作为 key。

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|bindsubmit|eventhandle|false||携带 form 中的数据触发 submit 事件，event.detail = {value : {&#39;name&#39;: &#39;value&#39;} , formId: &#39;&#39;}|
|bindreset|eventhandle|false||表单重置时会触发 reset 事件|



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/36ec876191c0d268e0f9d828bbaf22a23b16fba3/xhsdiscoverminiapp63e30be6f5674e00017a4576component-caseformform.png" width="200" height="200">

### 组件示例

<!-- <img src="https://picasso-static.xiaohongshu.com/fe-platform/55ba1f88e56db0cf54fe2784726a98b5406ef654.jpg" width="411"> -->

::CodeGroup

```xhsml
 <view class="container">
  <showbox title="表单基础使用">
    <box>
      <form bindsubmit="formSubmit" bindreset="formReset">
        <view class="_ui-space">
        <view class="_dflex _my8">
          <view class="_dflex _ai_center">姓名：</view>
          <view class="_flex_1 _ui-input">
            <input name="name1" placeholder="请输入姓名" />
          </view>
        </view>

        <view class="_dflex _my8">
          <view class="_dflex _ai_center">年龄：</view>
          <view class="_flex_1 _ui-input">
            <input name="age" placeholder="请输入年龄" type="number"/>
          </view>
        </view>

        <view class="_dflex _my8">
          <view class="_dflex _ai_center">性别：</view>
          <radio-group name="radio" class="_dflex _flex_1">
            <label style="min-width: auto;"><radio value="radio1" checked color="red" />男</label>
            <label style="min-width: auto;"><radio value="radio2" color="red" />女</label>
          </radio-group>
        </view>

        <view class="_dflex _my8">
          <view class="_dflex _ai_center">是否已婚：</view>
          <switch name="switch" checked="{{switch}}" color="red"/>
        </view>
  
        
  
        <view class="_dflex _my8">
          <view class="_dflex _ai_center">兴趣爱好：</view>
          <checkbox-group name="checkbox">
            <label style="min-width: auto;"><checkbox value="game" checked color="red" />游戏</label>
            <label style="min-width: auto;"><checkbox value="study" checked color="red" />学习</label>
          </checkbox-group>
        </view>

        <view class="_dflex _my8">
          <view class="_dflex _ai_center">出生日期：</view>
          <picker name="picker" mode="date" fields="day" value="2016-09-01" start="2015-09-01" end="2017-09-01" bindChange="pickerConfirm">
            <view class="_ui-input">
              点击选择日期: {{chosen}}
            </view>
          </picker>
        </view>
  
  
        <view class="_ui-space">
          <button class="_ui-button" hover-class="_ui-button-hover" formType="submit">提交</button>
        </view>
        <view class="_ui-space">
          <button class="_ui-button" hover-class="_ui-button-hover" formType="reset">重置</button>
        </view>
      </view>
      </form>
    </box>
  </showbox>
</view>

```

```css

label {
  display: inline-block;
  min-width: 235px;
  margin-right: 10px;
}
form {
  width: 100%;
}
.picker-text {
  margin-left: 10px;
  position: relative;
}
```

```js
Page({
  onShareAppMessage() {
    return {
      title: 'form',
      path: 'page/component/pages/form/form',
    };
  },

  data: {
    pickerHidden: true,
    chosen: 'YYYY-MM-DD',
    switch: true,
  },

  pickerConfirm(e) {
    this.setData({
      pickerHidden: true,
    });
    this.setData({
      chosen: e.detail.value,
    });
  },

  pickerCancel() {
    this.setData({
      pickerHidden: true,
    });
  },

  pickerShow() {
    this.setData({
      pickerHidden: false,
    });
  },

  formSubmit(e) {
    xhs.showModal({
      title: '提交成功',
      content: '携带的数据为：' + JSON.stringify(e.detail.value)
    });
  },

  formReset(e) {
    console.log('form发生了reset事件，携带数据为：', e.detail.value);
    this.setData({
      chosen: 'YYYY-MM-DD',
      switch: true,
    });
  },
});
```

```json
{
    "navigationBarTitleText": "表单",
    "usingComponents": {
        "showbox": "../../common/component/showbox/index",
        "box": "../../common/component/container/index"
    }
}
```

::
