import 'package:flutter/material.dart';
import '../../models/waveform_data_model.dart';
import '../charts/waveform_chart.dart';

/// 生理波形区域组件
/// 显示 ECG、SpO₂、RESP 等波形图表
class WaveformSection extends StatelessWidget {
  final WaveformDataModel waveformData;

  const WaveformSection({
    super.key,
    required this.waveformData,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildSectionTitle(context),
        const SizedBox(height: 12),
        _buildEcgWaveform(),
        const SizedBox(height: 12),
        _buildSpo2Waveform(),
        const SizedBox(height: 12),
        _buildRespWaveform(),
      ],
    );
  }

  Widget _buildSectionTitle(BuildContext context) {
    return Text(
      '生理波形',
      style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
    );
  }

  Widget _buildEcgWaveform() {
    return WaveformChart(
      data: waveformData.ecgData,
      label: 'ECG (心电图)',
      color: const Color(0xFF10B981),
      height: 140,
    );
  }

  Widget _buildSpo2Waveform() {
    return WaveformChart(
      data: waveformData.spo2Data,
      label: 'SpO₂ (血氧)',
      color: const Color(0xFF3B82F6),
      height: 100,
    );
  }

  Widget _buildRespWaveform() {
    return WaveformChart(
      data: waveformData.respData,
      label: 'RESP (呼吸)',
      color: const Color(0xFFF59E0B),
      height: 100,
    );
  }
}
