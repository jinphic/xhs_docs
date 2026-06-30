---
title: FileStats
source_id: DO849053
directory_id: DC901132
update_time: 2025-07-01 14:25:55
path: 小红书开放平台 > 小组件 > 开发 > JS API > 文件 > FileStats
---

每个 `FileStats` 对象包含以下属性：

| 属性名 | 类型     | 描述                     |
|--------|----------|--------------------------|
| path | string | 文件/目录的路径          |
| stats| Stats  | 描述文件状态的状态对象   |

#### 属性说明

- **path**  
  类型: `string`  
  描述: 表示文件或目录的完整路径

- **stats**  
  类型: `Stats` 对象  
  描述: 包含文件/目录的详细状态信息（如创建时间、修改时间、文件大小等）
