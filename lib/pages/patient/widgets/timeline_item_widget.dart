import 'package:flutter/material.dart';

import '../../../models/timeline_item_model.dart';

/// 单个时间轴项内容（不包含时间轴线，线在外层统一绘制）
class TimelineItemWidget extends StatelessWidget {
  final TimelineItemModel item;
  final bool isLast;

  const TimelineItemWidget({
    super.key,
    required this.item,
    required this.isLast,
  });

  Color _getStatusColor(String status) {
    switch (status) {
      case 'completed':
        return const Color(0xFF10B981);
      case 'ongoing':
        return const Color(0xFFF59E0B);
      default:
        return const Color(0xFF9CA3AF);
    }
  }

  String _getStatusText(String status) {
    switch (status) {
      case 'completed':
        return '已完成';
      case 'ongoing':
        return '进行中';
      default:
        return '待处理';
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor(item.status);
    final statusText = _getStatusText(item.status);

    return Padding(
      padding: const EdgeInsets.only(left: 12.0, bottom: 20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title,
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          if (item.operationTip != null) ...[
            const SizedBox(height: 4),
            Text(
              item.operationTip!,
              style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
            ),
          ],
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                statusText,
                style: TextStyle(
                  fontSize: 12,
                  color: statusColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              if (item.isRequired) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(3),
                  ),
                  child: const Text(
                    '重要',
                    style: TextStyle(fontSize: 10, color: Colors.red),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 8),
          if (item.status != 'completed') ...[
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 4,
                  ),
                  minimumSize: const Size(0, 0),
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  side: BorderSide(color: statusColor.withOpacity(0.6)),
                  visualDensity: VisualDensity.compact,
                ),
                child: Container(
                  width:double.infinity,
                  child: TextButton(
                    style:ButtonStyle(
                      backgroundColor:WidgetStateProperty.all(Colors.green),
                      foregroundColor:WidgetStateProperty.all(Colors.white),
                      shape:WidgetStateProperty.all(RoundedRectangleBorder(
                        borderRadius: BorderRadius.horizontal(left: Radius.circular(20),right: Radius.circular(20)),
                      ))
                    ),
                    onPressed: () {},
                    child: const Text('完成', style: TextStyle(fontSize: 12)),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
