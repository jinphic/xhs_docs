---
title: fs.rmdirSync
source_id: DO012443
directory_id: DC447785
update_time: 2025-07-23 11:41:28
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > rmdirSync
---

> 📌 从基础库 3.125.4 版本开始支持

### 功能描述  
`FileSystemManager.readdir` 的同步版本，用于读取目录内容

### 参数  
| 名称 | 类型 | 必填 | 说明 |
|------|------|------|------|
| dirPath | string | 是 | 要读取的目录路径（本地路径） |

### 返回值  
**Array.< string >**  
返回指定目录下的文件名数组


### 示例代码
```javascript
const fs = xhs.getFileSystemManager();

// 同步读取目录
try {
  const fileList = fs.readdirSync(`${xhs.env.USER_DATA_PATH}/example`);
  console.log("目录内容:", fileList);
} catch(e) {
  console.error("读取失败:", e);
}
