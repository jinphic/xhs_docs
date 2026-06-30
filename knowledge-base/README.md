# 小红书开放平台 — 文档知识库

> 自动抓取于 2026-07-01，共 **1183 篇** 文档，来源：[https://miniapp.xiaohongshu.com/doc](https://miniapp.xiaohongshu.com/doc)

---

## 概览

本知识库将小红书开放平台的开发者文档完整下载为本地结构化 Markdown 文件，覆盖 **小程序、小游戏、小组件、智能体、云开发、第三方平台** 六大产品线的全部公开技术文档。

| 项目 | 数值 |
|------|------|
| 文档总数 | **1183 篇**（成功下载）/ 1186 篇（总数） |
| 存储大小 | **8.38 MB** |
| 格式 | Markdown + YAML 元数据 |
| 来源 | [小红书开放平台文档中心](https://miniapp.xiaohongshu.com/doc) |

## 内容覆盖

| 分类 | 文档数 | 覆盖内容 |
|------|--------|----------|
| **小程序** | 537 篇 | 开发指南、框架、JS API、组件、服务端 API、运营规范、设计指南、备案 |
| **小组件** | 313 篇 | 开发指南、框架、JS API、组件、服务端 API、调用智能体 |
| **小游戏** | 173 篇 | 开发指南、JS API、运行机制、支付、转发 |
| **智能体** | 69 篇 | 应用开发、模型服务、知识库、Agent 框架 |
| **第三方平台** | 59 篇 | 服务商接入、授权流程、代码管理、事件回调 |
| **云开发** | 29 篇 | CLI 工具、函数服务、部署发布 |

## 文档格式

每篇文档是一个独立的 `.md` 文件，包含 YAML 元数据头和 Markdown 正文：

```markdown
---
title: 文档标题
source_id: DOxxxxxx
directory_id: DCxxxxxx
update_time: 更新时间
path: 完整路径层次
---

文档正文 Markdown 内容...
```

- **title**: 文档标题
- **source_id**: 小红书内部文档 ID
- **directory_id**: 目录节点 ID（即 URL 中的 `/doc/DCxxxxxx`）
- **update_time**: 最后更新时间
- **path**: 文档在目录树中的完整路径（用 `>` 分隔）

## 文件结构

```
knowledge-base/
├── _index.json                     # 元数据索引文件
├── README.md                       # 本文件
└── 小红书开放平台/
    ├── 小程序/
    │   ├── 介绍/                   (2 篇)
    │   ├── 开发/
    │   │   ├── 指南/               (开发起步、框架、组件、API...)
    │   │   ├── 框架/               (配置、接口、语法参考...)
    │   │   ├── 组件/               (表单组件、视图容器、媒体组件...)
    │   │   ├── JS API/             (基础、界面、网络、媒体、设备...)
    │   │   ├── 服务端 API/         (登录、支付、客服、地点...)
    │   │   ├── 开发工具/           (IDE、CLI、沙盒...)
    │   │   └── 常见问题/
    │   ├── 设计/                   (设计指南、规范、多端适配)
    │   ├── 运营/                   (规范、协议、公告)
    │   ├── 备案/                   (备案操作说明)
    │   ├── 支持与服务/
    │   └── 更新日志/
    ├── 小组件/
    │   ├── 介绍/
    │   ├── 开发/                   (指南、框架、组件、JS API、服务端 API)
    │   ├── 最佳实践/
    │   └── 官方精选/
    ├── 小游戏/
    │   ├── 介绍/
    │   └── 开发/                   (指南、框架、JS API、开发工具)
    ├── 智能体/
    │   ├── 介绍/
    │   ├── 应用开发/               (框架、API/SDK、知识库)
    │   ├── 模型服务/               (模型列表、出入参)
    │   └── 最佳实践/
    ├── 云开发/
    │   ├── 介绍/
    │   ├── 开发指南/               (入门、CLI、函数服务、部署)
    │   ├── API参考/
    │   └── 更新日志/
    └── 第三方平台/
        ├── 介绍/                   (新手指引)
        ├── 开发/                   (操作指南、服务端 API)
        └── 支持与服务/
```

## 索引文件 `_index.json`

根目录下的 `_index.json` 包含本次抓取的元数据：

```json
{
  "source": "Xiaohongshu Docs",
  "url": "https://miniapp.xiaohongshu.com/doc",
  "download_time": "2026-07-01 00:21:24",
  "total": 1186,
  "success": 1183,
  "fail": 3
}
```

## 未下载成功的文档（3 篇）

以下文档因 API 返回异常未能下载，可能是已下架或内部接口：

| 目录节点 | 文档名称 |
|----------|----------|
| DC259509 | [直播]查询正在开播的直播间 |
| DC649904 | [直播]获取直播间预告列表 |
| DC411006 | [群聊]-根据群口令查群id |

## 使用说明

### 本地检索

```bash
# 全文搜索（PowerShell）
Select-String -Path "knowledge-base/**/*.md" -Pattern "搜索关键词"

# 或通过 rg 快速搜索（推荐）
rg "搜索关键词" knowledge-base/
```

### 在 Cursor / VS Code 中使用

直接将 `knowledge-base/` 目录添加到工作区，即可：

- 通过全局搜索（`Ctrl+Shift+F`）检索文档内容
- 在 AI Chat 中引用文档内容作为上下文
- 将知识库路径添加到 `.cursorrules` 或 `.vscode/settings.json` 中供 AI 补全参考

### 用于 RAG 检索

索引文件提供了所有文档的完整路径和元数据，适合程序化载入到 RAG 管道中：

```python
import json
with open("_index.json") as f:
    index = json.load(f)
# index 包含 download_time, total, success, fail
```

### 刷新知识库

如需更新，运行工作区中的下载脚本：

```powershell
# 仅下载新增/变更的文档（已存在的自动跳过）
./download_xhs_docs.ps1
```

## 免责声明

本知识库为开发者离线查阅便利而建立，内容版权归小红书开放平台所有。请遵守平台相关使用条款。

---

_生成于 2026-07-01 | 小红书开放平台文档中心 [https://miniapp.xiaohongshu.com/doc](https://miniapp.xiaohongshu.com/doc)_
