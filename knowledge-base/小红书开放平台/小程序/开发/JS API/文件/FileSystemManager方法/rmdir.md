---
title: fs.rmdir
source_id: DO720662
directory_id: DC632560
update_time: 2025-07-23 11:41:01
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > rmdir
---

> 📌 从基础库 3.125.4 版本开始支持

## 功能描述
删除目录

## 参数
`Object object`

| 属性 | 类型 | 默认值 | 必填 | 说明 | 最低版本 |
|------|------|--------|------|------|----------|
| dirPath | string |  | 是 | 要删除的目录路径 (本地路径) |  |
| recursive | boolean | false | 否 | 是否递归删除目录。如果为 true，则删除该目录和该目录下的所有子目录以及文件。 | 3.125.4 |
| success | function |  | 否 | 接口调用成功的回调函数 |  |
| fail | function |  | 否 | 接口调用失败的回调函数 |  |
| complete | function |  | 否 | 接口调用结束的回调函数（调用成功、失败都会执行） |  |


## 示例代码

```javascript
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

// 同步接口（从基础库3.125.4版本开始支持）
try {
  const res = fs.rmdirSync(`${xhs.env.USER_DATA_PATH}/example`, false)
  console.log(res)
} catch(e) {
  console.error(e)
}
