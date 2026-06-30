---
title: fs.getSavedFileList
source_id: DO391881
directory_id: DC633295
update_time: 2025-07-23 11:40:58
path: 小红书开放平台 > 小程序 > 开发 > JS API > 文件 > FileSystemManager方法 > getSavedFileList
---

### 功能描述  
获取该小程序下已保存的本地缓存文件列表  

### 参数  
`Object object`  

| 属性 | 类型 | 默认值 | 必填 | 说明 |  
|------|------|--------|------|------|  
| success | function | - | 否 | 接口调用成功的回调函数 |  
| fail | function | - | 否 | 接口调用失败的回调函数 |  
| complete | function | - | 否 | 接口调用结束的回调函数（调用成功、失败都会执行） |  

### object.success 回调函数  
#### 参数  
`Object res`  

| 属性 | 类型 | 说明 |  
|------|------|------|  
| fileList | Array.< Object >  | 文件数组 |  

#### 文件数组结构  

| 属性 | 类型 | 说明 |  
|------|------|------|  
| filePath | string | 文件路径 (本地路径) |  
| size | number | 本地文件大小，以字节为单位 |  
| createTime | number | 文件保存时的时间戳，从1970/01/01 08:00:00 到当前时间的秒数 |
