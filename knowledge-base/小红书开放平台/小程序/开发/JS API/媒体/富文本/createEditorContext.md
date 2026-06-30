---
title: xhs.createEditorContext
source_id: DO252892
directory_id: DC578585
update_time: 2025-04-10 19:20:28
path: 小红书开放平台 > 小程序 > 开发 > JS API > 媒体 > 富文本 > createEditorContext
---

创建 editor 上下文 EditorContext 对象。建议使用 xhs.createEditorContext 获取 context 对象。

## 参数

#### string id
editor 组件的 id

## 返回值
EditorContext

## 实例代码
``` js
// 示例代码：创建 EditorContext 对象
function createEditorContext(editorId) {
  // 使用 xhs.createEditorContext 获取 EditorContext 对象
  const editorContext = xhs.createEditorContext(editorId);
  return editorContext;
}

// 调用示例
const editorId = 'myEditor'; // 替换为实际的 editor 组件 id
const editorContext = createEditorContext(editorId);

// 使用 EditorContext 示例
editorContext.insertText({
  text: 'Hello, 小红书!',
  success: () => {
    console.log('文本插入成功');
  },
  fail: (err) => {
    console.error('文本插入失败:', err);
  },
});
```
