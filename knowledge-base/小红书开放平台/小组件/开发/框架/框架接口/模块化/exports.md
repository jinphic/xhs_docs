---
title: exports
source_id: DO814140
directory_id: DC168791
update_time: 2025-08-04 16:07:50
path: 小红书开放平台 > 小组件 > 开发 > 框架 > 框架接口 > 模块化 > exports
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
