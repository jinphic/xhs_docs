---
title: xhs.getShareInfo
source_id: DO012391
directory_id: DC056056
update_time: 2024-11-28 20:06:27
path: 小红书开放平台 > 小程序 > 开发 > JS API > 转发 > getShareInfo
---

>  基础库 > 3.108.x, 客户端 > 8.57 版本 开始支持，低版本需做兼容处理。(以 Promise 风格 调用：不支持)


## 功能描述
客户端 > 8.57, 基础库 > 3.108.x 以后的版本，分享出去的链接将包含 shareTicket 信息，当用户点开小程序时，开发者可以通过 xhs.getShareInfo 获取到以下分享者信息：
分享者的open_id（可以针对分享者行为来给予一定的激励）
点开小程序的用户所在的加密群ID（可以用于统计分享者分享给了多少个不同的群）


## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|shareTicket|string||是|分享的凭证，可通过 App.onLanuch/App.onShow/xhs.getLaunchOptionsSync/xhs.getEnterOptionsSync 等方式获取|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


代码示例
```js

Page({
  data: {
    shareTicket: '',
  }, 
  onReady() {
    const options = xhs.getEnterOptionsSync();
    this.setData({ shareTicket: options.shareTicket });
  },
  getShareInfo() {
    if (!this.data.shareTicket) {
      xhs.showToast({ title: '请先获取 shareTicket' });
      return;
    }

    let _this = this;

    xhs.getShareInfo({ 
      shareTicket: _this.data.shareTicket,
      success(res) {
        console.log('getShareInfo success', res);
        _this.setData({ shareInfo: '获取 shareInfo 信息成功：' + JSON.stringify(res) });
      },
      fail(err) {
        console.log('getShareInfo fail', err);
        _this.setData({ shareInfo: '获取 shareInfo 信息失败：' + JSON.stringify(err) });
      }
    });
  }
});

```

## 案例截图
<image width="200" src="https://picasso-static.xiaohongshu.com/fe-platform/5ff9edf541250bf30e225305a1d1a145899c59c9.jpg" />

## 返回参数示例

|参数名|类型|说明|
|----|----|----|
|open_share_Id|string| 分享者的 open_id |
|open_g_id|string| 通过群聊进入时的群 id |
|open_id|string| 点击分享链接进入的用户的 open_id (与当前用户 open_id 一致) |

::Banner
---
title: Tips
---
- 当前功能暂无需申请，可直接通过 api 接口进行获取
- 未调用登录（xhs.login）可能导致该接口获取异常
- 小游戏暂不支持该能力
-在复制链接、站内/外转发群聊或私信等场景下，分享返回参数会有差异(群id或用户id)
::
