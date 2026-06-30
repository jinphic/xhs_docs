---
title: Stats
source_id: DO203996
directory_id: DC829627
update_time: 2025-07-03 11:37:44
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > Stats > Stats
---

## 功能描述

描述文件状态的对象

属性


## 属性

| 属性 | 类型 | 描述 |
|------|------|------|
| `mode` | number | 文件的类型和存取权限，对应 POSIX `stat.st_mode` |
| `size` | number | 文件大小，单位：字节(B)，对应 POSIX `stat.st_size` |
| `lastAccessedTime` | number | 文件最近一次被访问或被执行的时间，UNIX 时间戳，对应 POSIX `stat.st_atime` |
| `lastModifiedTime` | number | 文件最后一次被修改的时间，UNIX 时间戳，对应 POSIX `stat.st_mtime` |

## 方法

| 方法 | 返回类型 | 描述 |
|------|----------|------|
| `Stats.isDirectory()` | boolean | 判断当前文件是否是一个目录 |
| `Stats.isFile()` | boolean | 判断当前文件是否是一个普通文件 |
