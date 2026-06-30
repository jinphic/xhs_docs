---
title: input
source_id: DO883208
directory_id: DC222390
update_time: 2025-12-09 15:34:32
path: 小红书开放平台 > 小组件 > 开发 > 组件 > 表单组件 > input
---

## input
输入框

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|value|string|||输入框的初始内容|
|type|string|text||input 的类型|
|password|boolean|false||是否是密码类型|
|placeholder|string|||输入框为空时占位符|
|placeholder-style|string|||指定 placeholder 的样式|
|placeholder-class|string|input-placeholder||指定 placeholder 的样式类|
|disabled|boolean|false||是否禁用|
|max-length|number|140||最大输入长度，设置为 -1 的时候不限制最大长度|
|maxlength|number|140||最大输入长度，设置为 -1 的时候不限制最大长度(对齐微信, 小红书8.13版本开始使用）|
|focus|boolean|false||获取焦点|
|cursor|number|||指定focus时的光标位置|
|selection-start|number|-1||光标起始位置，自动聚集时有效，需与selection-end搭配使用|
|selection-end|number|-1||光标结束位置，自动聚集时有效，需与selection-start搭配使用|
|adjust-position|boolean|true||键盘弹起时，是否自动上推页面|
|confirm-type|string|next||设置键盘右下角按钮的文字，仅在type=&#39;text&#39;时生效|
|confirm-hold|boolean|false||点击键盘右下角按钮时是否保持键盘不收起|
|cursor-spacing|number|0||指定光标与键盘的距离，取 input 距离底部的距离和 cursor-spacing 指定的距离的最小值作为光标与键盘的距离|
|gesture|boolean|false||是否支持手势。Android 支持|
|bindinput|eventhandle|||键盘输入时触发，event.detail = {value, cursor, keyCode}，keyCode 为键值，处理函数可以直接 return 一个字符串，将替换输入框的内容|
|bindfocus|eventhandle|||输入框聚焦时触发，event.detail = { value, height }，height 为键盘高度|
|bindblur|eventhandle|||输入框失去焦点时触发，event.detail = { value, encryptedValue, encryptError }|
|bindconfirm|eventhandle|||点击完成按钮时触发，event.detail = { value }|

### type 的合法值
|值|说明|
|----|----|
|text|文本输入键盘|
|number|数字输入键盘|

### confirm-type 的合法值
|值|说明|
|----|----|
|send|右下角按钮为“发送”|
|search|右下角按钮为“搜索”|
|next|右下角按钮为“下一个”|
|go|右下角按钮为“前往”|
|done|右下角按钮为“完成”|



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/e1689886c01f32560375100db55b2c6fb7e2bb3e/xhsdiscoverminiapp649bcf45be816d0051838458pagescomponentinputinput.png" width="200" height="200">

### 组件示例

<img src="https://picasso-static.xiaohongshu.com/fe-platform/dfad8a5c10bcfad464d83f0ab5c97caee5942a98.jpg" width="411">

::CodeGroup

```xhsml
 <view class="container">
  <showbox title="非受控 Input">
    <box>
      <view class="_ui-input">
        <text>你输入的内容是: {{ inputNotBindValue }}</text>
      </view>
      <view class="_ui-input">
        <input
          placeholder="占位文字"
          placeholder-style="color: #3333334D;"
          bindinput="bindNotBindInput"
        />
      </view>
    </box>
  </showbox>

  <showbox title="非受控 Input，maxLength 设置为 10">
    <box>
      <view class="_ui-input">
        <text>你输入的内容是: {{ inputNotBindValueMaxLength }}</text>
      </view>
      <view class="_ui-input">
        <text>长度是: {{ inputNotBindValueMaxLength.length }}</text>
      </view>
      <view class="_ui-input">
        <input
          maxlength="10"
          placeholder="占位文字"
          placeholder-style="color: #3333334D;"
          bindinput="bindInputNotBindValueMaxLength"
        />
      </view>
    </box>
  </showbox>

  <showbox title="受控 Input">
    <box>
      <view class="_ui-input">
        <text>你输入的内容是: {{ inputBindValue }}</text>
      </view>
      <view class="_ui-input">
        <input
          value="{{ inputBindValue }}"
          placeholder="占位文字"
          placeholder-style="color: #3333334D;"
          bindinput="bindBindInput"
        />
      </view>
    </box>
  </showbox>

  <showbox title="受控 Input，只能输入英文字母，其他会被过滤">
    <box>
      <view class="_ui-input">
        <text>你输入的内容是: {{ wordValue }}</text>
      </view>
      <view class="_ui-input">
        <input
          value="{{ wordValue }}"
          placeholder="占位文字"
          placeholder-style="color: #3333334D;"
          bindinput="bindWordInput"
        />
      </view>
    </box>
  </showbox>

  <showbox title="受控 Input，最大只能输入 10 个字符">
    <box>
      <view class="_ui-input">
        <text>你输入的内容是: {{ inputMaxLengthValue }}</text>
      </view>
      <view class="_ui-input">
        <text>长度是: {{ inputMaxLengthValue.length }}</text>
      </view>
      <view class="_ui-input">
        <input
          value="{{ inputMaxLengthValue }}"
          maxlength="10"
          placeholder="占位文字"
          placeholder-style="color: #3333334D;"
          bindinput="bindMaxLengthInput"
        />
      </view>
    </box>
  </showbox>

  <showbox title="受控 Input，maxlength 为 -1，表示不限制长度">
    <box>
      <view class="_ui-input">
        <text>你输入的内容是: {{ inputMaxLengthInfinity }}</text>
      </view>
      <view class="_ui-input">
        <text>长度是: {{ inputMaxLengthInfinity.length }}</text>
      </view>
      <view class="_ui-input">
        <input
          value="{{ inputMaxLengthInfinity }}"
          maxlength="-1"
          placeholder="占位文字"
          placeholder-style="color: #3333334D;"
          bindinput="bindInputMaxLengthInfinity"
        />
      </view>
    </box>
  </showbox>

  <showbox title="受控 Input，密码输入">
    <box>
      <view class="_ui-input">
        <text>你输入的内容是: {{ inputPassword }}</text>
      </view>
      <view class="_ui-input">
        <input
          password
          value="{{ inputPassword }}"
          placeholder="占位文字"
          placeholder-style="color: #3333334D;"
          bindinput="bindPasswordInput"
        />
      </view>
    </box>
  </showbox>

  <showbox title="受控 Input，数字模式">
    <box>
      <view class="_ui-input">
        <text>你输入的内容是: {{ inputNumber }}</text>
      </view>
      <view class="_ui-input">
        <input
          value="{{ inputNumber }}"
          type="number"
          inputmode="numeric"
          placeholder="占位文字"
          placeholder-style="color: #3333334D;"
          bindinput="bindNumberInput"
        />
      </view>
    </box>
  </showbox>

  <showbox title="不可输入的 Input">
    <box>
      <view class="_ui-input">
        <text>你输入的内容是: {{ disabledValue }}</text>
      </view>
      <view class="_ui-input">
        <text>长度: {{ disabledValue.length }}</text>
      </view>
      <view class="_ui-input">
        <input
          disabled
          value="{{ disabledValue }}"
          placeholder="占位文字"
          placeholder-style="color: #3333334D;"
          bindinput="bindDisabledInput"
        />
      </view>
    </box>
  </showbox>

  <showbox title="非受控 Textarea，自动换行高度">
    <box>
      <view class="_ui-textarea">
        <textarea
          auto-height
          placeholder="占位文字"
          placeholder-style="color: #3333334D;"
          bindinput="bindTextareaNoBindInput"
        />
      </view>
      <view class="_ui-textarea">
        <text>你输入的内容是: {{ textareaNotBindValue }}</text>
      </view>
    </box>
  </showbox>

  <showbox title="受控 Textarea，自动换行高度">
    <box>
      <view class="_ui-textarea">
        <textarea
          auto-height
          value="{{ textareaBindValue }}"
          bindinput="bindTextareaBindValue"
          placeholder="占位文字"
          placeholder-style="color: #3333334D;"
        />
      </view>
      <view class="_ui-textarea">
        <text>你输入的内容是: {{ textareaBindValue }}</text>
      </view>
    </box>
  </showbox>

  <showbox title="受控 Textarea，只能输入英文字母">
    <box>
      <view class="_ui-input">
        <textarea
          value="{{ textareaWordValue }}"
          placeholder="占位文字"
          placeholder-style="color: #3333334D;"
          bindinput="bindTextareaWordInput"
        />
      </view>
      <view class="_ui-input">
        <text>你输入的内容是: {{ textareaWordValue }}</text>
      </view>
    </box>
  </showbox>

  <showbox title="非受控 Textarea，maxLength 设置为 10">
    <box>
      <view class="_ui-input">
        <text>你输入的内容是: {{ textareaNoBindMaxLengthValue }}</text>
      </view>
      <view class="_ui-input">
        <text>长度是: {{ textareaNoBindMaxLengthValue.length }}</text>
      </view>
      <view class="_ui-input">
        <textarea
          maxlength="10"
          placeholder="占位文字"
          placeholder-style="color: #3333334D;"
          bindinput="bindTextareaNoBindMaxLengthValue"
        />
      </view>
    </box>
  </showbox>

  <showbox title="受控 Textarea，maxLength 设置为 10">
    <box>
      <view class="_ui-input">
        <text>你输入的内容是: {{ textareaMaxLengthValue }}</text>
      </view>
      <view class="_ui-input">
        <text>长度是: {{ textareaMaxLengthValue.length }}</text>
      </view>
      <view class="_ui-input">
        <textarea
          value="{{ textareaMaxLengthValue }}"
          maxlength="10"
          placeholder="占位文字"
          placeholder-style="color: #3333334D;"
          bindinput="bindTextareaMaxLengthInput"
        />
      </view>
    </box>
  </showbox>

  <showbox title="受控 Textarea，长度不受限">
    <box>
      <view class="_ui-input">
        <text>你输入的内容是: {{ textareaInfinityLengthValue }}</text>
      </view>
      <view class="_ui-input">
        <text>长度是: {{ textareaInfinityLengthValue.length }}</text>
      </view>
      <view class="_ui-input">
        <textarea
          value="{{ textareaInfinityLengthValue }}"
          maxlength="-1"
          placeholder="占位文字"
          placeholder-style="color: #3333334D;"
          bindinput="bindTextareaInfinityLengthValue"
        />
      </view>
    </box>
  </showbox>

  <showbox title="不可输入 textarea">
    <box>
      <view class="_ui-input">
        <text>你输入的内容是: \n{{ textareaDisabled }}</text>
      </view>
      <view class="_ui-input">
        <textarea
          disabled
          value="{{ textareaDisabled }}"
          maxlength="10"
          placeholder="占位文字"
          placeholder-style="color: #3333334D;"
          bindinput="bindTextareaDisabledInput"
        />
      </view>
    </box>
  </showbox>
</view>

```

```css
.inputChangeValue {
  overflow: scroll;
}
```

```js
const __templateJs = require("./templates.js");
const __mergePageOptions = require("../../util/mergePageOptions.js");
Page(__mergePageOptions({
  onShareAppMessage() {
    return {
      title: 'input',
      path: 'page/component/pages/input/input'
    };
  },
  data: {
    // 非受控
    inputNotBindValue: '',
    // 非受控有长度
    inputNotBindValueMaxLength: '',
    // 受控
    inputBindValue: '',
    // 受控只能输入英文
    wordValue: '',
    // 受控有长度
    inputMaxLengthValue: '',
    // 不限制长度
    inputMaxLengthInfinity: '',
    // 密码输入
    inputPassword: '',
    // 数字输入
    inputNumber: '',
    // 不可输入
    disabledValue: 'disabled',
    inputValue: '',
    inputChangeValue: '',
    // 非受控 textarea
    textareaNotBindValue: '',
    // 受控 textarea
    textareaBindValue: '',
    // 受控只能输入英文
    textareaWordValue: '',
    // 受控最大长度
    textareaMaxLengthValue: '',
    // 非受控最大
    textareaNoBindMaxLengthValue: '',
    // 无限长度的 textarea
    textareaInfinityLengthValue: '',
    // 不可输入的 textarea
    textareaDisabled: `I'm disabled
I'm disabled
I'm disabled
    `,
    password: false,
    focus: false,
    value: '',
    type: 'text',
    placeholder: '',
    placeholderClass: 'input-placeholder',
    disabled: false,
    maxlength: 140,
    autoFocus: false,
    cursor: -1,
    selectionStart: -1,
    selectionEnd: -1,
    focusTime: 0,
    blurTime: 0
  },
  // 非受控
  bindNotBindInput(e) {
    this.setData({
      inputNotBindValue: e.detail.value
    });
  },
  // 非受控有长度
  bindInputNotBindValueMaxLength(e) {
    this.setData({
      inputNotBindValueMaxLength: e.detail.value
    });
  },
  // 受控
  bindBindInput(e) {
    this.setData({
      inputBindValue: e.detail.value
    });
  },
  // 受控只能输入英文
  bindWordInput(e) {
    const value = e.detail.value;
    console.log("%c Line:46 🍐 value", "color:#93c0a4", value);
    // 过滤非英文字母
    const valueFilter = value.replace(/[^A-Za-z]/ig, '');
    console.log("%c Line:49 🥕 valueFilter", "color:#42b983", valueFilter);
    this.setData({
      wordValue: valueFilter
    });
  },
  // 受控 textarea 只能输入英文
  bindTextareaWordInput(e) {
    const value = e.detail.value;
    console.log("%c Line:46 🍐 value", "color:#93c0a4", value);
    // 过滤非英文字母
    const valueFilter = value.replace(/[^A-Za-z]/ig, '');
    console.log("%c Line:49 🥕 valueFilter", "color:#42b983", valueFilter);
    this.setData({
      textareaWordValue: valueFilter
    });
  },
  // 受控有长度
  bindMaxLengthInput(e) {
    this.setData({
      inputMaxLengthValue: e.detail.value
    });
  },
  // 受控不限制长度
  bindInputMaxLengthInfinity(e) {
    this.setData({
      inputMaxLengthInfinity: e.detail.value
    });
  },
  // 受控密码输入
  bindPasswordInput(e) {
    this.setData({
      inputPassword: e.detail.value
    });
  },
  // 输入数字
  bindNumberInput(e) {
    this.setData({
      inputNumber: e.detail.value
    });
  },
  // 不可输入
  bindDisabledInput(e) {
    this.setData({
      disabledValue: e.detail.value
    });
  },
  // 非受控 textarea
  bindTextareaNoBindInput(e) {
    this.setData({
      textareaNotBindValue: e.detail.value
    });
  },
  // 受控 textarea
  bindTextareaBindValue(e) {
    console.log("%c Line:63 🌰 e", "color:#6ec1c2", e);
    this.setData({
      textareaBindValue: e.detail.value
    });
  },
  // 最大长度
  bindTextareaMaxLengthInput(e) {
    this.setData({
      textareaMaxLengthValue: e.detail.value
    });
  },
  bindTextareaNoBindMaxLengthValue(e) {
    this.setData({
      textareaNoBindMaxLengthValue: e.detail.value
    });
  },
  // 长度不受限的 textarea
  bindTextareaInfinityLengthValue(e) {
    this.setData({
      textareaInfinityLengthValue: e.detail.value
    });
  },
  // 不可输入的 textarea
  bindTextareaDisabledInput(e) {
    this.setData({
      textareaDisabled: e.detail.value
    });
  },
  bindKeyInput(e) {
    this.setData({
      inputValue: e.detail.value
    });
  },
  bindReplaceInput(e) {
    xhs.showToast({
      title: e.detail.value,
      icon: 'success',
      duration: 2000
    });
    this.setData({
      value: e.detail.value
    });
    // const value = e.detail.value
    // let pos = e.detail.cursor
    // let left
    // if (pos !== -1) {
    //   // 光标在中间
    //   left = e.detail.value.slice(0, pos)
    //   // 计算光标的位置
    //   pos = left.replace(/11/g, '2').length
    // }

    // // 直接返回对象，可以对输入进行过滤处理，同时可以控制光标的位置
    // return {
    //   value: value.replace(/11/g, '2'),
    //   cursor: pos,
    // }

    // 或者直接返回字符串,光标在最后边
    // return value.replace(/11/g,'2'),
  },

  bindHideKeyboard(e) {
    if (e.detail.value === '123') {
      // 收起键盘
      xhs.hideKeyboard();
    }
  },
  changeValue({
    detail
  }) {
    this.setData({
      value: detail.value
    });
  },
  changePlaceholder({
    detail
  }) {
    this.setData({
      placeholder: detail.value
    });
  },
  changePlaceholderStyle({
    detail
  }) {
    this.setData({
      placeholderStyle: detail.value
    });
  },
  changePlaceholderClass({
    detail
  }) {
    this.setData({
      placeholderClass: detail.value
    });
  },
  changeDisabled() {
    this.setData({
      disabled: !this.data.disabled
    });
  },
  changePassword() {
    this.setData({
      password: !this.data.password
    });
  },
  changeMaxlength({
    detail
  }) {
    this.setData({
      maxlength: detail.value
    });
  },
  changeFocus() {
    this.setData({
      focus: !this.data.focus
    });
  },
  changeCursor({
    detail
  }) {
    this.setData({
      cursor: detail.value
    });
  },
  changeType({
    detail
  }) {
    this.setData({
      type: detail.value
    });
  },
  changeSelectionStart({
    detail
  }) {
    this.setData({
      selectionStart: detail.value
    });
  },
  changeSelectionEnd({
    detail
  }) {
    this.setData({
      selectionEnd: detail.value
    });
  },
  bindTextFocus({
    timeStamp
  }) {
    this.setData({
      focusTime: new Date(timeStamp).toLocaleString()
    });
  },
  bindTextBlur({
    timeStamp
  }) {
    this.setData({
      blurTime: new Date(timeStamp).toLocaleString()
    });
  },
  bindTextInput(e) {
    console.log(`bindTextInput: ${JSON.stringify(e)}`);
    this.setData({
      inputChangeValue: e.detail.value
    });
  },
  onChange(e) {
    console.log('onChange', e);
  },
  bindconfirm(e) {
    console.log('bindconfirm', e);
  }
}, __templateJs));
```

```json
{
    "navigationBarTitleText": "输入框",
    "usingComponents": {
        "showbox": "../../common/component/showbox/index",
        "box": "../../common/component/container/index"
    }
}
```

::
