---
title: 骨架屏生成(IDE)
source_id: DO844973
directory_id: DC597471
update_time: 2024-12-05 15:38:56
path: 小红书开放平台 > 小程序 > 开发 > 框架 > 平台骨架屏(beta) > 骨架屏生成(IDE)
---

## 骨架屏的生成(可选)

::Banner{type="warning" title="使用限制"}
IDE > 2.3.5 版本支持生成骨架屏， 目前骨架屏仅针对[2.0架构](DC085106#anchorId-_20-%E6%9E%B6%E6%9E%84%E7%AE%80%E4%BB%8B)支持，最低支持的基础库版本 > 3.103.x 以上
::

## 配置生成规则
在 .json skeleton 字段下追加 options 字段，可用于配置骨架屏一些基本选项：

```json
{
	"navigationBarTitleText": "小程序示例",
	"usingComponents": {},
	// 配置骨架屏字段
	"skeleton": {
		// 指定骨架屏路径 (注：平台默认加载 [name].skeleton.css 文件)
		"path": "./component.skeleton.xhsml"
	}
}
```

## options 参数

| 参数名称 | 必填 | 默认值 | 说明 |
| -- | -- | -- | -- |
| animation | 否 | shine | 动画模式，支持 shine、shine2 两种骨架动画 |
| minGrayBlockWidth | 否 | 0 | 最小处理灰色块的宽度 |
| minGrayPseudoWidth | 否 | 0 | 最小处理伪类宽 |

## xhsml 节点属性
IDE 的自动生成工具，将基于当前页面渲染结构，自动生成骨架内容。
开发者可结合实际业务场景，通过在 xml 标签上配置对应属性，对生成节点进行移除、忽略或指定背景色等，从而使得生成的骨架图更加美观：

| 参数名称 | 说明 |
| --- | --- |
| data-skeleton-remove | 指定进行移除的 xml 节点属性 |
| data-skeleton-ignore | 指定忽略不进行任何处理的  xml  节点属性 |
| data-skeleton-empty | 将某 xml 的innerHTML置为空字符串 |
| data-skeleton-bgcolor | 指定在某  xml  节点中添加的背景色 |

示例：

```xhsml
<xhs-view data-skeleton-remove>hello</xhs-view>
<xhs-view data-skeleton-ignore>hello</xhs-view>
<xhs-view data-skeleton-empty>hello</xhs-view>
<xhs-view data-skeleton-bgcolor="#f60">hello</xhs-view>
```

::Banner{type="warning" title="注意事项"}
- 不调用 Page.removeSkeleton 事件，将始终展示骨架屏的内容，需开发者根据接口情况控制骨架展示时长（同时该特性可用于调试骨架屏）
- 不支持 js 逻辑，但可以在 .xhsml 中使用 SJS 语法。
- skeleton.xhsml 中不支持使用自定义组件
- 骨架屏配置的规则和分包规则一致，不同包之间的骨架屏页面不可共享，具体参考[分包规则](DC680686)
- 骨架屏样式和页面样式是各自独立加载的，页面样式将对骨架屏产生副作用，请避免骨架屏样式和页面样式发生冲突，也避免骨架屏依赖页面的样式
- 渲染真实内容后，骨架屏的 css 文件内样式将被移除
::
