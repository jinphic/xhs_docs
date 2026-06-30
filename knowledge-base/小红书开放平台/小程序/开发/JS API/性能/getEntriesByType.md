---
title: xhs.getEntriesByType
source_id: DO846120
directory_id: DC922279
update_time: 2024-11-13 19:05:31
path: 小红书开放平台 > 小程序 > 开发 > JS API > 性能 > getEntriesByType
---

获取当前缓冲区中所有类型为 [entryType] 的性能数据。

## 语法
xhs.getPerformance().getEntriesByType(entryType)


## 参数说明

### entryType

| 类型 | 默认值 | 必填 | 说明 |
| ----- | ----- | ----- | ----- |
| string | 无 | 是 | 期望获取的性能数据 | entryType |

### 返回值

Array

代码示例

```javascript

const entries = xhs.getPerformance && xhs.getPerformance().getEntriesByType("paint");

for (let i = 0, len = entries.length; i < len; i++) {
  console.log("entry name: " + entries[i].name);
  console.log("entry entryType: " + entries[i].entryType);
  console.log("entry startTime: " + entries[i].startTime);
  console.log("entry duration: " + entries[i].duration);
  console.log("entry value: " + entries[i].value);
}

```
