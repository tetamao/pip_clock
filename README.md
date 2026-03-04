# 📱 Flutter 悬浮时钟 (Pip Clock)

这是一个使用 Flutter 开发的毫秒级桌面/移动时钟。

## ✨ 当前进度

- [x] **Windows 端**：完美运行，支持窗口缩放居中。
- [x] **UI 设计**：黑绿配色，电子管风格字体。
- [ ] **iOS 画中画**：代码逻辑已预留（见 `main.dart` 注释），待 Mac 环境实测。

## 🛠️ 运行指南 (Windows)

1. 确保已安装 Flutter 环境。
2. 执行 `flutter run -d windows`。

## 🍎 iOS 移植笔记

拿到 Mac 后需执行：

1. 取消 `pubspec.yaml` 中 `simple_pip_mode` 的注释。
2. 在 `main.dart` 中恢复 `PipWidget` 相关的导入和逻辑。
3. 在 Xcode 中开启 `Background Modes`。
