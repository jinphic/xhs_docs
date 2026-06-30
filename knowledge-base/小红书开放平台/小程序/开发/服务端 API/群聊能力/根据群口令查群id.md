---
title: [群聊]-根据群口令查群id
source_id: DO229965
directory_id: DC217062
update_time: 2025-02-28 14:11:57
path: 小红书开放平台 > 小程序 > 开发 > 服务端 API > 群聊能力 > 根据群口令查群id
---

::Tag{color="orange" style="margin-right: 12px" link=http://miniapp.xiaohongshu.com/docsV2/doc/DC627255} 
支持第三方调用
::
::Tag{color="blue" link=https://miniapp.xiaohongshu.com/doc/DC483845} 
支持沙箱环境调用
::
根据群口令查群id
::Banner{type="warning" title="注意" }



::
## 请求地址
```POST  https://miniapp.xiaohongshu.com/api/rmp/group/get_by_code ```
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
| 1-1 | code | string | 是 |  |

::H2{tooltip="body参数请求示例"}
请求示例
::

```
{
	"code":"string"
}
```


## 响应参数
| treeKey | 名称 | 类型 | 是否必须 | 描述 |
| --- | --- | --- | --- | --- |
| 1-1 | data | struct | 否 |  |
| 1-1-1 | group_id | string | 否 | 群ID |
| 1-2 | success | bool | 否 | 是否成功 |
| 1-3 | msg | string | 否 | 说明，正确响应时为 success，错误响应时为错误描述 |
| 1-4 | code | int32 | 否 | 错误码，正确响应时为 0，错误响应时非0 |
## 响应示例

```
{
	"data":{
		"group_id":"string"
	},
	"success":true,
	"msg":"string",
	"code":0
}
```

## 业务错误码
参见[错误码](http://miniapp.xiaohongshu.com/docsV2/doc/DC270945)
