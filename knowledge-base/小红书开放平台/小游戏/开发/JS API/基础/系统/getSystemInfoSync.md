---
title: xhs.getSystemInfoSync
source_id: DO740513
directory_id: DC991559
update_time: 2024-11-14 11:47:47
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 基础 > 系统 > getSystemInfoSync
---

> 以Promise风格调用： 不支持。

xhs.getSystemInfo 的同步版本


## 返回值
### Object res
|属性|类型|说明|
|----|----|----|
|brand|string|设备品牌|
|model|string|设备型号|
|pixelRatio|number|设备像素比|
|screenWidth|number|屏幕宽度，单位px|
|screenHeight|number|屏幕高度，单位px|
|windowWidth|number|可使用窗口宽度，单位px|
|windowHeight|number|可使用窗口高度，单位px|
|language|string|小红书设置的语言|
|version|string|小红书版本号|
|system|string|操作系统及版本|
|platform|string|客户端平台|
|SDKVersion|string|客户端基础库版本|
|albumAuthorized|boolean|允许使用相册的开关（仅 iOS 有效）|
|cameraAuthorized|boolean|允许使用摄像头的开关|
|locationAuthorized|boolean|允许使用定位的开关|
|microphoneAuthorized|boolean|允许使用麦克风的开关|
|locationEnabled|boolean|地理位置的系统开关|
|host|object|当前小程序运行的宿主环境|
|notificationAlertAuthorized|boolean|允许小红书通知带有提醒的开关（仅 iOS 有效）|
|notificationAuthorized|boolean|允许小红书通知的开关|
|notificationBadgeAuthorized|boolean|允许通知带有标记的开关（仅 iOS 有效）|
|notificationSoundAuthorized|boolean|允许小红书通知带有声音的开关（仅 iOS 有效）|
|safeArea|object|在竖屏正方向下的安全区域|
|statusBarHeight|number|状态栏的高度，单位px|
|theme|string|系统当前主题，取值为light或dark（仅 iOS 有效）|
|wifiEnabled|boolean|Wi-Fi 的系统开关|
|fontSizeSetting|number|当前使用的字体级别（仅 Android 有效）|
|navigationBarHeight|number|小程序对应ActionBar的高度（仅 Android 有效）|
|bluetoothEnabled|boolean|蓝牙的系统开关（仅 Android 有效）|

### host
|属性|类型|说明|
|----|----|----|
|appId|string||

### safeArea
|属性|类型|说明|
|----|----|----|
|bottom|number||
|height|number||
|left|number||
|right|number||
|top|number||
|width|number||



## 实例代码
```
try {
  const res = xhs.getSystemInfoSync()
  console.log(res.model)
} catch (e) {
  // Do something when catch error
}
```
