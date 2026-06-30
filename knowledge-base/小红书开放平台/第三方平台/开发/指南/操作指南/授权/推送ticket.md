---
title: 推送ticket
source_id: DO224176
directory_id: DC160889
update_time: 2024-11-29 17:07:10
path: 小红书开放平台 > 第三方平台 > 开发 > 指南 > 操作指南 > 授权 > 推送ticket
---

服务商创建后，小红书会每隔 10 分钟以 `POST` 请求向 **授权事件接收 URL** 发送 ticket 消息。

**注意**

* ticket 的有效期为 6 小时，在小红书发送的请求中，包含了过期时间，请开发人员自行存储，在 ticket 过期前，小红书会推送新的 ticket。

推送请求需[解密](DC519884)，解密后参数为

| 参数       | 类型   | 描述                      |
| ---------- | ------ | ------------------------- |
| Event      | string | 固定为TICKET              |
| ToAppId    | string | 服务商的appid             |
| Ticket     | string | ticket                    |
| ExpireTime | i32    | ticket过期时间戳，单位：s |
