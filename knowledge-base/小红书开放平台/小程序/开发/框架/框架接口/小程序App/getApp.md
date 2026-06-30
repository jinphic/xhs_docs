---
title: getApp
source_id: DO809740
directory_id: DC425568
update_time: 2024-11-13 19:05:25
path: 小红书开放平台 > 小程序 > 开发 > 框架 > 框架接口 > 小程序App > getApp
---

## getApp
获取到小程序全局唯一的 App 实例。

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|allowDefault|boolean|false||在 App 未定义时返回默认实现。当App被调用时，默认实现中定义的属性会被覆盖合并到App中。|


## 示例代码
```
// other.js
var appInstance = getApp()
console.log(appInstance.globalData) // I am global data
```

## 注意事项

- 不要在定义于 App() 内的函数中，或调用 App 前调用 getApp() ，使用 this 就可以拿到 app 实例。
- 通过 getApp() 获取实例之后，不要私自调用生命周期函数。
