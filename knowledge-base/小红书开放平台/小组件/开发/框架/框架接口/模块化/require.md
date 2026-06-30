---
title: require
source_id: DO718962
directory_id: DC301733
update_time: 2025-08-04 16:07:46
path: 小红书开放平台 > 小组件 > 开发 > 框架 > 框架接口 > 模块化 > require
---

## require
引入模块。返回模块通过 module.exports 或 exports 暴露的接口。

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|path|string|||需要引入模块文件相对于当前文件的相对路径，或npm模块名，或npm模块路径。不支持绝对路径|


## 示例代码

```js
// common.js
function sayHello(name) {
  console.log(`Hello ${name} !`)
}
function sayGoodbye(name) {
  console.log(`Goodbye ${name} !`)
}

module.exports.sayHello = sayHello
exports.sayGoodbye = sayGoodbye
```

```js
var common = require('common.js')
Page({
  helloMINA: function() {
    common.sayHello('MINA')
  },
  goodbyeMINA: function() {
    common.sayGoodbye('MINA')
  }
})
```*斜体*
