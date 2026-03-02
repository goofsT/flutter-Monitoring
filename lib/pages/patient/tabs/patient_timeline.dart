import 'package:flutter/material.dart';
import 'package:timelines_plus/timelines_plus.dart';

import '../../../models/timeline_item_model.dart';
import '../widgets/timeline_item_widget.dart';

class PatientTimeline extends StatelessWidget {
  final List<TimelineItemModel> timelineItems;

  const PatientTimeline({super.key, required this.timelineItems});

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

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: FixedTimeline.tileBuilder(
        theme: TimelineThemeData(
          nodePosition: 0.22,
          color: Colors.grey.shade300,
          connectorTheme: const ConnectorThemeData(thickness: 1.2),
        ),
        builder: TimelineTileBuilder.connected(
          contentsAlign: ContentsAlign.basic,
          itemCount: timelineItems.length,
          indicatorBuilder: (context, index) {
            final item = timelineItems[index];
            return DotIndicator(color: _getStatusColor(item.status), size: 10);
          },
          connectorBuilder: (context, index, type) =>
              index == timelineItems.length - 1
              ? const SizedBox()
              : const SolidLineConnector(),
          oppositeContentsBuilder: (context, index) {
            final item = timelineItems[index];
            final time = item.completedTime ?? item.predictTime ?? '';
            // 期望格式：第一行显示日期（年-月-日），第二行显示时间（时:分）
            final datePart = time.isNotEmpty && time.length >= 10
                ? time.substring(0, 10)
                : '';
            final timePart = time.isNotEmpty && time.length >= 16
                ? time.substring(11, 16)
                : '--:--';

            return Padding(
              padding: const EdgeInsets.only(right: 8.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (datePart.isNotEmpty)
                    Text(
                      datePart,
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  Text(
                    timePart,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Colors.grey.shade800,
                    ),
                  ),
                ],
              ),
            );
          },
          contentsBuilder: (context, index) => TimelineItemWidget(
            item: timelineItems[index],
            isLast: index == timelineItems.length - 1,
          ),
          ),
        ),
      ),
    );
  }
}