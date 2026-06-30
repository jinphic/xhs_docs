---
title: post-note-button
source_id: DO176625
directory_id: DC530301
update_time: 2025-12-09 15:10:56
path: 小红书开放平台 > 小组件 > 开发 > 组件 > 开放能力 > post-note-button
---

::Banner{type="warning"}
小组件开发者建议使用 [postNote](DC604617) API来实现笔记发布功能
- postNote API支持样式自定义
- postNote API可以自动挂载当前小组件
::

## post-note-button
发小红书组件，该功能需要开启基础库 2.0 架构编译(版本要求：IDE &gt;= 2.3.1，基础库 &gt;= 3.105.1，客户端 &gt;= 8.53)

|属性|类型|默认值|必填|说明| 最低基础库版本 |
|----|----|----|----|----|----|
|type|string|default|否|按钮的样式类型| 3.105.1 |
|size|string|default|否|按钮的大小，如果 type 为 floating 时，size 不生效| 3.105.1 |
|title|string||否|跳转发布笔记的笔记标题，最大长度 20 个字符，超出会触发 error| 3.105.1 |
|content|string||否|跳转发布笔记的笔记内容，最大长度 1000 个字符，超出会触发 error| 3.105.1 |
|media-info|string||是|跳转发布笔记的媒体信息，需要传 JSON，具体规则见下方| 3.105.1 |
|tags|string||否|笔记发布的话题，通过英文逗号分割每个话题| 3.105.1 |
|poi-id|string||否|话题 poi-id, 通过[**商品poi接口**](https://miniapp.xiaohongshu.com/doc/DC372332)获取| 3.120.x |
|miniapp-session-info|object||否|用户自定义字段，用于在服务端[**笔记发布回调事件**](https://miniapp.xiaohongshu.com/doc/DC294446)触发时，获取发布的信息| 3.120.x |
|binderror|eventhandle||否|按钮参数校验错误触发，通过 event.detail.errMsg 获取| 3.105.1 |

### type 的合法值
|值|说明|
|----|----|
|floating|悬浮按钮，样式固定|
|default|面性按钮，默认值|
|plain|线性按钮|

### size 的合法值
|值|说明|
|----|----|
|medium|默认大小|
|large|大尺寸|



### Bug & Tips

1. `size` 属性只有在 `type` 为 `default` 或 `plain` 时生效。
2. 标题、内容、媒体信息、话题等参数校验错误时，会触发 `binderror` 事件，通过 `event.detail.errMsg` 获取错误信息。
3. `media-info` 需要传 JSON 字符串，具体规则如下：图片 或 视频 的 url 只能二选一，视频只能一个；图片可以多张（1-18），校验错误时会触发 `binderror` 事件。
4. url 仅支持 ```https:// ```开头的网络连接，请勿传递任何其他形式的数据，网络连接返回头需要content-disposition: inline; 格式。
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

### 示意图

<img src="https://picasso-static.xiaohongshu.com/fe-platform/fe83c86333ea2eb5679993550e8d125733457412.png" width="556">

### 代码示例

::CodeGroup

```xhsml
<view class="container">
  <showbox title="type = floating 悬浮按钮，见屏幕下方">
    <post-note-button
      hidden="{{!showFloatingButton}}"
      title="{{noteTitle}}"
      content="{{noteContent}}"
      type="floating"
      binderror="bindError"
      media-info="{{mediaInfo}}"
      tags="{{tags}}"
    ></post-note-button>
  </showbox>
  <showbox title="type = default 面性按钮">
    <box class="box">
      <view class="flex items-center mb-20">
        <text class="mr-20">size = medium</text>
        <post-note-button
          class="mr-20"
          title="{{noteTitle}}"
          content="{{noteContent}}"
          binderror="bindError"
          type="default"
          media-info="{{mediaInfo}}"
          tags="{{tags}}"
        ></post-note-button>
      </view>
      <view class="flex items-center">
        <text class="mr-20">可自定义宽度</text>
        <post-note-button
          style="width: 250px;"
          title="{{noteTitle}}"
          content="{{noteContent}}"
          binderror="bindError"
          type="default"
          media-info="{{mediaInfo}}"
          tags="{{tags}}"
        ></post-note-button>
      </view>
    </box>
    <box class="box">
      <view class="flex items-center mb-20 w-full">
        <text class="mr-20">size = large</text>
        <view class="flex justify-center">
          <post-note-button
            class="mr-20"
            title="{{noteTitle}}"
            content="{{noteContent}}"
            type="default"
            size="large"
            binderror="bindError"
            media-info="{{mediaInfo}}"
            tags="{{tags}}"
          ></post-note-button>
        </view>
      </view>
      <view class="flex items-center">
        <text class="mr-20">可自定义宽度</text>
        <post-note-button
          style="width: 250px;"
          title="{{noteTitle}}"
          content="{{noteContent}}"
          type="default"
          size="large"
          binderror="bindError"
          media-info="{{mediaInfo}}"
          tags="{{tags}}"
        ></post-note-button>
      </view>
    </box>
  </showbox>
  <showbox title="type = plain 线性按钮">
    <box class="box flex items-center">
      <view class="flex items-center">
        <text class="mr-20">size = medium</text>
        <post-note-button
          title="{{noteTitle}}"
          content="{{noteContent}}"
          type="plain"
          binderror="bindError"
          media-info="{{mediaInfo}}"
          tags="{{tags}}"
        ></post-note-button>
      </view>
    </box>
    <box class="box">
      <view class="flex items-center">
        <text class="mr-20">size = large</text>
        <post-note-button
          title="{{noteTitle}}"
          content="{{noteContent}}"
          type="plain"
          size="large"
          binderror="bindError"
          media-info="{{mediaInfo}}"
          tags="{{tags}}"
        ></post-note-button>
      </view>
    </box>
  </showbox>
  <showbox title="📱 用户选择本地媒体测试 - chooseMedia API">
    <box class="box">
      <view class="mb-8" style="color: #333; font-weight: bold;">
        测试用户从本地相册或拍摄选择图片/视频，然后发布小红书
      </view>

      <!-- 选择媒体按钮区域 -->
      <view class="media-select-buttons mb-20">
        <button
          class="mb-8"
          bindtap="chooseUserMedia"
          style="background-color: #ff2442; color: white; border-radius: 8px; padding: 12px 24px;"
        >
          📷 选择本地图片或视频
        </button>
        <button
          wx:if="{{userSelectedMedia.length > 0}}"
          class="mb-8"
          bindtap="clearUserMedia"
          style="background-color: #666; color: white; border-radius: 8px; padding: 8px 16px;"
        >
          🗑️ 清空选择
        </button>
      </view>

      <!-- 选择状态提示 -->
      <view wx:if="{{userSelectedMedia.length > 0}}" class="mb-16">
        <view style="padding: 12px; background: #e8f5e8; border-radius: 8px; border-left: 4px solid #4caf50;">
          <view style="color: #2e7d32; font-weight: bold; margin-bottom: 4px;">
            ✅ 已选择 {{userSelectedMedia.length}} 个{{userSelectedMediaType === 'image' ? '图片' : '视频'}}文件
          </view>
          <view style="color: #388e3c; font-size: 14px;">
            可以使用下方的发布按钮测试完整流程
          </view>
        </view>
      </view>

      <!-- 媒体预览区域 -->
      <view wx:if="{{userSelectedMedia.length > 0}}" class="user-media-preview mb-20">
        <view class="mb-8" style="color: #333; font-weight: bold;">📋 媒体预览：</view>

        <!-- 图片预览网格 -->
        <view wx:if="{{userSelectedMediaType === 'image'}}" class="image-preview-grid mb-12">
          <view
            wx:for="{{userSelectedMedia}}"
            wx:key="index"
            class="image-preview-item"
            style="position: relative; display: inline-block; margin: 4px;"
          >
            <image
              src="{{item.tempFilePath}}"
              mode="aspectFill"
              style="width: 80px; height: 80px; border-radius: 6px; border: 2px solid #eee;"
            />
            <view style="position: absolute; top: 2px; right: 2px; background: rgba(0,0,0,0.7); color: white; font-size: 10px; padding: 2px 6px; border-radius: 3px;">
              {{index + 1}}
            </view>
          </view>
        </view>

        <!-- 视频预览 -->
        <view wx:if="{{userSelectedMediaType === 'video'}}" class="video-preview mb-12">
          <view
            wx:for="{{userSelectedMedia}}"
            wx:key="index"
            style="position: relative; display: inline-block; margin: 4px;"
          >
            <video
              src="{{item.tempFilePath}}"
              poster="{{item.thumbTempFilePath}}"
              style="width: 200px; height: 150px; border-radius: 8px; border: 2px solid #eee;"
              controls="{{false}}"
              show-center-play-btn="{{true}}"
            />
            <view style="position: absolute; bottom: 6px; right: 6px; background: rgba(0,0,0,0.8); color: white; font-size: 11px; padding: 3px 6px; border-radius: 4px;">
              {{item.duration ? Math.ceil(item.duration) + 's' : '视频'}}
            </view>
          </view>
        </view>

        <!-- 文件详细信息 -->
        <view class="media-details" style="padding: 12px; background: #f8f9fa; border-radius: 8px; font-size: 12px; color: #666;">
          <view style="font-weight: bold; margin-bottom: 8px; color: #333;">📊 文件信息：</view>
          <view wx:for="{{userSelectedMedia}}" wx:key="index" style="margin-bottom: 6px; font-family: monospace;">
            <text style="color: #007bff;">文件{{index + 1}}:</text>
            <text style="margin-left: 8px;">{{item.size ? (item.size / 1024 / 1024).toFixed(2) + 'MB' : '未知大小'}}</text>
            <text wx:if="{{item.width && item.height}}" style="margin-left: 8px;">| {{item.width}}×{{item.height}}</text>
            <text wx:if="{{item.duration}}" style="margin-left: 8px;">| {{Math.ceil(item.duration)}}秒</text>
          </view>
        </view>
      </view>

      <!-- 发布按钮测试区域 -->
      <view wx:if="{{userSelectedMedia.length > 0}}" class="publish-test-area">
        <view class="mb-12" style="color: #333; font-weight: bold; border-top: 1px solid #eee; padding-top: 16px;">
          🚀 使用选择的媒体发布小红书：
        </view>

        <!-- 调试信息：显示传递给组件的媒体信息 -->
        <view class="debug-info mb-16" style="background: #fff3cd; border: 1px solid #ffeaa7; border-radius: 8px; padding: 12px;">
          <view style="color: #856404; font-weight: bold; margin-bottom: 8px;">🔍 调试信息 - 传递给post-note-button的参数：</view>
          <view style="font-size: 12px; color: #856404; font-family: monospace; word-break: break-all; line-height: 1.4; background: white; padding: 8px; border-radius: 4px;">
            media-info="{{userMediaInfo}}"
          </view>
          <view style="margin-top: 8px; font-size: 11px; color: #6c757d;">
            ℹ️ 这就是传递给post-note-button组件的media-info参数，包含用户选择的本地文件路径
          </view>
          <view style="margin-top: 4px; font-size: 11px; color: #dc3545;">
            ⚠️ 如果上面显示为空对象"{}"，说明还没有选择媒体或数据转换有问题
          </view>
        </view>

        <view class="flex items-center mb-12">
          <text class="mr-20" style="min-width: 120px;">default medium:</text>
          <post-note-button
            title="{{noteTitle}}"
            content="{{noteContent}}"
            type="default"
            size="medium"
            binderror="bindError"
            media-info="{{userMediaInfo}}"
            tags="{{tags}}"
          ></post-note-button>
        </view>
      </view>

      <!-- 未选择媒体时的提示 -->
      <view wx:if="{{userSelectedMedia.length === 0}}" class="empty-state">
        <view style="text-align: center; padding: 40px 20px; color: #999;">
          <view style="font-size: 48px; margin-bottom: 16px;">📱</view>
          <view style="font-size: 16px; margin-bottom: 8px;">还未选择任何媒体文件</view>
          <view style="font-size: 14px;">点击上方按钮选择本地图片或视频</view>
        </view>
      </view>
    </box>
  </showbox>
  <showbox title="参数设置区域，设置发小红书配置按钮参数">
    <box class="box">
      <view style="margin-bottom: 16px;">
        <navigator url="/api-case/post-note/post-note" style="display: inline-block; padding: 8px 16px; background-color: #ff2442; color: white; border-radius: 4px;">
          查看 postNote API 测试页面
        </navigator>
      </view>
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
          bindfocus="bindFocus"
          bindblur="bindBlur"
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
          bindfocus="bindFocus"
          bindblur="bindBlur"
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
          bindfocus="bindFocus"
          bindblur="bindBlur"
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
          placeholder="话题，使用英文逗号分割"
          placeholder-style="color: #3333334D;"
          bindinput="bindInputMediaInfo"
          maxlength="-1"
          bindfocus="bindFocus"
          bindblur="bindBlur"
        />
      </view>
    </box>
  </showbox>
  <showbox title="曝光埋点测试用，下滑直到按钮可见">
    <box class="box">
      <scroll-view
        style="height: 300px;"
        scroll-y
        show-scrollbar
      >
        <view style="height: 500px; background-color: antiquewhite;"></view>
        <view
          style="margin-top: 20px; margin-bottom: 20px; display: flex; align-items: center; justify-content: center;"
        >
          <post-note-button></post-note-button>
        </view>
      </scroll-view>
    </box>
  </showbox>
  <view class="safe-area"></view>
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

/* 用户选择媒体相关样式 */
.user-media-preview {
  border: 1px solid #e0e0e0;
  border-radius: 12px;
  padding: 16px;
  background: #fafafa;
}

.media-select-buttons {
  display: flex;
  gap: 12px;
  flex-wrap: wrap;
}

.publish-test-area {
  background: #f8f9fa;
  border-radius: 12px;
  padding: 16px;
  border: 1px solid #e9ecef;
}

.empty-state {
  border: 2px dashed #ddd;
  border-radius: 12px;
  margin: 16px 0;
}

.image-preview-grid {
  display: flex;
  flex-wrap: wrap;
  gap: 4px;
}

.image-preview-item {
  flex-shrink: 0;
}

.video-preview {
  display: flex;
  justify-content: center;
}

.mb-12 {
  margin-bottom: 12px;
}

.mb-16 {
  margin-bottom: 16px;
}

.mb-20 {
  margin-bottom: 20px;
}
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
    noteTitle: '🌳探秘神秘古老森林，聆听自然私语！',
    noteContent: '踏入这片古老森林，仿佛穿越到了远古时代。粗壮的树木遮天蔽日，阳光透过树叶的缝隙洒下，形成一道道金色的光柱。地上铺满了厚厚的落叶，踩上去发出清脆的声响。森林中弥漫着清新的松香气息，偶尔还能听到鸟儿的啼鸣声，充满了神秘与宁静。',
    mediaInfo: JSON.stringify({
      image_resources: tooLongImage.slice(0, 18),
    }),
    tags: "古老森林,森林探秘,自然宁静,神秘之境",
    showFloatingButton: true,
    // 用户选择媒体相关字段
    userSelectedMedia: [], // 用户选择的媒体文件
    userSelectedMediaType: '', // 选择的媒体类型：'image' 或 'video'
    userMediaInfo: JSON.stringify({}), // 用户选择媒体的mediaInfo格式，初始化为空对象
  },
  onLoad() {
    setTimeout(() => { this.removeSkeleton?.(); }, 1000);
  },
  bindFocus(e) {
    this.setData({
      showFloatingButton: false,
    });
  },
  bindBlur(e) {
    this.setData({
      showFloatingButton: true,
    });
  },
  bindError(e) {
    xhs.showModal({
      title: '发生错误',
      content: e.detail.errMsg,
    });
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
  // 改成 1 张图片
  changeMediaInfoToImageResource() {
    this.setData({
      mediaInfo: JSON.stringify({
        image_resources: tooLongImage.slice(0, 1),
      }),
    });
  },
  // 改成 18 张相同的图片
  changeMediaInfoToSameImageResource() {
    const image = tooLongImage[0];
    this.setData({
      mediaInfo: JSON.stringify({
        // 重复 18 次
        image_resources: Array.from({ length: 18 }, () => image),
      })
    });
  },
  // 改成 18 张不同的图片
  changeMediaInfoToDifferentImageResource() {
    this.setData({
      mediaInfo: JSON.stringify({
        image_resources: tooLongImage.slice(0, 18),
      }),
    });
  },
  // 改成视频
  changeMediaInfoToVideoResource() {
    this.setData({
      mediaInfo: JSON.stringify({
        video_resources: video_resources,
      }),
    });
  },
  // 改成 19 张图片
  changeMediaInfoTooLong() {
    this.setData({
      mediaInfo: JSON.stringify({
        image_resources: tooLongImage.slice(0),
      }),
    });
  },

  // ========== 用户选择本地媒体相关方法 ==========

  // 用户选择本地媒体文件
  chooseUserMedia() {
    const that = this;
    xhs.chooseMedia({
      count: 18, // 最多选择18个文件
      mediaType: ['image', 'video'], // 支持图片和视频
      sourceType: ['album', 'camera'], // 支持相册和拍摄
      maxDuration: 60, // 视频最长60秒
      camera: 'back', // 默认后置摄像头
      success(res) {
        console.log('用户选择媒体成功:', res);
        const tempFiles = res.tempFiles;

        if (tempFiles && tempFiles.length > 0) {
          // 检查是否混合选择了图片和视频
          const imageFiles = tempFiles.filter(file => file.fileType === 'image');
          const videoFiles = tempFiles.filter(file => file.fileType === 'video');

          if (imageFiles.length > 0 && videoFiles.length > 0) {
            xhs.showModal({
              title: '提示',
              content: '不能同时选择图片和视频，请重新选择',
              showCancel: false
            });
            return;
          }

          // 检查视频数量
          if (videoFiles.length > 1) {
            xhs.showModal({
              title: '提示',
              content: '只能选择1个视频文件',
              showCancel: false
            });
            return;
          }

          // 检查图片数量
          if (imageFiles.length > 18) {
            xhs.showModal({
              title: '提示',
              content: '最多只能选择18张图片',
              showCancel: false
            });
            return;
          }

          that.setData({
            userSelectedMedia: tempFiles,
            userSelectedMediaType: tempFiles[0].fileType
          });

          // 转换为mediaInfo格式
          that.convertUserMediaToInfo();
        }
      },
      fail(err) {
        console.error('用户选择媒体失败:', err);
        xhs.showModal({
          title: '选择失败',
          content: err.errMsg || '选择媒体文件失败',
          showCancel: false
        });
      }
    });
  },

  // 将用户选择的媒体转换为mediaInfo格式
  convertUserMediaToInfo() {
    const { userSelectedMedia, userSelectedMediaType } = this.data;

    if (!userSelectedMedia || userSelectedMedia.length === 0) {
      return;
    }

    let mediaInfo = {};

    if (userSelectedMediaType === 'image') {
      // 转换图片资源
      mediaInfo.image_resources = userSelectedMedia.map(file => ({
        url: file.tempFilePath,
        width: file.width || 0,
        height: file.height || 0,
        size: file.size || 0
      }));
    } else if (userSelectedMediaType === 'video') {
      // 转换视频资源
      const videoFile = userSelectedMedia[0];
      mediaInfo.video_resources = {
        video_url: videoFile.tempFilePath,
        cover_url: videoFile.thumbTempFilePath || '', // 视频封面
        duration: videoFile.duration || 0,
        width: videoFile.width || 0,
        height: videoFile.height || 0,
        size: videoFile.size || 0
      };
    }

    console.log("%c Line:226 🍖 mediaInfo", "font-size:16px;color:#465975", mediaInfo);

    this.setData({
      userMediaInfo: JSON.stringify(mediaInfo)
    });

    // 调试信息：打印转换后的媒体信息
    console.log('用户选择媒体转换完成:', {
      mediaType: userSelectedMediaType,
      fileCount: userSelectedMedia.length,
      mediaInfo: mediaInfo,
      mediaInfoString: JSON.stringify(mediaInfo)
    });

    // 额外验证：确保数据正确设置
    console.log('验证userMediaInfo设置:', this.data.userMediaInfo);
  },

  // 清空用户选择的媒体
  clearUserMedia() {
    this.setData({
      userSelectedMedia: [],
      userSelectedMediaType: '',
      userMediaInfo: JSON.stringify({}) // 重置为空对象而不是空字符串
    });
  },
});

```

```json
{
  "navigationBarTitleText": "发小红书按钮",
  "usingComponents": {
    "showbox": "../../common/component/showbox/index",
    "box": "../../common/component/container/index"
  },
  "skeleton1": {
    "path": "./post-note-button.skeleton.xhsml",
    "options": {
      "background": "#eee",
      "animation": "shine"
    }
  },
  "skeleton": {
    "path": "post-note-button.skeleton.xhsml"
  }
}
```

::
