---
title: module
source_id: DO046338
directory_id: DC668657
update_time: 2025-08-04 16:07:48
path: 小红书开放平台 > 小组件 > 开发 > 框架 > 框架接口 > 模块化 > module
---

## module
当前模块对象

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|exports|object|||模块向外暴露的对象，使用require引用该模块时可以获取|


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
