---
title: xhs.uploadTaskOffHeadersReceived
source_id: DO682512
directory_id: DC399693
update_time: 2024-11-14 11:47:47
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 网络 > 上传 > uploadTaskOffHeadersReceived
---

> 以Promise风格调用： 不支持。

取消监听 HTTP Response Header 事件



## 示例代码
```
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
