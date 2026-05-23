# macOS WeChat Dual

在 macOS 上实现微信双开的工具脚本。

## 原理

将 `WeChat.app` 复制为 `微信双开.app`，修改其 `CFBundleIdentifier`，使系统将其识别为独立应用，从而同时登录两个微信账号。

## 使用方法

1. 确保已从 App Store 或官网安装微信，且路径为 `/Applications/WeChat.app`
2. 双击运行 `微信双开.command`
3. 按提示输入密码（用于 `sudo` 权限）
4. 完成后即可在启动台中看到 `微信双开` 应用

## 手动执行

```bash
chmod +x 微信双开.command
./微信双开.command
```

## 注意事项

- 微信更新后需要重新运行此脚本
- 脚本需要 `sudo` 权限以复制应用和修改 `Info.plist`
