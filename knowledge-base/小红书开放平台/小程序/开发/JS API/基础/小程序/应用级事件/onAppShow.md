---
title: xhs.onAppShow
source_id: DO524801
directory_id: DC711887
update_time: 2025-04-10 15:30:21
path: 小红书开放平台 > 小程序 > 开发 > JS API > 基础 > 小程序 > 应用级事件 > onAppShow
---

> 以Promise风格调用： 不支持

监听小程序切前台事件。该事件与 App.onShow 的回调参数一致
<br/>
## 参数
**function callback**
<br/>
小程序切前台事件的回调函数

#### 参数
|属性|类型|说明|
|----|----|----|
path|string|小程序切前台的路径 (代码包路径)|
scene|number|小程序切前台的场景值（小红书目前暂不支持）|
query|object|小程序切前台的 query 参数|
<br/>


## 注意

## 实例代码

``` js
// 监听小程序切前台事件
xhs.onAppShow((res) => {
  console.log('小程序切前台:', res);

  // 参数说明
  const { path, query, scene } = res;

  console.log('路径:', path);
  console.log('查询参数:', query);
  console.log('场景值（暂不支持）:', scene);

  // 根据路径或查询参数执行特定逻辑
  if (path === '/pages/index/index') {
    console.log('切前台时回到首页');
  } else {
    console.log('切前台时回到其他页面');
  }

  // 例如：记录切前台的时间
  const timestamp = Date.now();
  console.log('切前台时间戳:', timestamp);
});
```
