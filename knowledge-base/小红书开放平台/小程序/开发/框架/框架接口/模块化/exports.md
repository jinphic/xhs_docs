---
title: exports
source_id: DO727467
directory_id: DC385398
update_time: 2024-11-13 19:05:25
path: 小红书开放平台 > 小程序 > 开发 > 框架 > 框架接口 > 模块化 > exports
---

## exports
module.exports 的引用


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
