import 'package:go_router/go_router.dart';
import '../pages/green/green_page.dart';
import '../pages/mdt/mdt_page.dart';
import '../pages/mdt/mdt_detail_page.dart';
import '../pages/me/me_page.dart';
import '../pages/me/patient_manage_page.dart';
import '../pages/patient/patient_detail_page.dart';
import '../pages/patient/patient_timeline_page.dart';
import '../pages/login/login_page.dart';
import '../widgets/layout/main_scaffold.dart';
import '../pages/preHospital/pre_hospital_page.dart';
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
        
        // MDT页面
        GoRoute(
          path: '/mdt',
          builder: (context, state) => const MdtPage(),
        ),
        
        // 我的页面
        GoRoute(
          path: '/me',
          builder: (context, state) => const MePage(),
        ),
      ],
    ),
    
    // MDT详情页
    GoRoute(
      path: '/mdt/detail/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        return MdtDetailPage(id: id);
      },
    ),
    
    // 患者详情页
    GoRoute(
      path: '/patient/detail/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        return PatientDetailPage(id: id);
      },
    ),
    
    // 患者时间轴页
    GoRoute(
      path: '/patient/timeline/:id',
      builder: (context, state) {
        final id = state.pathParameters['id'] ?? '';
        return PatientTimelinePage(patientId: id);
      },
    ),
    
    // 患者管理页
    GoRoute(
      path: '/me/patient-manage',
      builder: (context, state) => const PatientManagePage(),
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
