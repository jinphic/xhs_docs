---
title: [小说]-通过book_id查生效中的口令组
source_id: DO856070
directory_id: DC676092
update_time: 2025-05-22 21:01:16
path: 小红书开放平台 > 小程序 > 开发 > 服务端 API > 小说能力 > 通过book_id查生效中的口令组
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
[小说]-通过book_id查生效中的口令组
::Banner{type="warning" title="注意" }



::
## 请求地址
```POST  https://miniapp.xiaohongshu.com/api/rmp/alias/get ```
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
| 1-1 | book_id | string | 是 | 查询口令组所需要的小说id |
| 1-2 | page | int32 | 是 | 页码 |

::H2{tooltip="body参数请求示例"}
请求示例
::

```
{
	"book_id":"string",
	"page":0
}
```


## 响应参数
| treeKey | 名称 | 类型 | 是否必须 | 描述 |
| --- | --- | --- | --- | --- |
| 1-1 | data | struct | 否 |  |
| 1-1-1 | book_id | string | 否 | 小说id |
| 1-1-2 | alias_list | list_string | 否 | 口令组 |
| 1-1-3 | page | int32 | 否 | 返回第几页数据 |
| 1-2 | success | bool | 否 | 是否成功 |
| 1-3 | msg | string | 否 | 说明，正确响应时为 success，错误响应时为错误描述 |
| 1-4 | code | int32 | 否 | 错误码，正确响应时为 0，错误响应时非0 |
## 响应示例

```
{
	"data":{
		"book_id":"string",
		"alias_list":[
			"string"
		],
		"page":0
	},
	"success":true,
	"msg":"string",
	"code":0
}
```

## 业务错误码
参见[错误码](http://miniapp.xiaohongshu.com/docsV2/doc/DC270945)
