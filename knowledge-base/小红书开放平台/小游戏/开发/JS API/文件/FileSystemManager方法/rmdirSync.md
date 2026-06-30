---
title: xhs.rmdirSync
source_id: DO047170
directory_id: DC227360
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 文件 > FileSystemManager方法 > rmdirSync
---

> **以 Promise 风格 调用**：不支持

## 功能描述

删除目录

## 参数

### string dirPath

要删除的目录路径 (本地路径)

## 示例代码

```
const fs = xhs.getFileSystemManager()
fs.rmdir({
  dirPath: `${xhs.env.USER_DATA_PATH}/example`,
  recursive: false,
  success(res) {
    console.log(res)
  },
  fail(res) {
    console.error(res)
  }
})

// 同步接口
try {
  const res = fs.rmdirSync(`${xhs.env.USER_DATA_PATH}/example`, false)
  console.log(res)
} catch(e) {
  console.error(e)
}
```
