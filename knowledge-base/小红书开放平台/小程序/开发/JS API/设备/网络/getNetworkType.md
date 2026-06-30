---
title: xhs.getNetworkType
source_id: DO119892
directory_id: DC860777
update_time: 2024-11-13 19:05:30
path: 小红书开放平台 > 小程序 > 开发 > JS API > 设备 > 网络 > getNetworkType
---

> 以Promise风格调用： 支持

获取网络类型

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
|errMsg|string||
|networkType|string|网络类型|

##### networkType 的合法值
|合法值|说明|
|----|----|
|wifi|wifi 网络|
|2g|2g 网络|
|3g|3g 网络|
|4g|4g 网络|
|5g|5g 网络|
|unknown|Android 下不常见的网络类型|
|none|无网络|




## 实例代码
```
xhs.getNetworkType({
  success (res) {
    const networkType = res.networkType
  }
})
```
