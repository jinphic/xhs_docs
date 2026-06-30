---
title: sjs响应事件
source_id: DO164273
directory_id: DC081631
update_time: 2024-11-27 19:46:30
path: 小红书开放平台 > 小程序 > 开发 > 框架 > sjs 语法参考 > sjs响应事件
---

::Banner{title="响应事件介绍"}
有频繁用户交互的效果在小程序上表现是比较卡顿的，例如页面有 2 个元素 A 和 B，用户在 A 上做 touchmove 手势，要求 B 也跟随移动，movable-view 就是一个典型的例子。一次 touchmove 事件的响应过程为：
- a. touchmove 事件从视图层（Webview）抛到逻辑层（App Service）
- b. 逻辑层（App Service）处理 touchmove 事件，再通过 setData 来改变 B 的位置

一次 touchmove 的响应需要经过 2 次的逻辑层和渲染层的通信以及一次渲染，通信的耗时比较大。此外 setData 渲染也会阻塞其它脚本执行，导致了整个用户交互的动画过程会有延迟。

::


## 实现方案

本方案基本的思路是减少通信的次数，使用 sjs 函数用来响应小程序事件，目前只能响应内置组件的事件，不支持自定义组件事件。sjs 函数的除了纯逻辑的运算，还可以通过封装好的ComponentDescriptor 实例来访问以及设置组件的 class 和样式，对于交互动画，设置 style 和 class 足够了。sjs 函数的例子如下：

```js
const setFontSize = (event, ownerInstance) => {
    var instance = ownerInstance.selectComponent('.classSelector') // 返回组件的实例
    instance.setStyle({
        "font-size": "14px"
    })
    instance.getDataset()
    instance.setClass(className)
}
```

其中入参 event 是 [小程序事件对象](DC881371#anchorId-%E4%BB%80%E4%B9%88%E6%98%AF%E4%BA%8B%E4%BB%B6) 基础上多了 event.instance 来表示触发事件的组件的 ComponentDescriptor 实例。ownerInstance 表示的是触发事件的组件所在的组件的 ComponentDescriptor 实例，如果触发事件的组件是在页面内的，ownerInstance 表示的是页面实例。


ComponentDescriptor的定义如下：

|  方法   | 参数  | 描述   |   |
| ----  | ----  | ----  | ----  |
| selectComponent  | selector对象 | 返回组件的 ComponentDescriptor 实例。  |  |
| selectAllComponents  | selector对象数组 | 返回组件的 ComponentDescriptor 实例数组。  |  |
| setStyle  | Object/string | 设置组件样式，支持rpx 单位(需客户端版本>= 853)，设置的样式优先级比组件 xhsml 里面定义的样式高。不能设置最顶层页面的样式。  |  |
| addClass/removeClass/hasClass  | string | 设置组件的 class。设置的 class 优先级比组件 xhsml 里面定义的 class 高。不能设置最顶层页面的 class。  |  |
| getDataset | 无 | 返回当前组件/页面的 dataset 对象 | |
| callMethod | (funcName:string, args:object) |  调用当前组件/页面在逻辑层（Service）定义的函数。funcName表示函数名称，args表示函数的参数。| |
| getState | 无 | 返回一个object对象，当有局部变量需要存储起来后续使用的时候用这个方法。 | |
| triggerEvent | (eventName, detail) |  和组件的triggerEvent一致。 | |
| setTimeout | (Function, Number) | 与原生 setTimeout 一致。用于创建定时器。 | |
| clearTimeout | Number | 与原生 clearTimeout 一致。用于清除定时器。 | |




## demo

[拖拽排序](https://github.com/hhuwc/xhs-miniprogram-sjs)
