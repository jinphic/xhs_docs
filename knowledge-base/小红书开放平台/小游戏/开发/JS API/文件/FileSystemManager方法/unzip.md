---
title: xhs.unzip
source_id: DO624378
directory_id: DC447120
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 文件 > FileSystemManager方法 > unzip
---

> **以 Promise 风格 调用**：不支持

## 功能描述

解压文件

## 参数

### Object object

| 属性 | 类型 | 默认值 | 必填 | 说明 |
| --- | --- | --- | --- | --- |
| zipFilePath | string |  | 是 | 源文件路径，支持本地路径, 只可以是 zip 压缩文件 |
| targetPath | string |  | 是 | 目标目录路径, 支持本地路径 |
| success | function |  | 否 | 接口调用成功的回调函数 |
| fail | function |  | 否 | 接口调用失败的回调函数 |
| complete | function |  | 否 | 接口调用结束的回调函数（调用成功、失败都会执行） |

## 示例代码

```
const fs = xhs.getFileSystemManager()
fs.unzip({
  zipFilePath: `${xhs.env.USER_DATA_PATH}/example.zip`,
  targetPath: '${xhs.env.USER_DATA_PATH}/example',
  success(res) {
    console.log(res)
  },
  fail(res) {
    console.error(res)
  }
})
```
