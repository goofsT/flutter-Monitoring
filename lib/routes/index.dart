import 'package:go_router/go_router.dart';
import '../pages/screen/screen_page.dart';
import '../pages/me/me_page.dart';
import '../pages/login/login_page.dart';
import '../widgets/layout/main_scaffold.dart';
import '../pages/patient/patient_list.dart';
import '../pages/monitoring/monitoring_page.dart';

final GoRouter router = GoRouter(
  initialLocation: '/preHospital',
  routes: [
    // 登录页
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
    
    // 主框架（带底部导航）
    ShellRoute(
      builder: (context, state, child) {
        return MainScaffold(child: child);
      },
      routes: [
        // 绿道页面
        GoRoute(
          path: '/preHospital',
          builder: (context, state) => const PreHospitalPage(),
        ),
        GoRoute(
          path: '/green',
          builder: (context, state) => const GreenPage(),
        ),
        // 我的页面
        GoRoute(
          path: '/me',
          builder: (context, state) => const MePage(),
        ),
      ],
    ),

    // 患者监护页
    GoRoute(
      path: '/monitoring/:patientId',
      builder: (context, state) {
        final patientId = state.pathParameters['patientId'] ?? '';
        return MonitoringPage(patientId: patientId);
      },
    ),
  ],
);
