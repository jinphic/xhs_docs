---
title: xhs.setVisualEffectOnCapture
source_id: DO168971
directory_id: DC828540
update_time: 2025-04-11 19:03:56
path: 小红书开放平台 > 小程序 > 开发 > JS API > 设备 > 屏幕 > setVisualEffectOnCapture
---

> 以Promise风格调用： 不支持。

设置截屏/录屏时屏幕表现

## 参数
### Object object
|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|visualEffect|string|none|否|截屏/录屏时的表现，仅支持 none / hidden，传入 hidden 则表示在截屏/录屏时隐藏屏幕|
|success|function||否|接口调用成功的回调函数|
|fail|function||否|接口调用失败的回调函数|
|complete|function||否|接口调用结束的回调函数（调用成功、失败都会执行）|

#### object.visualEffect 的合法值
|值|说明|
|----|----|
|none|不隐藏|
|hidden|隐藏屏幕|


#### object.success 回调函数
|属性|类型|说明|
|----|----|----|
|errMsg|string||




## 返回值
### Object res
|属性|类型|说明|
|----|----|----|
|code|number||
|data|object||
|msg|string||

## 实例代码
``` js
function setVisualEffectOnCapture(visualEffect = 'none') {
  xhs.setVisualEffectOnCapture({
    visualEffect, // 截屏/录屏时的表现，可选值：'none' 或 'hidden'
    success: (res) => {
      console.log('设置截屏/录屏效果成功:', res);
    },
    fail: (err) => {
      console.error('设置截屏/录屏效果失败:', err);
    },
    complete: () => {
      console.log('设置截屏/录屏效果操作完成');
    }
  });
}

// 调用示例：设置截屏/录屏时隐藏屏幕
setVisualEffectOnCapture('hidden');

// 调用示例：设置截屏/录屏时不隐藏屏幕
setVisualEffectOnCapture('none');
```
