import 'package:flutter/material.dart';
import '../../models/vital_signs_model.dart';

/// 生命体征显示组件
/// 垂直排列显示各项生命体征数据
class VitalDisplay extends StatelessWidget {
  final VitalSignsModel vitalSigns;

  const VitalDisplay({
    super.key,
    required this.vitalSigns,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildVitalItem(
            context,
            label: 'HR',
            value: '${vitalSigns.heartRate}',
            unit: 'bpm',
            color: const Color(0xFF10B981),
          ),
          _buildVitalItem(
            context,
            label: 'SpO₂',
            value: '${vitalSigns.spo2}',
            unit: '%',
            color: const Color(0xFF3B82F6),
          ),
          _buildVitalItem(
            context,
            label: 'Resp',
            value: '${vitalSigns.respiratoryRate}',
            unit: 'bpm',
            color: const Color(0xFFF59E0B),
          ),
          _buildVitalItem(
            context,
            label: 'NIBP',
            value: '${vitalSigns.systolicBP}/${vitalSigns.diastolicBP}',
            unit: 'mmHg',
            color: const Color(0xFFEF4444),
            isLarge: true,
          ),
        ],
      ),
    );
  }

  Widget _buildVitalItem(
    BuildContext context, {
    required String label,
    required String value,
    required String unit,
    required Color color,
    bool isLarge = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 标签
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            color: Theme.of(context).textTheme.bodySmall?.color,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 2),
        // 数值
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: isLarge ? 24 : 28,
                fontWeight: FontWeight.bold,
                color: color,
                height: 1,
              ),
            ),
            const SizedBox(width: 4),
            Padding(
              padding: const EdgeInsets.only(bottom: 2),
              child: Text(
                unit,
                style: TextStyle(
                  fontSize: 10,
                  color: Theme.of(context).textTheme.bodySmall?.color,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
