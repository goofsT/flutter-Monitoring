---
inclusion: manual
---

# Flutter 平板端医疗应用 UI 开发规范

基于现有 UniApp 医疗应用的设计系统，为 Flutter 平板端开发提供完整的 UI 实现指南。

## 核心设计原则

### 1. 医疗专业性优先

**严格禁止的设计模式：**
- ❌ 白色背景 + 紫色渐变（#667eea, #764ba2）
- ❌ 过于花哨的动画效果
- ❌ 不符合医疗场景的配色
- ❌ 硬编码颜色值

**必须遵循：**
- ✅ 使用医疗蓝色系主题（#0085ff 系列）
- ✅ 清晰的信息层级
- ✅ 高对比度和可读性
- ✅ 支持亮色/暗色主题切换
- ✅ 使用主题系统管理颜色

### 2. 平板端适配原则

**布局特点：**
- 充分利用大屏空间（10-13 英寸）
- 支持横屏和竖屏模式
- 多列布局优先（2-3 列）
- 侧边栏 + 主内容区域的经典布局
- 支持分屏和多窗口

**交互特点：**
- 支持触摸和鼠标操作
- 悬停效果（hover states）
- 右键菜单支持
- 键盘快捷键
- 手势操作（滑动、捏合等）

### 3.组件设计原则


**组件规范：**
- 模块拆分：能够根据业务功能、UI 样式或页面区域，将大页面拆分成小型、独立、可复用 Widget，放在lib下的widgets目录中（注意模块目录）。
- 命名规范：遵循 Flutter 组件命名规范，如 PascalCase，组件文件按功能或模块归类。
- 状态管理：熟悉 Provider、Riverpod、GetX 等状态管理工具，实现局部状态隔离，避免全局污染。
- 属性与回调设计：合理使用构造函数参数和回调函数，将组件与业务逻辑解耦。
- 复用与组合：能在项目中快速复用组件，支持组合、嵌套和动态渲染，提高开发效率。



## 设计系统

### 颜色系统

#### 主题色（浅色模式）

```dart
class MedicalColors {
  // ========== 主题色系统 ==========
  static const Color themePrimary = Color(0xFF0085FF);
  static const Color themePrimaryLight = Color(0xFFA6E4FF);
  static const Color themePrimaryDark = Color(0xFF0066CC);
  static const Color themePrimaryLighter = Color(0xFFE0D5FF);
  static const Color themePrimaryLightest = Color(0xFFF0EBFF);
  
  // 渐变色
  static const Color themeGradientStart = Color(0xFFA6E4FF);
  static const Color themeGradientEnd = Color(0xFF58ADD1);
  
  // 卡片背景渐变
  static const Color cardBgLight = Color(0xFF62AECE);
  
  // ========== 背景色系统 ==========
  static const Color bgColor = Color(0xFFFFFFFF);
  static const Color bgColorPage = Color(0xFFF6F7FB);
  static const Color bgColorSecondary = Color(0xFFF8F9FA);
  static const Color bgColorTertiary = Color(0xFFF0F0F0);
  static const Color bgColorHover = Color(0xFFF5F5F5);
  static const Color bgColorActive = Color(0xFFEEEEEE);
  
  // ========== 文字颜色系统 ==========
  static const Color textColor = Color(0xFF1A1A1A);
  static const Color textColorSecondary = Color(0xFF4A5568);
  static const Color textColorTertiary = Color(0xFF6E6E6E);
  static const Color textColorDisabled = Color(0xFF9CA3AF);
  static const Color textColorInverse = Color(0xFFFFFFFF);
  
  // ========== 边框颜色系统 ==========
  static const Color borderColor = Color(0xFFEBE6E5);
  static const Color borderColorLight = Color(0xFFF0F0F0);
  static const Color borderColorDark = Color(0xFFD1D5DB);
  static const Color borderColorHover = Color(0xFFCBD5E0);
  
  // ========== 状态颜色系统 ==========
  static const Color colorSuccess = Color(0xFF10B981);
  static const Color colorWarning = Color(0xFFF59E0B);
  static const Color colorError = Color(0xFFEF4444);
  static const Color colorInfo = Color(0xFF3B82F6);
  
  // ========== 分诊级别颜色（越紧急越深） ==========
  static const Color triageLevel1 = Color(0xFFDC3545); // I级 - 濒危
  static const Color triageLevel2 = Color(0xFFE74C3C); // II级 - 危重
  static const Color triageLevel3 = Color(0xFFFD7E14); // III级 - 急症
  static const Color triageLevel4 = Color(0xFFFFC107); // IV级 - 非急症
}
```

#### 暗色模式

```dart
class MedicalColorsDark {
  // ========== 主题色系统（暗色模式） ==========
  static const Color themePrimary = Color(0xFF0099DD);
  static const Color themePrimaryLight = Color(0xFFC7EFFF);
  static const Color themePrimaryDark = Color(0xFF2F7FA3);
  
  // 渐变色
  static const Color themeGradientStart = Color(0xFF4B9EC4);
  static const Color themeGradientEnd = Color(0xFF2F7FA3);
  
  // 卡片背景渐变
  static const Color cardBgLight = Color(0xFF2F566A);
  
  // ========== 背景色系统 ==========
  static const Color bgColor = Color(0xFF302D2D);
  static const Color bgColorPage = Color(0xFF121212);
  static const Color bgColorSecondary = Color(0xFF1F1F1F);
  static const Color bgColorTertiary = Color(0xFF2A2A2A);
  static const Color bgColorHover = Color(0xFF2A2A2A);
  static const Color bgColorActive = Color(0xFF333333);
  
  // ========== 文字颜色系统 ==========
  static const Color textColor = Color(0xFFDFDCDC);
  static const Color textColorSecondary = Color(0xFFB3B3B3);
  static const Color textColorTertiary = Color(0xFF8A8A8A);
  static const Color textColorDisabled = Color(0xFF666666);
  static const Color textColorInverse = Color(0xFF1A1A1A);
  
  // ========== 边框颜色系统 ==========
  static const Color borderColor = Color(0xFF615E5E);
  static const Color borderColorLight = Color(0xFF2A2A2A);
  static const Color borderColorDark = Color(0xFF404040);
  static const Color borderColorHover = Color(0xFF4A4A4A);
  
  // ========== 状态颜色系统（稍微调亮） ==========
  static const Color colorSuccess = Color(0xFF34D399);
  static const Color colorWarning = Color(0xFFFBBF24);
  static const Color colorError = Color(0xFFF87171);
  static const Color colorInfo = Color(0xFF60A5FA);
}
```


### 主题配置

```dart
class MedicalTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
      primary: MedicalColors.themePrimary,
      secondary: MedicalColors.themePrimaryLight,
      error: MedicalColors.colorError,
      background: MedicalColors.bgColorPage,
      surface: MedicalColors.bgColor,
    ),
    scaffoldBackgroundColor: MedicalColors.bgColorPage,
    cardTheme: CardTheme(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: MedicalColors.bgColor,
    ),
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: MedicalColors.themePrimary,
      foregroundColor: MedicalColors.textColorInverse,
    ),
    textTheme: TextTheme(
      displayLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: MedicalColors.textColor,
      ),
      displayMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: MedicalColors.textColor,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: MedicalColors.textColor,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: MedicalColors.textColorSecondary,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        color: MedicalColors.textColorTertiary,
      ),
    ),
  );
  
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: MedicalColorsDark.themePrimary,
      secondary: MedicalColorsDark.themePrimaryLight,
      error: MedicalColorsDark.colorError,
      background: MedicalColorsDark.bgColorPage,
      surface: MedicalColorsDark.bgColor,
    ),
    scaffoldBackgroundColor: MedicalColorsDark.bgColorPage,
    cardTheme: CardTheme(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      color: MedicalColorsDark.bgColor,
    ),
    appBarTheme: AppBarTheme(
      elevation: 0,
      backgroundColor: MedicalColorsDark.themePrimary,
      foregroundColor: MedicalColorsDark.textColorInverse,
    ),
    textTheme: TextTheme(
      displayLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: MedicalColorsDark.textColor,
      ),
      displayMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: MedicalColorsDark.textColor,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        color: MedicalColorsDark.textColor,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        color: MedicalColorsDark.textColorSecondary,
      ),
      bodySmall: TextStyle(
        fontSize: 12,
        color: MedicalColorsDark.textColorTertiary,
      ),
    ),
  );
}
```

### 间距系统

```dart
class MedicalSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}
```

### 圆角系统

```dart
class MedicalRadius {
  static const double sm = 8.0;
  static const double md = 12.0;
  static const double lg = 16.0;
  static const double xl = 20.0;
  static const double xxl = 32.0;
  static const double circle = 999.0;
}
```

### 阴影系统

```dart
class MedicalShadows {
  static List<BoxShadow> sm = [
    BoxShadow(
      color: Color(0xFFA182F9).withOpacity(0.08),
      blurRadius: 4,
      offset: Offset(0, 1),
    ),
  ];
  
  static List<BoxShadow> md = [
    BoxShadow(
      color: Color(0xFFA182F9).withOpacity(0.12),
      blurRadius: 8,
      offset: Offset(0, 2),
    ),
  ];
  
  static List<BoxShadow> lg = [
    BoxShadow(
      color: Color(0xFFA182F9).withOpacity(0.16),
      blurRadius: 16,
      offset: Offset(0, 4),
    ),
  ];
  
  static List<BoxShadow> xl = [
    BoxShadow(
      color: Color(0xFFA182F9).withOpacity(0.2),
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];
  
  static List<BoxShadow> theme = [
    BoxShadow(
      color: Color(0xFFA182F9).withOpacity(0.3),
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];
}
```


## 核心组件库

### 1. 医疗卡片组件（MedicalCard）

基于现有设计的卡片组件，支持渐变背景和多种布局。

```dart
class MedicalCard extends StatelessWidget {
  final Widget? child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final bool useGradient;
  final VoidCallback? onTap;
  final List<BoxShadow>? boxShadow;
  
  const MedicalCard({
    Key? key,
    this.child,
    this.padding,
    this.margin,
    this.useGradient = false,
    this.onTap,
    this.boxShadow,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      margin: margin ?? EdgeInsets.only(bottom: MedicalSpacing.md),
      decoration: BoxDecoration(
        gradient: useGradient
            ? LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: isDark
                    ? [MedicalColorsDark.themePrimary, MedicalColorsDark.cardBgLight]
                    : [MedicalColors.themePrimary, MedicalColors.cardBgLight],
              )
            : null,
        color: useGradient ? null : Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(MedicalRadius.lg),
        border: Border.all(
          color: isDark ? MedicalColorsDark.borderColor : MedicalColors.borderColor,
          width: 1,
        ),
        boxShadow: boxShadow ?? MedicalShadows.md,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(MedicalRadius.lg),
          child: Padding(
            padding: padding ?? EdgeInsets.all(MedicalSpacing.lg),
            child: child,
          ),
        ),
      ),
    );
  }
}
```

**使用示例：**

```dart
// 普通卡片
MedicalCard(
  child: Column(
    children: [
      Text('患者信息'),
      // ...
    ],
  ),
)

// 渐变卡片（用于头部）
MedicalCard(
  useGradient: true,
  padding: EdgeInsets.all(20),
  child: Column(
    children: [
      Text(
        '张三',
        style: TextStyle(
          color: Colors.white,
          fontSize: 24,
          fontWeight: FontWeight.w600,
        ),
      ),
      Text(
        '男 | 45岁',
        style: TextStyle(
          color: Colors.white.withOpacity(0.85),
          fontSize: 16,
        ),
      ),
    ],
  ),
)
```

### 2. 状态标签组件（StatusTag）

用于显示各种状态信息，支持自定义颜色和大小。

```dart
enum TagSize { small, medium, large }

class StatusTag extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? textColor;
  final TagSize size;
  final IconData? icon;
  
  const StatusTag({
    Key? key,
    required this.text,
    this.backgroundColor,
    this.textColor,
    this.size = TagSize.medium,
    this.icon,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    double fontSize;
    EdgeInsets padding;
    double borderRadius;
    
    switch (size) {
      case TagSize.small:
        fontSize = 11;
        padding = EdgeInsets.symmetric(horizontal: 8, vertical: 2);
        borderRadius = MedicalRadius.sm;
        break;
      case TagSize.medium:
        fontSize = 12;
        padding = EdgeInsets.symmetric(horizontal: 10, vertical: 4);
        borderRadius = MedicalRadius.md;
        break;
      case TagSize.large:
        fontSize = 14;
        padding = EdgeInsets.symmetric(horizontal: 14, vertical: 6);
        borderRadius = MedicalRadius.md;
        break;
    }
    
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: backgroundColor ?? MedicalColors.themePrimary,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: fontSize + 2,
              color: textColor ?? Colors.white,
            ),
            SizedBox(width: 4),
          ],
          Text(
            text,
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              color: textColor ?? Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}
```

**使用示例：**

```dart
// 分诊级别标签
StatusTag(
  text: 'I级',
  backgroundColor: MedicalColors.triageLevel1,
  size: TagSize.small,
)

// 状态标签
StatusTag(
  text: '进行中',
  backgroundColor: MedicalColors.colorWarning,
  icon: Icons.access_time,
)
```


### 3. 信息行组件（InfoRow）

用于显示键值对信息，常用于详情页面。

```dart
class InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData? icon;
  final Color? iconColor;
  final Widget? trailing;
  final VoidCallback? onTap;
  
  const InfoRow({
    Key? key,
    required this.label,
    required this.value,
    this.icon,
    this.iconColor,
    this.trailing,
    this.onTap,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: MedicalSpacing.sm,
          horizontal: MedicalSpacing.md,
        ),
        child: Row(
          children: [
            if (icon != null) ...[
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: (iconColor ?? MedicalColors.themePrimary).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(
                  icon,
                  size: 18,
                  color: iconColor ?? MedicalColors.themePrimary,
                ),
              ),
              SizedBox(width: MedicalSpacing.md),
            ],
            Expanded(
              flex: 2,
              child: Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  color: isDark 
                      ? MedicalColorsDark.textColorSecondary 
                      : MedicalColors.textColorSecondary,
                ),
              ),
            ),
            Expanded(
              flex: 3,
              child: Text(
                value,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: isDark 
                      ? MedicalColorsDark.textColor 
                      : MedicalColors.textColor,
                ),
                textAlign: TextAlign.right,
              ),
            ),
            if (trailing != null) ...[
              SizedBox(width: MedicalSpacing.sm),
              trailing!,
            ],
          ],
        ),
      ),
    );
  }
}
```

**使用示例：**

```dart
Column(
  children: [
    InfoRow(
      label: '姓名',
      value: '张三',
      icon: Icons.person,
    ),
    InfoRow(
      label: '年龄',
      value: '45岁',
      icon: Icons.cake,
    ),
    InfoRow(
      label: '联系电话',
      value: '138****8888',
      icon: Icons.phone,
      onTap: () {
        // 拨打电话
      },
    ),
  ],
)
```

### 4. 自定义 Tab 组件（MedicalTabBar）

基于现有设计的 Tab 组件，支持图标和计数。

```dart
class MedicalTabBar extends StatelessWidget {
  final List<MedicalTab> tabs;
  final int currentIndex;
  final ValueChanged<int> onTap;
  
  const MedicalTabBar({
    Key? key,
    required this.tabs,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      height: 60,
      padding: EdgeInsets.all(MedicalSpacing.sm),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        border: Border(
          bottom: BorderSide(
            color: isDark 
                ? MedicalColorsDark.borderColor 
                : MedicalColors.borderColor,
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: tabs.length,
        separatorBuilder: (context, index) => SizedBox(width: MedicalSpacing.md),
        itemBuilder: (context, index) {
          final tab = tabs[index];
          final isActive = currentIndex == index;
          
          return _TabItem(
            tab: tab,
            isActive: isActive,
            onTap: () => onTap(index),
          );
        },
      ),
    );
  }
}

class MedicalTab {
  final String label;
  final IconData? icon;
  final int? count;
  
  const MedicalTab({
    required this.label,
    this.icon,
    this.count,
  });
}

class _TabItem extends StatelessWidget {
  final MedicalTab tab;
  final bool isActive;
  final VoidCallback onTap;
  
  const _TabItem({
    Key? key,
    required this.tab,
    required this.isActive,
    required this.onTap,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(MedicalRadius.md),
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: MedicalSpacing.md,
          vertical: MedicalSpacing.sm,
        ),
        decoration: BoxDecoration(
          gradient: isActive
              ? LinearGradient(
                  colors: [
                    Color(0xFF0085FF),
                    Color(0xFF0099DD),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isActive 
              ? null 
              : (isDark 
                  ? MedicalColorsDark.bgColorSecondary 
                  : MedicalColors.bgColorSecondary),
          borderRadius: BorderRadius.circular(MedicalRadius.md),
          boxShadow: isActive
              ? [
                  BoxShadow(
                    color: Color(0xFF62AECE).withOpacity(0.3),
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ]
              : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (tab.icon != null)
              Icon(
                tab.icon,
                size: 20,
                color: isActive 
                    ? Colors.white 
                    : (isDark 
                        ? MedicalColorsDark.textColorSecondary 
                        : MedicalColors.textColorSecondary),
              ),
            SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  tab.label,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: isActive ? FontWeight.w600 : FontWeight.w500,
                    color: isActive 
                        ? Colors.white 
                        : (isDark 
                            ? MedicalColorsDark.textColorSecondary 
                            : MedicalColors.textColorSecondary),
                  ),
                ),
                if (tab.count != null && tab.count! > 0) ...[
                  SizedBox(width: 4),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: MedicalColors.colorError,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '${tab.count}',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
```


### 5. 列表项组件（MedicalListItem）

用于显示列表数据，支持多种布局和交互。

```dart
class MedicalListItem extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final List<Widget>? details;
  final VoidCallback? onTap;
  final EdgeInsetsGeometry? padding;
  
  const MedicalListItem({
    Key? key,
    required this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.details,
    this.onTap,
    this.padding,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return MedicalCard(
      padding: padding ?? EdgeInsets.all(MedicalSpacing.lg),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (leading != null) ...[
                leading!,
                SizedBox(width: MedicalSpacing.md),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: isDark 
                            ? MedicalColorsDark.textColor 
                            : MedicalColors.textColor,
                      ),
                    ),
                    if (subtitle != null) ...[
                      SizedBox(height: 4),
                      Text(
                        subtitle!,
                        style: TextStyle(
                          fontSize: 14,
                          color: isDark 
                              ? MedicalColorsDark.textColorSecondary 
                              : MedicalColors.textColorSecondary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (trailing != null) ...[
                SizedBox(width: MedicalSpacing.md),
                trailing!,
              ],
            ],
          ),
          if (details != null && details!.isNotEmpty) ...[
            SizedBox(height: MedicalSpacing.md),
            ...details!,
          ],
        ],
      ),
    );
  }
}
```

**使用示例：**

```dart
MedicalListItem(
  title: '张三',
  subtitle: '男 | 45岁',
  leading: CircleAvatar(
    backgroundColor: MedicalColors.themePrimary,
    child: Text('张', style: TextStyle(color: Colors.white)),
  ),
  trailing: StatusTag(
    text: 'I级',
    backgroundColor: MedicalColors.triageLevel1,
    size: TagSize.small,
  ),
  details: [
    Row(
      children: [
        Icon(Icons.phone, size: 14, color: MedicalColors.textColorSecondary),
        SizedBox(width: 4),
        Text('138****8888'),
      ],
    ),
    SizedBox(height: 4),
    Row(
      children: [
        Icon(Icons.location_on, size: 14, color: MedicalColors.textColorSecondary),
        SizedBox(width: 4),
        Text('北京市朝阳区'),
      ],
    ),
  ],
  onTap: () {
    // 跳转到详情页
  },
)
```

### 6. 时间轴组件（MedicalTimeline）

用于显示任务流程和时间节点。

```dart
class MedicalTimeline extends StatelessWidget {
  final List<TimelineItem> items;
  
  const MedicalTimeline({
    Key? key,
    required this.items,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final isLast = index == items.length - 1;
        
        return _TimelineItemWidget(
          item: item,
          isLast: isLast,
        );
      },
    );
  }
}

enum TimelineStatus { completed, current, pending }

class TimelineItem {
  final String time;
  final String type;
  final String? detail;
  final TimelineStatus status;
  final IconData? icon;
  
  const TimelineItem({
    required this.time,
    required this.type,
    this.detail,
    required this.status,
    this.icon,
  });
}

class _TimelineItemWidget extends StatelessWidget {
  final TimelineItem item;
  final bool isLast;
  
  const _TimelineItemWidget({
    Key? key,
    required this.item,
    required this.isLast,
  }) : super(key: key);
  
  Color _getDotColor() {
    switch (item.status) {
      case TimelineStatus.completed:
        return MedicalColors.colorSuccess;
      case TimelineStatus.current:
        return MedicalColors.themePrimary;
      case TimelineStatus.pending:
        return MedicalColors.textColorDisabled;
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 时间轴线和圆点
          Column(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: _getDotColor(),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: Colors.white,
                    width: 3,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: _getDotColor().withOpacity(0.3),
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: item.icon != null
                    ? Icon(
                        item.icon,
                        size: 16,
                        color: Colors.white,
                      )
                    : null,
              ),
              if (!isLast)
                Expanded(
                  child: Container(
                    width: 2,
                    color: isDark 
                        ? MedicalColorsDark.borderColor 
                        : MedicalColors.borderColor,
                  ),
                ),
            ],
          ),
          SizedBox(width: MedicalSpacing.md),
          // 内容
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: MedicalSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        item.type,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: isDark 
                              ? MedicalColorsDark.textColor 
                              : MedicalColors.textColor,
                        ),
                      ),
                      Spacer(),
                      Text(
                        item.time,
                        style: TextStyle(
                          fontSize: 12,
                          color: isDark 
                              ? MedicalColorsDark.textColorTertiary 
                              : MedicalColors.textColorTertiary,
                        ),
                      ),
                    ],
                  ),
                  if (item.detail != null) ...[
                    SizedBox(height: 4),
                    Text(
                      item.detail!,
                      style: TextStyle(
                        fontSize: 14,
                        color: isDark 
                            ? MedicalColorsDark.textColorSecondary 
                            : MedicalColors.textColorSecondary,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
```


## 平板端布局模式

### 1. 主从布局（Master-Detail）

适用于列表+详情的场景，充分利用平板大屏空间。

```dart
class MasterDetailLayout extends StatefulWidget {
  final Widget masterView;
  final Widget Function(BuildContext, dynamic) detailBuilder;
  final double masterWidth;
  
  const MasterDetailLayout({
    Key? key,
    required this.masterView,
    required this.detailBuilder,
    this.masterWidth = 400,
  }) : super(key: key);
  
  @override
  State<MasterDetailLayout> createState() => _MasterDetailLayoutState();
}

class _MasterDetailLayoutState extends State<MasterDetailLayout> {
  dynamic selectedItem;
  
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        // 主视图（列表）
        Container(
          width: widget.masterWidth,
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            border: Border(
              right: BorderSide(
                color: Theme.of(context).dividerColor,
                width: 1,
              ),
            ),
          ),
          child: widget.masterView,
        ),
        // 详情视图
        Expanded(
          child: selectedItem != null
              ? widget.detailBuilder(context, selectedItem)
              : Center(
                  child: Text(
                    '请选择一项查看详情',
                    style: TextStyle(
                      fontSize: 16,
                      color: MedicalColors.textColorSecondary,
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}
```

### 2. 侧边栏布局（Sidebar Layout）

适用于导航+内容的场景。

```dart
class SidebarLayout extends StatefulWidget {
  final List<SidebarItem> items;
  final Widget Function(BuildContext, int) contentBuilder;
  final double sidebarWidth;
  
  const SidebarLayout({
    Key? key,
    required this.items,
    required this.contentBuilder,
    this.sidebarWidth = 280,
  }) : super(key: key);
  
  @override
  State<SidebarLayout> createState() => _SidebarLayoutState();
}

class _SidebarLayoutState extends State<SidebarLayout> {
  int selectedIndex = 0;
  
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Row(
      children: [
        // 侧边栏
        Container(
          width: widget.sidebarWidth,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isDark
                  ? [MedicalColorsDark.themePrimary, MedicalColorsDark.cardBgLight]
                  : [MedicalColors.themePrimary, MedicalColors.cardBgLight],
            ),
          ),
          child: Column(
            children: [
              // Logo 区域
              Container(
                height: 80,
                padding: EdgeInsets.all(MedicalSpacing.lg),
                child: Row(
                  children: [
                    Icon(
                      Icons.local_hospital,
                      color: Colors.white,
                      size: 32,
                    ),
                    SizedBox(width: MedicalSpacing.md),
                    Text(
                      '医疗系统',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
              // 导航项
              Expanded(
                child: ListView.builder(
                  itemCount: widget.items.length,
                  itemBuilder: (context, index) {
                    final item = widget.items[index];
                    final isSelected = selectedIndex == index;
                    
                    return _SidebarItemWidget(
                      item: item,
                      isSelected: isSelected,
                      onTap: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        // 内容区域
        Expanded(
          child: widget.contentBuilder(context, selectedIndex),
        ),
      ],
    );
  }
}

class SidebarItem {
  final String label;
  final IconData icon;
  final int? badge;
  
  const SidebarItem({
    required this.label,
    required this.icon,
    this.badge,
  });
}

class _SidebarItemWidget extends StatelessWidget {
  final SidebarItem item;
  final bool isSelected;
  final VoidCallback onTap;
  
  const _SidebarItemWidget({
    Key? key,
    required this.item,
    required this.isSelected,
    required this.onTap,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(
        horizontal: MedicalSpacing.md,
        vertical: MedicalSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: isSelected 
            ? Colors.white.withOpacity(0.2) 
            : Colors.transparent,
        borderRadius: BorderRadius.circular(MedicalRadius.md),
      ),
      child: ListTile(
        leading: Icon(
          item.icon,
          color: Colors.white,
          size: 24,
        ),
        title: Text(
          item.label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
            color: Colors.white,
          ),
        ),
        trailing: item.badge != null && item.badge! > 0
            ? Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: MedicalColors.colorError,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  '${item.badge}',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              )
            : null,
        onTap: onTap,
      ),
    );
  }
}
```

### 3. 网格布局（Grid Layout）

适用于卡片展示场景。

```dart
class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final double minItemWidth;
  final double spacing;
  
  const ResponsiveGrid({
    Key? key,
    required this.children,
    this.minItemWidth = 300,
    this.spacing = 16,
  }) : super(key: key);
  
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final crossAxisCount = (constraints.maxWidth / minItemWidth).floor();
        
        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount.clamp(1, 4),
            crossAxisSpacing: spacing,
            mainAxisSpacing: spacing,
            childAspectRatio: 1.5,
          ),
          itemCount: children.length,
          itemBuilder: (context, index) => children[index],
        );
      },
    );
  }
}
```


## 动画和交互

### 1. 页面过渡动画

```dart
class MedicalPageRoute<T> extends MaterialPageRoute<T> {
  MedicalPageRoute({
    required WidgetBuilder builder,
    RouteSettings? settings,
  }) : super(builder: builder, settings: settings);
  
  @override
  Widget buildTransitions(
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    return FadeTransition(
      opacity: animation,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: Offset(0.05, 0),
          end: Offset.zero,
        ).animate(CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        )),
        child: child,
      ),
    );
  }
}
```

### 2. 卡片滑入动画

```dart
class AnimatedCard extends StatefulWidget {
  final Widget child;
  final int index;
  
  const AnimatedCard({
    Key? key,
    required this.child,
    this.index = 0,
  }) : super(key: key);
  
  @override
  State<AnimatedCard> createState() => _AnimatedCardState();
}

class _AnimatedCardState extends State<AnimatedCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 500),
      vsync: this,
    );
    
    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOut,
    ));
    
    _slideAnimation = Tween<Offset>(
      begin: Offset(0, 0.1),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeOutCubic,
    ));
    
    // 延迟启动动画，创建交错效果
    Future.delayed(Duration(milliseconds: widget.index * 50), () {
      if (mounted) {
        _controller.forward();
      }
    });
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: widget.child,
      ),
    );
  }
}
```

### 3. 悬停效果（Hover）

```dart
class HoverCard extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  
  const HoverCard({
    Key? key,
    required this.child,
    this.onTap,
  }) : super(key: key);
  
  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _isHovered = false;
  
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        transform: Matrix4.identity()
          ..scale(_isHovered ? 1.02 : 1.0),
        child: AnimatedOpacity(
          duration: Duration(milliseconds: 200),
          opacity: _isHovered ? 0.9 : 1.0,
          child: GestureDetector(
            onTap: widget.onTap,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
```

### 4. 加载骨架屏

```dart
class SkeletonLoader extends StatefulWidget {
  final double width;
  final double height;
  final BorderRadius? borderRadius;
  
  const SkeletonLoader({
    Key? key,
    required this.width,
    required this.height,
    this.borderRadius,
  }) : super(key: key);
  
  @override
  State<SkeletonLoader> createState() => _SkeletonLoaderState();
}

class _SkeletonLoaderState extends State<SkeletonLoader>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 1500),
      vsync: this,
    )..repeat();
    
    _animation = Tween<double>(
      begin: -1.0,
      end: 2.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    ));
  }
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: widget.borderRadius ?? BorderRadius.circular(8),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: isDark
                  ? [
                      MedicalColorsDark.bgColorSecondary,
                      MedicalColorsDark.bgColorTertiary,
                      MedicalColorsDark.bgColorSecondary,
                    ]
                  : [
                      MedicalColors.bgColorSecondary,
                      MedicalColors.bgColorTertiary,
                      MedicalColors.bgColorSecondary,
                    ],
              stops: [
                _animation.value - 0.3,
                _animation.value,
                _animation.value + 0.3,
              ].map((e) => e.clamp(0.0, 1.0)).toList(),
            ),
          ),
        );
      },
    );
  }
}

// 使用示例
class SkeletonCard extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MedicalCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SkeletonLoader(
                width: 48,
                height: 48,
                borderRadius: BorderRadius.circular(24),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SkeletonLoader(width: 120, height: 16),
                    SizedBox(height: 8),
                    SkeletonLoader(width: 80, height: 12),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          SkeletonLoader(width: double.infinity, height: 12),
          SizedBox(height: 8),
          SkeletonLoader(width: double.infinity, height: 12),
          SizedBox(height: 8),
          SkeletonLoader(width: 200, height: 12),
        ],
      ),
    );
  }
}
```


## 实用工具类

### 1. 状态映射工具

```dart
class MedicalMappings {
  // 分诊级别映射
  static String getTriageLevelText(int level) {
    switch (level) {
      case 1:
        return 'I级';
      case 2:
        return 'II级';
      case 3:
        return 'III级';
      case 4:
        return 'IV级';
      default:
        return '未知';
    }
  }
  
  static String getTriageLevelDesc(int level) {
    switch (level) {
      case 1:
        return '濒危';
      case 2:
        return '危重';
      case 3:
        return '急症';
      case 4:
        return '非急症';
      default:
        return '未知';
    }
  }
  
  static Color getTriageLevelColor(int level) {
    switch (level) {
      case 1:
        return MedicalColors.triageLevel1;
      case 2:
        return MedicalColors.triageLevel2;
      case 3:
        return MedicalColors.triageLevel3;
      case 4:
        return MedicalColors.triageLevel4;
      default:
        return MedicalColors.textColorDisabled;
    }
  }
  
  // 性别映射
  static String getSexText(String sex) {
    switch (sex.toUpperCase()) {
      case 'MALE':
        return '男';
      case 'FEMALE':
        return '女';
      default:
        return '未知';
    }
  }
  
  // 车辆状态映射
  static String getVehicleStatusText(int status) {
    switch (status) {
      case 10:
        return '在线';
      case 20:
        return '出车中';
      case 30:
        return '离线';
      case 40:
        return '维护中';
      default:
        return '未知';
    }
  }
  
  static Color getVehicleStatusColor(int status) {
    switch (status) {
      case 10:
        return MedicalColors.colorSuccess;
      case 20:
        return MedicalColors.colorWarning;
      case 30:
        return MedicalColors.textColorDisabled;
      case 40:
        return MedicalColors.colorError;
      default:
        return MedicalColors.textColorDisabled;
    }
  }
  
  // 人员状态映射
  static String getStaffStatusText(int status) {
    switch (status) {
      case 10:
        return '在岗';
      case 20:
        return '出车中';
      case 30:
        return '休息';
      case 40:
        return '请假';
      default:
        return '未知';
    }
  }
  
  static Color getStaffStatusColor(int status) {
    switch (status) {
      case 10:
        return Color(0xFF22C55E);
      case 20:
        return MedicalColors.colorWarning;
      case 30:
        return MedicalColors.textColorDisabled;
      case 40:
        return MedicalColors.colorError;
      default:
        return MedicalColors.textColorDisabled;
    }
  }
}
```

### 2. 响应式工具

```dart
class ResponsiveUtils {
  static bool isTablet(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= 600 && width < 1200;
  }
  
  static bool isDesktop(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width >= 1200;
  }
  
  static bool isMobile(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    return width < 600;
  }
  
  static int getGridColumns(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= 1200) return 4;
    if (width >= 900) return 3;
    if (width >= 600) return 2;
    return 1;
  }
  
  static double getContentWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width >= 1200) return 1200;
    return width;
  }
}
```

### 3. 日期时间工具

```dart
class DateTimeUtils {
  static String formatDateTime(DateTime? dateTime) {
    if (dateTime == null) return '未开始';
    return '${dateTime.year}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.day.toString().padLeft(2, '0')} ${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}:${dateTime.second.toString().padLeft(2, '0')}';
  }
  
  static String formatDate(DateTime? dateTime) {
    if (dateTime == null) return '未设置';
    return '${dateTime.year}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.day.toString().padLeft(2, '0')}';
  }
  
  static String formatTime(DateTime? dateTime) {
    if (dateTime == null) return '未设置';
    return '${dateTime.hour.toString().padLeft(2, '0')}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
  
  static String getRelativeTime(DateTime? dateTime) {
    if (dateTime == null) return '未知';
    
    final now = DateTime.now();
    final difference = now.difference(dateTime);
    
    if (difference.inDays > 0) {
      return '${difference.inDays}天前';
    } else if (difference.inHours > 0) {
      return '${difference.inHours}小时前';
    } else if (difference.inMinutes > 0) {
      return '${difference.inMinutes}分钟前';
    } else {
      return '刚刚';
    }
  }
}
```


## 完整页面示例

### 患者列表页面

```dart
class PatientListPage extends StatefulWidget {
  @override
  State<PatientListPage> createState() => _PatientListPageState();
}

class _PatientListPageState extends State<PatientListPage> {
  int _selectedTabIndex = 0;
  bool _isLoading = true;
  List<Patient> _patients = [];
  
  @override
  void initState() {
    super.initState();
    _loadPatients();
  }
  
  Future<void> _loadPatients() async {
    setState(() => _isLoading = true);
    // 模拟加载数据
    await Future.delayed(Duration(seconds: 1));
    setState(() {
      _patients = [
        // 示例数据
      ];
      _isLoading = false;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.people),
            SizedBox(width: 8),
            Text('患者管理'),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              // 搜索功能
            },
          ),
          IconButton(
            icon: Icon(Icons.filter_list),
            onPressed: () {
              // 筛选功能
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Tab 栏
          MedicalTabBar(
            tabs: [
              MedicalTab(label: '全部', icon: Icons.list, count: 10),
              MedicalTab(label: 'I级', icon: Icons.warning, count: 2),
              MedicalTab(label: 'II级', icon: Icons.error_outline, count: 3),
              MedicalTab(label: 'III级', icon: Icons.info_outline, count: 5),
            ],
            currentIndex: _selectedTabIndex,
            onTap: (index) {
              setState(() => _selectedTabIndex = index);
            },
          ),
          // 列表内容
          Expanded(
            child: _isLoading
                ? ListView.builder(
                    padding: EdgeInsets.all(MedicalSpacing.md),
                    itemCount: 5,
                    itemBuilder: (context, index) => SkeletonCard(),
                  )
                : RefreshIndicator(
                    onRefresh: _loadPatients,
                    child: ListView.builder(
                      padding: EdgeInsets.all(MedicalSpacing.md),
                      itemCount: _patients.length,
                      itemBuilder: (context, index) {
                        final patient = _patients[index];
                        return AnimatedCard(
                          index: index,
                          child: MedicalListItem(
                            title: patient.name,
                            subtitle: '${MedicalMappings.getSexText(patient.sex)} | ${patient.age}岁',
                            leading: CircleAvatar(
                              backgroundColor: MedicalColors.themePrimary,
                              child: Text(
                                patient.name[0],
                                style: TextStyle(color: Colors.white),
                              ),
                            ),
                            trailing: StatusTag(
                              text: MedicalMappings.getTriageLevelText(patient.triageLevel),
                              backgroundColor: MedicalMappings.getTriageLevelColor(patient.triageLevel),
                              size: TagSize.small,
                            ),
                            details: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.phone,
                                    size: 14,
                                    color: MedicalColors.textColorSecondary,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    patient.phone,
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                              SizedBox(height: 4),
                              Row(
                                children: [
                                  Icon(
                                    Icons.access_time,
                                    size: 14,
                                    color: MedicalColors.textColorSecondary,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    DateTimeUtils.formatDateTime(patient.createTime),
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ],
                              ),
                            ],
                            onTap: () {
                              Navigator.push(
                                context,
                                MedicalPageRoute(
                                  builder: (context) => PatientDetailPage(patient: patient),
                                ),
                              );
                            },
                          ),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // 添加患者
        },
        icon: Icon(Icons.add),
        label: Text('新增患者'),
        backgroundColor: MedicalColors.themePrimary,
      ),
    );
  }
}

class Patient {
  final String id;
  final String name;
  final String sex;
  final int age;
  final String phone;
  final int triageLevel;
  final DateTime createTime;
  
  Patient({
    required this.id,
    required this.name,
    required this.sex,
    required this.age,
    required this.phone,
    required this.triageLevel,
    required this.createTime,
  });
}
```

### 患者详情页面

```dart
class PatientDetailPage extends StatefulWidget {
  final Patient patient;
  
  const PatientDetailPage({
    Key? key,
    required this.patient,
  }) : super(key: key);
  
  @override
  State<PatientDetailPage> createState() => _PatientDetailPageState();
}

class _PatientDetailPageState extends State<PatientDetailPage> {
  int _selectedTabIndex = 0;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // 头部卡片
          MedicalCard(
            useGradient: true,
            margin: EdgeInsets.zero,
            padding: EdgeInsets.fromLTRB(
              MedicalSpacing.lg,
              MediaQuery.of(context).padding.top + MedicalSpacing.md,
              MedicalSpacing.lg,
              MedicalSpacing.lg,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Spacer(),
                    IconButton(
                      icon: Icon(Icons.edit, color: Colors.white),
                      onPressed: () {
                        // 编辑患者信息
                      },
                    ),
                  ],
                ),
                SizedBox(height: MedicalSpacing.md),
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.white.withOpacity(0.3),
                  child: Text(
                    widget.patient.name[0],
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: MedicalSpacing.md),
                Text(
                  widget.patient.name,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: MedicalSpacing.xs),
                Text(
                  '${MedicalMappings.getSexText(widget.patient.sex)} | ${widget.patient.age}岁',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white.withOpacity(0.85),
                  ),
                ),
                SizedBox(height: MedicalSpacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    StatusTag(
                      text: MedicalMappings.getTriageLevelText(widget.patient.triageLevel),
                      backgroundColor: MedicalMappings.getTriageLevelColor(widget.patient.triageLevel),
                    ),
                    SizedBox(width: MedicalSpacing.sm),
                    StatusTag(
                      text: MedicalMappings.getTriageLevelDesc(widget.patient.triageLevel),
                      backgroundColor: Colors.white.withOpacity(0.3),
                    ),
                  ],
                ),
              ],
            ),
          ),
          // Tab 栏
          MedicalTabBar(
            tabs: [
              MedicalTab(label: '基本信息', icon: Icons.person),
              MedicalTab(label: '生命体征', icon: Icons.favorite),
              MedicalTab(label: '诊疗记录', icon: Icons.medical_services),
              MedicalTab(label: '时间轴', icon: Icons.timeline),
            ],
            currentIndex: _selectedTabIndex,
            onTap: (index) {
              setState(() => _selectedTabIndex = index);
            },
          ),
          // 内容区域
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.all(MedicalSpacing.md),
              child: _buildTabContent(),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildTabContent() {
    switch (_selectedTabIndex) {
      case 0:
        return _buildBasicInfo();
      case 1:
        return _buildVitalSigns();
      case 2:
        return _buildMedicalRecords();
      case 3:
        return _buildTimeline();
      default:
        return SizedBox();
    }
  }
  
  Widget _buildBasicInfo() {
    return MedicalCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '基本信息',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: MedicalSpacing.md),
          InfoRow(
            label: '姓名',
            value: widget.patient.name,
            icon: Icons.person,
          ),
          InfoRow(
            label: '性别',
            value: MedicalMappings.getSexText(widget.patient.sex),
            icon: Icons.wc,
          ),
          InfoRow(
            label: '年龄',
            value: '${widget.patient.age}岁',
            icon: Icons.cake,
          ),
          InfoRow(
            label: '联系电话',
            value: widget.patient.phone,
            icon: Icons.phone,
            onTap: () {
              // 拨打电话
            },
          ),
          InfoRow(
            label: '创建时间',
            value: DateTimeUtils.formatDateTime(widget.patient.createTime),
            icon: Icons.access_time,
          ),
        ],
      ),
    );
  }
  
  Widget _buildVitalSigns() {
    return Column(
      children: [
        MedicalCard(
          child: Text('生命体征内容'),
        ),
      ],
    );
  }
  
  Widget _buildMedicalRecords() {
    return Column(
      children: [
        MedicalCard(
          child: Text('诊疗记录内容'),
        ),
      ],
    );
  }
  
  Widget _buildTimeline() {
    return MedicalTimeline(
      items: [
        TimelineItem(
          time: '2024-01-15 10:30',
          type: '接警',
          detail: '接到120急救电话',
          status: TimelineStatus.completed,
          icon: Icons.phone,
        ),
        TimelineItem(
          time: '2024-01-15 10:35',
          type: '派车',
          detail: '派遣救护车前往现场',
          status: TimelineStatus.completed,
          icon: Icons.local_shipping,
        ),
        TimelineItem(
          time: '2024-01-15 10:50',
          type: '到达现场',
          detail: '救护车到达事发地点',
          status: TimelineStatus.current,
          icon: Icons.location_on,
        ),
        TimelineItem(
          time: '未开始',
          type: '患者上车',
          detail: '等待执行',
          status: TimelineStatus.pending,
          icon: Icons.airline_seat_recline_normal,
        ),
      ],
    );
  }
}
```


## 开发检查清单

### 设计规范检查

- [ ] 使用医疗蓝色系主题（#0085FF）
- [ ] 没有使用白底紫渐变
- [ ] 使用主题系统管理颜色（MedicalColors）
- [ ] 支持亮色/暗色主题切换
- [ ] 使用统一的间距系统（MedicalSpacing）
- [ ] 使用统一的圆角系统（MedicalRadius）
- [ ] 使用统一的阴影系统（MedicalShadows）

### 组件使用检查

- [ ] 使用 MedicalCard 而非原生 Card
- [ ] 使用 StatusTag 显示状态信息
- [ ] 使用 InfoRow 显示键值对信息
- [ ] 使用 MedicalTabBar 而非原生 TabBar
- [ ] 使用 MedicalListItem 显示列表项
- [ ] 使用 MedicalTimeline 显示时间轴

### 平板适配检查

- [ ] 使用响应式布局（ResponsiveGrid）
- [ ] 支持横屏和竖屏模式
- [ ] 充分利用大屏空间（主从布局/侧边栏布局）
- [ ] 支持悬停效果（HoverCard）
- [ ] 支持键盘快捷键
- [ ] 触摸目标足够大（≥44dp）

### 动画和交互检查

- [ ] 使用 AnimatedCard 实现卡片滑入动画
- [ ] 使用 MedicalPageRoute 实现页面过渡
- [ ] 使用 SkeletonLoader 显示加载状态
- [ ] 使用 HoverCard 实现悬停效果
- [ ] 动画时长合理（200-500ms）
- [ ] 使用合适的缓动曲线（Curves.easeOutCubic）

### 数据映射检查

- [ ] 使用 MedicalMappings 进行状态映射
- [ ] 使用 DateTimeUtils 格式化日期时间
- [ ] 使用 ResponsiveUtils 判断设备类型
- [ ] 颜色映射使用主题系统

### 性能优化检查

- [ ] 列表使用 ListView.builder
- [ ] 图片使用缓存
- [ ] 避免不必要的 setState
- [ ] 使用 const 构造函数
- [ ] 及时释放资源（dispose）

### 可访问性检查

- [ ] 颜色对比度 ≥ 4.5:1
- [ ] 提供语义化标签（Semantics）
- [ ] 支持屏幕阅读器
- [ ] 支持键盘导航
- [ ] 触摸目标足够大

## 常见问题

### Q1: 如何在 Flutter 中实现类似 UniApp 的 rpx 单位？

A: Flutter 使用逻辑像素（dp），会自动适配不同屏幕密度。如果需要响应式尺寸，可以使用 MediaQuery：

```dart
double rpx(BuildContext context, double value) {
  final width = MediaQuery.of(context).size.width;
  return (value / 750) * width;
}

// 使用
Container(
  width: rpx(context, 200),
  height: rpx(context, 100),
)
```

### Q2: 如何实现渐变背景？

A: 使用 BoxDecoration 的 gradient 属性：

```dart
Container(
  decoration: BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        MedicalColors.themePrimary,
        MedicalColors.cardBgLight,
      ],
    ),
  ),
)
```

### Q3: 如何实现暗色模式切换？

A: 使用 ThemeMode 和 MaterialApp：

```dart
class MyApp extends StatefulWidget {
  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;
  
  void toggleTheme() {
    setState(() {
      _themeMode = _themeMode == ThemeMode.light 
          ? ThemeMode.dark 
          : ThemeMode.light;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: MedicalTheme.lightTheme,
      darkTheme: MedicalTheme.darkTheme,
      themeMode: _themeMode,
      home: HomePage(),
    );
  }
}
```

### Q4: 如何实现平板端的主从布局？

A: 使用 MasterDetailLayout 组件或自定义 Row 布局：

```dart
Row(
  children: [
    // 主视图（列表）
    Container(
      width: 400,
      child: PatientListView(),
    ),
    // 详情视图
    Expanded(
      child: PatientDetailView(),
    ),
  ],
)
```

### Q5: 如何优化大列表性能？

A: 使用 ListView.builder 和分页加载：

```dart
ListView.builder(
  itemCount: items.length,
  itemBuilder: (context, index) {
    // 检测是否滚动到底部
    if (index == items.length - 1) {
      _loadMore();
    }
    return ListItem(item: items[index]);
  },
)
```

## 推荐资源

### Flutter 官方文档
- [Flutter 官方文档](https://flutter.dev/docs)
- [Material Design 3](https://m3.material.io/)
- [Flutter 布局指南](https://flutter.dev/docs/development/ui/layout)

### 第三方库推荐
- **状态管理**: Provider, Riverpod, Bloc
- **网络请求**: Dio, http
- **本地存储**: SharedPreferences, Hive
- **图表**: fl_chart
- **图片**: cached_network_image
- **日期时间**: intl

### 设计参考
- [Material Design Guidelines](https://material.io/design)
- [Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)
- [医疗 UI 设计规范](https://www.nngroup.com/articles/medical-usability/)

## 总结

本文档基于现有 UniApp 医疗应用的设计系统，为 Flutter 平板端开发提供了完整的 UI 实现指南。核心要点：

1. **医疗专业性优先**：使用医疗蓝色系主题，避免花哨设计
2. **平板端适配**：充分利用大屏空间，支持多种布局模式
3. **组件化开发**：使用统一的组件库，保持设计一致性
4. **主题系统**：使用主题管理颜色，支持亮色/暗色模式
5. **动画和交互**：提供流畅的用户体验
6. **性能优化**：使用最佳实践，确保应用流畅运行

遵循本文档的规范，可以快速开发出专业、美观、易用的医疗平板应用。
