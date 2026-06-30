---
title: API错误码
source_id: DO406810
directory_id: DC765095
update_time: 2024-11-13 19:05:24
path: 小红书开放平台 > 小程序 > 开发 > 指南 > 调试 > API错误码
---

### API 错误码

小程序 API 调用失败时，会返回对应的异常错误码。您可以对照以下错误码信息，查找解决方法。

|code|errMsg|含义|
|----|----|----|
|0| 成功 | |
|1| 解析失败，请检查参数是否正确 | 所有端能力入参params错误，都可以归到这里 |
|2| url参数错误 | URL为空、URL不合法 |
|3| 客户端method不支持 | 客户端网络库不支持此method请求 |
|4| Session已过期	 | 用于checkSession接口 |
|5| 解析失败，app 不存在 |  appId对应的小程序不存在 |
|6| exceed storage key max length / exceed storage item max length | storage key或者item超过最大长度 |
|7| exceed storage max length |  stoarge存储空间超过最大值 |
|8| 客户端Method不支持 | 客户端网络库不支持此method请求  |
|9| 未知错误	 | |
|10| getLocation failed, system deny | 拒绝定位 |
|11| getLocation failed, server error | 获取定位失败 |
|12| 图片读取失败 | 本地路径|
|13| 图片路径为空 | |
|14| 图片下载失败| 网络路径 |
|15| 系统拒绝 | 场景：保存图片时系统拒绝访问相册等等|
|16| item列表大小超过限制（max 6） |  action sheet场景 |
|17| title不可为空 | loading / toast场景 |
|18| 文字长度超过限制 | modal 场景canceltext/confirmtext长度不可超过8 |
|19| 容器已销毁 | modal 场景 |
|20| 操作取消 |  扫码、选择图片等场景 |
|21| 文件目录为空 | |
|22| 扫码失败 | |
|23| 分享失败 | |
|24| orderId is empty | 订单号为空 |
|25| payToken is empty | payToken为空 |
|26| wxUrl is empty | 微信链接为空 |
|27| zfbUrl is empty | 支付宝链接为空 |
|28| payMethod invalid | 支付方式不合法 |
|29| 支付超时 | |
|30| 获取订单信息失败 | |
|31| 支付host域名不合法 | |
|32| 支付取消 | |
|33| 文件不存在 | |
|34| 文件尺寸限制 | |
|35| 上传文件失败 | |
|36| 支付URL域名校验失败 | |
|37| chooseLocation failed, user deny | |
|38| 原生组件不存在 | |
|39| xx is invalid / width or height is zero | 参数错误，NA组件生成失败 |
|40| 不允许删除原生组件 | 输入法弹出导致的页面改变 |
|41| 参数错误，url为空 | web-view url为空 |
|42| 下载文件失败 | |
|43| 删除文件失败 | |
|44| 文件不存在 | |
