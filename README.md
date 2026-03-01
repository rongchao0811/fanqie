# 一个flutter模版项目

一个flutter模版项目，秘不外传

## Getting Started

1. 发布ios
flutter build ios --release --obfuscate --split-debug-info=./iphone-tmp/

4. 生产新的图标
flutter pub run icons_launcher:create

## 备注

发布版本删除 flutter
<key>NSLocalNetworkUsageDescription</key> 
<string>允许本地网络连接进行测试。</string>

debug : false

https://github.com/MSzalek-Mobile/weight_tracker/tree/master