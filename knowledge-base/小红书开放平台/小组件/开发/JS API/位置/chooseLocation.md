---
title: xhs.chooseLocation
source_id: DO890215
directory_id: DC899679
update_time: 2025-04-11 16:58:31
path: 小红书开放平台 > 小组件 > 开发 > JS API > 位置 > chooseLocation
---

> 以Promise风格调用： 支持

打开地图选择位置

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|latitude|number||否|目标地纬度|
|longitude|number||否|目标地经度|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|name|string|位置名称|
|address|string|详细地址|
|latitude|number|纬度，浮点数，范围为-90~90，负数表示南纬。使用 gcj02 国测局坐标系|
|longitude|number|经度，浮点数，范围为-180~180，负数表示西经。使用 gcj02 国测局坐标系|
|errMsg|string||

## 实例代码
``` js
function chooseLocation() {
  return new Promise((resolve, reject) => {
    xhs.chooseLocation({
      latitude: 39.9042, // 可选：目标地纬度
      longitude: 116.4074, // 可选：目标地经度
      success: (res) => {
        console.log('选择位置成功:', res);
        resolve(res); // 返回选择的位置信息
      },
      fail: (err) => {
        console.error('选择位置失败:', err);
        reject(err); // 返回错误信息
      },
      complete: () => {
        console.log('选择位置操作完成');
      }
    });
  });
}

// 调用示例
chooseLocation()
  .then((location) => {
    console.log('位置信息:', location);
  })
  .catch((error) => {
    console.error('错误信息:', error);
  });
```
