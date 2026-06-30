---
title: App
source_id: DO026221
directory_id: DC401579
update_time: 2024-12-04 15:16:31
path: 小红书开放平台 > 小程序 > 开发 > 框架 > 框架接口 > 小程序App > App
---

## App
注册小程序。接受一个 object 参数，其指定小程序的生命周期回调等 
::Banner{type="warning" title="注意！"}
**App() 必须在 app.js 中调用，必须调用且只能调用一次。不然会出现无法预期的后果。**
::


|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|onLaunch|function|||生命周期回调——监听小程序初始化。|
|onShow|function|||生命周期回调——监听小程序启动或切前台。|
|onHide|function|||生命周期回调——监听小程序切后台。|
|onError|function|||错误监听函数。|
|onPageNotFound|function|||页面不存在监听函数。|
|onUnhandledRejection|function|||未处理的 Promise 拒绝事件监听函数。|
|其他|any|||开发者可以添加任意的函数或数据变量到 object 参数中，用 this 可以访问|


### onLaunch(Object object)
小程序初始化完成时触发，全局只触发一次。参数也可以使用 `xhs.getLaunchOptionsSync` 获取。

参数：与 `xhs.getLaunchOptionsSync` 一致

Object
启动参数

|属性|类型|说明|最低版本|
|----|----|----|----|
|path|string|启动小程序的路径 (代码包路径)|-|
|scene|number|启动小程序的场景值|-|
|query|Record.<string, string>|启动小程序的 query 参数|-|
|shareTicket|string|shareTicket，详见获取更多[转发信息](DC835356#anchorId-%E9%A1%B5%E9%9D%A2%E5%86%85%E5%94%A4%E8%B5%B7%E5%88%86%E4%BA%AB)| 3.108.x |

### onShow(Object object)
小程序启动，或从后台进入前台显示时触发。

参数：与 `xhs.onAppShow` 一致

Object
启动参数

|属性|类型|说明|最低版本|
|----|----|----|----|
|path|string|启动小程序的路径 (代码包路径)|-|
|scene|number|启动小程序的场景值|-|
|query|Record.<string, string>|启动小程序的 query 参数|-|
|shareTicket|string|shareTicket，详见获取更多[转发信息](DC835356#anchorId-%E9%A1%B5%E9%9D%A2%E5%86%85%E5%94%A4%E8%B5%B7%E5%88%86%E4%BA%AB)| 3.108.x |

### onHide()
小程序从前台进入后台时触发。

### onError(String error)
小程序发生脚本错误或 API 调用报错时触发。也可以使用 [xhs.onError](DC818759) 绑定监听

参数：与 [xhs.onError]( 一致

### onPageNotFound(Object object)
小程序要打开的页面不存在时触发。也可以使用 [xhs.onPageNotFound](DC178662) 绑定监听。注意事项请参考 [xhs.onPageNotFound](DC178662)。

**参数**：与 [xhs.onPageNotFound](DC178662) 一致

示例代码：

```js
App({
  onPageNotFound(res) {
    xhs.redirectTo({
      url: 'pages/...'
    }) // 如果是 tabbar 页面，请使用 xhs.switchTab
  }
})
```
### onUnhandledRejection(Object object)【**暂不支持**】
小程序有未处理的 Promise 拒绝时触发。也可以使用 [xhs.onUnhandledRejection](DC457773) 绑定监听。注意事项请参考 [xhs.onUnhandledRejection](DC457773)。

**参数**：与 [xhs.onUnhandledRejection](DC457773) 一致



## 示例代码

```js
App({
  onLaunch (options) {
    // Do something initial when launch.
  },
  onShow (options) {
    // Do something when show.
  },
  onHide () {
    // Do something when hide.
  },
  onError (msg) {
    console.log(msg)
  },
  globalData: 'I am global data'
})
```
