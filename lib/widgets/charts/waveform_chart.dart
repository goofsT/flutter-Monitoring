import 'dart:developer';

import 'package:flutter/material.dart';
import 'dart:math' as math;

class WaveformChart extends StatefulWidget {
  final List<double> data;
  final String label;
  final Color color;
  final double height;

  const WaveformChart({
    super.key,
    required this.data,
    required this.label,
    required this.color,
    this.height = 120,
  });

  @override
  State<WaveformChart> createState() => _WaveformChartState();
}

class _WaveformChartState extends State<WaveformChart>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  double _offset = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _controller.addListener(() {
      setState(() {
        _offset = _controller.value;
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: widget.color.withOpacity(0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: widget.color,
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ClipRect(
              child: CustomPaint(
                painter: WaveformPainter(
                  data: widget.data,
                  color: widget.color,
                  offset: _offset,
                ),
                size: Size.infinite,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class WaveformPainter extends CustomPainter {
  final List<double> data;
  final Color color;
  final double offset;

  WaveformPainter({
    required this.data,
    required this.color,
    required this.offset,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final gridPaint = Paint()
      ..color = color.withOpacity(0.1)
      ..strokeWidth = 1;

    // 裁剪绘制区域
    canvas.clipRect(Rect.fromLTWH(0, 0, size.width, size.height));

    // Draw grid
    for (int i = 0; i <= 5; i++) {
      final y = size.height * i / 5;
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        gridPaint,
      );
    }

    // Draw waveform
    final path = Path();
    final pointCount = data.length;
    final totalWidth = size.width * 2;
    final startX = -totalWidth * offset;

    for (int i = 0; i < pointCount * 2; i++) {
      final dataIndex = i % pointCount;
      final x = startX + (i / pointCount) * totalWidth;
      
      // 只绘制可见区域内的点，提高性能
      if (x < -10 || x > size.width + 10) continue;
      
      final normalizedValue = (data[dataIndex] + 1) / 2;
      final y = size.height * (1 - normalizedValue);

      if (i == 0 || path.getBounds().isEmpty) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(WaveformPainter oldDelegate) {
    return oldDelegate.offset != offset;
  }
}
