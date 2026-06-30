---
title: xhs.requestOrderPayment
source_id: DO677504
directory_id: DC411188
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 支付 > requestOrderPayment
---

> 以Promise风格调用： 支持

创建自定义版交易组件订单，并发起支付。

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|orderInfo|object||是|见下方类型定义|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### orderInfo 参数详情
|属性名称|类型|必传|说明|
|----|----|----|----|
|payToken|string|是|支付token|
|orderId|string|是|订单id|
|payMethod|string|是|支付方式，目前支持传 third|
|wxUrl|string|否|微信支付 h5(wxUrl 和 zfbUrl 至少要传一个)|
|zfbUrl|string|否|支付宝支付 h5(wxUrl 和 zfbUrl 至少要传一个)|
|ext|string|否|额外信息|

#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|result|number|返回结果|
|msg|string|返回结果信息|
|success|boolean|是否成功|
|errMsg|string||
