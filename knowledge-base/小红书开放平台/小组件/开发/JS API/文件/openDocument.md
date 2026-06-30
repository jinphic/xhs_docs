---
title: xhs.openDocument
source_id: DO361970
directory_id: DC445870
update_time: 2025-04-11 19:10:59
path: 小红书开放平台 > 小组件 > 开发 > JS API > 文件 > openDocument
---

> 以Promise风格调用： 支持

新开页面打开文档

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|filePath|string||是|文件路径 (本地路径)|
|fileType|string||是|文件类型，指定文件类型打开文件|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|

#### object.fileType 的合法值
|值|说明|
|----|----|
|doc|doc格式|
|docx|docx格式|
|xls|xls格式|
|xlsx|xlsx格式|
|ppt|ppt格式|
|pptx|pptx格式|
|pdf|pdf格式|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||

## 代码示例

``` js
function openDocument(filePath, fileType) {
  return new Promise((resolve, reject) => {
    xhs.openDocument({
      filePath, // 文件路径 (本地路径)
      fileType, // 文件类型，例如 'pdf', 'docx', 'xlsx' 等
      success: (res) => {
        console.log('文档打开成功:', res);
        resolve(res); // 返回成功信息
      },
      fail: (err) => {
        console.error('文档打开失败:', err);
        reject(err); // 返回错误信息
      },
      complete: () => {
        console.log('文档打开操作完成');
      }
    });
  });
}

// 调用示例
openDocument('/path/to/local/file.pdf', 'pdf')
  .then((res) => {
    console.log('操作成功:', res.errMsg);
  })
  .catch((err) => {
    console.error('操作失败:', err);
  });
```
