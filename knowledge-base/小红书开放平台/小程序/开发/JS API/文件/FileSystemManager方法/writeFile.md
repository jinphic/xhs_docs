---
title: fs.writeFile
source_id: DO963302
directory_id: DC552245
update_time: 2025-07-23 11:42:07
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > writeFile
---

> **以 Promise 风格 调用**：不支持

## 功能描述

写文件

## 参数

### Object object

| 属性 | 类型 | 默认值 | 必填 | 说明 |
| --- | --- | --- | --- | --- |
| filePath | string |  | 是 | 要写入的文件路径 (本地路径) |
| data | string/ArrayBuffer |  | 是 | 要写入的文本或二进制数据 |
| encoding | string | utf8 | 否 | 指定写入文件的字符编码 |
| success | function |  | 否 | 接口调用成功的回调函数 |
| fail | function |  | 否 | 接口调用失败的回调函数 |
| complete | function |  | 否 | 接口调用结束的回调函数（调用成功、失败都会执行） |

### encoding的合法值

| 值       | 说明         |
|----------|-------------|
| `utf-8`  | UTF-8 编码  |
| `utf8`   | UTF-8 编码  |
| `binary` | 二进制格式   |

## 示例代码

```
const fs = xhs.getFileSystemManager()
fs.writeFile({
  filePath: `${xhs.env.USER_DATA_PATH}/hello.txt`,
  data: 'some text or arrayBuffer',
  encoding: 'utf8',
  success(res) {
    console.log(res)
  },
  fail(res) {
    console.error(res)
  }
})

// 同步接口
try {
  const res = fs.writeFileSync(
    `${xhs.env.USER_DATA_PATH}/hello.txt`,
    'some text or arrayBuffer',
    'utf8'
  )
  console.log(res)
} catch(e) {
  console.error(e)
}
```
