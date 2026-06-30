---
title: 登录与账号管理
source_id: DO711650
directory_id: DC462881
update_time: 2025-12-17 22:00:28
path: 小红书开放平台 > 云开发 > 开发指南 > 本地开发 > 小红书云CLI工具 > CLI命令行全览 > login/logout登录与账号管理
---

### `rcb login` - 登录

登录小红书云服务，保存本地认证信息。

**命令格式**：

```bash
rcb login [options]
```

**参数说明**：

| 参数 | 说明 | 是否必填 |
|------|------|---------|
| `-s, --secretId <secretId>` | 小红书云服务 API 秘钥 Id | 是 |
| `-k, --secretKey <secretKey>` | 小红书云服务 API 秘钥 Key | 是 |

**使用示例**：

```bash
rcb login --secretId your-secret-id --secretKey your-secret-key
# 或使用简写形式
rcb login -s your-secret-id -k your-secret-key
```

**说明**：

- 登录成功后会显示 `access_token` 和过期时间
- 登录信息保存在 `~/.rcb/config.json`
- 如果已登录，需要先执行 `rcb logout` 退出后再重新登录
- `access_token` 有过期时间，过期后需要重新登录

---

### `rcb login get` - 查看登录信息

查看当前登录状态和账号信息。

**命令格式**：

```bash
rcb login get
```

**输出示例**：

```
📋 当前登录信息
────────────────────────────────────────
Token:      ●●●●●●●●xxxxxxxx
过期时间:   2024-12-31 23:59:59
云服务环境信息: xhs-widget-prod (env-7k2m9n4p)
  当前 env 已生效，后续命令将默认使用该云环境。
  如需修改，可执行: rcb env set -e <envId>
────────────────────────────────────────
```
![查看登录信息](https://xhs-doc.xhscdn.com/1040025031q6qq3j5i000g8mhvc?imageView2/format/webp/q/90/ignore-error/1/minsize/1)
---

### `rcb logout` - 退出登录

清除本地登录信息，退出当前账号。

**命令格式**：

```bash
rcb logout
```

**说明**：

- 退出登录会清除本地保存的认证信息
- 退出后需要重新登录才能使用需要认证的命令
- 如果当前未登录，会提示无需退出
