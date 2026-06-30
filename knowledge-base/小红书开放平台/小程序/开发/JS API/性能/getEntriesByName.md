---
title: xhs.getEntriesByName
source_id: DO176826
directory_id: DC127456
update_time: 2024-11-13 19:05:31
path: 小红书开放平台 > 小程序 > 开发 > JS API > 性能 > getEntriesByName
---

获取当前缓冲区中所有名称为 [name] 且类型为 [entryType] 的性能数据。

## 语法
xhs.getPerformance().getEntriesByName(name, entryType)


## 参数说明

### name
| 类型 | 默认值 | 必填 | 说明 |
| ----- | ----- | ----- | ----- |
| string | 无 | 是 | 期望获取的性能数据 name |


### entryType

| 类型 | 默认值 | 必填 | 说明 |
| ----- | ----- | ----- | ----- |
| string | 无 | 是 | 期望获取的性能数据 entryType |

### 返回值

Array, PerformanceEntry 集合。

代码示例

```javascript

const entries = xhs.getPerformance && xhs.getPerformance().getEntriesByName("first-paint", "paint");

for (let i = 0, len = entries.length; i < len; i++) {
  console.log("entry name: " + entries[i].name);
  console.log("entry entryType: " + entries[i].entryType);
  console.log("entry startTime: " + entries[i].startTime);
  console.log("entry duration: " + entries[i].duration);
}


```
