---
title: xhs.getCurrentPageEntries
source_id: DO371676
directory_id: DC147291
update_time: 2024-11-13 19:05:31
path: 小红书开放平台 > 小程序 > 开发 > JS API > 性能 > getCurrentPageEntries
---

获取当前缓冲区中当前页面的性能数据。

## 语法
xhs.getPerformance().getCurrentPageEntries(entryType)


## 参数说明
无


### 返回值

Array, PerformanceEntry 集合。

代码示例

```javascript

const entries = xhs.getPerformance && xhs.getPerformance().getCurrentPageEntries();

for (let i = 0, len = entries.length; i < len; i++) {
  console.log("entry name: " + entries[i].name);
  console.log("entry entryType: " + entries[i].entryType);
  console.log("entry startTime: " + entries[i].startTime);
  console.log("entry duration: " + entries[i].duration);
  console.log("entry value: " + entries[i].value);
}

```
