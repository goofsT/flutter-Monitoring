import 'package:flutter/material.dart';
import '../../models/waveform_data_model.dart';
import 'mini_waveform_chart.dart';

/// 波形显示组件
/// 垂直排列显示ECG、SpO₂、PLETH波形
class WaveformDisplay extends StatelessWidget {
  final WaveformDataModel waveformData;

  const WaveformDisplay({
    super.key,
    required this.waveformData,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          Expanded(
            flex: 2,
            child: _buildWaveformRow(
              context,
              label: 'ECG',
              data: waveformData.ecgData,
              color: const Color(0xFF10B981),
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: _buildWaveformRow(
              context,
              label: 'PLETH',
              data: waveformData.spo2Data,
              color: const Color(0xFF3B82F6),
            ),
          ),
          const SizedBox(height: 4),
          Expanded(
            child: _buildWaveformRow(
              context,
              label: 'PLETH',
              data: waveformData.respData,
              color: const Color(0xFFF59E0B),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWaveformRow(
    BuildContext context, {
    required String label,
    required List<double> data,
    required Color color,
  }) {
    return Row(
      children: [
        // 标签
        SizedBox(
          width: 50,
          child: Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: Theme.of(context).textTheme.bodySmall?.color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        // 波形图
        Expanded(
          child: MiniWaveformChart(
            data: data,
            color: color,
          ),
        ),
      ],
    );
  }
}
