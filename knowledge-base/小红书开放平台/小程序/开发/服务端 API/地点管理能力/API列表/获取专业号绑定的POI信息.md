---
title: [门店管理]获取专业号绑定的POI信息
source_id: DO845443
directory_id: DC372332
update_time: 2025-02-28 14:08:56
path: 小红书开放平台 > 小程序 > 开发 > 服务端 API > 地点管理能力 > API列表 > 获取专业号绑定的POI信息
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
```GET  https://miniapp.xiaohongshu.com/api/rmp/mp/deal/poi/list ```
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
| 1-1 | page_no | int32 | 否 | 分页参数：pageNo。从 1 开始 |
| 1-2 | page_size | int32 | 否 | 分页参数：pageSize。默认为 100。最大为 100，超过 100 会被置为 100 |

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
| 1-1-1 | list | list_struct | 否 | POI列表 |
| 1-1-1-1 | poi_id | string | 是 | 小红书POI_ID |
| 1-1-1-2 | name | string | 是 | POI名称 |
| 1-1-1-3 | address | string | 是 | POI地址 |
| 1-1-1-4 | longitude | float64 | 是 | 经度 |
| 1-1-1-5 | latitude | float64 | 是 | 纬度 |
| 1-1-1-6 | source_id | string | 是 | 数据源ID |
| 1-1-1-7 | source_type | int32 | 是 | 数据源渠道类型 |
| 1-1-1-8 | source_name | string | 是 | 数据源渠道名称 |
| 1-1-2 | total | int64 | 否 | 总数 |
| 1-2 | success | bool | 否 | 是否成功 |
| 1-3 | msg | string | 否 | 说明，正确响应时为 success，错误响应时为错误描述 |
| 1-4 | code | int32 | 否 | 错误码，正确响应时为 0，错误响应时非0 |
## 响应示例

```
{
	"data":{
		"list":[
			{
				"poi_id":"string",
				"name":"string",
				"address":"string",
				"longitude":0.0,
				"latitude":0.0,
				"source_id":"string",
				"source_type":0,
				"source_name":"string"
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
