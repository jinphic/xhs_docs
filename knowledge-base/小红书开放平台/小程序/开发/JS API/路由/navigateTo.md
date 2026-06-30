---
title: xhs.navigateTo
source_id: DO866369
directory_id: DC257922
update_time: 2024-11-28 20:04:06
path: 小红书开放平台 > 小程序 > 开发 > JS API > 路由 > navigateTo
---

> 以Promise风格调用： 支持

保留当前页面，跳转到应用内的某个页面。但是不能跳到 tabbar 页面。使用 xhs.navigateBack 可以返回到原页面。小程序中页面栈最多十层。

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|url|string||是|需要跳转的应用内非 tabBar 的页面的路径 (代码包路径), 路径后可以带参数。参数与路径之间使用 ? 分隔，参数键与参数值用 = 相连，不同参数用 &amp; 分隔；如 &#39;path?key=value&amp;key2=value2&#39;|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||





## 实例代码
```js
xhs.navigateTo({
  url: 'test?id=1',
  events: {
    // 为指定事件添加一个监听器，获取被打开页面传送到当前页面的数据
    acceptDataFromOpenedPage: function(data) {
      console.log(data)
    },
    someEvent: function(data) {
      console.log(data)
    }
    ...
  },
  success: function(res) {
    // 通过eventChannel向被打开页面传送数据
    res.eventChannel.emit('acceptDataFromOpenerPage', { data: 'test' })
  }
})
```
