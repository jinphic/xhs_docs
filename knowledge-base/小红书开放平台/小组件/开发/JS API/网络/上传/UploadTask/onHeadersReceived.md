---
title: xhs.uploadTaskOnHeadersReceived
source_id: DO682994
directory_id: DC491704
update_time: 2024-11-28 20:15:58
path: 小红书开放平台 > 小组件 > 开发 > JS API > 网络 > 上传 > UploadTask > onHeadersReceived
---

> 以Promise风格调用： 不支持。

监听 HTTP Response Header 事件。会比请求完成事件更早

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|callback|function||否|HTTP Response Header 事件的回调函数|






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

uploadTask.onHeadersReceived(res => {
  //
})
```
