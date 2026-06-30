---
title: [门店管理]获取POI下的商品列表
source_id: DO509095
directory_id: DC562564
update_time: 2025-02-28 14:09:05
path: 小红书开放平台 > 小程序 > 开发 > 服务端 API > 地点管理能力 > API列表 > 获取POI下的商品列表
---

::Tag{color="orange" style="margin-right: 12px" link=http://miniapp.xiaohongshu.com/docsV2/doc/DC627255} 
支持第三方调用
::
::Tag{color="blue" link=https://miniapp.xiaohongshu.com/doc/DC483845} 
支持沙箱环境调用
::

::Banner{type="warning" title="注意" }

仅支持第三方调用

::
## 请求地址
```GET  https://miniapp.xiaohongshu.com/api/rmp/tp/poi/spu/list ```
::H2{tooltip="公共请求参数位于query中"}
公共请求参数
::
| treeKey | 名称 | 类型 | 是否必须 | 描述 |
| --- | --- | --- | --- | --- |
| 1-1 | app_id | string | 是 | 小程序appid |
| 1-2 | auth_access_token | string | 是 | 授权小程序调用凭证 |

::H2{tooltip="业务请求参数无特殊说明，位于body中"}
业务请求参数
::
| treeKey | 名称 | 类型 | 是否必须 | 描述 |
| --- | --- | --- | --- | --- |
| 1-1 | poi_id | string | 是 | poiId（注意：参数位于query中） |

::H2{tooltip="body参数请求示例"}
请求示例
::

```
{}
```


## 响应参数
| treeKey | 名称 | 类型 | 是否必须 | 描述 |
| --- | --- | --- | --- | --- |
| 1-1 | data | struct | 否 |  |
| 1-1-1 | list | list_struct | 是 | 商品列表 |
| 1-1-1-1 | out_product_id | string | 是 | 外部商品ID |
| 1-2 | success | bool | 否 | 是否成功 |
| 1-3 | msg | string | 否 | 说明，正确响应时为 success，错误响应时为错误描述 |
| 1-4 | code | int32 | 否 | 错误码，正确响应时为 0，错误响应时非0 |
## 响应示例

```
{
	"data":{
		"list":[
			{
				"out_product_id":"string"
			}
		]
	},
	"success":true,
	"msg":"string",
	"code":0
}
```

## 业务错误码
参见[错误码](http://miniapp.xiaohongshu.com/docsV2/doc/DC270945)
