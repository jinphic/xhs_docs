---
title: fs.mkdirSync
source_id: DO130352
directory_id: DC836896
update_time: 2025-07-23 11:41:46
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > mkdirSync
---

> 📌 从基础库 3.125.4 版本开始支持

### 功能描述  
创建目录

### 参数  
| 名称 | 类型 | 必填 | 说明 |
|------|------|------|------|
| dirPath | string | 是 | 要创建的目录路径（本地路径） |
| recursive | boolean | 否 | 是否递归创建上级目录 |


### 示例代码
```javascript
const fs = xhs.getFileSystemManager();

// 异步创建目录
fs.mkdir({
  dirPath: `${xhs.env.USER_DATA_PATH}/example`,
  recursive: true,  // 递归创建
  success(res) {
    console.log("目录创建成功", res);
  },
  fail(res) {
    console.error("目录创建失败", res);
  }
});

// 同步创建目录
try {
  fs.mkdirSync(`${xhs.env.USER_DATA_PATH}/example`, true);
  console.log("目录创建成功");
} catch(e) {
  console.error("同步创建失败", e);
}
