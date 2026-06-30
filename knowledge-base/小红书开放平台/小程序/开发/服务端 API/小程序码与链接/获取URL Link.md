---
title: 获取URL Link
source_id: DO773944
directory_id: DC274658
update_time: 2025-02-28 14:11:24
path: 小红书开放平台 > 小程序 > 开发 > 服务端 API > 小程序码与链接 > 获取URL Link
---

::Tag{color="orange" style="margin-right: 12px" link=http://miniapp.xiaohongshu.com/docsV2/doc/DC627255} 
支持第三方调用
::
::Tag{color="blue" link=https://miniapp.xiaohongshu.com/doc/DC483845} 
支持沙箱环境调用
::
获取小程序 URL Link，适用于短信、邮件、网页等小红书站外拉起小程序的业务场景。通过该接口，可以生成有效期最长不超过365天的小程序链接。单个小程序每天生成link上限为1000条，link支持被不同用户重复使用。
::Banner{type="warning" title="注意" }

获取小程序 URL Link，适用于短信、邮件、网页等小红书站外拉起小程序的业务场景。
- 通过该接口，可以生成有效期最长不超过365天的小程序链接。
- 单个小程序每天生成link上限为1000条，link支持被不同用户重复使用。


::
## 请求地址
```POST  https://miniapp.xiaohongshu.com/api/rmp/url ```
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
| 1-1 | page_url | string | 是 | 	扫码进入的小程序页面路径，根路径前不要添加 /，可携带 query，最大 1024 个字符 |
| 1-2 | expire_interval | int32 | 否 | 失效间隔天数。生成的到期失效链接在该间隔时间到达前有效。最长间隔天数为 365 天，不填默认为 365 天 |

::H2{tooltip="body参数请求示例"}
请求示例
::

```
{
	"page_url":"string",
	"expire_interval":0
}
```


## 响应参数
| treeKey | 名称 | 类型 | 是否必须 | 描述 |
| --- | --- | --- | --- | --- |
| 1-1 | data | struct | 否 |  |
| 1-1-1 | url | string | 是 | 小程序 URL Link |
| 1-2 | success | bool | 否 | 是否成功 |
| 1-3 | msg | string | 否 | 说明，正确响应时为 success，错误响应时为错误描述 |
| 1-4 | code | int32 | 否 | 错误码，正确响应时为 0，错误响应时非0 |
## 响应示例

```
{
	"data":{
		"url":"string"
	},
	"success":true,
	"msg":"string",
	"code":0
}
```

## 业务错误码
参见[错误码](http://miniapp.xiaohongshu.com/docsV2/doc/DC270945)
