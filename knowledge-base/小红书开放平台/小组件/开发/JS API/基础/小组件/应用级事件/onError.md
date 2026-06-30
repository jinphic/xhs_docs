---
title: xhs.onError
source_id: DO860270
directory_id: DC825586
update_time: 2025-04-10 15:30:18
path: 小红书开放平台 > 小组件 > 开发 > JS API > 基础 > 小组件 > 应用级事件 > onError
---

> 以Promise风格调用： 不支持

监听小程序错误事件。如脚本错误或 API 调用报错等。该事件与 [App.onError](DC401579#anchorId-onerrorstring-error) 的回调时机与参数一致
<br/>
## 参数
**function callback**
<br/>
小程序错误事件的回调函数

#### 参数
**any error**
<br/>
错误信息，包含堆栈

## 实例代码

::CodeGroup

``` html
<view class="content">
    <text class="title">监听小程序错误事件:</text>
    <view class="result-wrap">
        <text class="result">{{err ? err : '事件监听中...'}}</text>
    </view>
    <button type="primary" size="default" bindtap="handleTap"> 触发错误 </button>
    <button size="default" class="clear-btn" bindtap="clearErr" disabled="{{!err}}"> 清空报错结果 </button>
</view>
```

``` css
.content{
    padding: 0 20rpx 50rpx 20rpx;
    word-break:break-all;
}
.title{
    font-weight: bold;
}
.result-wrap {
    display: block;
    box-sizing: border-box;
    padding: 20rpx;
    width: 100%;
}
.result {
    font-size: 15px;
    color: #999999;
}
.clear-btn {
    margin-top: 20rpx;
}
```
``` js
Page({
  data: {
    err: ""
  },
  onLoad: function (options) {
    xhs.onError(e => {
      // 监听到在 handleTap 中的 throw error
      // 打印出来的结果是
      // USER_RUNTIME_ERROR: at pages/index/index tap event handleTap error
      console.log(e);
      this.setData({
        err: e
      })
    });
  },
  handleTap() {
    throw new Error("handleTap error"); // 当触发该函数时，会报错 Uncaught Error: handleTap error
  },
  clearErr() {
    this.setData({
      err: ''
    })
  }
})
```
::
