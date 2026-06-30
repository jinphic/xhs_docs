---
title: xhs.getImageInfo
source_id: DO812609
directory_id: DC198300
update_time: 2024-11-13 19:05:29
path: 小红书开放平台 > 小程序 > 开发 > JS API > 媒体 > 图片 > getImageInfo
---

> 以Promise风格调用： 支持

获取图片信息

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|src|string||是|图片的路径，支持网络路径、本地路径、代码包路径|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||
|width|number|图片原始宽度，单位px。不考虑旋转。|
|height|number|图片原始高度，单位px。不考虑旋转。|
|path|string|图片的本地路径|
|orientation|string|图片的本地路径|
|type|string|图片格式|

##### orientation 的合法值
|合法值|说明|
|----|----|
|up|默认方向（手机横持拍照），对应 Exif 中的 1。或无 orientation 信息|
|up-mirrored|同 up，但镜像翻转，对应 Exif 中的 2|
|down|旋转180度，对应 Exif 中的 3|
|down-mirrored|同 down，但镜像翻转，对应 Exif 中的 4|
|left-mirrored|同 left，但镜像翻转，对应 Exif 中的 5|
|right|顺时针旋转90度，对应 Exif 中的 6|
|right-mirrored|同 right，但镜像翻转，对应 Exif 中的 7|
|left|逆时针旋转90度，对应 Exif 中的 8|




## 实例代码
```
xhs.getImageInfo({
  src: 'images/a.jpg',
  success (res) {
    console.log(res.width)
    console.log(res.height)
  }
})

xhs.chooseImage({
  success (res) {
    xhs.getImageInfo({
      src: res.tempFilePaths[0],
      success (res) {
        console.log(res.width)
        console.log(res.height)
      }
    })
  }
})
```
