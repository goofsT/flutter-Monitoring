import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../../providers/theme_provider.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/cards/medical_card.dart';
import '../../theme/app_color.dart';

class MePage extends StatelessWidget {
  const MePage({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: CustomAppBar(
        title: AppBarTitleWithIcon(
          icon: Icons.person,
          title: '我的',
          iconColor: Colors.white,
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            // 用户信息头部 - 使用医疗卡片渐变
            MedicalCard(
              useGradient: true,
              margin: const EdgeInsets.all(MedicalSpacing.md),
              padding: const EdgeInsets.all(MedicalSpacing.lg),
              child: Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.3),
                      borderRadius: BorderRadius.circular(MedicalRadius.lg),
                    ),
                    child: SvgPicture.asset(
                      'lib/assets/icons/docter.svg',
                      width: 36,
                      height: 36,
                      
                    ),
                  ),
                  const SizedBox(width: MedicalSpacing.md),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '医生用户',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          '急诊科 | 主治医师',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // 菜单列表
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: MedicalSpacing.md,
                  vertical: MedicalSpacing.sm,
                ),
                children: [
                  _buildMenuSection(
                    context,
                    title: '功能管理',
                    items: [
                      _MenuItem(
                        icon: Icons.medical_information,
                        title: '患者管理',
                        iconColor: MedicalColors.themePrimary,
                        onTap: () => context.push('/me/patient-manage'),
                      ),
                      _MenuItem(
                        icon: Icons.analytics,
                        title: '数据统计',
                        iconColor: MedicalColors.colorInfo,
                        onTap: () {
                          // TODO: 跳转到数据统计页面
                        },
                      ),
                      _MenuItem(
                        icon: Icons.settings,
                        title: '系统设置',
                        iconColor: MedicalColors.textColorSecondary,
                        onTap: () {
                          // TODO: 跳转到设置页面
                        },
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: MedicalSpacing.md),
                  
                  _buildMenuSection(
                    context,
                    title: '偏好设置',
                    items: [
                      _MenuItem(
                        icon: Icons.brightness_6,
                        title: '深色模式',
                        iconColor: isDark 
                            ? MedicalColorsDark.colorWarning 
                            : MedicalColors.colorWarning,
                        trailing: Switch(
                          value: themeProvider.isDark,
                          onChanged: (value) {
                            themeProvider.toggleTheme();
                          },
                          activeTrackColor: MedicalColors.themePrimary,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: MedicalSpacing.md),
                  
                  _buildMenuSection(
                    context,
                    title: '其他',
                    items: [
                      _MenuItem(
                        icon: Icons.info_outline,
                        title: '关于',
                        iconColor: MedicalColors.colorInfo,
                        onTap: () {
                          showAboutDialog(
                            context: context,
                            applicationName: '急诊系统',
                            applicationVersion: '1.0.0',
                            applicationLegalese: '© 2024 急诊系统',
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 底部退出按钮
            Padding(
              padding: const EdgeInsets.all(MedicalSpacing.md),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    context.go('/login');
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: MedicalColors.colorError,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(MedicalRadius.md),
                    ),
                  ),
                  child: const Text(
                    '退出登录',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuSection(
    BuildContext context, {
    required String title,
    required List<_MenuItem> items,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return MedicalCard(
      padding: const EdgeInsets.symmetric(vertical: MedicalSpacing.sm),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: MedicalSpacing.md,
              vertical: MedicalSpacing.sm,
            ),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isDark 
                    ? MedicalColorsDark.textColorSecondary 
                    : MedicalColors.textColorSecondary,
              ),
            ),
          ),
          ...items.map((item) => _buildMenuItem(context, item)),
        ],
      ),
    );
  }

  Widget _buildMenuItem(BuildContext context, _MenuItem item) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    
    return InkWell(
      onTap: item.onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: MedicalSpacing.md,
          vertical: MedicalSpacing.md,
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: item.iconColor.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(MedicalRadius.md),
              ),
              child: Icon(
                item.icon,
                size: 20,
                color: item.iconColor,
              ),
            ),
            const SizedBox(width: MedicalSpacing.md),
            Expanded(
              child: Text(
                item.title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: isDark 
                      ? MedicalColorsDark.textColor 
                      : MedicalColors.textColor,
                ),
              ),
            ),
            if (item.trailing != null)
              item.trailing!
            else
              Icon(
                Icons.chevron_right,
                size: 20,
                color: isDark 
                    ? MedicalColorsDark.textColorTertiary 
                    : MedicalColors.textColorTertiary,
              ),
          ],
        ),
      ),
    );
  }
}

class _MenuItem {
  final IconData icon;
  final String title;
  final Color iconColor;
  final VoidCallback? onTap;
  final Widget? trailing;

  _MenuItem({
    required this.icon,
    required this.title,
    required this.iconColor,
    this.onTap,
    this.trailing,
  });
}
