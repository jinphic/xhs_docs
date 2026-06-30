# 小红书开放平台文档知识库

## 项目概览

本仓库是小红书开放平台开发者文档的本地知识库镜像，用于 AI 辅助开发和离线查阅。

| 属性 | 值 |
|------|-----|
| 来源 | [小红书开放平台文档中心](https://miniapp.xiaohongshu.com/doc) |
| 文档数 | 1183 篇 |
| 最后更新 | 2026-07-01 |

## 目录结构

```
CLAUDE.md                        # ← 本文件：AI 上下文指引
download_xhs_docs.ps1            # 文档下载/刷新脚本
knowledge-base/                  # 知识库根目录
├── README.md                    # 知识库说明
├── _index.json                  # 元数据索引
└── 小红书开放平台/              # 文档根目录
    ├── 小程序/                  # 537 篇
    ├── 小组件/                  # 313 篇
    ├── 小游戏/                  # 173 篇
    ├── 智能体/                  # 69 篇
    ├── 第三方平台/              # 59 篇
    └── 云开发/                  # 29 篇
```

## 文档格式

每篇 `.md` 文件的格式：

```yaml
---
title: 小程序概述
source_id: DO560944         # 小红书内部文档 ID
directory_id: DC626355      # 目录节点 ID（即 URL 中的 /doc/DCxxxxxx）
update_time: 2024-11-13 20:59:05
path: 小红书开放平台 > 小程序 > 介绍 > 小程序概述
---

文档正文（Markdown）...
```

## 文档分类速查

| 分类 | 子领域 |
|------|--------|
| 小程序 | 开发指南、框架接口、JS API、组件、服务端 API、运营规范、设计 |
| 小组件 | 指南、框架、JS API、组件、服务端 API、调用智能体 |
| 小游戏 | 开发指南、JS API、运行机制、支付、转发 |
| 智能体 | 应用开发、模型服务、Agent 框架、知识库 |
| 第三方平台 | 服务商接入、授权流程、代码管理 |
| 云开发 | CLI 工具、函数服务、部署发布 |

## 实用操作

```bash
# 全文搜索（推荐使用 rg）
rg "关键词" knowledge-base/

# PowerShell 搜索
Select-String -Path "knowledge-base/**/*.md" -Pattern "关键词"

# 查看元数据索引
cat knowledge-base/_index.json

# 刷新文档
./download_xhs_docs.ps1
```

## 工作约定

- 所有文档路径统一以 `knowledge-base/小红书开放平台/` 开头
- 文件名使用原始文档名称，已转义 Windows 非法字符
- 索引文件 `_index.json` 记录抓取元数据
- 使用 `rg` 替代 `grep` 进行全文搜索
- 回答文档相关问题时，优先引用知识库内容而不是联网搜索
- 文档引用格式：`[文档名称](knowledge-base/小红书开放平台/分类路径/文档.md)`
- 引用时保留 YAML 元数据中的 `update_time` 以便判断时效性

## 缓存规则

- 知识库完整下载后，单个 AI 会话内不需要重新抓取
- 如需最新文档，运行 `./download_xhs_docs.ps1`（已存在的文件自动跳过）
- `_index.json` 中的 `download_time` 字段记录最后刷新时间
