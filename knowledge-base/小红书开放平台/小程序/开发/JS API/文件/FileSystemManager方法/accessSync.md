---
title: fs.accessSync
source_id: DO482699
directory_id: DC062288
update_time: 2025-07-23 11:41:41
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > accessSync
---

> 📌 从基础库 3.125.4 版本开始支持

### 功能描述  
`FileSystemManager.access` 的同步版本，用于判断文件/目录是否存在。

### 参数  
| 名称 | 类型 | 说明 |
|------|------|------|
| path | string | 要判断是否存在的文件/目录路径（本地路径） |


### 示例代码
```javascript
const fs = xhs.getFileSystemManager();

// 同步判断文件/目录是否存在
try {
  fs.accessSync(`${xhs.env.USER_DATA_PATH}/hello.txt`);
  console.log("文件存在");
} catch(e) {
  console.error("错误信息：", e.errMsg);
}
