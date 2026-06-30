---
title: xhs.uploadTask
source_id: DO124264
directory_id: DC048096
update_time: 2024-11-28 20:15:01
path: 小红书开放平台 > 小组件 > 开发 > JS API > 网络 > 上传 > UploadTask > UploadTask
---

> 以Promise风格调用： 支持

一个可以监听上传进度变化事件，以及取消上传任务的对象



## 方法
::Banner
- UploadTask.abort() 中断上传任务
- UploadTask.onProgressUpdate(function callback) 监听上传进度变化事件
- UploadTask.offProgressUpdate(function callback) 取消监听上传进度变化事件
- UploadTask.onHeadersReceived(function callback) 监听 HTTP Response Header 事件。会比请求完成事件更早
- UploadTask.offHeadersReceived(function callback) 取消监听 HTTP Response Header 事件
::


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

uploadTask.onProgressUpdate((res) => {
  console.log('上传进度', res.progress)
  console.log('已经上传的数据长度', res.totalBytesSent)
  console.log('预期需要上传的数据总长度', res.totalBytesExpectedToSend)
})

uploadTask.abort() // 取消上传任务
```
