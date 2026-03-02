import 'package:flutter/material.dart';
import '../../theme/app_color.dart';

enum TagSize { small, medium, large }

/// 状态标签组件
/// 用于显示各种状态信息，支持自定义颜色和大小
class StatusTag extends StatelessWidget {
  final String text;
  final Color? backgroundColor;
  final Color? textColor;
  final TagSize size;
  final IconData? icon;
  
  const StatusTag({
    super.key,
    required this.text,
    this.backgroundColor,
    this.textColor,
    this.size = TagSize.medium,
    this.icon,
  });
  
  @override
  Widget build(BuildContext context) {
    double fontSize;
    EdgeInsets padding;
    double borderRadius;
    
    switch (size) {
      case TagSize.small:
        fontSize = 11;
        padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 2);
        borderRadius = MedicalRadius.sm;
        break;
      case TagSize.medium:
        fontSize = 12;
        padding = const EdgeInsets.symmetric(horizontal: 10, vertical: 4);
        borderRadius = MedicalRadius.md;
        break;
      case TagSize.large:
        fontSize = 14;
        padding = const EdgeInsets.symmetric(horizontal: 14, vertical: 6);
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
            const SizedBox(width: 4),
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
