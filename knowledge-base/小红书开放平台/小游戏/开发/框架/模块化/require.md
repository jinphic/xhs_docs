---
title: xhs.require
source_id: DO718375
directory_id: DC252323
update_time: 2024-11-13 19:05:40
path: 小红书开放平台 > 小游戏 > 开发 > 框架 > 模块化 > require
---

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
```
