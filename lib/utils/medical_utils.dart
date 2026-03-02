import 'package:flutter/material.dart';
import '../theme/app_color.dart';

/// 医疗应用工具类
class MedicalUtils {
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
  
  // 日期时间格式化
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

/// 响应式工具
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
