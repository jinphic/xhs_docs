---
title: view
source_id: DO171435
directory_id: DC563786
update_time: 2025-12-09 15:41:48
path: 小红书开放平台 > 小程序 > 开发 > 组件 > 视图容器 > view
---

## view
视图容器

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
|hover-class|string|none||指定按下去的样式类。当 hover-class=&#39;none&#39; 时，没有点击态效果|
|hover-stop-propagation|boolean|false||指定是否阻止本节点的祖先节点出现点击态|
|hover-start-time|number|50||按住后多久出现点击态，单位毫秒|
|hover-stay-time|number|400||手指松开后点击态保留时间，单位毫秒|



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/6c12dbcafcd5eef9403fe48715f6741348c9f34e/xhsdiscoverminiapp63e30be6f5674e00017a4576component-caseviewview.png" width="200" height="200">

### 组件示例

<img src="https://picasso-static.xiaohongshu.com/fe-platform/05212a3e25f39e517c07223fadf40398095622f3.jpg" width="411">

::CodeGroup

```xhsml
<view class="container">
  <showbox title="横向布局">
    <box pad="10px">
      <view class="flex-container-x">
        <view class="flex-item demo-1">A</view>
        <view class="flex-item demo-2">B</view>
        <view class="flex-item demo-3">C</view>
      </view>
    </box>
  </showbox>

  <showbox title="纵向布局">
    <box pad="10px">
      <view class="flex-container-y">
        <view class="flex-item demo-1">A</view>
        <view class="flex-item demo-2">B</view>
        <view class="flex-item demo-3">C</view>
      </view>
    </box>
  </showbox>
</view>
```

```css
.flex-container-x {
  display: flex;
  justify-content: center;
}

.flex-container-y {
  display: flex;
  flex-direction: column;
  align-items: center;
}

.flex-item {
  display: flex;
  justify-content: center;
  align-items: center;
  width: 80px;
  height: 100px;
  color: white;
}

.flex-container-y .flex-item {
  width: 100px;
  height: 80px;
}

.demo-1 {
  background-color: rgb(255, 36, 65);
}

.demo-2 {
  background-color: rgba(255, 36, 65, 0.7);
}

.demo-3 {
  background-color: rgba(255, 36, 65, 0.5);
}





.flex-item-V{
  margin: 0 auto;
  width: 150px;
  height: 100px;
}
.new-hover-class{
  background: red;
}
.outer {
  background:green;
}
.middle {
  background:gray;
}
.inner {
  background:yellow;
}
```

```js
const __templateJs = require("./templates.js");
const __mergePageOptions = require("../../util/mergePageOptions.js");
Page(__mergePageOptions({
  onShareAppMessage() {
    return {
      title: 'view',
      path: '/component-case/view/view'
    };
  },
  onLoad() {
    setTimeout(() => {
      this.removeSkeleton?.();
    }, 1000);
  },
  data: {}
}, __templateJs));
```

```json
{
    "navigationBarTitleText": "基础视图",
    "usingComponents": {
        "showbox": "../../common/component/showbox/index",
        "box": "../../common/component/container/index"
    },
    "skeleton": {
        "path": "./view.skeleton.xhsml"
    }
}
```

::
