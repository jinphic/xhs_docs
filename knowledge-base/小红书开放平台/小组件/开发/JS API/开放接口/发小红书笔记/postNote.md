---
title: xhs.postNote
source_id: DO315307
directory_id: DC604617
update_time: 2025-09-01 17:17:27
path: 小红书开放平台 > 小组件 > 开发 > JS API > 开放接口 > 发小红书笔记 > postNote
---

::Banner{type="info"}
客户端版本>=9.00后，该API传入的URL支持**xhsfile**的平台自建协议地址
::
::Banner{type="warning"}
该API只可以在小组件中使用，客户端版本 >=8.94
::

> 以Promise风格调用： 支持

## postNote
通过调用postNote API，唤起发小红书笔记页面

### 传参说明
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|title|string||否|跳转发布笔记的笔记标题，最大长度 20 个字符，超出会触发 error|
|content|string||否|跳转发布笔记的笔记内容，最大长度 1000 个字符，超出会触发 error|
|mediaInfo|string||是|跳转发布笔记的媒体信息，需要传 JSON，具体规则见下方|
|tags|string||否|笔记发布的话题，通过英文逗号分割每个话题|
|componentMounted|boolean|true|否|是否跳转到笔记发布页时自动挂载当前小组件，默认为true|
|miniappSessionInfo|object||否|用户自定义字段，用于在服务端[**笔记发布回调事件**](https://miniapp.xiaohongshu.com/doc/DC294446)触发时，获取发布的信息|
|binderror|eventhandle||否|按钮参数校验错误触发，通过 event.detail.errMsg 获取|


::Banner{type="info"}
1. 标题、内容、媒体信息、话题等参数校验错误时，会触发 `binderror` 事件，通过 `event.detail.errMsg` 获取错误信息。
2. `media-info` 需要传 JSON 字符串，具体规则如下：图片 或 视频 的 url 只能二选一，视频只能一个；图片可以多张（1-18），校验错误时会触发 `binderror` 事件。
3. url 支持 ```https:// ```开头的网络连接或者xhsfile的本地文件地址，请勿传递任何其他形式的数据，网络连接返回头需要content-disposition: inline; 格式。
4. `tags` 为话题，使用英文逗号分割。

media-info 的 ts 定义如下，其中 `image_resources` 和 `video_resources` 只能二选一，如果多传会触发校验失败，编写完成后使用 JSON.stringify 转换为字符串

```typescript
export interface MediaInfo {
  image_resources?: {
    url: string
  }[]
  video_resources?: {
    video_url: string
    cover_url?: string
  }
}
```
::



### 效果演示
<video style="width: 300px; margin: auto" controls>
  <source src="https://xhs-doc.xhscdn.com/1040025031ki8b5edi005lktno0?v=2" type="video/mp4">
</video>

### 代码示例

::CodeGroup
```xhsml
<view class="container">
  <view class="tip-container" xhs:if="{{showTip}}">
    <view class="tip-content">
      <text class="tip-text">提示：postNote API 只允许小组件调用，小程序中无法调用</text>
    </view>
  </view>

  <showbox title="发布笔记API演示">
    <box>
      <api-status
        success="{{apiSuccess}}"
        fail="{{apiFail}}"
        complete="{{apiComplete}}"
        text="{{apiResultText}}"
      ></api-status>
      <button class="_ui-button" hover-class="_ui-button-hover" bindtap="callPostNoteApi">调用发布笔记API</button>
    </box>
  </showbox>

  <showbox title="参数设置区域，设置发布笔记API参数">
    <box class="box">
      <view class="mb-8">
        笔记标题 title，最大长度 20
      </view>
      <view class="_ui-input">
        <input
          value="{{ noteTitle }}"
          placeholder="输入笔记标题"
          placeholder-style="color: #3333334D;"
          bindinput="bindInputNoteTitle"
          maxlength="-1"
        />
      </view>
    </box>

    <box class="box">
      <view class="mb-8">
        笔记内容 content，最大长度 1000
      </view>
      <view class="_ui-input">
        <textarea
          auto-height
          value="{{ noteContent }}"
          placeholder="输入笔记内容"
          placeholder-style="color: #3333334D;"
          bindinput="bindInputNoteContent"
          maxlength="-1"
        />
      </view>
    </box>

    <box class="box">
      <view class="mb-8">
        话题 tags，使用英文逗号分割
      </view>
      <view class="_ui-input">
        <input
          value="{{ tags }}"
          placeholder="话题，使用英文逗号分割"
          placeholder-style="color: #3333334D;"
          bindinput="bindInputTags"
          maxlength="-1"
        />
      </view>
    </box>

    <box class="box">
      <view class="mb-8">
        快速调整 media-info
      </view>
      <view>
        <button
          class="mb-8"
          bindtap="changeMediaInfoToImageResource"
        >
          调整到发布 1 张图片
        </button>
        <button
          class="mb-8"
          bindtap="changeMediaInfoToVideoResource"
        >
          调整到发布视频资源
        </button>
        <button
          class="mb-8"
          bindtap="changeMediaInfoToDifferentImageResource"
        >
          调整到图片为 18 张不同的
        </button>
        <button
          class="mb-8"
          bindtap="changeMediaInfoToSameImageResource"
        >
          调整到图片为 18 张一样的
        </button>
        <button
          class="mb-8"
          bindtap="changeMediaInfoTooLong"
        >
          调整到图片资源个数不符合要求（19）
        </button>
      </view>
    </box>

    <box class="box">
      <view class="mb-8">
        媒体信息，media-info（图片 1-18 张 / 视频 1 个）
      </view>
      <view class="_ui-input">
        <textarea
          value="{{ mediaInfo }}"
          auto-height
          placeholder="媒体信息JSON字符串"
          placeholder-style="color: #3333334D;"
          bindinput="bindInputMediaInfo"
          maxlength="-1"
        />
      </view>
    </box>

    <box class="box">
      <view class="mb-8">
        小程序会话信息，miniapp-session-info
      </view>
      <view class="_ui-input">
        <textarea
          value="{{ miniappSessionInfo }}"
          auto-height
          placeholder="小程序会话信息JSON字符串"
          placeholder-style="color: #3333334D;"
          bindinput="bindInputMiniappSessionInfo"
          maxlength="-1"
        />
      </view>
    </box>

    <box class="box">
      <view class="mb-8 flex items-center justify-between">
        <text>是否自动挂载当前小组件 component-mounted</text>
        <switch checked="{{componentMounted}}" bindchange="toggleComponentMounted" color="rgba(255, 36, 66, 1)" />
      </view>
    </box>
  </showbox>

  <view class="safe-area"></view>
</view>
```
```js
const tooLongImage = [
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/5e92fb1a30559c583a93bf1558d7d91d50eff18d.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/86f50d192e6821b2695268bae172ca1366646e12.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/f292915797d7e64daef628e12ecd3c6fd98aef11.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/56728cb9c2277b7059c28dda225aae8e5b816bf2.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/dae561c266536462ebd22bef76ad20fb0055cadc.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/2e9c9e9979512030c1979376b5795a3299dbb6d4.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/188808b7204daa338cdf83766f2e2e62fc53f3af.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/254b58b8bec12b2cee3ba7db1a82a46b09e660df.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/5c0350f8e988c73db984cffbf8edbb176f3f0b7f.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/4d1d0d0290896ef42bd5a146430139b4dcad623f.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/fed3bd2db6461d81439d790cd4e5aae67bd3e9ce.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/16a745a03e2016c624e49a92fad477ac8f73d0ed.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/932588729251f9250c0a4837d9a5d1616e81608a.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/5d13c12e63299966296084e4473076202be7b90d.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/38048acf3efe1687b91d3115be7ca018f60268a5.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/5e1716df0cb98170c57c6e44bcebff7ef6c8afe2.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/9c1a1e4c23da7ef5d8a7142b363015ef86517ded.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/3d03a8dd1b328a2aa8f5be868704a44f9b868b93.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/82c3a1d86168e664ec29143502d4367e144ee192.png' },
  { url: 'https://picasso-static.xiaohongshu.com/fe-platform/d56c5611536791c9fae8d00f77a13598da91d120.png' },
];

const video_resources = {
  video_url: 'https://fe-video-qc.xhscdn.com/fe-platform/4b30caabcac0ad43c1db48415a355343156d8eeb.mp4',
  cover_url: 'https://picasso-static.xiaohongshu.com/fe-platform/5e92fb1a30559c583a93bf1558d7d91d50eff18d.png',
};

Page({
  data: {
    showTip: true,
    noteTitle: '🌳探秘神秘古老森林，聆听自然私语！',
    noteContent: '踏入这片古老森林，仿佛穿越到了远古时代。粗壮的树木遮天蔽日，阳光透过树叶的缝隙洒下，形成一道道金色的光柱。地上铺满了厚厚的落叶，踩上去发出清脆的声响。森林中弥漫着清新的松香气息，偶尔还能听到鸟儿的啼鸣声，充满了神秘与宁静。',
    mediaInfo: JSON.stringify({
      image_resources: tooLongImage.slice(0, 18),
    }),
    tags: "古老森林,森林探秘,自然宁静,神秘之境",
    miniappSessionInfo: JSON.stringify({
      customData: "用户自定义数据",
      userId: "12345"
    }),
    componentMounted: true,
    apiSuccess: false,
    apiFail: false,
    apiComplete: false,
    apiResultText: ""
  },

  resetApiData() {
    this.setData({
      apiSuccess: false,
      apiFail: false,
      apiComplete: false,
      apiResultText: ""
    });
  },

  updateApiData(type, res) {
    if (type === 'success') {
      this.setData({
        apiSuccess: true,
        apiResultText: JSON.stringify(res)
      });
    } else if (type === 'fail') {
      this.setData({
        apiFail: true,
        apiResultText: JSON.stringify(res)
      });
    } else if (type === 'complete') {
      this.setData({
        apiComplete: true
      });
    }
  },

  callPostNoteApi() {
    this.resetApiData();

    const params = {
      title: this.data.noteTitle,
      content: this.data.noteContent,
      mediaInfo: this.data.mediaInfo,
      tags: this.data.tags,
      miniappSessionInfo: this.data.miniappSessionInfo,
      componentMounted: this.data.componentMounted,
      success: (res) => {
        this.updateApiData('success', res);
      },
      fail: (res) => {
        this.updateApiData('fail', res);
      },
      complete: (res) => {
        this.updateApiData('complete', res);
      }
    };
    xhs.postNote(params);
  },

  bindInputNoteTitle(e) {
    this.setData({
      noteTitle: e.detail.value,
    });
  },

  bindInputNoteContent(e) {
    this.setData({
      noteContent: e.detail.value,
    });
  },

  bindInputTags(e) {
    this.setData({
      tags: e.detail.value,
    });
  },

  bindInputMediaInfo(e) {
    this.setData({
      mediaInfo: e.detail.value,
    });
  },

  bindInputMiniappSessionInfo(e) {
    this.setData({
      miniappSessionInfo: e.detail.value,
    });
  },

    toggleComponentMounted() {
    this.setData({
      componentMounted: !this.data.componentMounted,
    });
  },

  // 修改媒体信息的快捷方法
  changeMediaInfoToImageResource() {
    this.setData({
      mediaInfo: JSON.stringify({
        image_resources: tooLongImage.slice(0, 1),
      }),
    });
  },

  changeMediaInfoToSameImageResource() {
    const image = tooLongImage[0];
    this.setData({
      mediaInfo: JSON.stringify({
        image_resources: Array.from({ length: 18 }, () => image),
      })
    });
  },

  changeMediaInfoToDifferentImageResource() {
    this.setData({
      mediaInfo: JSON.stringify({
        image_resources: tooLongImage.slice(0, 18),
      }),
    });
  },

  changeMediaInfoToVideoResource() {
    this.setData({
      mediaInfo: JSON.stringify({
        video_resources: video_resources,
      }),
    });
  },

  changeMediaInfoTooLong() {
    this.setData({
      mediaInfo: JSON.stringify({
        image_resources: tooLongImage.slice(0),
      }),
    });
  },
});
```
::
