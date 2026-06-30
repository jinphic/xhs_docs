---
title: [交易组件]通用担保支付-获取支付token
source_id: DO747436
directory_id: DC206590
update_time: 2025-05-22 21:15:19
path: 小红书开放平台 > 小程序 > 开发 > 服务端 API > 通用担保交易能力 > API列表 > 获取支付token
---

::Tag{color="orange" style="margin-right: 12px" link=http://miniapp.xiaohongshu.com/docsV2/doc/DC627255} 
支持第三方调用
::
::Tag{color="blue" style="margin-right: 12px" link=https://miniapp.xiaohongshu.com/doc/DC483845} 
支持沙箱环境调用
::
::Tag{color="orange"}
禁止个人开发者调用
::
[交易组件]通用担保支付-获取支付token
::Banner{type="warning" title="注意" }



::
## 请求地址
```POST  https://miniapp.xiaohongshu.com/api/rmp/mp/deal/general_gpay/order/query_pay_token ```
::H2{tooltip="公共请求参数位于query中"}
公共请求参数
::
| treeKey | 名称 | 类型 | 是否必须 | 描述 |
| --- | --- | --- | --- | --- |
| 1-1 | app_id | string | 是 | 小程序appid |
| 1-2 | access_token | string | 是 | 小程序调用凭证 |

::H2{tooltip="业务请求参数无特殊说明，位于body中"}
业务请求参数
::
| treeKey | 名称 | 类型 | 是否必须 | 描述 |
| --- | --- | --- | --- | --- |
| 1-1 | out_order_id | string | 是 | 外部订单id |
| 1-2 | open_id | string | 是 | 用户openId |

::H2{tooltip="body参数请求示例"}
请求示例
::

```
{
	"out_order_id":"string",
	"open_id":"string"
}
```


## 响应参数
| treeKey | 名称 | 类型 | 是否必须 | 描述 |
| --- | --- | --- | --- | --- |
| 1-1 | data | struct | 否 |  |
| 1-1-1 | order_id | string | 是 | 小红书订单id |
| 1-1-2 | out_order_id | string | 是 | 外部订单id |
| 1-1-3 | open_id | string | 是 | 用户openId |
| 1-1-4 | pay_token | string | 否 | payToken |
| 1-1-5 | expired_time | int64 | 否 | 过期时间时间戳 |
| 1-1-6 | open_pay_type | string | 否 | 订单支付类型，跟商家的交易能力匹配 direct：直连支付 life_gpay：担保支付(本地生活) general_gpay：担保支付(通用) |
| 1-1-7 | final_price | int64 | 否 | 支付金额 |
| 1-2 | success | bool | 否 | 是否成功 |
| 1-3 | msg | string | 否 | 说明，正确响应时为 success，错误响应时为错误描述 |
| 1-4 | code | int32 | 否 | 错误码，正确响应时为 0，错误响应时非0 |
## 响应示例

```
{
	"data":{
		"order_id":"string",
		"out_order_id":"string",
		"open_id":"string",
		"pay_token":"string",
		"expired_time":0,
		"open_pay_type":"string",
		"final_price":0
	},
	"success":true,
	"msg":"string",
	"code":0
}
```

## 业务错误码
参见[错误码](http://miniapp.xiaohongshu.com/docsV2/doc/DC270945)
