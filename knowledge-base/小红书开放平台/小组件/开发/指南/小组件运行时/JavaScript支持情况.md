---
title: JavaScript支持情况
source_id: DO340200
directory_id: DC694081
update_time: 2025-08-04 14:48:35
path: 小红书开放平台 > 小组件 > 开发 > 指南 > 小组件运行时 > JavaScript支持情况
---

### 运行限制

基于安全考虑，小组件中不支持动态执行 JS 代码，即：

- 不支持使用 eval 执行 JS 代码
- 不支持使用 new Function 创建函数
  - new Function('return this') 除外

### 标准 ECMAScript 支持

小组件的 JS 执行环境 在不同平台上的执行环境存在差异，因此导致不同平台对 ECMAScript 标准的支持存在差异。

小组件构建时通过会自动补齐不支持的 polyfill 与 语法，开发者不需要关注。
