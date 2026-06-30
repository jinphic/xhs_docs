---
title: fs.mkdir
source_id: DO960257
directory_id: DC746222
update_time: 2025-07-23 11:41:44
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > mkdir
---

## 功能描述

创建目录

## 参数
`Object object`

| 属性 | 类型 | 默认值 | 必填 | 说明 |
|------|------|--------|------|------|
| dirPath | string |  | 是 | 创建的目录路径 (本地路径) |
| recursive | boolean | false | 否 | 是否递归创建该目录的上级目录。<br/>- 当`dirPath`为`a/b/c/d`且`recursive`为`true`时，会依次创建`a`→`a/b`→`a/b/c`→`a/b/c/d`<br/> |
| success | function |  | 否 | 接口调用成功的回调函数 |
| fail | function |  | 否 | 接口调用失败的回调函数 |
| complete | function |  | 否 | 接口调用结束的回调函数（无论成功/失败都会执行） |


## 示例代码

```javascript
const fs = xhs.getFileSystemManager()

// 异步接口
fs.mkdir({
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
  fs.mkdirSync(`${xhs.env.USER_DATA_PATH}/example`, false)
} catch(e) {
  console.error(e)
}
