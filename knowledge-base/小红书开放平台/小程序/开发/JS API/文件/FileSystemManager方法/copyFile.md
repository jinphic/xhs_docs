---
title: fs.copyFile
source_id: DO660304
directory_id: DC855018
update_time: 2025-07-23 11:41:37
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > copyFile
---

> 📌 从基础库 3.125.4 版本开始支持

### 功能描述  
复制文件

### 参数  
**Object object**  

| 属性 | 类型 | 默认值 | 必填 | 说明 |
|------|------|--------|------|------|
| srcPath | string |  | 是 | 源文件路径（支持本地路径） |
| destPath | string |  | 是 | 目标文件路径（支持本地路径） |
| success | function |  | 否 | 接口调用成功的回调函数 |
| fail | function |  | 否 | 接口调用失败的回调函数 |
| complete | function |  | 否 | 接口调用结束的回调函数（调用成功、失败都会执行） |

### 示例代码  
```javascript
const fs = xhs.getFileSystemManager();

// 异步复制文件
fs.copyFile({
  srcPath: `${xhs.env.USER_DATA_PATH}/hello.txt`,
  destPath: `${xhs.env.USER_DATA_PATH}/hello_copy.txt`,
  success(res) {
    console.log("文件复制成功", res);
  },
  fail(res) {
    console.error("文件复制失败", res);
  }
});

// 同步复制文件
try {
  fs.copyFileSync(
    `${xhs.env.USER_DATA_PATH}/hello.txt`,
    `${xhs.env.USER_DATA_PATH}/hello_copy.txt`
  );
} catch(e) {
  console.error("同步复制失败", e);
}
