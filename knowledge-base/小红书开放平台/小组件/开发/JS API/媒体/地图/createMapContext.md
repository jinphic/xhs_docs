---
title: xhs.createMapContext
source_id: DO159976
directory_id: DC959584
update_time: 2025-04-10 16:11:01
path: 小红书开放平台 > 小组件 > 开发 > JS API > 媒体 > 地图 > createMapContext
---

创建 map 上下文 MapContext 对象。建议使用 xhs.createSelectorQuery 获取 context 对象。

## 参数

#### string mapId
map 组件的 id

## 返回值
MapContext

## 实例代码

``` js
// 创建 map 上下文对象
const mapContext = xhs.createMapContext('myMap'); // 'myMap' 是 map 组件的 id

// 调用 MapContext 的方法，例如获取中心点位置
mapContext.getCenterLocation({
  success: (res) => {
    console.log('地图中心点位置:', res);
    console.log('纬度:', res.latitude);
    console.log('经度:', res.longitude);
  },
  fail: (err) => {
    console.error('获取中心点位置失败:', err.errMsg);
  }
});

// 其他 MapContext 方法可以根据需求调用
```
