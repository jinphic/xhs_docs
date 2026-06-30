---
title: xhs.offShareAppMessage
source_id: DO593694
directory_id: DC311787
update_time: 2024-11-14 11:47:47
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 转发 > offShareAppMessage
---

移除用户点击右上角菜单的「转发」按钮时触发的事件的监听函数

## 参数

### function listener

onShareAppMessage 传入的监听函数。不传此参数则移除所有监听函数。

## 示例代码

```

  xhs.onShareAppMessage(() => {
    return {
      title: '转发标题',
      imageUrl: '' // 图片 URL
    }
  })

```

## 示例代码

```
const listener = function (res) { console.log(res) }

xhs.onShareAppMessage(listener)
xhs.offShareAppMessage(listener) // 需传入与监听时同一个的函数对象
```
