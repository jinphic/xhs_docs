---
title: xhs.uploadTaskAbort
source_id: DO237233
directory_id: DC683688
update_time: 2024-11-14 11:47:47
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 网络 > 上传 > uploadTaskAbort
---

> 以Promise风格调用： 支持

中断上传任务

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|taskId|number||否|任务ID|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||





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

uploadTask.abort()
```
