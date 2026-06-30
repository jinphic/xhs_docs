---
title: fs.unlinkSync
source_id: DO335041
directory_id: DC639532
update_time: 2025-07-23 11:41:31
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > unlinkSync
---

> 📌 从基础库 3.125.4 版本开始支持

## 功能描述
`FileSystemManager.unlink` 的同步版本，用于删除指定文件。

## 参数
| 参数名 | 类型 | 说明 |
|-------|------|------|
| filePath | string | 要删除的文件路径（本地路径） |



## 示例代码
```javascript
const fs = xhs.getFileSystemManager()
fs.unlink({
  filePath: `${xhs.env.USER_DATA_PATH}/hello.txt`,
  success(res) {
    console.log(res)
  },
  fail(res) {
    console.error(res)
  }
})

// 同步接口
try {
  const res = fs.unlinkSync(`${xhs.env.USER_DATA_PATH}/hello.txt`)
  console.log(res)
} catch(e) {
  console.error(e)
}
