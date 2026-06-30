---
title: fs.renameSync
source_id: DO479255
directory_id: DC738546
update_time: 2025-07-23 11:41:58
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > renameSync
---

> 📌 从基础库 3.125.4 版本开始支持

## 功能描述


FileSystemManager.rename 的同步版本

## 参数

| 参数 | 类型 | 说明 |
|------|------|------|
| oldPath | string | 源文件路径（本地路径） |
| newPath | string | 新文件路径（本地路径） |


## 示例代码

```javascript
const fs = xhs.getFileSystemManager()

// 异步重命名（对比示例）
fs.rename({
  oldPath: `${xhs.env.USER_DATA_PATH}/hello.txt`,
  newPath: `${xhs.env.USER_DATA_PATH}/hello_new.txt`,
  success(res) {
    console.log('异步重命名成功')
  },
  fail(res) {
    console.error('异步重命名失败:', res)
  }
})

// 同步重命名
try {
  fs.renameSync(
    `${xhs.env.USER_DATA_PATH}/hello.txt`,
    `${xhs.env.USER_DATA_PATH}/hello_new.txt`
  )
  console.log('同步重命名成功')
} catch(e) {
  console.error('同步重命名失败:', e)
}
