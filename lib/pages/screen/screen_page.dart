import 'package:flutter/material.dart';
import 'dart:async';
import 'package:intl/intl.dart';
import '../../models/patient_model.dart';
import '../../models/vital_signs_model.dart';
import '../../models/waveform_data_model.dart';
import '../../widgets/screen/index.dart';

/// 大屏监控页面
/// 网格布局显示多个患者的实时监控数据
class ScreenPage extends StatefulWidget {
  const ScreenPage({super.key});

  @override
  State<ScreenPage> createState() => _ScreenPageState();
}

class _ScreenPageState extends State<ScreenPage> {
  String _currentTime = '';
  Timer? _timer;

  // 模拟患者数据
  final List<_PatientMonitorData> _monitorData = [
    _PatientMonitorData(
      patient: PatientModel(
        id: '1',
        name: '王勇',
        gender: '男',
        age: 32,
        status: 'ongoing',
        statusText: '卒中',
        registerNo: 'M02',
        diagnosis: '短暂性脑缺血发作待查',
        registerTime: '2023-07-12 18:21',
      ),
      vitalSigns: VitalSignsModel(
        heartRate: 91,
        systolicBP: 106,
        diastolicBP: 47,
        respiratoryRate: 28,
        temperature: 36.5,
        spo2: 100,
        timestamp: DateTime.now(),
      ),
      waveformData: WaveformDataModel.mock(),
      bedNumber: 'M02',
    ),
    _PatientMonitorData(
      patient: PatientModel(
        id: '2',
        name: '李强',
        gender: '男',
        age: 45,
        status: 'ongoing',
        statusText: '胸痛',
        registerNo: 'M04',
        diagnosis: '疑似ACS',
        registerTime: '2023-07-12 18:09',
      ),
      vitalSigns: VitalSignsModel(
        heartRate: 129,
        systolicBP: 110,
        diastolicBP: 63,
        respiratoryRate: 18,
        temperature: 36.8,
        spo2: 100,
        timestamp: DateTime.now(),
      ),
      waveformData: WaveformDataModel.mock(),
      bedNumber: 'M05',
    ),
    _PatientMonitorData(
      patient: PatientModel(
        id: '3',
        name: '张敏',
        gender: '女',
        age: 28,
        status: 'ongoing',
        statusText: '创伤',
        registerNo: 'M06',
        diagnosis: '多发性外伤',
        registerTime: '2023-07-12 17:45',
      ),
      vitalSigns: VitalSignsModel(
        heartRate: 76,
        systolicBP: 90,
        diastolicBP: 36,
        respiratoryRate: 16,
        temperature: 36.3,
        spo2: 96,
        timestamp: DateTime.now(),
      ),
      waveformData: WaveformDataModel.mock(),
      bedNumber: 'M06',
    ),
    _PatientMonitorData(
      patient: PatientModel(
        id: '4',
        name: '刘华',
        gender: '男',
        age: 55,
        status: 'ongoing',
        statusText: '急腹症',
        registerNo: 'M07',
        diagnosis: '急性阑尾炎疑似',
        registerTime: '2023-07-12 17:30',
      ),
      vitalSigns: VitalSignsModel(
        heartRate: 88,
        systolicBP: 117,
        diastolicBP: 67,
        respiratoryRate: 16,
        temperature: 37.2,
        spo2: 100,
        timestamp: DateTime.now(),
      ),
      waveformData: WaveformDataModel.mock(),
      bedNumber: 'M07',
    ),
    _PatientMonitorData(
      patient: PatientModel(
        id: '5',
        name: '陈丽',
        gender: '女',
        age: 38,
        status: 'ongoing',
        statusText: '呼吸困难',
        registerNo: 'M08',
        diagnosis: '急性呼吸衰竭',
        registerTime: '2023-07-12 17:15',
      ),
      vitalSigns: VitalSignsModel(
        heartRate: 90,
        systolicBP: 105,
        diastolicBP: 66,
        respiratoryRate: 24,
        temperature: 36.9,
        spo2: 96,
        timestamp: DateTime.now(),
      ),
      waveformData: WaveformDataModel.mock(),
      bedNumber: 'M08',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _updateTime();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _updateTime());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _updateTime() {
    setState(() {
      final now = DateTime.now();
      _currentTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(now);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Column(
        children: [
          _buildHeader(context),
          Expanded(
            child: _buildMonitorGrid(context),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            Icons.monitor_heart,
            color: Colors.white,
            size: 28,
          ),
          const SizedBox(width: 12),
          Text(
            '急诊监护大屏',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const Spacer(),
          Text(
            _currentTime,
            style: TextStyle(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 16,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonitorGrid(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // 根据屏幕宽度决定列数
        int crossAxisCount = 2;
        if (constraints.maxWidth > 1600) {
          crossAxisCount = 3;
        } else if (constraints.maxWidth > 2400) {
          crossAxisCount = 4;
        }

        return GridView.builder(
          padding: const EdgeInsets.all(8),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            childAspectRatio: 2.2,
            crossAxisSpacing: 8,
            mainAxisSpacing: 8,
          ),
          itemCount: _monitorData.length,
          itemBuilder: (context, index) {
            final data = _monitorData[index];
            return PatientMonitorCard(
              patient: data.patient,
              vitalSigns: data.vitalSigns,
              waveformData: data.waveformData,
              bedNumber: data.bedNumber,
            );
          },
        );
      },
    );
  }
}

/// 患者监控数据模型
class _PatientMonitorData {
  final PatientModel patient;
  final VitalSignsModel vitalSigns;
  final WaveformDataModel waveformData;
  final String bedNumber;

  _PatientMonitorData({
    required this.patient,
    required this.vitalSigns,
    required this.waveformData,
    required this.bedNumber,
  });
}
