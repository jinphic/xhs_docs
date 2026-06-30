---
title: image
source_id: DO860471
directory_id: DC196783
update_time: 2025-12-09 15:39:46
path: 小红书开放平台 > 小程序 > 开发 > 组件 > 媒体组件 > image
---

## image
图片。支持 JPG、PNG、SVG、WEBP、GIF 等格式

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|src|string|||图片资源地址|
|mode|string|scaleToFill||图片裁剪、缩放的模式|
|lazy-load|boolean|true||图片懒加载|
|binderror|eventhandle|||当错误发生时触发，event.detail = {errMsg}|
|bindload|eventhandle|||当图片载入完毕时触发，event.detail = {height, width}|

### mode 的合法值
|值|说明|
|----|----|
|scaleToFill|缩放模式，不保持纵横比缩放图片，使图片的宽高完全拉伸至填满 image 元素|
|aspectFit|缩放模式，保持纵横比缩放图片，使图片的长边能完全显示出来。也就是说，可以完整地将图片显示出来。|
|aspectFill|缩放模式，保持纵横比缩放图片，只保证图片的短边能完全显示出来。也就是说，图片通常只在水平或垂直方向是完整的，另一个方向将会发生截取。|
|widthFix|缩放模式，宽度不变，高度自动变化，保持原图宽高比不变|
|heightFix|缩放模式，高度不变，宽度自动变化，保持原图宽高比不变|
|top|裁剪模式，不缩放图片，只显示图片的顶部区域|
|bottom|裁剪模式，不缩放图片，只显示图片的底部区域|
|center|裁剪模式，不缩放图片，只显示图片的中间区域|
|left|裁剪模式，不缩放图片，只显示图片的左边区域|
|right|裁剪模式，不缩放图片，只显示图片的右边区域|
|top left|裁剪模式，不缩放图片，只显示图片的左上边区域|
|top right|裁剪模式，不缩放图片，只显示图片的右上边区域|
|bottom left|裁剪模式，不缩放图片，只显示图片的左下边区域|
|bottom right|裁剪模式，不缩放图片，只显示图片的右下边区域|



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/1a3be5f9cd56351730524ecbf5bdab449da42f95/xhsdiscoverminiapp63e30be6f5674e00017a4576component-caseimageimage.png" width="200" height="200">

### 组件示例

<img src="https://picasso-static.xiaohongshu.com/fe-platform/f8fcd591c83bd3861d9c0e4d850faa71948d9739.jpg" width="411">


::CodeGroup

```xhsml
  <view class="container">
  <showbox title="{{item.text}}" xhs:for="{{array}}" xhs:for-item="item">
    <box>
      {{isLazyLoad}}
      <image bindtap="onClick" lazyLoad="{{isLazyLoad}}" style="width: 200px; height: 200px; background-color: #eeeeee;" mode="{{item.mode}}" src="{{src}}" animation="{{animation}}"></image>
    </box>
  </showbox>

  <showbox title="图片加载失败">
    <box>
      <view class="section__ctn">
        <image style="width: 200px; height: 200px; background-color: #eeeeee;" src="http://404.com" binderror="onError"></image>
      </view>
    </box>
  </showbox>
</view>

```

```css
.page-section-ctn {
  text-align: center;
}

.image {
  margin-top: 15px;
  width: 345px;
  height: 225px;
}

.test {
  border-radius: 10px;
}
```

```js
const __templateJs = require("./templates.js");
const __mergePageOptions = require("../../util/mergePageOptions.js");
Page(__mergePageOptions({
  onShareAppMessage() {
    return {
      title: 'image',
      path: 'page/component/pages/image/image'
    };
  },
  data: {
    apiData: {
      content: '',
      success: false,
      fail: false,
      complete: false
    },
    imageUrl: 'https://ci.xiaohongshu.com/83074709-0d05-4d1c-9d38-24a8e910d914',
    webpImageURL: 'https://picasso-static.xiaohongshu.com/fe-platform/a30616b87ce2fcb1d9fd76a9e1b1e18d3b64aa53.webp',
    array: [{
      mode: 'scaleToFill',
      text: 'scaleToFill：不保持纵横比缩放图片，使图片完全适应'
    }, {
      mode: 'aspectFit',
      text: 'aspectFit：保持纵横比缩放图片，使图片的长边能完全显示出来'
    }, {
      mode: 'aspectFill',
      text: 'aspectFill：保持纵横比缩放图片，只保证图片的短边能完全显示出来'
    }, {
      mode: 'top',
      text: 'top：不缩放图片，只显示图片的顶部区域'
    }, {
      mode: 'bottom',
      text: 'bottom：不缩放图片，只显示图片的底部区域'
    }, {
      mode: 'center',
      text: 'center：不缩放图片，只显示图片的中间区域'
    }, {
      mode: 'left',
      text: 'left：不缩放图片，只显示图片的左边区域'
    }, {
      mode: 'right',
      text: 'right：不缩放图片，只显示图片的右边边区域'
    }, {
      mode: 'top left',
      text: 'top left：不缩放图片，只显示图片的左上边区域'
    }, {
      mode: 'top right',
      text: 'top right：不缩放图片，只显示图片的右上边区域'
    }, {
      mode: 'bottom left',
      text: 'bottom left：不缩放图片，只显示图片的左下边区域'
    }, {
      mode: 'bottom right',
      text: 'bottom right：不缩放图片，只显示图片的右下边区域'
    }],
    src: 'https://res.wx.qq.com/wxdoc/dist/assets/img/0.4cb08bb4.jpg'
  },
  resetApiData() {
    this.setData({
      apiData: {
        success: false,
        fail: false,
        complete: false,
        content: ''
      }
    });
  },
  updateApiData(content) {
    const apiData = {
      ...this.data.apiData
    };
    apiData.success = true;
    apiData.content = `${content}`;
    this.setData({
      apiData
    });
  },
  onError(e) {
    this.resetApiData();
    this.updateApiData(JSON.stringify({
      e,
      msg: '图片加载失败'
    }));
  },
  onLoad(e) {
    this.resetApiData();
    this.updateApiData(JSON.stringify({
      e,
      msg: '图片onLoad'
    }));
    setTimeout(() => {
      this.removeSkeleton?.();
    }, 1000);
  }
}, __templateJs));

```

```json
{
  "navigationBarTitleText": "图片",
  "usingComponents": {
    "showbox": "../../common/component/showbox/index",
    "box": "../../common/component/container/index"
  },
  "skeleton": { "path": "./image.skeleton.xhsml" }
}
```

::
