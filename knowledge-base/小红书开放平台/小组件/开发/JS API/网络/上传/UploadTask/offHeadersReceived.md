---
title: xhs.uploadTaskOffHeadersReceived
source_id: DO120873
directory_id: DC615184
update_time: 2024-11-28 20:15:30
path: 小红书开放平台 > 小组件 > 开发 > JS API > 网络 > 上传 > UploadTask > offHeadersReceived
---

> 以Promise风格调用： 不支持。

取消监听 HTTP Response Header 事件



## 示例代码
```js
const uploadTask = xhs.uploadFile({
  url: 'http://example.xiaohongshu.com/upload', //仅为示例，非真实的接口地址
  filePath: tempFilePaths[0],
  name: 'file',
  success (res){
    const data = res.data
    //do something
  }
})

uploadTask.offHeadersReceived()
```
