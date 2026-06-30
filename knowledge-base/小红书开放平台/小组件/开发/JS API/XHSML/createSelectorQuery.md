---
title: xhs.createSelectorQuery
source_id: DO034473
directory_id: DC447756
update_time: 2024-11-13 19:05:31
path: 小红书开放平台 > 小组件 > 开发 > JS API > XHSML > createSelectorQuery
---

> 返回一个 SelectorQuery 对象实例。在自定义组件或包含自定义组件的页面中，应使用 this.createSelectorQuery() 来代替。

- 返回值
 SelectorQuery


## 示例代码

```javascript
  const query = xhs.createSelectorQuery()
  query.select('#the-id').boundingClientRect()
  query.selectViewport().scrollOffset()
  query.exec(function(res){
    res[0].top       // #the-id节点的上边界坐标
    res[1].scrollTop // 显示区域的竖直滚动位置
  })
```
