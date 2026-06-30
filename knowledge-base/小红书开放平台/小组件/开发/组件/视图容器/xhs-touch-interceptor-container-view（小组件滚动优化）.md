---
title: xhs-touch-interceptor-container-view（手势拦截组件）
source_id: DO047086
directory_id: DC267945
update_time: 2025-12-17 20:44:18
path: 小红书开放平台 > 小组件 > 开发 > 组件 > 视图容器 > xhs-touch-interceptor-container-view（小组件滚动优化）
---

::Banner{type="info" title="注意"}
- **XhsTouchInterceptorView** 是一个专门用于 拦截并消费触摸事件（Touch Events） 的轻量级 View容器，可辅助开发者拦截手势事件，当手势产生时将手势交由该组件消费，不再由容器托管手势交互。
- 组件具体用途请参考：[小组件滚动效果开发最佳实践](DC404252)
- 该组件在**客户端版本 >= 9.14**时可用
::

## xhs-touch-interceptor-container-view
视图容器

|属性|类型|默认值|必填|说明|
|----|----|----|----|----|
| 组件传参请看：[view组件](DC563786) |



### 扫码预览

<img src="https://picasso-static.xiaohongshu.com/fe-platform/6c12dbcafcd5eef9403fe48715f6741348c9f34e/xhsdiscoverminiapp63e30be6f5674e00017a4576component-caseviewview.png" width="200" height="200">

### 组件示例

<img src="https://xhs-doc.xhscdn.com/1040025031q6dp4v420082o1u0g?imageView2/format/webp/q/90/ignore-error/1/minsize/1" style="width: 200px;margin: auto">

::CodeGroup
```xhsml
<xhs-touch-interceptor-container-view class="touch-interceptor-container">
	<view class="box-list">
		<view class="color-box" xhs:for="{{boxList}}" xhs:key="id" style="background-color: {{item.color}};">
			<text class="box-text">{{item.name}}</text>
		</view>
	</view>
</xhs-touch-interceptor-container-view>
```
```css
.touch-interceptor-container {
  width: 100%;
  height: fit-content;
  position: relative;
  display: flex;
  flex-direction: column;
}

.scroll-container {
  width: 100%;
  height: 100%;
  flex: 1;
}
```
```js
/**
 * @file xhs-touch-interceptor-container-view component
 * @description 触摸拦截容器组件，用于包裹页面内容
 */

Component({
  properties: {
    // 可以添加一些属性配置
  },

  data: {
    // 组件数据
  },

  methods: {
  }
});
```
```json
{
  "component": true
}
```
::
