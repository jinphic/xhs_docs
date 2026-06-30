---
title: xhs.chooseAddress
source_id: DO940157
directory_id: DC403777
update_time: 2025-04-11 18:33:53
path: 小红书开放平台 > 小程序 > 开发 > JS API > 开放接口 > 收货地址 > chooseAddress
---

> 以Promise风格调用： 支持

获取用户收货地址。调起用户编辑收货地址原生界面，并在编辑完成后返回用户选择的地址。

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
|userName|string|收货人姓名|
|provinceName|string|国标收货地址第一级地址|
|cityName|string|国标收货地址第二级地址|
|countyName|string|国标收货地址第三级地址|
|streetName|string|国标收货地址第四级地址|
|detailInfo|string|详细收货地址信息（包括街道地址）|
|nationalCode|string|收货地址国家码|
|telNumber|string|收货人手机号码|
|errMsg|string||

## 实例代码

``` js
function chooseAddress() {
  return new Promise((resolve, reject) => {
    xhs.chooseAddress({
      success: (res) => {
        console.log('选择地址成功:', res);
        resolve(res); // 返回用户选择的地址信息
      },
      fail: (err) => {
        console.error('选择地址失败:', err);
        reject(err); // 返回错误信息
      },
      complete: () => {
        console.log('选择地址操作完成');
      }
    });
  });
}

// 调用示例
chooseAddress()
  .then((res) => {
    console.log('收货地址信息:');
    console.log('收货人姓名:', res.userName);
    console.log('省:', res.provinceName);
    console.log('市:', res.cityName);
    console.log('区:', res.countyName);
    console.log('街道:', res.streetName);
    console.log('详细地址:', res.detailInfo);
    console.log('国家码:', res.nationalCode);
    console.log('手机号:', res.telNumber);
  })
  .catch((err) => {
    console.error('操作失败:', err);
  });
```
