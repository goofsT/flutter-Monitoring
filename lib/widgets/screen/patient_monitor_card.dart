import 'package:flutter/material.dart';
import '../../models/patient_model.dart';
import '../../models/vital_signs_model.dart';
import '../../models/waveform_data_model.dart';
import 'vital_display.dart';
import 'waveform_display.dart';

/// 单个患者监控卡片
/// 显示患者基本信息、生命体征和波形数据
class PatientMonitorCard extends StatelessWidget {
  final PatientModel patient;
  final VitalSignsModel vitalSigns;
  final WaveformDataModel waveformData;
  final String bedNumber;

  const PatientMonitorCard({
    super.key,
    required this.patient,
    required this.vitalSigns,
    required this.waveformData,
    required this.bedNumber,
  });

  Color _getStatusColor(String statusText) {
    switch (statusText) {
      case '卒中':
        return const Color(0xFFEF4444);
      case '胸痛':
        return const Color(0xFFF59E0B);
      case '创伤':
        return const Color(0xFF8B5CF6);
      case '急腹症':
        return const Color(0xFF06B6D4);
      case '呼吸困难':
        return const Color(0xFF10B981);
      default:
        return const Color(0xFFA182F9);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: Theme.of(context).dividerColor.withValues(alpha: 0.2),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 患者信息头部
          _buildPatientHeader(context),
          const Divider(height: 1),
          // 生命体征和波形
          Expanded(
            child: Row(
              children: [
                // 左侧：生命体征数据
                SizedBox(
                  width: 140,
                  child: VitalDisplay(vitalSigns: vitalSigns),
                ),
                // 右侧：波形图
                Expanded(
                  child: WaveformDisplay(waveformData: waveformData),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPatientHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(8),
          topRight: Radius.circular(8),
        ),
      ),
      child: Row(
        children: [
          // 床位号
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              bedNumber,
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 12),
          // 患者姓名
          Text(
            patient.name,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(width: 8),
          // 性别年龄
          Text(
            '${patient.gender} ${patient.age}岁',
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).textTheme.bodySmall?.color,
            ),
          ),
          const Spacer(),
          // 状态标签
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: _getStatusColor(patient.statusText),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              patient.statusText,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
