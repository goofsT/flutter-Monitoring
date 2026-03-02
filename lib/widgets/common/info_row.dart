import 'package:flutter/material.dart';
import '../../theme/app_color.dart';

/// 信息行组件
/// 用于显示键值对信息，常用于详情页面
class InfoRow extends StatelessWidget {
  final String label;
  final String value;
  final IconData? icon;
  final Color? iconColor;
  final Widget? trailing;
  final VoidCallback? onTap;
  
  const InfoRow({
    super.key,
    required this.label,
    required this.value,
    this.icon,
    this.iconColor,
    this.trailing,
    this.onTap,
  });
  
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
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
                  color: (iconColor ?? MedicalColors.themePrimary).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(MedicalRadius.md),
                ),
                child: Icon(
                  icon,
                  size: 18,
                  color: iconColor ?? MedicalColors.themePrimary,
                ),
              ),
              const SizedBox(width: MedicalSpacing.md),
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
              const SizedBox(width: MedicalSpacing.sm),
              trailing!,
            ],
          ],
        ),
      ),
    );
  }
}
