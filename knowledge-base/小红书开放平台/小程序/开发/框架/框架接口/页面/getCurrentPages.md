---
title: getCurrentPages
source_id: DO911537
directory_id: DC807045
update_time: 2024-11-13 19:05:25
path: 小红书开放平台 > 小程序 > 开发 > 框架 > 框架接口 > 页面 > getCurrentPages
---

## getCurrentPages
获取当前页面栈。数组中第一个元素为首页，最后一个元素为当前页面


## 注意事项

- 不要尝试修改页面栈，会导致路由以及页面状态错误。
- 不要在 App.onLaunch 的时候调用 getCurrentPages()，此时 page 还没有生成。
