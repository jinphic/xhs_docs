---
title: fs.readdir
source_id: DO135048
directory_id: DC327474
update_time: 2025-07-23 11:41:35
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > readdir
---

> 📌 从基础库 3.125.4 版本开始支持

### 功能描述  
读取指定目录下的文件列表

### 参数  
**Object object**  

| 属性 | 类型 | 默认值 | 必填 | 说明 |
|------|------|--------|------|------|
| dirPath | string |  | 是 | 要读取的目录路径（本地路径） |
| success | function |  | 否 | 接口调用成功的回调函数 |
| fail | function |  | 否 | 接口调用失败的回调函数 |
| complete | function |  | 否 | 接口调用结束的回调函数 |

### success 回调参数  
**Object res**  

| 属性 | 类型 | 说明 |
|------|------|------|
| files | Array.\<string> | 指定目录下的文件名数组 |

### 示例代码  
```javascript
const fs = xhs.getFileSystemManager();

// 异步读取目录
fs.readdir({
  dirPath: `${xhs.env.USER_DATA_PATH}/example`,
  success(res) {
    console.log("目录文件列表:", res.files);
  },
  fail(res) {
    console.error("读取失败:", res);
  }
});

// 同步读取目录
try {
  const result = fs.readdirSync(`${xhs.env.USER_DATA_PATH}/example`);
  console.log("同步读取结果:", result);
} catch(e) {
  console.error("同步读取失败:", e);
}
