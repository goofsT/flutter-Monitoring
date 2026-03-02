import 'package:flutter/material.dart';

/// 可复用的自定义 AppBar
/// 支持自定义左中右内容和底部内容
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// 左侧内容（通常是返回按钮）
  final Widget? leading;
  
  /// 中间标题内容
  final Widget? title;
  
  /// 右侧操作按钮列表
  final List<Widget>? actions;
  
  /// 底部内容
  final PreferredSizeWidget? bottom;
  
  /// AppBar 背景色
  final Color? backgroundColor;
  
  /// 是否自动添加返回按钮
  final bool automaticallyImplyLeading;

  const CustomAppBar({
    super.key,
    this.leading,
    this.title,
    this.actions,
    this.bottom,
    this.backgroundColor,
    this.automaticallyImplyLeading = true,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: leading,
      automaticallyImplyLeading: automaticallyImplyLeading,
      title: title,
      actions: actions,
      bottom: bottom,
      backgroundColor: backgroundColor,
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(
    kToolbarHeight + (bottom?.preferredSize.height ?? 0),
  );
}

/// 带图标的标题组件
class AppBarTitleWithIcon extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color? iconColor;
  final double? iconSize;
  final double? titleFontSize;
  final FontWeight? titleFontWeight;

  const AppBarTitleWithIcon({
    super.key,
    required this.icon,
    required this.title,
    this.iconColor,
    this.iconSize = 20,
    this.titleFontSize = 14,
    this.titleFontWeight,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: iconColor, size: iconSize),
          const SizedBox(width: 8),
          Text(
            title,
            style: TextStyle(
              fontSize: titleFontSize,
              fontWeight: titleFontWeight,
            ),
          ),
        ],
      );
  }
}
