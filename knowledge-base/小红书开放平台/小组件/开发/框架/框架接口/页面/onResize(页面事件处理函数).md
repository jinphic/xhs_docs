---
title: onResize(页面事件处理函数)
source_id: DO993668
directory_id: DC420831
update_time: 2026-02-04 16:29:25
path: 小红书开放平台 > 小组件 > 开发 > 框架 > 框架接口 > 页面 > onResize(页面事件处理函数)
---

::Banner{title="注意"}
onResize 页面事件处理函数为**小组件独有的能力**
::

## onResize

页面显示区域尺寸变化时触发。适用于半屏到全屏的拖动过渡、导航栏显隐等场景，用于根据尺寸变化做布局适配。

## 触发时机

- 半屏 ↔ 全屏拖动过程中
- 导航栏随拖动显隐导致 webview 区域变化时
- 其他容器尺寸变化场景

**效果示意如下：**

<div style="width: 100%; display: flex; gap: 8px">
  <div
    style="
      flex: 1;
      border-radius: 8px;
      background-color: #ebeffc;
      padding: 12px;
      display: flex;
      flex-direction: column;
      gap: 12px;
    "
  >
    <span style="font-weight: 600; font-size: 14px">透明导航栏</span>
    <video
      src="https://xhs-doc.xhscdn.com/stream/68/193/258/01e86f78e6171aac4406080197f3706421_258.mp4?v=2"
      controls="{{ false }}"
      autoplay="{{ false }}"
      loop="{{ true }}"
      muted="{{ true }}"
      object-fit="cover"
      show-center-play-btn="{{ false }}"
      show-play-btn="{{
        false }}"
      show-progress="{{ false }}"
      show-fullscreen-btn="{{ false }}"
      style="width: 60%; margin: 0 auto"
    />
  </div>
  <div
    style="
      flex: 1;
      border-radius: 8px;
      background-color: #ebeffc;
      padding: 12px;
      display: flex;
      flex-direction: column;
      gap: 12px;
    "
  >
    <span style="font-weight: 600; font-size: 14px">不透明导航栏</span>
    <video
      src="https://xhs-doc.xhscdn.com/stream/68/193/258/01e86f78fc1791cb4406080197f370ae51_258.mp4?v=2"
      controls="{{ false }}"
      autoplay="{{ false }}"
      loop="{{ true }}"
      muted="{{ true }}"
      object-fit="cover"
      show-center-play-btn="{{ false }}"
      show-play-btn="{{ false }}"
      show-progress="{{ false }}"
      show-fullscreen-btn="{{ false }}"
      style="width: 60%; margin: 0 auto"
    />
  </div>
</div>


## 回调参数

| treeKey | 字段名称 | 字段类型 | 是否必传 | 说明 |
| --- | --- | --- | --- | --- |
| 1 | res | object | true | onResize 回调参数 |
| 1-1 | size | object | true | 当前 webview 尺寸 |
| 1-1-1 | windowWidth | number | true | 可使用窗口宽度，单位 px |
| 1-1-2 | windowHeight | number | true | 可使用窗口高度，单位 px |
| 1-2 | safeArea | object | true | 安全区域，与 `xhs.getSystemInfoSync()` 中 safeArea 含义一致 |
| 1-2-1 | top | number | true | 安全区域上边界 |
| 1-2-2 | bottom | number | true | 安全区域下边界 |
| 1-2-3 | left | number | true | 安全区域左边界 |
| 1-2-4 | right | number | true | 安全区域右边界 |
| 1-2-5 | width | number | true | 安全区域宽度 |
| 1-2-6 | height | number | true | 安全区域高度 |
| 1-3 | interactive | boolean | true | 是否在拖动过程中 |

## 代码示例
```ts
Page({
  onResize(res) {
    const { windowWidth, windowHeight } = res.size
    const { top, bottom, left, right } = res.safeArea

    // 根据新尺寸更新布局
    this.setData({
      viewHeight: windowHeight,
      safeTop: top
    })

    // 拖动过程中可做动画过渡等
    if (res.interactive) {
      // 正在拖动...
    }
  }
})
```

## 参数示例
```json
{
  "size": {
    "windowWidth": 1920,
    "windowHeight": 1080
  },
  "safeArea": {
    "top": 24,
    "left": 0,
    "bottom": 0,
    "right": 0,
    "width": 1920,
    "height": 1080
  },
  "interactive": "YES/NO"
}
```
