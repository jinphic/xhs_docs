---
title: textarea
source_id: DO123027
directory_id: DC268228
update_time: 2025-12-09 14:38:25
path: 小红书开放平台 > 小程序 > 开发 > 组件 > 表单组件 > textarea
---

## textarea
多行输入框。该组件是原生组件，使用时请注意相关限制

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|value|string|||输入框的初始内容|
|placeholder|string|||输入框为空时占位符|
|placeholder-style|string|||指定 placeholder 的样式，目前仅支持color,font-size和font-weight|
|placeholder-class|string|textarea-placeholder||指定 placeholder 的样式类|
|disabled|boolean|false||是否禁用|
|maxlength|number|140||最大输入长度，设置为 -1 的时候不限制最大长度|
|auto-focus|boolean|false||自动聚焦，拉起键盘|
|focus|boolean|false||获取焦点|
|auto-height|boolean|false||是否自动增高，设置auto-height时，style.height不生效|
|cursor|number|||指定focus时的光标位置|
|selection-start|number|-1||光标起始位置，自动聚集时有效，需与selection-end搭配使用|
|selection-end|number|-1||光标结束位置，自动聚集时有效，需与selection-start搭配使用|
|bindinput|eventhandle|||键盘输入时触发，event.detail = {value, cursor, keyCode}，keyCode 为键值，处理函数可以直接 return 一个字符串，将替换输入框的内容|
|bindfocus|eventhandle|||输入框聚焦时触发，event.detail = { value, height }，height 为键盘高度|
|bindblur|eventhandle|||输入框失去焦点时触发，event.detail = { value, encryptedValue, encryptError }|

## 组件示例

::CodeGroup

``` xhsml
<view class="container">
  <view class="page-body">
    <showbox title="默认">
      <box>
        <view class="page-section">
          <view class="page-section-title">这是一个自动聚焦的textarea</view>
          <view class="textarea-wrp">
            <textarea
              class="haha"
              value="{{value}}"
              placeholder="{{placeholder}}"
              placeholder-style="{{placeholderStyle}}"
              placeholder-class="{{placeholderClass}}"
              disabled="{{disabled}}"
              maxlength="{{maxlength}}"
              focus="{{focus}}"
              auto-focus="true"
              auto-height="{{autoHeight}}"
              cursor="{{cursor}}"
              selection-start="{{selectionStart}}"
              selection-end="{{selectionEnd}}"
              bindfocus="bindTextAreaFocus"
              bindblur="bindTextAreaBlur"
              bindinput="bindTextAreaInput"
              bindchange="onChange"
              bindconfirm="bindconfirm"
            />
          </view>
        </view>
      </box>
    </showbox>

    <showbox title="默认">
      <box>
        <view class="page-section" style="margin-top: 20px;margin-bottom: 120px;">
          <view class="weui-cells weui-cells_after-title">
            <view class="weui-cell weui-cell_switch">
              <view class="weui-cell__bd">focusTime: {{focusTime}}</view>
            </view>
            <view class="weui-cell weui-cell_switch">
              <view class="weui-cell__bd">blurTime: {{blurTime}}</view>
            </view>
            <view class="weui-cell weui-cell_switch">
              <view class="weui-cell__bd">inputValue: {{inputValue}}</view>
            </view>
    
            <view class="weui-cell weui-cell_switch">
              <view class="weui-cell__bd">值 <text class="filed-tip">(value)</text></view>
              <view class="weui-cell__ft" style="flex:1">
                <input class="weui-input" value="{{value}}" bindinput="changeValue" />
              </view>
            </view>
    
            <view class="weui-cell weui-cell_switch">
              <view class="weui-cell__bd">输入框为空时占位符 <text class="filed-tip">(placeholder)</text></view>
              <view class="weui-cell__ft" style="flex:1">
                <input class="weui-input" value="{{placeholder}}" bindinput="changePlaceholder" />
              </view>
            </view>
    
            <view class="weui-cell weui-cell_switch">
              <view class="weui-cell__bd">指定 placeholder 的样式 <text class="filed-tip">(placeholder-style)</text></view>
              <view class="weui-cell__ft" style="flex:1">
                <input class="weui-input" value="{{placeholderStyle}}" bindinput="changePlaceholderStyle" />
              </view>
            </view>
    
            <view class="weui-cell weui-cell_switch">
              <view class="weui-cell__bd">指定 placeholder 的样式类 <text class="filed-tip">(placeholder-class)</text></view>
              <view class="weui-cell__ft" style="flex:1">
                <input class="weui-input" value="{{placeholderClass}}" bindinput="changePlaceholderClass" />
              </view>
            </view>
    
            <view class="weui-cell weui-cell_switch">
              <view class="weui-cell__bd">是否禁用 <text class="filed-tip">(disabled)</text></view>
              <view class="weui-cell__ft" style="flex:1">
                <switch checked="{{disabled}}" bindchange="changeDisabled" />
              </view>
            </view>
    
            <view class="weui-cell weui-cell_switch">
              <view class="weui-cell__bd">最大输入长度 <text class="filed-tip">(maxlength)</text></view>
              <view class="weui-cell__ft" style="flex:1">
                <input class="weui-input" type="number"  value="{{maxlength}}" bindinput="changeMaxlength" />
              </view>
            </view>
    
            <view class="weui-cell weui-cell_switch">
              <view class="weui-cell__bd">聚焦<text class="filed-tip">(focus)</text></view>
              <view class="weui-cell__ft" style="flex:1">
                <switch checked="{{focus}}" bindchange="changeFocus" />
              </view>
            </view>
    
            <view class="weui-cell weui-cell_switch">
              <view class="weui-cell__bd">是否自动增高 <text class="filed-tip">(autoHeight)</text></view>
              <view class="weui-cell__ft" style="flex:1">
                <switch checked="{{autoHeight}}"  bindchange="changeAutoHeight" />
              </view>
            </view>
    
            <view class="weui-cell weui-cell_switch">
              <view class="weui-cell__bd">指定focus时的光标位置<text class="filed-tip">(cursor)</text></view>
              <view class="weui-cell__ft" style="flex:1">
                <input class="weui-input" type="number"  value="{{cursor}}" bindinput="changeCursor" />
              </view>
            </view>
    
            <view class="weui-cell weui-cell_switch">
              <view class="weui-cell__bd">光标起始位置 <text class="filed-tip">(selection-start)</text></view>
              <view class="weui-cell__ft" style="flex:1">
                <input class="weui-input" type="number" value="{{selectionStart}}" bindinput="changeSelectionStart" />
              </view>
            </view>
    
            <view class="weui-cell weui-cell_switch">
              <view class="weui-cell__bd">光标结束位置  <text class="filed-tip">(selection-end)</text></view>
              <view class="weui-cell__ft" style="flex:1">
                <input class="weui-input" type="number" value="{{selectionEnd}}" bindinput="changeSelectionEnd" />
              </view>
            </view>
          </view>
        </view>
      </box>
    </showbox>

  </view>
</view>

```

```js
Page({
  onShareAppMessage() {
    return {
      title: 'textarea',
      path: 'page/component/pages/textarea/textarea',
    };
  },

  data: {
    focus: false,
    value: '',
    placeholder: '',
    placeholderStyle: 'color:red;',
    placeholderClass: 'input-placeholder',
    disabled: false,
    maxlength: 140,
    autoFocus: false,
    autoHeight: true,
    cursor: -1,
    selectionStart: -1,
    selectionEnd: -1,
    focusTime: 0,
    blurTime: 0,
    inputValue: '',
  },

  changeValue({ detail }) {
    this.setData({
      value: detail.value,
    });
  },

  changePlaceholder({ detail }) {
    this.setData({
      placeholder: detail.value,
    });
  },

  changePlaceholderStyle({ detail }) {
    this.setData({
      placeholderStyle: detail.value,
    });
  },

  changePlaceholderClass({ detail }) {
    this.setData({
      placeholderClass: detail.value,
    });
  },

  changeDisabled() {
    this.setData({
      disabled: !this.data.disabled,
    });
  },

  changeMaxlength({ detail }) {
    this.setData({
      maxlength: detail.value,
    });
  },

  changeFocus() {
    this.setData({
      focus: !this.data.focus,
    });
  },

  changeAutoHeight() {
    this.setData({
      autoHeight: !this.data.autoHeight,
    });
  },

  changeCursor({ detail }) {
    this.setData({
      cursor: detail.value,
    });
  },

  changeSelectionStart({ detail }) {
    this.setData({
      selectionStart: detail.value,
    });
  },

  changeSelectionEnd({ detail }) {
    this.setData({
      selectionEnd: detail.value,
    });
  },

  bindTextAreaFocus({ timeStamp }) {
    this.setData({
      focusTime: timeStamp,
    });
  },

  bindTextAreaBlur({ timeStamp }) {
    this.setData({
      blurTime: timeStamp,
    });
  },

  bindTextAreaInput({ detail }) {
    this.setData({
      inputValue: detail.value,
    });
  },

  onChange(e) {
    console.log('textarea onChange', e);
  },
  bindconfirm(e) {
    console.log('textarea bindconfirm', e);
  },
});
```

```json
{
    "navigationBarTitleText": "textarea",
    "usingComponents": {
        "showbox": "../../common/component/showbox/index",
        "box": "../../common/component/container/index"
    }
}
```

::
