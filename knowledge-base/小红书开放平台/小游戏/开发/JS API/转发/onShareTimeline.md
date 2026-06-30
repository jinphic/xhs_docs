---
title: xhs.onShareTimeline
source_id: DO763651
directory_id: DC524128
update_time: 2024-11-14 11:47:47
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 转发 > onShareTimeline
---

监听用户点击右上角菜单的「分享到朋友圈」按钮时触发的事件。本接口为 Beta 版本，暂只在 Android 平台支持。

## 参数

### function listener

用户点击右上角菜单的「分享到朋友圈」按钮时触发的事件的监听函数

#### 参数

### Object object

| 属性 | 类型 | 必填 | 说明 |
| --- | --- | --- | --- |
| title | string | 否 | 转发标题，不传则默认使用当前小游戏的昵称。 |
| imageUrl | string | 否 | 转发显示图片的链接，可以是网络图片路径或本地图片文件路径或相对代码包根目录的图片文件路径 |
| query | string | 否 | 查询字符串，从这条转发消息进入后，可通过 xhs.getLaunchOptionsSync() 或 xhs.onShow() 获取启动参数中的 query。必须是 key1=val1&key2=val2 的格式。 |
| path | string | 否 | 独立分包路径 |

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
