# 急诊系统 Flutter 版本

这是将 uniapp 急诊系统项目迁移到 Flutter 的版本，主要支持 Android 和 Web 平台。

## 项目结构

```
lib/
├── config/           # 配置文件
│   ├── theme.dart   # 主题配置（深色/浅色主题）
│   └── routes.dart  # 路由配置
├── models/          # 数据模型
│   └── patient_model.dart
├── pages/           # 页面
│   ├── green/      # 绿色通道页面
│   ├── mdt/        # MDT会诊页面
│   ├── me/         # 个人中心页面
│   ├── patient/    # 患者详情页面
│   └── login/      # 登录页面
├── providers/       # 状态管理
│   └── theme_provider.dart
├── services/        # 服务层
│   └── http_service.dart
├── widgets/         # 通用组件
│   └── main_scaffold.dart
└── main.dart        # 应用入口
```

## 功能模块

### 1. 绿色通道 (Green Channel)
- 患者列表展示
- 入径/出径患者筛选
- 急症类型标签（卒中、胸痛、创伤等）
- 实时时间显示
- 主题切换

### 2. MDT会诊 (Multidisciplinary Team)
- 会诊列表
- 会诊详情
- 消息交流

### 3. 我的 (Profile)
- 用户信息展示
- 患者管理
- 系统设置
- 主题切换
- 退出登录

### 4. 患者管理
- 患者列表
- 按急症类型筛选
- 患者详情查看

### 5. 患者详情
- 基本信息（完整表单字段）
- 治疗类型
- 入院概况
- 体格检查
- 介入治疗
- 时间轴入口

### 6. 患者时间轴 ⭐ 新增
- 时间轴视图
- 步骤状态（已完成/进行中/待处理）
- 必做标记
- 时间信息（预计/截止）
- 操作提示
- 完成按钮
- 底部筛选（科室/角色/类型）
- 病历视图

## 主要特性

### 🎨 主题系统
- 支持深色/浅色主题
- 主题色：紫色系 (#6366F1)
- 使用 Provider 进行主题状态管理
- 本地持久化主题设置

### 🧭 路由系统
- 使用 go_router 进行路由管理
- 支持命名路由和参数传递
- 底部导航栏集成

### 🎯 急症类型色彩系统
- 卒中：红色 (#EF4444)
- 胸痛：橙色 (#F59E0B)
- 创伤：紫色 (#8B5CF6)
- 急腹症：青色 (#06B6D4)
- 呼吸困难：绿色 (#10B981)
- 昏迷：灰色 (#6B7280)

### 📱 响应式设计
- 使用 flutter_screenutil 适配不同屏幕
- 设计尺寸：375 x 812

## 技术栈

- **Flutter**: 3.10+
- **状态管理**: Provider
- **路由**: go_router
- **网络请求**: Dio
- **本地存储**: shared_preferences
- **UI适配**: flutter_screenutil

## 快速开始

### 安装依赖
```bash
flutter pub get
```

### 运行项目

#### Android
```bash
flutter run -d <device_id>
```

#### Web
```bash
flutter run -d chrome
```

### 构建

#### Android APK
```bash
flutter build apk
```

#### Web
```bash
flutter build web
```

## 页面路由

- `/login` - 登录页
- `/green` - 绿色通道（首页）
- `/mdt` - MDT会诊列表
- `/mdt/detail/:id` - MDT会诊详情
- `/me` - 我的
- `/me/patient-manage` - 患者管理
- `/patient/detail/:id` - 患者详情
- `/patient/timeline/:id` - 患者时间轴 ⭐ 新增

## 开发说明

### 添加新页面
1. 在 `lib/pages/` 下创建页面文件
2. 在 `lib/config/routes.dart` 中添加路由配置

### 网络请求
使用 `HttpService` 单例进行网络请求：
```dart
final response = await HttpService().get('/api/patients');
```

### 主题切换
```dart
Provider.of<ThemeProvider>(context).toggleTheme();
```

## 待完善功能

- [ ] 完善网络请求拦截器
- [ ] 添加用户认证系统
- [ ] 实现数据持久化
- [ ] 添加图表统计功能
- [ ] 优化错误处理
- [ ] 添加加载状态
- [ ] 实现下拉刷新
- [ ] 添加消息推送

## 注意事项

1. 本项目为 demo 版本，网络请求层仅做简单封装
2. 患者数据均为模拟数据
3. 部分功能待实现，已用 TODO 标记
4. 图标使用 Material Icons
5. 主要适配 Android 平台，Web 平台作为辅助

## 从 uniapp 迁移的主要变化

- 使用 Flutter Widget 替代 Vue 组件
- 使用 Provider 替代 Pinia
- 使用 go_router 替代 uni-app 路由
- 使用 Material Design 组件库
- 使用 Dart 语言替代 TypeScript
- 使用 flutter_screenutil 替代 uniapp 的 rpx 单位

## License

MIT
