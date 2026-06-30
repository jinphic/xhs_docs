---
title: xhs.followOfficialAccount
source_id: DO413493
directory_id: DC437650
update_time: 2024-11-13 19:05:30
path: 小红书开放平台 > 小程序 > 开发 > JS API > 开放接口 > 引导关注 > followOfficialAccount
---

### xhs.followOfficialAccount
> 基础库版本 >= 3.28.0 开始支持本方法。

用于引导用户关注小红书店铺

### 语法

```js
  xhs.followOfficialAccount(options)
```

### 参数说明

options 为 object 类型，属性如下：

| 属性名 | 类型 | 必填 |	说明 | 最低支持版本 |
| ----- | ----- | ----- | ----- | ---| 
| success |	Function | 否 |	接口调用成功的回调函数 | 3.28.0 |
| fail |	Function | 否 |	接口调用失败的回调函数 | 3.28.0 |
| complete |	Function | 否 |	接口调用结束的回调函数（调用成功、失败都会执行） | 3.28.0 |


### 回调成功
| 属性 | 类型 | 说明 | 最低支持版本 |
| ---- | ---- | ---- | ---- |
| errMsg | string | followOfficialAccount:ok | 3.28.0 |
| status | number | 调用状态码 status	 | 3.28.0 |

### 状态码(status)说明
| status | number | 说明 | 最低支持版本 |
| ---- | ---- | ---- | ---- |
| 0 | number | 关注成功 | 3.28.0 |
| 1 | number | 已关注	 | 3.28.0 |
| 2 | number | 关注失败	 | 3.28.0 |
| 3 | number | 获取关注状态异常	 | 3.28.0 |

### 回调失败
| 属性 | 类型 | 说明 | 最低支持版本 |
| ---- | ---- | ---- | ---- |
| errMsg | string | followOfficialAccount:fail + 错误信息 | 3.28.0 |

### 代码示例

```js
  xhs.followOfficialAccount({
    success(res) {
      if (res.errCode === 0) {
        console.log("关注成功");
      } else {
        console.log(res.errMsg);
      }
    },
  });
```

### Bug & Tip
- tip：只能在 bindtap 中使用该 api 
- 小红书暂不提供用户关注状态的查询
