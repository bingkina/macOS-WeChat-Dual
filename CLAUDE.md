# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with this repository.

## 项目概述

这是一个 macOS 微信双开工具，通过复制 `WeChat.app` 并修改其 `CFBundleIdentifier`，使系统将其识别为独立应用，从而同时运行两个微信实例。

## 核心文件

- `微信双开.command` — 唯一的功能脚本，双击即可运行

## 脚本流程

1. 从 `/Applications/WeChat.app` 复制到 `/Applications/微信双开.app`
2. 用 `PlistBuddy` 修改 `Info.plist` 中的 `CFBundleIdentifier` 为 `net.maclub.wechat`
3. 用 `codesign` 重新签名

## 注意事项

- 脚本需要 `sudo` 权限
- 微信官方更新后需重新运行脚本
- 这是一个纯 Shell 脚本项目，无构建系统、无测试框架
