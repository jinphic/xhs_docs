---
title: fs.readdirSync
source_id: DO165866
directory_id: DC000224
update_time: 2025-07-23 11:41:06
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > readdirSync
---

> 📌 从基础库 3.125.4 版本开始支持

## 功能描述
读取文件内容

## 参数
`Object object`

| 属性 | 类型 | 默认值 | 必填 | 说明 |
|------|------|--------|------|------|
| fd | string |  | 是 | 文件描述符。fd 通过 FileSystemManager.open 或 FileSystemManager.openSync 接口获得 |
| arrayBuffer | ArrayBuffer |  | 是 | 数据写入的缓冲区，必须是 ArrayBuffer 实例 |
| offset | number | 0 | 否 | 缓冲区中的写入偏移量，默认0 |
| length | number | 0 | 否 | 要从文件中读取的字节数，默认0 |
| position | number |  | 否 | 文件读取的起始位置，如不传或传 null，则会从当前文件指针的位置读取。如果 position 是正整数，则文件指针位置会保持不变并从 position 读取文件。 |

## 返回值
`ReadResult`  
文件读取结果



## 示例代码

```javascript
const fs = xhs.getFileSystemManager()
const ab = new ArrayBuffer(1024)
const fd = fs.openSync({
  filePath: `${xhs.env.USER_DATA_PATH}/hello.txt`,
  flag: 'a+'
})
const res = fs.readSync({
  fd: fd,
  arrayBuffer: ab,
  length: 10
})
console.log(res)
