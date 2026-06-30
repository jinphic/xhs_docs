---
title: fs.appendFile
source_id: DO341609
directory_id: DC136529
update_time: 2025-07-23 11:41:15
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > appendFile
---

> 📌 从基础库 3.125.4 版本开始支持
## 功能描述
在文件结尾追加内容

## 参数
`Object object`

| 属性       | 类型               | 默认值  | 必填 | 说明                                                                 |
|------------|--------------------|---------|------|----------------------------------------------------------------------|
| filePath   | string             |         | 是   | 要追加内容的文件路径 (本地路径)                                      |
| data       | string/ArrayBuffer |         | 是   | 要追加的文本或二进制数据                                             |
| encoding   | string             | utf8    | 否   | 指定写入文件的字符编码（小红书仅支持 `utf-8`、`utf8`、`binary`）     |
| success    | function           |         | 否   | 接口调用成功的回调函数                                               |
| fail       | function           |         | 否   | 接口调用失败的回调函数                                               |
| complete   | function           |         | 否   | 接口调用结束的回调函数（调用成功、失败都会执行）                     |

### encoding 合法值
- `utf-8`  
- `utf8`  
- `binary`  




## 示例代码
```javascript
const fs = xhs.getFileSystemManager()

// 异步接口
fs.appendFile({
  filePath: `${xhs.env.USER_DATA_PATH}/hello.txt`,
  data: 'some text',
  encoding: 'utf8', // 小红书仅支持 utf-8/utf8/binary
  success(res) {
    console.log(res)
  },
  fail(res) {
    console.error(res)
  }
})

// 同步接口
try {
  fs.appendFileSync(
    `${xhs.env.USER_DATA_PATH}/hello.txt`,
    'some text',
    'utf8' // 小红书仅支持 utf-8/utf8/binary
  )
} catch(e) {
  console.error(e)
}
