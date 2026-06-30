---
title: video
source_id: DO616555
directory_id: DC375026
update_time: 2025-12-09 15:40:07
path: 小红书开放平台 > 小组件 > 开发 > 组件 > 媒体组件 > video
---

## video
视频

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|src|string|||要播放视频的资源地址，支持网络路径、本地临时路径、云文件ID|
|duration|number|||指定视频时长|
|controls|boolean|true||是否显示默认播放控件（播放/暂停按钮、播放进度、时间）|
|danmu-list|array|||弹幕列表|
|danmu-btn|boolean|false||是否显示弹幕按钮，只在初始化时有效，不能动态变更|
|enable-danmu|boolean|false||是否展示弹幕，只在初始化时有效，不能动态变更|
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
| m3u8  （推荐） | √   | √       |
| webm           | X   | √       |


### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/492f04673aec469b6ac80a0d7b92794fd2617455/xhsdiscoverminiapp649bcf45be816d0051838458pagescomponentvideovideo.png" width="200" height="200">

### 组件示例

<img src="https://picasso-static.xiaohongshu.com/fe-platform/39851edf6be780db00ebcdb4cd568ccf2636a36c.jpg" width="411">

::CodeGroup

```xhsml
<view class="container">
  <view class="video-show">
    <video 
      id="myVideo" 
      class="_flex_1 myVideo"
      muted="{{true}}" 
      autoplay="{{false}}" 
      enableDanmu="{{true}}"
      show-center-play-btn="{{false}}" 
      show-mute-btn="{{showMute}}"
      bindloadedmetadata="bindloadedmetadata"
      src="https://sf1-cdn-tos.huoshanstatic.com/obj/media-fe/xgplayer_doc_video/mp4/xgplayer-demo-360p.mp4">
    </video>
  </view>

  <showbox title="基础使用">
    <box>
      <view class="video-action">
        <view>
          <button class="_ui-button-transparent" bindtap="bindVideoPlay">播放</button>
          <button class="_ui-button-transparent" bindtap="bindVideoPause">暂停</button>
        </view>

        <view>
          <button class="_ui-button-transparent" bindtap="bindVideoStop">停止</button>
          <button class="_ui-button-transparent" bindtap="bindVideoSeek">跳到第10秒</button>
        </view>
      </view>
    </box>
  </showbox>
</view>
```

```css


.video-action button {
  margin: 10px;
  flex: 1;
}

.video-action > view {
  display: flex;
}


.video-show {
  padding: 10px;
  border-radius: 12px !important;
  overflow: hidden !important;
  padding-top: 10px;
  padding-bottom: 0;
}

.myVideo {
  border-radius: 12px !important;
}

.video-show video {
  width: 100%;
  border-radius: 12px;
}

._ui-button-transparent {
  background-color: white;
  border: 1px solid #ff2442;
  color: rgba(255, 36, 66, 1);
}
```

```js
const __templateJs = require("./templates.js");
const __mergePageOptions = require("../../util/mergePageOptions.js");
function getRandomColor() {
  const rgb = [];
  for (let i = 0; i < 3; ++i) {
    let color = Math.floor(Math.random() * 256).toString(16);
    color = color.length === 1 ? `0${color}` : color;
    rgb.push(color);
  }
  return `#${rgb.join('')}`;
}
Page(__mergePageOptions({
  onShareAppMessage() {
    return {
      title: 'video',
      path: 'page/component/pages/video/video'
    };
  },
  onReady() {
    this.videoContext = xhs.createVideoContext('myVideo');
  },
  inputValue: '',
  data: {
    enableAutoRotation: true,
    src: '',
    danmuList: [{
      text: '第 1s 出现的弹幕',
      color: '#ff0000',
      time: 1
    }, {
      text: '第 3s 出现的弹幕',
      color: '#ff00ff',
      time: 3
    }],
    height: 200,
    showMute: false
  },
  bindInputBlur(e) {
    this.inputValue = e.detail.value;
  },
  bindButtonTap() {
    const that = this;
    xhs.chooseVideo({
      sourceType: ['album', 'camera'],
      maxDuration: 60,
      camera: ['front', 'back'],
      success(res) {
        that.setData({
          src: res.tempFilePath
        });
      }
    });
  },
  bindVideoEnterPictureInPicture() {
    console.log('进入小窗模式');
  },
  bindVideoLeavePictureInPicture() {
    console.log('退出小窗模式');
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
  bindVideoSendDanmu() {
    this.videoContext.sendDanmu({
      text: '小红书小程序',
      color: getRandomColor(),
      time: 12
    });
  },
  videoErrorCallback(e) {
    console.log('视频错误信息:');
    console.log(e.detail.errMsg);
  },
  handleSwitchChange(e) {
    this.setData({
      enableAutoRotation: e.detail.value
    });
  },
  handleVideoEnd() {
    console.log('----------lemon video end');
  },
  handleVideoTimeUpdate() {
    console.log('----------lemon video time update');
  },
  handFullscreen() {
    console.log('----------lemon video full screen');
  },
  handleWaiting() {
    console.log('----------lemon video handleWaiting');
  },
  handleError() {
    console.log('----------lemon video handleError');
  },
  handleProgress() {
    console.log('----------lemon video handleProgress');
  },
  handleLoadedMetadata() {
    console.log('----------lemon video handleLoadedMetadata');
  },
  bindVideoMute() {
    this.setData({
      showMute: !this.data.showMute
    });
  },
  bindloadedmetadata(e) {
    console.log('bindloadedmetadata', e);
  }
}, __templateJs));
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
