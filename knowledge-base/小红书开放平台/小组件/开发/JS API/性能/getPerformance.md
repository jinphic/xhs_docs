---
title: xhs.getPerformance
source_id: DO000412
directory_id: DC303278
update_time: 2024-11-13 19:05:31
path: 小红书开放平台 > 小组件 > 开发 > JS API > 性能 > getPerformance
---

获取当前小程序性能相关的信息

## 语法

xhs.getPerformance()

## 返回值

```javascript
{
  getEntries:function,
  getEntriesByName:function,
  getEntriesByType:function,
  getCurrentPageEntries:function,
  getEntriesByPage:function,
  mark:function,
  clearMarks:function
}
```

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
