import 'package:flutter/material.dart';

/// 医疗应用颜色系统 - 浅色模式
class MedicalColors {
  // ========== 主题色系统 ==========
  static const Color themePrimary = Color(0xFF0085FF);
  static const Color themePrimaryLight = Color(0xFFA6E4FF);
  static const Color themePrimaryDark = Color(0xFF0066CC);
  static const Color themePrimaryLighter = Color(0xFFE0F4FF);
  static const Color themePrimaryLightest = Color(0xFFF0F9FF);
  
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

/// 医疗应用颜色系统 - 暗色模式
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

/// 间距系统
class MedicalSpacing {
  static const double xs = 4.0;
  static const double sm = 8.0;
  static const double md = 16.0;
  static const double lg = 24.0;
  static const double xl = 32.0;
  static const double xxl = 48.0;
}

/// 圆角系统（减少圆角使用）
class MedicalRadius {
  static const double none = 0.0;
  static const double sm = 4.0;
  static const double md = 6.0;
  static const double lg = 8.0;
  static const double xl = 12.0;
  static const double circle = 999.0;
}

/// 阴影系统
class MedicalShadows {
  static List<BoxShadow> sm = [
    BoxShadow(
      color: MedicalColors.themePrimary.withValues(alpha: 0.08),
      blurRadius: 4,
      offset: const Offset(0, 1),
    ),
  ];
  
  static List<BoxShadow> md = [
    BoxShadow(
      color: MedicalColors.themePrimary.withValues(alpha: 0.12),
      blurRadius: 8,
      offset: const Offset(0, 2),
    ),
  ];
  
  static List<BoxShadow> lg = [
    BoxShadow(
      color: MedicalColors.themePrimary.withValues(alpha: 0.16),
      blurRadius: 16,
      offset: const Offset(0, 4),
    ),
  ];
  
  static List<BoxShadow> xl = [
    BoxShadow(
      color: MedicalColors.themePrimary.withValues(alpha: 0.2),
      blurRadius: 24,
      offset: const Offset(0, 8),
    ),
  ];
}
