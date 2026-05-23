#!/bin/bash
set -e

echo "正在复制 WeChat.app..."
sudo cp -R /Applications/WeChat.app /Applications/微信双开.app
sleep 10

echo "正在修改 CFBundleIdentifier..."
sudo /usr/libexec/PlistBuddy -c "Set :CFBundleIdentifier net.maclub.wechat" /Applications/微信双开.app/Contents/Info.plist
sleep 10

echo "正在重新签名..."
sudo codesign --force --deep --sign - /Applications/微信双开.app

echo "完成！"
read -p "按回车键退出... "
