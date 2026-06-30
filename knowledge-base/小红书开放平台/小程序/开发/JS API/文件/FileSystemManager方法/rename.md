---
title: fs.rename
source_id: DO359416
directory_id: DC326946
update_time: 2025-07-23 11:41:52
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > rename
---

📌 从基础库 3.125.4 版本开始支持


## 功能描述
重命名文件。可以把文件从 oldPath 移动到 newPath

## 参数
`Object object`

| 属性 | 类型 | 默认值 | 必填 | 说明 |
|------|------|--------|------|------|
| oldPath | string |  | 是 | 源文件路径，支持本地路径 |
| newPath | string |  | 是 | 新文件路径，支持本地路径 |
| success | function |  | 否 | 接口调用成功的回调函数 |
| fail | function |  | 否 | 接口调用失败的回调函数 |
| complete | function |  | 否 | 接口调用结束的回调函数（调用成功、失败都会执行） |


## 示例代码

```javascript
const fs = xhs.getFileSystemManager()

// 异步重命名文件
fs.rename({
  oldPath: `${xhs.env.USER_DATA_PATH}/hello.txt`,
  newPath: `${xhs.env.USER_DATA_PATH}/hello_new.txt`,
  success(res) {
    console.log('文件重命名成功')
  },
  fail(res) {
    console.error('文件重命名失败:', res)
  }
})

// 同步重命名文件
try {
  fs.renameSync(
    `${xhs.env.USER_DATA_PATH}/hello.txt`,
    `${xhs.env.USER_DATA_PATH}/hello_new.txt`
  )
  console.log('文件重命名成功')
} catch(e) {
  console.error('文件重命名失败:', e)
}
