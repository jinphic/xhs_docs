---
title: fs.unzip
source_id: DO851754
directory_id: DC383912
update_time: 2025-07-23 11:41:08
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > unzip
---

> 📌 从基础库 3.125.4 版本开始支持

### 功能描述  
解压文件

### 参数  
**Object object**  

| 属性 | 类型 | 默认值 | 必填 | 说明 |
|------|------|--------|------|------|
| zipFilePath | string |  | 是 | 源 ZIP 文件路径（仅支持本地路径） |
| targetPath | string |  | 是 | 目标解压目录路径（本地路径） |
| success | function |  | 否 | 解压成功的回调函数 |
| fail | function |  | 否 | 解压失败的回调函数 |
| complete | function |  | 否 | 调用结束的回调函数 |


### 示例代码
```javascript
const fs = xhs.getFileSystemManager();

// 异步解压
fs.unzip({
  zipFilePath: `${xhs.env.USER_DATA_PATH}/example.zip`,
  targetPath: `${xhs.env.USER_DATA_PATH}/unzip_folder`,
  success() {
    console.log('解压成功');
  },
  fail(res) {
    console.error('解压失败:', res.errMsg);
  }
});

// 同步解压（需基础库支持）
try {
  fs.unzipSync(
    `${xhs.env.USER_DATA_PATH}/example.zip`,
    `${xhs.env.USER_DATA_PATH}/unzip_folder`
  );
  console.log('同步解压成功');
} catch(e) {
  console.error('同步解压失败:', e.errMsg || e);
}
