---
title: xhs.pageScrollTo(Object object)
source_id: DO430549
directory_id: DC863740
update_time: 2025-09-24 12:17:05
path: 小红书开放平台 > 小程序 > 开发 > JS API > 界面 > 滚动 > xhs.pageScrollTo(Object object)
---

### xhs.pageScrollTo(Object object)


#### 功能描述
> 将页面滚动到目标位置，支持选择器和滚动距离两种方式定位

#### 参数

|属性|类型|必填|说明|
|-|-|-|-|
|scrollTop|number|否|滚动到页面的目标位置, 单位 px|
|duration|number|否|滚动动画的时长，单位 ms|
|success|function|否|接口调用成功的回调函数|
|fail|function|否|接口接口调用失败的回调函数	|
|complete|function|否|接口调用结束的回调函数（调用成功、失败都会执行）|
示例代码
```javascript

xhs.pageScrollTo({
  scrollTop: 0,
  duration: 300
})

```
