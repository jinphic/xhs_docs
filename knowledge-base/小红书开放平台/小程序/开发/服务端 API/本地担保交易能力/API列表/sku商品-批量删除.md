---
title: [交易组件]sku商品-批量删除
source_id: DO337165
directory_id: DC141992
update_time: 2025-05-22 21:07:53
path: 小红书开放平台 > 小程序 > 开发 > 服务端 API > 本地担保交易能力 > API列表 > sku商品-批量删除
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
单次同步 out_sku_ids 数量限制 100
::Banner{type="warning" title="注意" }

1. 商品删除后不可恢复。out_sku_id 不可重新使用

::
## 请求地址
```POST  https://miniapp.xiaohongshu.com/api/rmp/mp/deal/product/sku/batch_delete ```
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
| 1-1 | out_sku_ids | list_string | 是 | 外部sku商品id集合,sku 商品全部删除，对应的 product 自动下架 |

::H2{tooltip="body参数请求示例"}
请求示例
::

```
{
	"out_sku_ids":[
		"string"
	]
}
```


## 响应参数
| treeKey | 名称 | 类型 | 是否必须 | 描述 |
| --- | --- | --- | --- | --- |
| 1-1 | success | bool | 否 | 是否成功 |
| 1-2 | msg | string | 否 | 说明，正确响应时为 success，错误响应时为错误描述 |
| 1-3 | code | int32 | 否 | 错误码，正确响应时为 0，错误响应时非0 |
## 响应示例

```
{
	"success":true,
	"msg":"string",
	"code":0
}
```

## 业务错误码
参见[错误码](http://miniapp.xiaohongshu.com/docsV2/doc/DC270945)
