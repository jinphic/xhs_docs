---
title: web-view
source_id: DO294768
directory_id: DC871037
update_time: 2026-01-27 10:39:30
path: 小红书开放平台 > 小程序 > 开发 > 组件 > 开放能力 > web-view
---

## 注意⚠️

### IDE 侧 web-view 组件底层实现

**从2.8.2开始，IDE上web-view组件切换成electron webview组件，不在受以下限制，且可点击模拟器右下角瓢虫按钮调试webview，请尽快更新到此版本，IDE -> 详情 -> 本地设置 需设置基础库版本 >= 3.142.0**

对于小于2.8.2的用户：

IDE中 web-view 组件基于 iframe。受浏览器安全策略（如 [SameSite](https://developer.mozilla.org/zh-CN/docs/Web/HTTP/Reference/Headers/Set-Cookie#samesitesamesite-value)）影响，跨站或 iframe 场景下 Cookie 默认可能不会被携带。

为避免在 iframe 场景下跳转子页面或发起请求时出现 Cookie 丢失的问题，IDE 会对 iframe 相关的请求进行拦截，在可控场景中为 Cookie 自动附加 SameSite=None; Secure，也就意味着网站必须使用https协议。

当页面通过 JavaScript 写入 Cookie（document.cookie）时，IDE无法拦截。若存在子页面之间共享 Cookie 的需求，请在代码中显式设置 SameSite=None; Secure，并正确配置 domain/path 等属性，同样网站必须使用https协议。
示例： `document.cookie = "username=JohnDoe; max-age=3600; domain=.example.com; path=/; secure; samesite=None";`


**以上为开发期在 IDE 模拟器中的兼容策略。真机环境（真机调试、预览版、体验版、正式版）以系统浏览器/WebView 的实际策略为准。**

### 真机侧 web-view 组件底层实现

- iOS：WKWebView
- Android：小红书自研 R1 内核，或者 Android 原生 WebView 


------------------------------------

## web-view
承载网页的容器

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|src|string|none||webview 指向网页的链接|
|bindmessage|eventhandler|false||网页向小程序 postMessage 时，会在特定时机（小程序后退、组件销毁、分享）触发并收到消息。e.detail = { data }，data是多次 postMessage 的参数组成的数组|
|bindload|eventhandler|50||网页加载成功时候触发此事件。e.detail = { src }|
|binderror|eventhandler|400||网页加载失败的时候触发此事件。e.detail = { src }|



## JSSDK
作用：网页中可使用JSSDK所提供的api与小程序容器进行通信

最新版本下载地址： [JSSDK 3.9.3](https://fe-static.xhscdn.com/xhs-mp/open/js/xiaohongshu-3.9.3.js)

引入方式：
``` html
<script type="text/javascript" src="https://fe-static.xhscdn.com/xhs-mp/open/js/xiaohongshu-3.9.3.js"></script>
<script>
   xhs.miniProgram.postMessage({ data: 'foo' })
   xhs.miniProgram.postMessage({ data: {foo: 'bar'} })
</script>
```
 

#### 支持的接口有：

| 接口名                           | 说明                                                                                          | 版本  |
| -------------------------------- | --------------------------------------------------------------------------------------------- | ----- |
| xhs.miniProgram.navigateTo       | 参数与小程序接口一致                                                                          |       |
| xhs.miniProgram.navigateBack     | 参数与小程序接口一致                                                                          |       |
| xhs.miniProgram.switchTab        | 参数与小程序接口一致                                                                          |       |
| xhs.miniProgram.reLaunch         | 参数与小程序接口一致                                                                          |       |
| xhs.miniProgram.redirectTo       | 参数与小程序接口一致                                                                          |       |
| xhs.miniProgram.postMessage      | 向小程序发送消息，会在以下特定时机触发组件的message事件：小程序后退、组件销毁、分享、复制链接; <br/> **传递参数时需要以postMessage(params: { data: any }) 的形式传输，将可被JSON序列化的业务数据放到data字段上进行传输** | 3.9.3 |
| xhs.miniProgram.getLocation      | 参数与小程序接口一致                                                                          | 3.3.3 |
| xhs.miniProgram.makePhoneCall    | 参数与小程序接口一致                                                                          | 3.4.2 |
| xhs.miniProgram.setClipboardData | 参数与小程序接口一致                                                                          | 3.4.2 |
| xhs.miniProgram.getNetworkType   | 参数与小程序接口一致                                                                          | 3.4.2 |
| xhs.miniProgram.chooseImage      | 参数与小程序接口一致                                                                          | 3.4.2 |
| xhs.miniProgram.previewImage     | 参数与小程序接口一致                                                                          | 3.4.2 |
| xhs.miniProgram.openShare        | 详见[下方说明](DC871037#anchorId-xhsminiprogramopenshare-%E4%BC%A0%E5%8F%82%E8%AF%B4%E6%98%8E)                                                                          | 3.4.2 |
| xhs.miniProgram.login            | 参数与小程序接口一致                                                                          | 3.4.2 |

### xhs.miniProgram.openShare 传参说明
| 字段     | 说明                                                                                                                     | 默认值                 | 备注 |
| -------- | ------------------------------------------------------------------------------------------------------------------------ | ---------------------- | -------- |
| path     | 转发的路径                                                                                                               | 当前页面路径           |    |
| shareType     | 分享转发的模式                                                                                                               | 必填           |  详见[下方说明](DC871037#anchorId-sharetype-%E5%AD%97%E6%AE%B5%E5%80%BC%E8%AF%B4%E6%98%8E)  |
| title    | 自定义标题，即聊天群组内分享内容显示的标题                                                                               | 当前小组件名称         |    |
| query    | 自定义页面路径中携带的参数，如 path?a=1&b=2 的 “?” 后面部分                                                              | 当前页面路径携带的参数 |    |
| imageUrl | 自定义图片路径，可以是本地文件或者网络图片(IOS 客户端路径中如果含中文需要encode) 。支持 PNG 及 JPG，显示图片长宽比是 1:1 | 默认使用小组件 Logo    |    |
| content  | 好友分享的内容描述                                                                                                       | 默认取小组件描述       |    |
| externalImageUrl | 分享到小红书站外的截图字段 (用于站外 h5 落地页展示，不传默认容器截取栈顶页面) | null |  |

#### shareType 字段值说明
| 字段     | 说明   |                                                                                                               
| -------- | ----- |
| **normal**     | 分享小红书站内好友 |                                                                                                           
| **wx_friends**     | 分享微信好友 |    
| **wx_moments**     | 分享微信朋友圈 |    


**示例代码**
```js
xhs.miniProgram.openShare({
  shareType: 'wx_friends',
  path: 'pages/name/test',
  title: '自定义转发标题',
  query: 'a=1&b=2 ',
  imageUrl: 'http://localhost/a.png',
  content: '自定义描述',
})
```

## 域名白名单
web-view 打开的站点，需要设置域名白名单

## 如何判断当前宿主是小红书APP？
业务H5通过`userAgent`判断当前是否为小红书环境。
```js
if(navigator.userAgent.includes('xhsminiapp')){
   xhs.miniProgram.postMessage({ data: 'foo' })
   xhs.miniProgram.postMessage({ data: {foo: 'bar'} })
}
```

## 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/970de34db032c1b5b24be1fced4de3cf507d3778/xhsdiscoverminiapp63e30be6f5674e00017a4576component-caseweb-viewweb-view.png" width="200" height="200">

## 代码示例

::CodeGroup

```xhsml
<web-view 
  bindload="handleLoad"
  binderror="handleError"
  bindmessage="handleMessage"
  src="{{url}}"
></web-view>
```

```js

const env = globalThis.env;

const getEnv = (env) => {
  if (env === 'sit'){
    return '.sit';
  } 

  if (env === 'beta'){
    return '.beta';
  }

  return '';

};

// const url = `https://www${getEnv(env)}.xiaohongshu.com/miniapp/mid-page?fullscreen=true&disableDragBack=yes&disableBackForwardNavigationGestures=true&source=12345`
const url = `https://e${getEnv(env)}.xiaohongshu.com/home`;

Page({
  onShareAppMessage() {
    return {
      title: 'webview',
      path: 'page/component/pages/webview/webview',
    };
  },
  data: {
    url: url,
  },
  onLoad() {
    console.log('onLoad');
  },
  handleLoad(e) {
    console.log('webview load', e);
  },
  handleError(e) {
    console.log('webview error', e);
  },
  handleMessage(e) {
    console.log('webview message', JSON.stringify(e));
  },
});
```

```json
{
  "navigationBarTitleText": "webview"
}
```

::
