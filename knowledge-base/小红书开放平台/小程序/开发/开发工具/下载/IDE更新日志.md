---
title: IDE更新日志
source_id: DO521352
directory_id: DC999582
update_time: 2026-04-10 20:45:52
path: 小红书开放平台 > 小程序 > 开发 > 开发工具 > 下载 > IDE更新日志
---

这里会有详细的发版更新记录，版本号严格遵循 Semver 规范。
------------------------------------

**[AI Coding 能力（简称 CoCoder）](https://miniapp.xiaohongshu.com/doc/DC301922)，目标是帮助开发者降低开发门槛、提升开发效率，让独立开发者甚至缺乏编程知识的群体可以进行快速开发小程序、小游戏等。**

**CoCoder 现阶段提供 vide coding 能力，开发者可以通过对话的方式，快速让 CoCoder 理解自己的需求，并让 CoCoder 生成代码。**


### 最新版下载
<DSpace>

 
::Tag{color="blue" link="https://fe.xiaohongshu.com/faas/electron-app-auto-updater/api/client/download?appId=1000&platform=darwin&arch=arm64"}
mac（arm64 适用于Apple芯片)
::
 

::Tag{color="blue" link="https://fe.xiaohongshu.com/faas/electron-app-auto-updater/api/client/download?appId=1000&platform=darwin&arch=x64"}
mac（x64 适用于Intel芯片）
::

::Tag{color="cyan" link="https://fe.xiaohongshu.com/faas/electron-app-auto-updater/api/client/download?appId=1000&platform=win32&arch=x64"}
windows（x64）
::
 
</DSpace>

---
::ChangeLog

::ChangeLogItem
### 2.9.1 (2026-04-07)

[mac intel](https://fe-static.xhscdn.com/xhs-mp/mp-ide/b12e6e46-54f1-40d5-a779-cfb462b123d1/xhs-mpide-2.9.1-mac-x64.dmg)、
[mac arm64](https://fe-static.xhscdn.com/xhs-mp/mp-ide/384ed07e-ac39-4373-9b24-285ef1bbee9a/xhs-mpide-2.9.1-mac-arm64.dmg)、
[windows平台](https://fe-static.xhscdn.com/xhs-mp/mp-ide/816c2b86-0711-43c5-b5c4-565267d76ca0/xhs-mpide-2.9.1-win-x64.exe)

- :ChangeLogType{type="优化"} mac架构拆分
- 
- :ChangeLogType{type="新增"} VectorX（AI Coding） 小组件开发能力
- :ChangeLogType{type="新增"} VectorX（AI Coding） 智能体开发能力
- :ChangeLogType{type="新增"} AI插件更新，解放你的双手，让你成为指挥官
- :ChangeLogType{type="新增"} 创建项目时增加id 提示与校验
- :ChangeLogType{type="新增"} chooseSystemFile、chooseWeChatFile api
- :ChangeLogType{type="新增"} 新增 web-view 组件网页调试（基础库 >= 3.142.0，点击右下角🐞按钮）
- :ChangeLogType{type="新增"} [代码沙箱](https://miniapp.xiaohongshu.com/doc/DC351370)
- 
- :ChangeLogType{type="修复"} 隐藏显示编辑器、调试器后调试状态失效的问题
- :ChangeLogType{type="修复"} 编辑器ts 代码基础类型提示错误的问题
- :ChangeLogType{type="修复"} getLocation 不显示授权弹层的问题

- :ChangeLogType{type="修复"} miniprogramRoot 不能配置 `./` 的问题 (windows)

- :ChangeLogType{type="修复"} canvasToTempFilePath api 异常
- :ChangeLogType{type="修复"} button bindgetphonenumber 无授权弹窗问题
- :ChangeLogType{type="修复"} getMenuButtonBoundingClientRect异常 页面顶部出现空隙问题
- :ChangeLogType{type="修复"} 关注账号、设置面板等 不显示真实账号信息问题
- :ChangeLogType{type="修复"} 配置 permission 后不显示用户desc的问题
- :ChangeLogType{type="修复"} 地图UI异常
- :ChangeLogType{type="修复"} windows编译路径大小写校验
- :ChangeLogType{type="修复"} downloadFile network面板不显示日志的问题
::
