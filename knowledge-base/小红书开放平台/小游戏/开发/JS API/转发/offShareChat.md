---
title: xhs.offShareChat
source_id: DO851471
directory_id: DC502795
update_time: 2024-11-14 11:47:47
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 转发 > offShareChat
---

移除用户点击右上角菜单的「分享到微信好友」按钮时触发的事件的监听函数

## 参数

### function listener

onShareChat 传入的监听函数。不传此参数则移除所有监听函数。

## 示例代码

```

  // 绑定分享参数
  xhs.onShareChat(() => {
    return {
      title: '转发标题',
      imageUrl: '', // 图片 URL
      query: 'a=1&b=2'
    }
  })
  // 取消绑定分享参数
  xhs.offShareChat()

```

## 示例代码

```
const listener = function (res) { console.log(res) }

xhs.onShareChat(listener)
xhs.offShareChat(listener) // 需传入与监听时同一个的函数对象
```
