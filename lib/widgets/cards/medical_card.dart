import 'package:flutter/material.dart';
import '../../theme/app_color.dart';

/// 医疗卡片组件
/// 基于医疗规范设计，支持渐变背景和多种布局
class MedicalCard extends StatelessWidget {
  final Widget? child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final bool useGradient;
  final VoidCallback? onTap;
  final List<BoxShadow>? boxShadow;
  
  const MedicalCard({
    super.key,
    this.child,
    this.padding,
    this.margin,
    this.useGradient = false,
    this.onTap,
    this.boxShadow,
  });
  
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return Container(
      margin: margin ?? const EdgeInsets.only(bottom: MedicalSpacing.md),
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
            padding: padding ?? const EdgeInsets.all(MedicalSpacing.lg),
            child: child,
          ),
        ),
      ),
    );
  }
}
