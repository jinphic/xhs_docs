---
title: 使用 @vectorx/xhs-cloud-cli 工具开发智能体
source_id: DO813673
directory_id: DC341455
update_time: 2025-08-05 11:51:43
path: 小红书开放平台 > 智能体 > 应用开发 > 开发方式 > 使用「云开发 Cli」工具进行开发
---

## 一、环境安装

### 1.1 安装 Node.js
如果本机没有安装 Node.js，请从 [Node.js 官网](https://nodejs.org/zh-cn/)下载二进制文件直接安装，建议选择 LTS 版本，版本 >= 18。
也建议使用 https://github.com/Schniz/fnm / https://github.com/nvm-sh/nvm / volta 等 node 版本管理工具来管理 Node.js 版本，这些工具能处理权限问题和简单的调整 Nodejs 的版本。

### 1.2 安装 @vectorx/xhs-cloud-cli 
**使用npm**
```shell
npm i -g @vectorx/xhs-cloud-cli
```

**使用 Yarn 1.x**
```shell
yarn global add @vectorx/xhs-cloud-cli
```

**使用pnpm**
```shell
pnpm add -g @vectorx/xhs-cloud-cli
```

::Banner{type="info"}
如果访问官方 npm 源有问题，一般安装过程中报类似 "ETIMEOUT"、"npm ERR!  需要临时指定一个国内 npm 镜像源：

npm i -g @vectorx/xhs-cloud-cli --registry=https://registry.npmmirror.com/

yarn global add @cloudbase/cli --registry=https://registry.npmmirror.com/
::

### 1.3 测试安装是否成功
如果安装过程没有错误提示，一般就是安装成功了。下面，我们可以继续输入命令：

```shell
rcb -h // 查看所支持的所有命令
```

<img src="https://xhs-doc.xhscdn.com/1040025031irv6vj6gs0fi7ln64?imageView2/format/webp/q/90/ignore-error/1/minsize/1" alt="描述" style="width: 80%;margin: auto;" />

如果看到输出版本号，说明已经安装成功。

## 二、使用本地 cli 进行服务
::Banner{type="info"}
cli 安装成功后，可运行 agent 子命令，进行相关开发和调试工作
::

### 2.1  本地模版创建

**运行时 agent new 子命令，获取帮助**
```shell
rcb agent new -h
```

**查看支持的参数：**
<img src="https://xhs-doc.xhscdn.com/1040025031iteq17p0s0d6qs5fk?imageView2/format/webp/q/90/ignore-error/1/minsize/1" alt="描述" style="width: 80%;margin: auto;" />

**创建模板工程：**
```shell
rcb agent new -p weather-agent -d ./playground
```

等待模板工程创建成功，参考提示安装依赖 ( pnpm install ) 即可
<img src="https://xhs-doc.xhscdn.com/1040025031itetv71gs01fjpjqc?imageView2/format/webp/q/90/ignore-error/1/minsize/1" alt="描述" style="width: 80%;margin: auto;" />
<img src="https://xhs-doc.xhscdn.com/1040025031iteug890s0t6t852k?imageView2/format/webp/q/90/ignore-error/1/minsize/1" alt="描述" style="width: 80%;margin: auto;" />

### 2.2  本地调试 agent 
::Banner{type="warning"}
@vectorx/xhs-cloud-cli  支持开发者本地调试、部署智能体，适合拥有云开发经验，并期望快速智能体并发布的人群
::
**运行「 agent 子命令」可获取帮助：**
```shell
rcb agent dev -h
```

<img src="https://xhs-doc.xhscdn.com/1040025031itfgqb8gs00id789c?imageView2/format/webp/q/90/ignore-error/1/minsize/1" alt="描述" style="width: 80%;margin: auto;" />

进入 agent 开发目录（如已经位于 agent 开发根目录，可跳过此步骤)，运行时 dev 命令：

```shell
cd ./playground
rcb agent dev --open true ( 添加 --open 参数，将自动打开调试模拟器) 
```

> 看到下列输出，则表示 agent 调试服务、模拟器调试服务，均正常运行
此时，可以看到浏览器自动唤起 agent 调试模拟器（图二）

<div style="width: 100%; display: flex">
  <div
    style="
      flex: 1;
      display: flex;
      justify-content: center;
      align-items: center;
      flex-direction: column;
      gap: 10px;
    "
  >
    <img
      src="https://xhs-doc.xhscdn.com/1040025031itfjha9gs01frhnb8?imageView2/format/webp/q/90/ignore-error/1/minsize/1"
      alt="描述"
      style="width: 80%; margin: auto"
    />
  </div>

  <div
    style="
      flex: 1;
      display: flex;
      justify-content: center;
      align-items: center;
      flex-direction: column;
      gap: 10px;
    "
  >
    <img
      src="https://xhs-doc.xhscdn.com/1040025031itfieuo0s03a8hn28?imageView2/format/webp/q/90/ignore-error/1/minsize/1"
      alt="描述"
      style="width: 80%; margin: auto"
    />
  </div>
</div>

::Banner{type="success"}
本地完成 agent 服务启动后，即可开始调试，关于 agent 服务框架、agent 运行时 api ，可继续阅读：[使用 @vectorx/agent-runtime 对接平台 AI 能力](DC476923)
::

### 2.3  本地部署 agent (WIP )

## 三、云开发终端登录
::Banner{type="warning"}
在获取到您的授权之前， cli 只能进行本地开发，如果需要上传、部署 Agent 或者云函数，则需要进行秘钥登录, 才能操作您的资源。 您可以通过 云 API 密钥授权的方式进行本地登录
::

### 3.1 终端登录
```shell
rcb login
```

<img src="https://xhs-doc.xhscdn.com/1040025031is6ui07gs08bfkv90?imageView2/format/webp/q/90/ignore-error/1/minsize/1" alt="描述" style="width: 80%; margin: auto" />

运行 「login 子命令」可获取帮助：
```shell
rcb login -h
```

查看具体命令使用方式
<img src="https://xhs-doc.xhscdn.com/1040025031is6rt3hgs06ej46r8?imageView2/format/webp/q/90/ignore-error/1/minsize/1" alt="描述" style="width: 80%; margin: auto" />

### 3.2 秘钥获取

**先登录开放平台控制台，获取「代码上传秘钥」(包含 SecretId + SecretKey)**

<img src="https://xhs-doc.xhscdn.com/1040025031it6k95g0s0cvg9708?imageView2/format/webp/q/90/ignore-error/1/minsize/1" alt="描述" style="width: 80%; margin: auto" />

::Banner{type="danger"}
为降低密钥泄漏的风险，新建的密钥只在创建时提供 SecretKey，后续不可再进行查询，开发者需自行保存 SecretKey。
::

**使用本地保存的进行终端登录**

登录 「开放平台控制台」获取秘钥: 
```shell
rcb login --secretId <secretId> --secretKey <secretKey>
```

查看具体命令使用方式
<img src="https://xhs-doc.xhscdn.com/1040025031is8bojq0s0f9assh8?imageView2/format/webp/q/90/ignore-error/1/minsize/1" alt="描述" style="width: 80%; margin: auto" />

**登录成功，cli 会自动管理秘钥**

使用「login 子命令」查看当前登录信息
```shell
 rcb login get
```

显示登录 token（加密）及过期时间
<img src="https://xhs-doc.xhscdn.com/1040025031it6m9p7gs01spi1e0?imageView2/format/webp/q/90/ignore-error/1/minsize/1" alt="描述" style="width: 80%; margin: auto" />

### 3.3 终端登出

在同一系统开发，基于多开平账号，可进行账号切换，切换账号需要先退出当前登录态：

 运行下列命令进行登出
```shell
  rcb logout
```

退出成功终端会显示登出信息
<img src="https://xhs-doc.xhscdn.com/1040025031it6pe7r0s00538s2o?imageView2/format/webp/q/90/ignore-error/1/minsize/1" alt="描述" style="width: 80%; margin: auto" />
