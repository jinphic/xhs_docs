---
title: API 简介
source_id: DO053229
directory_id: DC216918
update_time: 2025-08-18 11:03:20
path: 小红书开放平台 > 小组件 > 开发 > 服务端 API > API 简介
---

小红书开放平台给小组件、小游戏开发者提供了服务端使用的 API 接口。​

## AppId
自营开发者或服务商创建的应用的ID，可以通过开发者控制台进行查看获取。

## ​AccessToken​
- access_token 是开发者调用服务端 API 的唯一凭证，开发者应该使用服务端 API 获取 access_token，并使用 access_token 调用其它服务端 API。
- access_token 有效期2小时，重复获取 access_token 会导致上次 access_token 失效，为了平滑过渡，老access_token在5分钟内可使用，5分钟后会进行过期。​

## 请求参数格式说明​
- 接口只支持GET和POST的调用方式，调用接口前需要严格按照文档定义调用方式。
- 对于文档中提供的 POST 方式请求，body 中的参数应以 JSON 形式写入。​
- 当以 JSON 传递数据时候, 需要设置请求头 "content-type": "application/json"。​

## 接口能力说明
- **基础接口能力：**<br/>
包含登录、鉴权、小组件信息、小组件码与链接等相关接口功能，具体见接口文档说明。
