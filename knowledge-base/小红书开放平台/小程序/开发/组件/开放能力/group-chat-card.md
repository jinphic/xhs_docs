---
title: group-chat-card
source_id: DO888674
directory_id: DC532545
update_time: 2025-12-09 15:13:33
path: 小红书开放平台 > 小程序 > 开发 > 组件 > 开放能力 > group-chat-card
---

## group-chat-card
在小程序内放置群聊组件，用户可以在小程序内一键加入群聊。该功能需要开启基础库 2.0 架构编译(版本要求：IDE &gt;= 2.3.1，基础库 &gt;= 3.107.2，客户端 &gt;= 8.56)

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|type|string|card||组件样式|
|group-ids|string|||群聊 ID（可传多个），使用英文逗号分隔，群ID可以通过群口令查询群ID的方法获取，[根据群口令查群id](DC217062)|
|bindjoingroup|eventhandle|||点击 加入群聊（按钮）回调，成功加入回调 groupId，失败回调 errMsg|
|binderror|eventhandle|||组件 group-ids 存在无效的回调|

### type 的合法值
|值|说明|
|----|----|
|card|卡片样式|
|cell|单元格样式|




### 示意图

#### card样式
<img src="https://picasso-static.xiaohongshu.com/fe-platform/5533ff24b2f39ddd674cbf169ef048c66a86de10.png" width="300">

#### cell样式
<img src="https://picasso-static.xiaohongshu.com/fe-platform/3280f46141d5b806ac0cca9957e0e5387ceab523.png" width="300">

### 代码示例

::CodeGroup

```xhsml
<view class="container">
  <showbox title="群聊组件 - 参数设置">
    <view style="padding: 10px; background-color: #eee;">
      <group-chat-card
        groupIds="{{groupChatStr}}"
        bindjoingroup="handleBindJoinGroup"
        binderror="handleBindError"
        type="{{arr[typeIndex]}}"
      >
      </group-chat-card>
    </view>
  </showbox>
  <showbox title="参数设置区域，修改群组件配置">
    <box class="box">
      <view class="mb-8">
        群聊id，支持传多个，用英文逗号分割，失焦后生效
      </view>
      <view class="_ui-input">
        <textarea
          type="{{type}}"
          placeholder="群聊id，支持传多个，用英文逗号分割"
          value="{{groupChatList}}"
          maxlength="-1"
          auto-height
          bindinput="bindInputGroupChatList"
          bindblur="bindBlur"
        ></textarea>
      </view>
    </box>
    <box class="box">
      <view class="mb-8">
        群聊 type，支持传 card / cell
      </view>
      <view class="_ui-input">
        <picker
          bindchange="bindPickerChange"
          value="{{typeIndex}}"
          range="{{arr}}"
        >
          <view>当前选择: {{arr[typeIndex]}}</view>
        </picker>
      </view>
    </box>
  </showbox>
</view>
```

```css
.flex {
  display: flex;
}

.items-center {
  align-items: center;
}

.justify-center {
  justify-content: center;
}

.justify-between {
  justify-content: space-between;
}

.mr-20 {
  margin-right: 20px;
}

.mb-8 {
  margin-bottom: 8px;
}

.mb-20 {
  margin-bottom: 20px;
}

.safe-area {
  padding-bottom: 150px;
}

.w-full {
  width: 100%;
}

.word-break {
  word-break: keep-all;
}
```

```js
const arr = ['card', 'cell'];

Page({
  data: {
    groupChatList: "Ev+FMMlMReM/fvLBkHwJyvVowUAzEgFlK7HoFR/NoQQ=,q2UWig7ActbQ5Ew96a+Zf3x3UxjdISWczC+tHJYm66U=,sy3YiB1GGlXLTP9KLCLwFtmxWtY3Hno1yfVzYksmLiQ=,bO8PmXJQ/g9ivaRKLJ37m4Rdb9Lh1nRCwtwaQD2VgQ8=,lt62Epn4+F59BGPXHxcoa8DkkT04zvrA9peKXWL+Njg=",
    groupChatStr: "Ev+FMMlMReM/fvLBkHwJyvVowUAzEgFlK7HoFR/NoQQ=,q2UWig7ActbQ5Ew96a+Zf3x3UxjdISWczC+tHJYm66U=,sy3YiB1GGlXLTP9KLCLwFtmxWtY3Hno1yfVzYksmLiQ=,bO8PmXJQ/g9ivaRKLJ37m4Rdb9Lh1nRCwtwaQD2VgQ8=,lt62Epn4+F59BGPXHxcoa8DkkT04zvrA9peKXWL+Njg=",
    type: "card",
    typeIndex: 0,
    arr: arr,
  },
  bindInputGroupChatList: function (e) {
    this.setData({
      groupChatList: e.detail.value,
    });
  },
  bindPickerChange(e) {
    this.setData({
      typeIndex: e.detail.value,
      type: arr[e.detail.value],
    });
  },
  bindBlur() {
    this.setData({
      groupChatStr: this.data.groupChatList
    });
  },
  handleBindJoinGroup(e) {
    console.log('handleBindJoinGroup', e);
  },
  handleBindError(e) {
    console.log('handleBindError', e);
  }
});
```

```json
{
  "navigationBarTitleText": "群聊组件",
  "usingComponents": {
    "showbox": "../../common/component/showbox/index",
    "box": "../../common/component/container/index"
  }
}
```

::
