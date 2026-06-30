---
title: xhs.login
source_id: DO225505
directory_id: DC109866
update_time: 2024-11-13 19:05:30
path: 小红书开放平台 > 小组件 > 开发 > JS API > 开放接口 > 登录 > login
---

> 以Promise风格调用： 支持

获取用户登录凭证

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|timeout|number||否|超时时间，单位ms|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||
|code|string|用户登录凭证|





## 实例代码
```
xhs.login({
  success (res) {
    if (res.code) {
      //发起网络请求
      xhs.request({
        url: 'https://example.com/onLogin',
        data: {
          code: res.code
        }
      })
    } else {
      console.log('登录失败！' + res.errMsg)
    }
  }
})
```
