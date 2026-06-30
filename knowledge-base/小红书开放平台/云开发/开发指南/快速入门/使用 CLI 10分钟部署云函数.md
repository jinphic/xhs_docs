---
title: 使用 CLI 10分钟部署云函数
source_id: DO769751
directory_id: DC185638
update_time: 2026-01-09 14:12:24
path: 小红书开放平台 > 云开发 > 开发指南 > 快速入门 > 使用 CLI 10分钟部署云函数
---

## 快速体验

首先，让我们通过一个视频快速了解如何使用 CLI 唤起云函数调试器，并在 Web IDE 中完成云函数的部署：

<video
      src="https://xhs-doc.xhscdn.com/stream/68/193/258/01e9609af207044f440608019ba160553d_258.mp4?v=2"
      style="width: 95%; height: 100%; display: block;  margin: 20px auto;"
      controls="{{ false }}"
      autoplay="{{ false }}"
      loop="{{ true }}"
      muted="{{ true }}"
      object-fit="cover"
      show-center-play-btn="{{ false }}"
      show-play-btn="{{ false }}"
      show-progress="{{ false }}"
      show-fullscreen-btn="{{ false }}"
    />

---

## 前置准备

在开始部署云函数之前，需要先创建云环境并获取云环境ID。
### 1. 创建云环境

<img src="https://xhs-doc.xhscdn.com/1040025031r3sho1u2000bss514?imageView2/format/webp/q/90/ignore-error/1/minsize/1" style="width: 80%;margin: auto;">

**操作步骤：**

1. 登录开放平台，完成主体身份认证（详见：[开放平台账号入驻](DC246922)）
2. 点击右上角「控制台」，进入开发者控制台
3. 在顶部导航栏切换到「云开发」标签页
4. 点击右上角「创建云环境」按钮，填写基本信息并创建

<img src="https://xhs-doc.xhscdn.com/1040025031qd6kjoki002jrfkvc?imageView2/format/webp/q/90/ignore-error/1/minsize/1" style="width: 80%;margin: auto;">

> **提示：** 云环境ID可以在云环境列表页面的卡片上查看，或进入云环境详情页的「基础信息」中查看。

### 2. 查看云环境ID

<img src="https://xhs-doc.xhscdn.com/1040025031qd6r6ht200cqqvm10?imageView2/format/webp/q/90/ignore-error/1/minsize/1" style="width: 80%;margin: auto;">

**操作步骤：**

1. 在云环境列表页面，点击目标云环境的「详情」按钮
2. 进入云环境控制台，点击左侧菜单栏「基础信息」
3. 查看并记录云环境ID（后续 CLI 部署需要使用）

同时，我们可以通过在控制台进入账号中心，获取云开发所需的 SecretId 和 SecretKey

<img src="https://xhs-doc.xhscdn.com/1040025031r3t51f8i005gnih3k?imageView2/format/webp/q/90/ignore-error/1/minsize/1" style="width: 80%;margin: auto;">
