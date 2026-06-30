---
title: xhs.FileSystemManager
source_id: DO410082
directory_id: DC842800
update_time: 2024-11-14 11:47:48
path: 小红书开放平台 > 小游戏 > 开发 > JS API > 文件 > FileSystemManager
---

> 相关文档: [文件系统](https://developers.weixin.qq.com/miniprogram/dev/api/file/FileSystemManager.html)

文件管理器，可通过 [xhs.getFileSystemManager](https://miniapp.xiaohongshu.com/docs?path=/miniGameDev/api/getFileSystemManager) 获取。

## 方法

> [FileSystemManager.access](https://miniapp.xiaohongshu.com/docs?path=/miniGameDev/api/access)

判断文件/目录是否存在

> [FileSystemManager.accessSync](https://miniapp.xiaohongshu.com/docs?path=/miniGameDev/api/accessSync)

判断文件/目录是否存在 - 同步版本

> [FileSystemManager.unlink](https://miniapp.xiaohongshu.com/docs?path=/miniGameDev/api/unlink)

删除文件

> [FileSystemManager.copyFile](https://miniapp.xiaohongshu.com/docs?path=/miniGameDev/api/copyFile)

复制文件

> [FileSystemManager.saveFile](https://miniapp.xiaohongshu.com/docs?path=/miniGameDev/api/saveFile)

保存临时文件到本地。此接口会移动临时文件，因此调用成功后，tempFilePath 将不可用。

> [FileSystemManager.saveFileSync](https://miniapp.xiaohongshu.com/docs?path=/miniGameDev/api/saveFileSync)

保存临时文件到本地。此接口会移动临时文件，因此调用成功后，tempFilePath 将不可用。 - 同步版本

> [FileSystemManager.writeFile](https://miniapp.xiaohongshu.com/docs?path=/miniGameDev/api/writeFile)

写文件

> [FileSystemManager.writeFileSync](https://miniapp.xiaohongshu.com/docs?path=/miniGameDev/api/writeFileSync)

写文件 - 同步版本

> [FileSystemManager.readdir](https://miniapp.xiaohongshu.com/docs?path=/miniGameDev/api/readdir)

读取目录内文件列表

> [FileSystemManager.unzip](https://miniapp.xiaohongshu.com/docs?path=/miniGameDev/api/unzip)

解压文件

> [FileSystemManager.mkdirSync](https://miniapp.xiaohongshu.com/docs?path=/miniGameDev/api/mkdirSync)

创建目录

> [FileSystemManager.rmdirSync](https://miniapp.xiaohongshu.com/docs?path=/miniGameDev/api/rmdirSync)

删除目录
