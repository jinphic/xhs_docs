---
title: Adapter
source_id: DO952047
directory_id: DC064678
update_time: 2024-11-25 14:53:35
path: 小红书开放平台 > 小游戏 > 开发 > 开发指南 > 运行时 > Adapter
---

小游戏的运行环境在 iOS 上是 [JavaScriptCore](https://developer.apple.com/documentation/javascriptcore)，在 Android 上是 [V8](https://v8.dev/)，都是没有 BOM 和 DOM 的运行环境，没有全局的 document 和 window 对象。因此当你希望使用 DOM API 来创建 Canvas 和 Image 等元素的时候，会引发错误。

```js
var canvas = document.createElement('canvas')
```

但是我们可以使用 [xhs.createCanvas](DC587000) 和 [xhs.createImage](DC499421) 来封装一个 document。

```js
var document = {
    createElement: function (tagName) {
        tagName = tagName.toLowerCase()
        if (tagName === 'canvas') {
            return xhs.createCanvas()
        }
        else if (tagName === 'image') {
            return xhs.createImage()
        }
    }
}
```

这时代码就可以像在浏览器中创建元素一样创建 Canvas 和 Image 了。

```js
var canvas = document.createElement('canvas')
var image = document.createImage('image')
```

同样，如果想实现 new Image() 的方式创建 Image 对象，只须添加如下代码。

```js
function Image () {
    return xhs.createImage()
}
```

这些使用 xhs API 模拟 BOM 和 DOM 的代码组成的库称之为 Adapter。顾名思义，这是对基于浏览器环境的游戏引擎在小游戏运行环境下的一层适配层，使游戏引擎在调用 DOM API 和访问 DOM 属性时不会产生错误。Adapter 是一个抽象的代码层，并不特指某一个适配小游戏的第三方库，每位开发者都可以根据自己的项目需要实现相应的 Adapter。官方实现了一个 Adapter 名为 **weapp-adapter**（小红书小游戏底层做了适配，可以直接使用）， 并提供了完整的源码，供开发者使用和参考。

**Adapter 下载地址** [weapp-adapter.zip](https://res.wx.qq.com/wxdoc/dist/assets/media/weapp-adapter.9568fddf.zip)

weapp-adapter 会预先调用 [xhs.createCanvas()](DC587000) 创建一个上屏 Canvas，并暴露为一个全局变量 canvas。

```js
require('./weapp-adapter')
var context = canvas.getContext('2d')
context.fillStyle = 'red'
context.fillRect(0, 0, 100, 100)
```

除此之外 weapp-adapter 还模拟了以下对象和方法：

- document.createElement
- canvas.addEventListener
- localStorage
- Audio
- Image
- WebSocket
- XMLHttpRequest
- 等等...

需要强调的是，weapp-adapter 对浏览器环境的模拟是远不完整的，仅仅只针对游戏引擎可能访问的属性和调用的方法进行了模拟，也不保证所有游戏引擎都能通过 weapp-adapter 顺利无缝接入小游戏。直接将 weapp-adapter 提供给开发者，更多地是作为参考，开发者可以根据需要在 weapp-adapter 的基础上进行扩展，以适配自己项目使用的游戏引擎。

## weapp-adapter 不是小游戏基础库的一部分

小游戏基础库只提供 xhs.createCanvas 和 xhs.createImage 等 xhs API 以及 setTimeout/setInterval/requestAnimationFrame 等常用的 JS 方法。在此之上的 weapp-adapter 是为了让基于浏览器环境的第三方代码更快地适配小游戏运行环境的一层适配层，并不是基础库的一部分。更准确地说，我们将 weapp-adapter 和游戏引擎都视为第三方库，需要开发者在小游戏项目中自行引入。
