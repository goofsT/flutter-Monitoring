import 'package:flutter/material.dart';
import '../../models/patient_model.dart';
import '../../models/vital_signs_model.dart';
import '../../models/waveform_data_model.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/monitoring/index.dart';

class MonitoringPage extends StatefulWidget {
  final String patientId;

  const MonitoringPage({
    super.key,
    required this.patientId,
  });

  @override
  State<MonitoringPage> createState() => _MonitoringPageState();
}

class _MonitoringPageState extends State<MonitoringPage> {
  late VitalSignsModel _vitalSigns;
  late WaveformDataModel _waveformData;
  late PatientModel _patient;

  @override
  void initState() {
    super.initState();
    _loadMockData();
  }

  void _loadMockData() {
    _vitalSigns = VitalSignsModel.mock();
    _waveformData = WaveformDataModel.mock();
    _patient = PatientModel(
      id: widget.patientId,
      name: '王勇',
      gender: '男',
      age: 32,
      status: 'ongoing',
      statusText: '卒中',
      registerNo: 'A20230712001',
      diagnosis: '短暂性脑缺血发作待查',
      registerTime: '2023-07-12 18:21',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: AppBarTitleWithIcon(
          icon: Icons.monitor_heart,
          iconSize: 28,
          title: '患者监护',
          titleFontSize: 18,
          iconColor: Colors.white,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PatientInfoHeader(patient: _patient),
            const SizedBox(height: 20),
            WaveformSection(waveformData: _waveformData),
            const SizedBox(height: 20),
            VitalSignsSection(vitalSigns: _vitalSigns),
          ],
        ),
      ),
    );
  }
}
