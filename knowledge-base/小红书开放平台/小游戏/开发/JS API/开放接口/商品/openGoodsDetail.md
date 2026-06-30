---
title: xhs.openGoodsDetail
source_id: DO572487
directory_id: DC095742
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 开放接口 > 商品 > openGoodsDetail
---

> 以Promise风格调用：  支持。

打开商品详情页

## 参数
### Object res
| 属性       | 类型     | 默认值 | 必填 | 说明                                             |
| ---------- | -------- | ------ | ---- | ------------------------------------------------ |
| goodsId    | string   |        | 是   | 商品 id                                          |
| isEmbedded | boolean  | false  | 否   | 是否全屏打开商品详情页                           |
| success    | function |        | 否   | 接口调用成功的回调函数                           |
| fail       | function |        | 否   | 接口调用失败的回调函数                           |
| complete   | function |        | 否   | 接口调用结束的回调函数（调用成功、失败都会执行） |


### Object.success 回调函数
| 属性   | 类型   | 说明 |
| ------ | ------ | ---- |
| errMsg | string |      |
