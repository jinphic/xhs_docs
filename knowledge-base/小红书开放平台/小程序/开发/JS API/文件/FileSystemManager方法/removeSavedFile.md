---
title: fs.removeSavedFile
source_id: DO953092
directory_id: DC698448
update_time: 2025-07-23 11:41:19
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > removeSavedFile
---

> 📌 从基础库 3.125.4 版本开始支持

## 功能描述
删除该小程序下已保存的本地缓存文件

## 参数
`Object object`

| 属性 | 类型 | 默认值 | 必填 | 说明 |
|------|------|--------|------|------|
| filePath | string |  | 是 | 需要删除的文件路径 (本地路径) |
| success | function |  | 否 | 接口调用成功的回调函数 |
| fail | function |  | 否 | 接口调用失败的回调函数 |
| complete | function |  | 否 | 接口调用结束的回调函数（调用成功、失败都会执行） |
