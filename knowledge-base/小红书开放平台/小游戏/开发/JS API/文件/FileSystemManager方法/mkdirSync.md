---
title: xhs.mkdirSync
source_id: DO340716
directory_id: DC948847
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 文件 > FileSystemManager方法 > mkdirSync
---

> **以 Promise 风格 调用**：不支持

## 功能描述

创建目录

## 参数

### string dirPath

创建的目录路径 (本地路径)

## 示例代码

```
const fs = xhs.getFileSystemManager()
fs.mkdir({
  dirPath: `${xhs.env.USER_DATA_PATH}/example`,
  success(res) {
    console.log(res)
  },
  fail(res) {
    console.error(res)
  }
})

// 同步接口
try {
  fs.mkdirSync(`${xhs.env.USER_DATA_PATH}/example`, false)
} catch(e) {
  console.error(e)
}
```
