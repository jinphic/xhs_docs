---
title: fs.writeFileSync
source_id: DO221521
directory_id: DC242059
update_time: 2025-07-23 11:42:09
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > writeFileSync
---

> 📌 从基础库 3.125.4 版本开始支持

### 功能描述  
`FileSystemManager.writeFile` 的同步版本，用于写入文件内容

### 参数  
| 名称 | 类型 | 必填 | 说明 |
|------|------|------|------|
| filePath | string | 是 | 目标文件路径（本地路径） |
| data | string/ArrayBuffer | 是 | 要写入的内容（文本或二进制） |
| encoding | string | 否 | 字符编码（小红书仅支持部分编码） |


#### encoding的合法值

| 值       | 说明         |
|----------|-------------|
| `utf-8`  | UTF-8 编码  |
| `utf8`   | UTF-8 编码  |
| `binary` | 二进制格式   |




### 示例代码  
```javascript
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
