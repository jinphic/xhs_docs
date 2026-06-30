---
title: fs.truncateSync
source_id: DO952112
directory_id: DC035977
update_time: 2025-07-23 11:41:33
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > truncateSync
---

> 📌 从基础库 3.125.4 版本开始支持

## 功能描述

对文件内容进行截断操作 (truncate 的同步版本)

## 参数
`Object object`

| 属性 | 类型 | 默认值 | 必填 | 说明 |
|------|------|--------|------|------|
| filePath | string |  | 是 | 要截断的文件路径 (本地路径) |
| length | number | 0 | 否 | 截断位置（单位：字节）。<br>- 小于文件长度：保留前 length 字节<br>- 大于文件长度：扩展文件并用空字节('\0')填充 |

## 返回值

**undefined**


## 示例代码

```javascript
const fs = xhs.getFileSystemManager()
fs.truncateSync({
  filePath: `${xhs.env.USER_DATA_PATH}/hello.txt`,
  length: 10, // 从第10个字节开始截断
})
