---
title: xhs.FileSystemManager
source_id: DO709560
directory_id: DC149811
update_time: 2024-11-27 20:25:27
path: 小红书开放平台 > 小组件 > 开发 > JS API > 文件 > FileSystemManager > FileSystemManager
---

> 相关文档: [文件系统](https://developers.weixin.qq.com/miniprogram/dev/api/file/FileSystemManager.html)

文件管理器，可通过 [xhs.getFileSystemManager](DC478873) 获取。

## 方法

> [FileSystemManager.access](DC698083)

判断文件/目录是否存在

> [FileSystemManager.accessSync](DC062288)

判断文件/目录是否存在 - 同步版本

> [FileSystemManager.unlink](DC678561)

删除文件

> [FileSystemManager.copyFile](DC855018)

复制文件

> [FileSystemManager.saveFile](DC481293)

保存临时文件到本地。此接口会移动临时文件，因此调用成功后，tempFilePath 将不可用。

> [FileSystemManager.saveFileSync](DC783476)

保存临时文件到本地。此接口会移动临时文件，因此调用成功后，tempFilePath 将不可用。 - 同步版本

> [FileSystemManager.writeFile](DC552245)

写文件

> [FileSystemManager.writeFileSync](DC242059)

写文件 - 同步版本

> [FileSystemManager.readdir](DC327474)

读取目录内文件列表

> [FileSystemManager.unzip](DC383912)

解压文件

> [FileSystemManager.mkdirSync](DC836896)

创建目录

> [FileSystemManager.rmdirSync](DC447785)

删除目录
