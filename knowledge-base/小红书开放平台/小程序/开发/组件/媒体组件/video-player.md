---
title: video-player
source_id: DO649496
directory_id: DC818836
update_time: 2025-12-09 14:50:56
path: 小红书开放平台 > 小程序 > 开发 > 组件 > 媒体组件 > video-player
---

## video-player
::Banner
短剧播放组件(for短剧行业)
::

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|album-id|string|||原片id，获取方式可见【内测中】短剧内容库接入文档
|episode-id|string|||剧集id，获取方式可见【内测中】短剧内容库接入文档
|duration|number|||指定视频时长|
|controls|boolean|true||是否显示默认播放控件（播放/暂停按钮、播放进度、时间）|
|autoplay|boolean|false||是否自动播放|
|loop|boolean|false||是否循环播放|
|muted|boolean|false||是否静音播放|
|show-mute-btn|boolean|false||是否展示静音按钮|
|initial-time|number|0||指定视频初始播放位置|
|show-progress|boolean|true||若不设置，宽度大于240时才会显示|
|show-fullscreen-btn|boolean|true||是否显示全屏按钮|
|show-play-btn|boolean|true||是否显示视频底部控制栏的播放按钮|
|show-center-play-btn|boolean|true||是否显示视频中间的播放按钮|
|object-fit|string|contain||当视频大小与 video 容器大小不一致时，视频的表现形式|
|poster|string|当前标题||视频封面的图片网络资源地址或云文件ID|
|bindplay|eventhandle|||当开始/继续播放时触发play事件|
|bindpause|eventhandle|||当暂停播放时触发 pause 事件|
|bindended|eventhandle|||当播放到末尾时触发 ended 事件|
|bindtimeupdate|eventhandle|||播放进度变化时触发，event.detail = {currentTime, duration} 。触发频率 250ms 一次|
|bindfullscreenchange|eventhandle|||视频进入和退出全屏时触发，event.detail = {fullScreen, direction}，direction 有效值为 vertical 或 horizontal|
|bindwaiting|eventhandle|||视频出现缓冲时触发|
|binderror|eventhandle|||视频播放出错时触发|
|bindprogress|eventhandle|||加载进度变化时触发，只支持一段加载。event.detail = {buffered}，百分比|
|bindloadedmetadata|eventhandle|||视频元数据加载完成时触发。event.detail = {width, height, duration}|
|bindgetsource|eventhandle|||视频元数据加载完成时触发。event.detail = {width, height, duration}|

### object-fit 的合法值
|值|说明|
|----|----|
|contain|包含|
|fill|填充|
|cover|覆盖|



### video 支持的播放格式 

未来 video 会接入同层组件，与 web 版本支持格式无法完全对齐，所以这里推荐使用可以对齐的格式

| 格式           | IOS | Android |
| -------------- | --- | ------- |
| mp4（推荐）    | √   | √       |
| mov （推荐）   | √   | √       |
| m4v            | √   | √       |
| 3gp            | X   | X       |
| avi            | X   | X       |
| webm           | X   | √       |


### 组件示例

::CodeGroup

```xhsml
<view class="container">
  <showbox title="短剧播放器(video-player)基础使用">
    <xhs-video-player 
      xhs:if="{{videoElVisible}}"
      id="video-player-test"
      class="_flex_1 myVideo"
      muted="{{true}}"
      controls="{{true}}"
      show-mute-btn="{{true}}"
      album-id="{{album_id}}"
      episode-id="{{episode_id}}"
      bindloadedmetadata="handleLoadedMetadata"
      bindplay="handlePlay"
      bindwaiting="handleWaiting"
      bindpause="handleVideoPause"
      bindended="handleVideoEnd"
      bindprogress="handleProgress"
      bindfullscreenchange="handFullscreen"
      binderror="handleError"
    >
    </xhs-video-player>
  </showbox>

  <showbox title="短剧控制">
    <box>
      <view class="video-action-input">
        <view class="video-action-input-item">
          <view class="player-text">albumId:</view>
          <view class="player-input">
            <input value="{{album_id}}" placeholder="输入剧目id" type="text" bindinput="handleAlbumId" />
          </view>
        </view>
        <view class="video-action-input-item">
          <view class="player-text">episodeId:</view>        
          <view class="player-input">
            <input value="{{episode_id}}" placeholder="输入剧集id" type="text" bindinput="handleEpisodeId" />
          </view>
        </view>
      </view>
      <view class="video-action">
        <view>
          <button class="_ui-button-transparent" bindtap="bindVideoPlay">播放</button>
          <button class="_ui-button-transparent" bindtap="bindVideoPause">暂停</button>
        </view>

        <view>
          <button class="_ui-button-transparent" bindtap="bindVideoStop">停止</button>
          <button class="_ui-button-transparent" bindtap="bindVideoSeek">跳到第10秒</button>
          <button class="_ui-button-transparent" bindtap="toggleVisible">控制播放器展示</button>
        </view>
      </view>
    </box>
  </showbox>

  <showbox 
    xhs:for="{{album_2_episode_list}}" 
    xhs:for-item="albumItem" 
    title="剧目: {{albumItem.albumName}}"
  >
    <box>
      <view class="album-container">
        <button 
          xhs:for="{{ albumItem.episodeList }}" 
          xhs:for-item="episode" 
          class="album-item" 
          data-albumId="{{albumItem.albumId}}"
          data-episodeId="{{episode.episodeId}}"
          bindtap="handleEpisodeChange">
          {{episode.episodeName}}
        </button>
      </view>
    </box>
  </showbox>
</view>
```

```css

.video-action button {
  margin: 10rpx;
  flex: 1;
}

.video-action-input .video-action-input-item {
  display: flex;
  align-items: center;
  height: 60rpx;
  margin-bottom: 20rpx;
}

.video-action-input .player-text {
  width: 180rpx;
  font-weight: bolder;
  font-size: 26rpx;
}

.video-action-input .player-input {
  flex: 1;
  border-bottom: 1rpx solid rgba(128, 128, 128, 0.5);
}

.video-action > view {
  display: flex;
}

.video-show {
  padding: 10rpx;
  border-radius: 12rpx !important;
  overflow: hidden !important;
  padding-top: 10rpx;
  padding-bottom: 0;
}

.myVideo {
  border-radius: 12rpx !important;
}

.video-show video {
  width: 100%;
  border-radius: 12rpx;
}


._ui-button-transparent {
  background-color: white;
  border: 1rpx solid #ff2442;
  color: rgba(255, 36, 66, 1);
}

.album-container {
  display: grid;
  grid-template-columns: 33.33% 33.33% 33.33%; /* 每列占 33.33% */
  grid-template-rows: auto; /* 行高根据内容自动适配 */
  gap: 10rpx; /* 设置子项之间的间距 */
}

.album-container .album-item {
  background-color: white;
  border: 1rpx solid #ff2442;
  color: rgba(255, 36, 66, 1);
}

.album-container .album-item:active {
  background-color: #ff2442;
  color: white;
}
```


```js

const demo2Methods = {
  handleLoadedMetadata(e) {
    console.log('----------lemon video handleLoadedMetadata', e, this.videoContext);
    if (this.videoContext) {
      this.videoContext.play();
    }
  },
  handlePlay(e)  {
    console.log('----------lemon video handlePlay', e);
  },
  handleWaiting(e) {
    console.log('----------lemon video handleWaiting', e);
  },
  handleVideoTimeUpdate(e) {
    console.log('----------lemon video time update', e);
  },
  handleVideoPause(e) {
    console.log('----------lemon video pause', e);
  },
  handleVideoEnd() {
    console.log('----------lemon video end', e);
  },
  handleProgress(e) {
    console.log('----------lemon video handleProgress', e);
  },
  handFullscreen(isFullscreen) {
    console.log('----------lemon video full screen', isFullscreen);
  },
  handleError(e) {
    console.log('----------lemon video handleError', e);
    console.log('视频错误信息:');
    console.log(e.detail.errMsg);
  },
};

Page({
  onShareAppMessage() {
    return {
      title: 'video',
      path: 'page/component/pages/video/video'
    };
  },
  data: {
    videoElVisible: true,
    // 剧目id
    album_id: '674548b2c1f9020001e9f9d1',
    // 剧集id
    episode_id: '674548b2c1f9020001e9f9d2',

    // 剧目列表
    album_2_episode_list: [
      {
        albumId: "674548b2c1f9020001e9f9d1",
        albumName: "测试剧目1",
        episodeList: [
          {
            "episodeName": "第一集",
            "episodeId": "674548b2c1f9020001e9f9d2",
          },
          {
            "episodeName": "第二集",
            "episodeId": "674548b2c1f9020001e9f9d3",
          }
        ]
      }
    ],
    height: 200,
  },
  onReady() {
    this.videoContext = xhs.createVideoContext('video-player-test');
  },
  bindVideoPlay() {
    this.videoContext.play();
  },
  bindVideoPause() {
    this.videoContext.pause();
  },
  bindVideoStop() {
    this.videoContext.stop();
  },
  bindVideoSeek() {
    this.videoContext.seek(10);
  },
  toggleVisible() {
    this.setData({
      videoElVisible: !this.data.videoElVisible
    });
  },
  /** demo2 相关方法 */
  ...demo2Methods,
  
  // 处理剧集 id
  handleEpisodeId(e) {
    this.setData({
      episode_id: e.detail.value
    });
  },
  // 处理剧目 id
  handleAlbumId(e) {
    this.setData({
      album_id: e.detail.value
    });
  },
  // 处理剧集切换
  handleEpisodeChange(e) {
    const { albumid, episodeid } = e.currentTarget.dataset;
    console.log('----------lemon video handleEpisodeChange', albumid, episodeid);
    this.setData({
      album_id: albumid,
      episode_id: episodeid
    });
  }
});
```

```json
{
    "navigationBarTitleText": "视频",
    "usingComponents": {
        "showbox": "../../common/component/showbox/index",
        "box": "../../common/component/container/index"
    }
}
```

::
