---
title: xhs.clearMarks
source_id: DO637194
directory_id: DC948266
update_time: 2024-11-13 19:05:31
path: 小红书开放平台 > 小程序 > 开发 > JS API > 性能 > clearMarks
---

清空性能缓冲区中 name 为 [name] 的自定义性能数据。

## 语法
xhs.getPerformance().clearMarks(name)

## 参数说明

### name
| 类型 | 默认值 | 必填 | 说明 |
| ----- | ----- | ----- | ----- |
| string | 无 | 是 | 期望清除的自定义性能数据的 name |

### 返回值
无

## 代码示例

```javascript
xhs.getPerformance && xhs.getPerformance().mark("xhs");
xhs.getPerformance && xhs.getPerformance().clearMarks("xhs");


```
