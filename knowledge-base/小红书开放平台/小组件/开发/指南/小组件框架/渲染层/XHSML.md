---
title: XHSML
source_id: DO701469
directory_id: DC386125
update_time: 2025-08-04 14:44:11
path: 小红书开放平台 > 小组件 > 开发 > 指南 > 小组件框架 > 渲染层 > XHSML
---

XHSML（XiaoHongShu Markup Language）是框架设计的一套标签语言，结合基础组件、事件系统，可以构建出页面的结构。

要完整了解 XHSML 语法，请参考 [XHSML 语法参考](DC294093)。

用以下一些简单的例子来看看 XHSML 具有什么能力：

### 数据绑定

::CodeGroup
```xhsml
<!--xhsml-->
<view> {{message}} </view>
```

```js
// page.js
Page({
  data: {
    message: 'Hello MINA!'
  }
})
```
::

### 列表渲染
::CodeGroup
```xhsml
<!--xhsml-->
<view xhs:for="{{array}}"> {{item}} </view>
```

```js
// page.js
Page({
  data: {
    array: [1, 2, 3, 4, 5]
  }
})
```
::

### 条件渲染
::CodeGroup
```xhsml
<!--xhsml-->
<view xhs:if="{{view == 'WEBVIEW'}}"> WEBVIEW </view>
<view xhs:elif="{{view == 'APP'}}"> APP </view>
<view xhs:else="{{view == 'MINA'}}"> MINA </view>
```

```js
// page.js
Page({
  data: {
    view: 'MINA'
  }
})
```
::

### 模板
::CodeGroup
```xhsml
<!--xhsml-->
<template name="staffName">
  <view>
    FirstName: {{firstName}}, LastName: {{lastName}}
  </view>
</template>

<template is="staffName" data="{{...staffA}}"></template>
<template is="staffName" data="{{...staffB}}"></template>
<template is="staffName" data="{{...staffC}}"></template>
```

```js
// page.js
Page({
  data: {
    staffA: {firstName: 'Hulk', lastName: 'Hu'},
    staffB: {firstName: 'Shang', lastName: 'You'},
    staffC: {firstName: 'Gideon', lastName: 'Lin'}
  }
})
```
::
