---
title: xhs.requestGuaranteeOrderPayment
source_id: DO824984
directory_id: DC034783
update_time: 2025-07-16 15:55:40
path: 小红书开放平台 > 小程序 > 开发 > JS API > 支付 > requestGuaranteeOrderPayment
---

> 以Promise风格调用： 支持

担保支付方法（小红书 App 8.33+ 开始可用）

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
|payToken|string|是|支付凭证|
|orderId|string|是|订单id|

#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string|原因|

#### object.fail 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string|原因|

## 实例代码

``` js
// 调用 requestGuaranteeOrderPayment 进行担保支付
xhs.requestGuaranteeOrderPayment({
  orderInfo: {
    payToken: 'examplePayToken123', // 支付凭证
    orderId: 'exampleOrderId456'   // 订单 ID
  },
  success: (res) => {
    console.log('支付成功:', res.errMsg);
  },
  fail: (err) => {
    console.error('支付失败:', err.errMsg);
  },
  complete: () => {
    console.log('requestGuaranteeOrderPayment 调用结束');
  }
});
```
