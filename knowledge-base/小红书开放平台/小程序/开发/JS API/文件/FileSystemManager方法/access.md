---
title: fs.access
source_id: DO669325
directory_id: DC698083
update_time: 2025-07-23 11:41:43
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > access
---

> 📌 从基础库 3.125.4 版本开始支持

### 功能描述  
判断文件/目录是否存在  

### 参数  
**Object object**  

| 属性 | 类型 | 默认值 | 必填 | 说明 |  
|------|------|--------|------|------|  
| path | string |  | 是 | 要判断是否存在的文件/目录路径（本地路径） |  
| success | function |  | 否 | 接口调用成功的回调函数 |  
| fail | function |  | 否 | 接口调用失败的回调函数 |  
| complete | function |  | 否 | 接口调用结束的回调函数（调用成功、失败都会执行） |  


### 示例代码  
```javascript
const fs = xhs.getFileSystemManager();

// 异步判断文件/目录是否存在
fs.access({
  path: `${xhs.env.USER_DATA_PATH}/hello.txt`,
  success(res) {
    console.log("文件存在", res);
  },
  fail(res) {
    console.error("文件不存在或错误", res);
  }
});

// 同步判断
try {
  fs.accessSync(`${xhs.env.USER_DATA_PATH}/hello.txt`);
} catch(e) {
  console.error(e);
}
