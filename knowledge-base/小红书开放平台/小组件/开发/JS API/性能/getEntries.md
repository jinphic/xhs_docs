---
title: xhs.getEntries
source_id: DO284993
directory_id: DC167273
update_time: 2024-11-13 19:05:31
path: 小红书开放平台 > 小组件 > 开发 > JS API > 性能 > getEntries
---

该方法返回当前缓冲区中的所有性能数据。


## 语法
xhs.getPerformance().getEntries()

## 参数说明
无


## 返回值
Array, PerformanceEntry 集合。


## 代码示例
```javascript
const entries = xhs.getPerformance && xhs.getPerformance().getEntries();

for (let i = 0, len = entries.length; i < len; i++) {
  console.log("entry name: " + entries[i].name);
  console.log("entry entryType: " + entries[i].entryType);
  console.log("entry startTime: " + entries[i].startTime);
  console.log("entry duration: " + entries[i].duration);
  console.log("entry value: " + entries[i].value);
}
```
