---
title: xhs.removeSavedFile
source_id: DO854230
directory_id: DC214982
update_time: 2025-04-11 19:09:39
path: 小红书开放平台 > 小组件 > 开发 > JS API > 文件 > removeSavedFile
---

> 以Promise风格调用： 支持

删除本地缓存文件

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|filePath|string||是|需要删除的文件路径 (本地路径)|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||

## 代码示例
``` js
function removeSavedFile(filePath) {
  return new Promise((resolve, reject) => {
    xhs.removeSavedFile({
      filePath, // 需要删除的文件路径
      success: (res) => {
        console.log('删除文件成功:', res);
        resolve(res); // 返回成功信息
      },
      fail: (err) => {
        console.error('删除文件失败:', err);
        reject(err); // 返回错误信息
      },
      complete: () => {
        console.log('删除文件操作完成');
      }
    });
  });
}

// 调用示例
removeSavedFile('/path/to/local/file')
  .then((res) => {
    console.log('操作成功:', res.errMsg);
  })
  .catch((err) => {
    console.error('操作失败:', err);
  });
```
