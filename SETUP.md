# 快速部署指南

## 环境要求

- Flutter SDK 3.10 或更高版本
- Dart SDK 3.10 或更高版本
- Android Studio（用于 Android 开发）
- Chrome 浏览器（用于 Web 开发）

## 安装步骤

### 1. 检查 Flutter 环境
```bash
flutter doctor
```

### 2. 进入项目目录
```bash
cd meergency_flutter
```

### 3. 安装依赖
```bash
flutter pub get
```

### 4. 运行项目

#### 方式一：在 Android 设备/模拟器上运行
```bash
# 查看可用设备
flutter devices

# 运行到指定设备
flutter run -d <device_id>

# 或直接运行（会自动选择设备）
flutter run
```

#### 方式二：在 Web 浏览器中运行
```bash
flutter run -d chrome
```

#### 方式三：使用 VS Code
1. 打开项目
2. 按 F5 或点击"运行和调试"
3. 选择设备

## 构建发布版本

### Android APK
```bash
# 构建 APK
flutter build apk --release

# 生成的文件位置
# build/app/outputs/flutter-apk/app-release.apk
```

### Android App Bundle (推荐用于 Google Play)
```bash
flutter build appbundle --release
```

### Web
```bash
# 构建 Web 版本
flutter build web --release

# 生成的文件位置
# build/web/
```

## 常见问题

### Q: flutter pub get 失败
A: 尝试使用国内镜像：
```bash
export PUB_HOSTED_URL=https://pub.flutter-io.cn
export FLUTTER_STORAGE_BASE_URL=https://storage.flutter-io.cn
flutter pub get
```

### Q: Android 构建失败
A: 检查以下配置：
1. Android SDK 是否正确安装
2. Java JDK 版本（推荐 JDK 11）
3. 运行 `flutter doctor` 查看问题

### Q: Web 运行卡顿
A: Web 开发模式性能较差是正常的，构建 release 版本后会流畅很多

## 项目目录说明

```
meergency_flutter/
├── android/          # Android 原生代码
├── web/             # Web 配置文件
├── lib/             # Flutter 代码（主要开发目录）
│   ├── config/      # 配置
│   ├── models/      # 数据模型
│   ├── pages/       # 页面
│   ├── providers/   # 状态管理
│   ├── services/    # 服务层
│   ├── widgets/     # 组件
│   └── main.dart    # 入口文件
├── test/            # 测试文件
└── pubspec.yaml     # 依赖配置
```

## 下一步

1. 启动项目：`flutter run`
2. 查看代码：打开 `lib/main.dart`
3. 修改主题：编辑 `lib/config/theme.dart`
4. 添加页面：在 `lib/pages/` 下创建新页面
5. 配置路由：编辑 `lib/config/routes.dart`

## 开发建议

1. 使用 VS Code 或 Android Studio 进行开发
2. 安装 Flutter 和 Dart 插件
3. 启用热重载功能（保存即更新）
4. 使用 `flutter analyze` 检查代码质量
5. 使用 `flutter test` 运行测试

## 性能优化

1. 使用 `const` 构造函数
2. 避免不必要的 `setState`
3. 使用 `ListView.builder` 而不是 `ListView`
4. 图片使用 `CachedNetworkImage`
5. 分析性能：`flutter run --profile`

## 调试技巧

1. 打印日志：`print()` 或 `debugPrint()`
2. 查看 Widget 树：Flutter DevTools
3. 性能分析：Flutter Performance
4. 网络请求：使用 Charles 或 Fiddler

## 联系支持

如有问题，请查看：
- Flutter 官方文档：https://flutter.dev/docs
- Flutter 中文网：https://flutter.cn
- GitHub Issues
