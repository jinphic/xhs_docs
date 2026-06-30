---
title: xhs.getClipboardData
source_id: DO215037
directory_id: DC320436
update_time: 2025-04-11 18:43:23
path: 小红书开放平台 > 小组件 > 开发 > JS API > 设备 > 剪贴板 > getClipboardData
---

> 以Promise风格调用： 支持

获取系统剪贴板的内容。

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|data|string|剪贴板的内容|
|errMsg|string||

## 实例代码
``` js
function getClipboardData() {
  return new Promise((resolve, reject) => {
    xhs.getClipboardData({
      success: (res) => {
        console.log('获取剪贴板内容成功:', res);
        resolve(res.data); // 返回剪贴板的内容
      },
      fail: (err) => {
        console.error('获取剪贴板内容失败:', err);
        reject(err); // 返回错误信息
      },
      complete: () => {
        console.log('获取剪贴板操作完成');
      }
    });
  });
}

// 调用示例
getClipboardData()
  .then((data) => {
    console.log('剪贴板内容:', data);
  })
  .catch((err) => {
    console.error('操作失败:', err);
  });
```
