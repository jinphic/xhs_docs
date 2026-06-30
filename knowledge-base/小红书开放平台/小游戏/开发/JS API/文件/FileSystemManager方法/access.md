---
title: xhs.access
source_id: DO278704
directory_id: DC666163
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 文件 > FileSystemManager方法 > access
---

> **以 Promise 风格 调用**：不支持

## 功能描述

判断文件/目录是否存在

## 参数

### Object object

| 属性 | 类型 | 默认值 | 必填 | 说明 |
| --- | --- | --- | --- | --- |
| path | string |  | 是 | 要判断是否存在的文件/目录路径 (本地路径) |
| success | function |  | 否 | 接口调用成功的回调函数 |
| fail | function |  | 否 | 接口调用失败的回调函数 |
| complete | function |  | 否 | 接口调用结束的回调函数（调用成功、失败都会执行） |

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
