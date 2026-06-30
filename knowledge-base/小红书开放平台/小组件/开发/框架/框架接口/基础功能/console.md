---
title: console
source_id: DO764130
directory_id: DC804036
update_time: 2025-08-04 16:17:54
path: 小红书开放平台 > 小组件 > 开发 > 框架 > 框架接口 > 基础功能 > console
---

# debug

向调试面板中打印 debug 日志

## 参数

**any ...args**

日志内容，可以有任意多个。

---

# error
向调试面板中打印 debug 日志

## 参数

**any ...args**

日志内容，可以有任意多个。

---

# group
在调试面板中创建一个新的分组。随后输出的内容都会被添加一个缩进，表示该内容属于当前分组。调用 [console.groupEnd](DC505777) 之后分组结束。

## 参数

**string label**

分组标记，可选。

---

# groupEnd

结束由 [console.group](DC418931) 创建的分组

---
# info
向调试面板中打印 info 日志

## 参数

**any ...args**

日志内容，可以有任意多个。

---
# log
向调试面板中打印 log 日志

## 参数

**any ...args**

日志内容，可以有任意多个。
---

# warn
向调试面板中打印 warn 日志

## 参数

**any ...args**

日志内容，可以有任意多个。
