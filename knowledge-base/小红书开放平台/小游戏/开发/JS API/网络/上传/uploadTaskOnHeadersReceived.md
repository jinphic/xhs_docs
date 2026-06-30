---
title: xhs.uploadTaskOnHeadersReceived
source_id: DO973072
directory_id: DC487435
update_time: 2024-11-14 11:47:47
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 网络 > 上传 > uploadTaskOnHeadersReceived
---

> 以Promise风格调用： 不支持。

监听 HTTP Response Header 事件。会比请求完成事件更早

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|callback|function||否|HTTP Response Header 事件的回调函数|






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

uploadTask.onHeadersReceived(res => {
  //
})
```
