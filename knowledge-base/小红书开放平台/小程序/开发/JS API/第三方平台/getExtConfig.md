---
title: xhs.getExtConfig
source_id: DO112216
directory_id: DC782342
update_time: 2024-11-13 19:05:31
path: 小红书开放平台 > 小程序 > 开发 > JS API > 第三方平台 > getExtConfig
---

> 以Promise风格调用： 支持

异步获取第三方平台自定义的数据。

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||
|extConfig|object|第三方平台自定义的数据|





## 实例代码
```
if (xhs.getExtConfig) {
  xhs.getExtConfig({
    success (res) {
      console.log(res.extConfig)
    }
  })
}
```
