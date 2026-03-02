import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../models/patient_model.dart';
import '../../providers/theme_provider.dart';
import 'package:provider/provider.dart';
import '../../widgets/common/custom_app_bar.dart';

class GreenPage extends StatefulWidget {
  const GreenPage({super.key});

  @override
  State<GreenPage> createState() => _GreenPageState();
}

class _GreenPageState extends State<GreenPage> {
  String _activeTab = 'in';
  String _currentTime = '';

  final List<PatientModel> _patients = [
    PatientModel(
      id: '1',
      name: '王勇',
      gender: '男',
      age: 32,
      status: 'ongoing',
      statusText: '卒中',
      registerNo: 'A20230712001',
      diagnosis: '短暂性脑缺血发作待查',
      registerTime: '2023-07-12 18:21',
    ),
    PatientModel(
      id: '2',
      name: '李强',
      gender: '男',
      age: 45,
      status: 'ongoing',
      statusText: '胸痛',
      registerNo: 'A20230712002',
      diagnosis: '疑似ACS',
      registerTime: '2023-07-12 18:09',
    ),
    PatientModel(
      id: '3',
      name: '张敏',
      gender: '女',
      age: 28,
      status: 'ongoing',
      statusText: '创伤',
      registerNo: 'A20230712003',
      diagnosis: '多发性外伤',
      registerTime: '2023-07-12 17:45',
    ),
    PatientModel(
      id: '4',
      name: '刘华',
      gender: '男',
      age: 55,
      status: 'ongoing',
      statusText: '急腹症',
      registerNo: 'A20230712004',
      diagnosis: '急性阑尾炎疑似',
      registerTime: '2023-07-12 17:30',
    ),
    PatientModel(
      id: '5',
      name: '陈丽',
      gender: '女',
      age: 38,
      status: 'ongoing',
      statusText: '呼吸困难',
      registerNo: 'A20230712005',
      diagnosis: '急性呼吸衰竭',
      registerTime: '2023-07-12 17:15',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _updateTime();
  }

  void _updateTime() {
    setState(() {
      final now = DateTime.now();
      _currentTime = DateFormat('MM-dd HH:mm').format(now);
    });
  }

  Color _getStatusColor(String statusText) {
    switch (statusText) {
      case '卒中':
        return const Color(0xFFEF4444); // 红色
      case '胸痛':
        return const Color(0xFFF59E0B); // 橙色
      case '创伤':
        return const Color(0xFF8B5CF6); // 紫色
      case '急腹症':
        return const Color(0xFF06B6D4); // 青色
      case '呼吸困难':
        return const Color(0xFF10B981); // 绿色
      case '昏迷':
        return const Color(0xFF6B7280); // 灰色
      default:
        return const Color(0xFFA182F9); // 默认紫色
    }
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: CustomAppBar(
        title: AppBarTitleWithIcon(
          icon: Icons.medical_services,
          title: '急症信息系统',
          iconColor: Colors.orange[400],
        ),
        actions: [
          // 入径/出径下拉选择
          PopupMenuButton<String>(
            
            initialValue: _activeTab,
            onSelected: (value) {
              setState(() {
                _activeTab = value;
              });
            },
            icon: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  _activeTab == 'in' ? '入径患者' : '出径患者',
                  style: const TextStyle(fontSize: 14,color: Colors.white),
                ),
                const SizedBox(width: 4),
                const Icon(Icons.arrow_drop_down, size: 20),
              ],
            ),
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'in',
                child: Row(
                  children: [
                    const Text('入径患者'),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        '27',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'out',
                child: Row(
                  children: [
                    const Text('出径患者'),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        '4',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          // 主题切换按钮
          // IconButton(
          //   icon: Icon(
          //     themeProvider.isDark ? Icons.light_mode : Icons.dark_mode,
          //   ),
          //   onPressed: () => themeProvider.toggleTheme(),
          // ),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        itemCount: _patients.length,
        itemBuilder: (context, index) {
          final patient = _patients[index];
          return _buildPatientCard(patient);
        },
      ),
      floatingActionButton: FloatingActionButton(
        mini:true,
        onPressed: () {
          
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildPatientCard(PatientModel patient) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        onTap: () {
          context.push('/patient/detail/${patient.id}');
        },
        borderRadius: BorderRadius.circular(15),
        child: Padding(
          padding: const EdgeInsets.all(5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  // 患者头像
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Theme.of(context).colorScheme.primary,
                          Theme.of(context).colorScheme.secondary,
                        ],
                      ),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: Theme.of(
                            context,
                          ).colorScheme.primary.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Icon(
                      Icons.person,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          patient.name,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        Text(
                          '${patient.gender} / ${patient.age}岁',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  // 状态标签
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          _getStatusColor(patient.statusText),
                          _getStatusColor(patient.statusText).withOpacity(0.8),
                        ],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: _getStatusColor(
                            patient.statusText,
                          ).withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Text(
                      patient.statusText,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _buildInfoRow(Icons.badge, '挂号: ${patient.registerNo}'),
              const SizedBox(height: 6),
              _buildInfoRow(
                Icons.medical_information,
                '状态: ${patient.diagnosis}',
              ),
              const SizedBox(height: 6),
              _buildInfoRow(Icons.access_time, '登记时间: ${patient.registerTime}'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String text) {
    return Row(
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Icon(
            icon,
            size: 14,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(text, style: Theme.of(context).textTheme.bodySmall),
        ),
      ],
    );
  }
}
