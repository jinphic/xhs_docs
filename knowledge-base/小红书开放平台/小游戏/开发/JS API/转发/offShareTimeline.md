---
title: xhs.offShareTimeline
source_id: DO437344
directory_id: DC139924
update_time: 2024-11-14 11:47:47
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 转发 > offShareTimeline
---

移除用户点击右上角菜单的「分享到朋友圈」按钮时触发的事件的监听函数

## 参数

### function listener

onShareTimeline 传入的监听函数。不传此参数则移除所有监听函数。

## 示例代码

```

  // 绑定分享参数
  xhs.onShareTimeline(() => {
    return {
      title: '转发标题',
      imageUrl: '', // 图片 URL
      query: 'a=1&b=2'
    }
  })
  // 取消绑定分享参数
  xhs.offShareTimeline()

```

## 示例代码

```
const listener = function (res) { console.log(res) }

xhs.onShareTimeline(listener)
xhs.offShareTimeline(listener) // 需传入与监听时同一个的函数对象
```
