---
title: xhs.offError
source_id: DO628195
directory_id: DC228344
update_time: 2025-04-10 15:29:28
path: 小红书开放平台 > 小程序 > 开发 > JS API > 基础 > 小程序 > 应用级事件 > offError
---

> 以Promise风格调用： 不支持

取消监听小程序错误事件。
<br/>
## 参数
**function callback**
<br/>
小程序错误事件的回调函数

## 实例代码

::CodeGroup

``` html
<view class="content">
    <text class="title">监听小程序错误事件:</text>
    <view class="result-wrap">
        <view class="result" xhs:if="{{isOffError}}">已取消监听</view>
        <view class="result" xhs:else>{{err ? err : '事件监听中...'}}</view>
    </view>
    <button type="primary" size="default" bindtap="handleTap" xhs:if="{{ err.length === 0 || isOffError }}"> 触发错误 </button>
    <button size="default" class="clear-btn" bindtap="clearErr" xhs:if="{{ err.length !== 0 && !isOffError }}"> 清空报错结果 </button>
    <button type="primary" size="default" bindtap="offError" xhs:if="{{ !isOffError }}"> 取消监听错误事件 </button>
    <button type="primary" size="default" bindtap="onError" xhs:else> 监听错误事件 </button>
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
    margin-top: 20rpx;
    padding: 20rpx;
    width: 100%;
    background-color: #fff;
}
.result {
    font-size: 15px;
    color: #999999;
}
button {
    margin: 20rpx 0;
}

```
``` js
Page({
  data: {
    err: "",
    isOffError: false
  },
  onLoad() {
    this.onError();
  },
  handleTap() {
    if (this.data.isOffError) {
      xhs.showToast({
        title: "已取消监听 onError，无法监听到触发的错误",
        icon: "none"
      });
      return;
    }
    throw new Error("handleTap error"); // 当触发该函数时，会报错 Uncaught Error: handleTap error
  },
  clearErr() {
    this.setData({
      err: ""
    })
  },
  offError() {
    xhs.offError(this.handleError);
    this.setData({
      isOffError: true,
      err: ""
    })
    xhs.showToast({
      title: "offError success",
      icon: "none",
      duration: 3000,
    });
  },
  onError() {
    this.setData({
      isOffError: false
    }, () => {
      xhs.onError(this.handleError);
    });
    xhs.showToast({
      title: "onError success",
      icon: "none",
      duration: 3000,
    });
  },
  handleError(e) {
    console.log(e);
    this.setData({
      err: e
    })
  },
})
```
::
