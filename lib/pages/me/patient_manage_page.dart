import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PatientManagePage extends StatefulWidget {
  const PatientManagePage({super.key});

  @override
  State<PatientManagePage> createState() => _PatientManagePageState();
}

class _PatientManagePageState extends State<PatientManagePage> {
  String _selectedFilter = '全部';
  
  final List<String> _filters = ['全部', '卒中', '胸痛', '创伤', '急腹症'];
  
  final List<Map<String, dynamic>> _patients = [
    {
      'id': '1',
      'name': '王勇',
      'gender': '男',
      'age': 32,
      'diagnosis': '短暂性脑缺血发作待查',
      'status': '卒中',
      'date': '2024-12-03',
    },
    {
      'id': '2',
      'name': '李强',
      'gender': '男',
      'age': 45,
      'diagnosis': '疑似ACS',
      'status': '胸痛',
      'date': '2024-12-03',
    },
    {
      'id': '3',
      'name': '张敏',
      'gender': '女',
      'age': 28,
      'diagnosis': '多发性外伤',
      'status': '创伤',
      'date': '2024-12-02',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('患者管理'),
      ),
      body: Column(
        children: [
          // 筛选器
          Container(
            padding: const EdgeInsets.all(16),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: _filters.map((filter) {
                  final isSelected = _selectedFilter == filter;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: FilterChip(
                      label: Text(filter),
                      selected: isSelected,
                      onSelected: (selected) {
                        setState(() {
                          _selectedFilter = filter;
                        });
                      },
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          
          // 患者列表
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _patients.length,
              itemBuilder: (context, index) {
                final patient = _patients[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    onTap: () {
                      context.push('/patient/detail/${patient['id']}');
                    },
                    leading: CircleAvatar(
                      backgroundColor: Theme.of(context).colorScheme.primary,
                      child: Text(
                        patient['name'][0],
                        style: const TextStyle(color: Colors.white),
                      ),
                    ),
                    title: Row(
                      children: [
                        Text(patient['name']),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: _getStatusColor(patient['status']),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            patient['status'],
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 4),
                        Text('${patient['gender']} | ${patient['age']}岁'),
                        Text(patient['diagnosis']),
                        Text(patient['date']),
                      ],
                    ),
                    isThreeLine: true,
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
  
  Color _getStatusColor(String status) {
    switch (status) {
      case '卒中':
        return const Color(0xFFEF4444);
      case '胸痛':
        return const Color(0xFFF59E0B);
      case '创伤':
        return const Color(0xFF8B5CF6);
      case '急腹症':
        return const Color(0xFF06B6D4);
      default:
        return const Color(0xFFA182F9);
    }
  }
}
