---
title: xhs.accessSync
source_id: DO362955
directory_id: DC384930
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 文件 > FileSystemManager方法 > accessSync
---

> **以 Promise 风格 调用**：不支持

## 功能描述

[FileSystemManager.access](https://miniapp.xiaohongshu.com/docs?path=/miniGameDev/api/access) 的同步版本

## 参数

### string path

要判断是否存在的文件/目录路径 (本地路径)

## 示例代码

```
const fs = xhs.getFileSystemManager()
// 判断文件/目录是否存在
fs.access({
  path: `${xhs.env.USER_DATA_PATH}/hello.txt`,
  success(res) {
    // 文件存在
    console.log(res)
  },
  fail(res) {
    // 文件不存在或其他错误
    console.error(res)
  }
})

// 同步接口
try {
  fs.accessSync(`${xhs.env.USER_DATA_PATH}/hello.txt`)
} catch(e) {
  console.error(e)
}
```
