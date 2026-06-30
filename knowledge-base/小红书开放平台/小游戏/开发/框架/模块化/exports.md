---
title: xhs.exports
source_id: DO794312
directory_id: DC722243
update_time: 2024-11-13 19:05:40
path: 小红书开放平台 > 小游戏 > 开发 > 框架 > 模块化 > exports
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
