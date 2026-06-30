---
title: API 简介
source_id: DO244948
directory_id: DC853803
update_time: 2024-11-20 22:33:15
path: 小红书开放平台 > 小程序 > 开发 > 服务端 API > API 简介
---

小红书开放平台给小程序、小游戏开发者提供了服务端使用的 API 接口。​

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
包含登录、鉴权、小程序信息、小程序码与链接等相关接口功能，具体见接口文档说明。

- **地点管理接口能力：**<br/>
包括POI认领装修等和申明式门店管理接口。

- **群聊接口能力：**<br/>
支持开发者通服务过群口令获取群ID相关能力接口。

- **小说接口能力：**<br/>
支持开发者服务通过口令组查询bookId或者 bookId换取口令组能力。

- **交易接口能力：**
  - 无序列表直连交易接口能力：目前已经不支持增量开通。
  - 本地交易接口能力：包括商品、订单、结算等相关的接口。
  - 通用担易接口能力：包括订单、售后单相关接口。

- **客服接口能力：**<br/>
支持开发者服务给小程序用户发送客服消息。

::Banner{type="info" title="说明"}
- 对于基础接口、地点管理接口、群聊和小说等接口能力会在创建小程序应用后默认就赋予调用权限
- 对于交易和客服相关接口能力需要完成交易能力的开通后才予以授权调用
::
![Description](https://xhs-doc.xhscdn.com/1040025031ae4oijd6i0chmj3f0?imageView2/format/webp/q/90/w/900/h/400ignore-error/1/minsize/1)

商家身份角色需要登录到小程序平台手动开通交易能力，小程序平台地址：[链接](https://pro.xiaohongshu.com/mini/Exchange)
![Description](https://xhs-doc.xhscdn.com/1040025031ae3ibsl6i0068jafc?imageView2/format/webp/q/90/w/900/h/450ignore-error/1/minsize/1)
