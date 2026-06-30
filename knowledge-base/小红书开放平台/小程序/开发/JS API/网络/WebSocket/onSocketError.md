---
title: xhs.onSocketError
source_id: DO155829
directory_id: DC825697
update_time: 2025-04-10 15:51:22
path: 小红书开放平台 > 小程序 > 开发 > JS API > 网络 > WebSocket > onSocketError
---

> 以Promise风格调用： 不支持

监听 WebSocket 错误事件
<br/>
## 参数
**function callback**
<br/>

#### 参数
|属性|类型|说明|
|----|----|----|
errMsg|string|错误信息|
<br/>

## 实例代码

``` js
// 监听 WebSocket 错误事件
xhs.onSocketError((res) => {
  console.error('WebSocket 发生错误:', res.errMsg);

  // 可以在这里进行错误处理，例如重连或提示用户
  if (res.errMsg) {
    console.log('错误详情:', res.errMsg);
  }
});
```
