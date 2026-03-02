import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../models/vital_signs_model.dart';
import '../cards/vital_sign_card.dart';

/// 生命体征区域组件
/// 显示心率、血压、呼吸、血氧、体温等指标
class VitalSignsSection extends StatelessWidget {
  final VitalSignsModel vitalSigns;

  const VitalSignsSection({
    super.key,
    required this.vitalSigns,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionHeader(context),
        const SizedBox(height: 12),
        _buildVitalSignsGrid(),
      ],
    );
  }

  Widget _buildSectionHeader(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          '生命体征',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        Text(
          DateFormat('HH:mm:ss').format(vitalSigns.timestamp),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context)
                    .textTheme
                    .bodySmall
                    ?.color
                    ?.withOpacity(0.6),
              ),
        ),
      ],
    );
  }

  Widget _buildVitalSignsGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      mainAxisSpacing: 12,
      crossAxisSpacing: 12,
      childAspectRatio: 1.5,
      children: [
        VitalSignCard(
          label: '心率',
          value: vitalSigns.heartRate.toString(),
          unit: 'bpm',
          icon: Icons.favorite,
          color: const Color(0xFFEF4444),
        ),
        VitalSignCard(
          label: '血压',
          value: '${vitalSigns.systolicBP}/${vitalSigns.diastolicBP}',
          unit: 'mmHg',
          icon: Icons.bloodtype,
          color: const Color(0xFF8B5CF6),
        ),
        VitalSignCard(
          label: '呼吸',
          value: vitalSigns.respiratoryRate.toString(),
          unit: '/min',
          icon: Icons.air,
          color: const Color(0xFF06B6D4),
        ),
        VitalSignCard(
          label: '血氧',
          value: vitalSigns.spo2.toString(),
          unit: '%',
          icon: Icons.water_drop,
          color: const Color(0xFF3B82F6),
        ),
        VitalSignCard(
          label: '体温',
          value: vitalSigns.temperature.toStringAsFixed(1),
          unit: '°C',
          icon: Icons.thermostat,
          color: const Color(0xFFF59E0B),
        ),
      ],
    );
  }
}
