---
title: JavaScript支持情况
source_id: DO215526
directory_id: DC159114
update_time: 2024-11-13 19:05:23
path: 小红书开放平台 > 小程序 > 开发 > 指南 > 小程序运行时 > JavaScript支持情况
---

### 运行限制

基于安全考虑，小程序中不支持动态执行 JS 代码，即：

- 不支持使用 eval 执行 JS 代码
- 不支持使用 new Function 创建函数
  - new Function('return this') 除外

### 标准 ECMAScript 支持

小程序的 JS 执行环境 在不同平台上的执行环境存在差异，因此导致不同平台对 ECMAScript 标准的支持存在差异。

小程序构建时通过会自动补齐不支持的 polyfill 与 语法，开发者不需要关注。
