---
title: xhs.shareAppMessage
source_id: DO404484
directory_id: DC184398
update_time: 2024-11-14 11:47:47
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 转发 > shareAppMessage
---

监听用户点击右上角菜单的「转发」按钮时触发的事件

## 参数

### function listener

用户点击右上角菜单的「转发」按钮时触发的事件的监听函数

#### 参数

##### Object res

| 字段 | 类型 | 说明 | 默认值 |
| --- | --- | --- | --- |
| title | string | 转发标题 | 当前小游戏名称 |
| path | string | 转发路径 | 当前页面 path ，必须是以 / 开头的完整路径 |
| imageUrl | string | 仅支持网络图片路径 |  |
| content | string | 站内分享的内容描述 | 默认取小游戏描述 |
| promise | | 如果该参数存在，则以 resolve 结果为准，如果三秒内不 resolve，分享会使用上面传入的默认参数 |  |

## 示例代码

```

  xhs.onShareAppMessage(() => {
    return {
      title: '转发标题',
      imageUrl: '' // 图片 URL
    }
  })
```
