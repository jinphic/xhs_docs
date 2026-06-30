---
title: code2Session
source_id: DO759770
directory_id: DC414670
update_time: 2025-08-05 16:49:09
path: 小红书开放平台 > 小程序 > 开发 > 服务端 API > 登录 > code2session
---

::Tag{color="orange" style="margin-right: 12px" link=http://miniapp.xiaohongshu.com/docsV2/doc/DC627255} 
支持第三方调用
::
::Tag{color="blue" link=https://miniapp.xiaohongshu.com/doc/DC483845} 
支持沙箱环境调用
::

::Banner{type="warning" title="注意" }

- code的有效期为 5 分钟。
- 为了保障应用的数据安全，只能在开发者服务器使用 AppSecret。
- 开发者服务器不应该把会话密钥下发到小程序，也不应该对外提供该密钥。

如果小程序存在泄露 AppSecret 或会话密钥的风险。
::
## 请求地址
```GET  https://miniapp.xiaohongshu.com/api/rmp/session ```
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
| 1-1 | code | string | 是 | xhs.login 获取的 code（注意：参数位于query中） |

::H2{tooltip="body参数请求示例"}
请求示例
::

```shell
curl "https://miniapp.xiaohongshu.com/api/rmp/session?app_id=${app_id}&access_token=${access_token}&code=${code}"
```
## 响应参数
| treeKey | 名称 | 类型 | 是否必须 | 描述 |
| --- | --- | --- | --- | --- |
| 1-1 | data | struct | 否 |  |
| 1-1-1 | openid | string | 是 | 用户在当前小程序中的唯一标识 openid |
| 1-1-2 | session_key | string | 是 | 会话秘钥 |
| 1-2 | success | bool | 否 | 是否成功 |
| 1-3 | msg | string | 否 | 说明，正确响应时为 success，错误响应时为错误描述 |
| 1-4 | code | int32 | 否 | 错误码，正确响应时为 0，错误响应时非0 |
## 响应示例

```
{
	"data":{
		"openid":"string",
		"session_key":"string"
	},
	"success":true,
	"msg":"string",
	"code":0
}
```
## 业务错误码
参见[错误码](http://miniapp.xiaohongshu.com/docsV2/doc/DC270945)
