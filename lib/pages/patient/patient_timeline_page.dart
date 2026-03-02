import 'package:flutter/material.dart';
import '../../models/timeline_item_model.dart';

class PatientTimelinePage extends StatefulWidget {
  final String patientId;
  
  const PatientTimelinePage({super.key, required this.patientId});

  @override
  State<PatientTimelinePage> createState() => _PatientTimelinePageState();
}

class _PatientTimelinePageState extends State<PatientTimelinePage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  String _selectedFilter = '科室';
  
  final List<TimelineItemModel> _timelineItems = [
    TimelineItemModel(
      id: 1,
      title: '到达急诊',
      status: 'completed',
      isRequired: true,
      completedTime: '2025-10-21 08:30:00',
    ),
    TimelineItemModel(
      id: 2,
      title: 'NIHSS评分',
      status: 'ongoing',
      isRequired: true,
      predictTime: '2025-10-21 08:35:00',
      deadline: '2025-10-21 08:40:00',
      operationTip: '进行神经功能评估',
    ),
    TimelineItemModel(
      id: 3,
      title: 'CT扫描',
      status: 'pending',
      isRequired: true,
      predictTime: '2025-10-21 08:40:00',
      deadline: '2025-10-21 08:50:00',
      operationTip: '安排头颅CT检查',
    ),
    TimelineItemModel(
      id: 4,
      title: '溶栓启动',
      status: 'pending',
      isRequired: true,
      predictTime: '2025-10-21 09:05:00',
      deadline: '2025-10-21 09:30:00',
      operationTip: '确认适应症并启动静脉溶栓',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'completed':
        return const Color(0xFF10B981); // 绿色
      case 'ongoing':
        return const Color(0xFFF59E0B); // 橙色
      case 'pending':
        return const Color(0xFF9CA3AF); // 灰色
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
      case 'pending':
        return '待处理';
      default:
        return '未知';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.settings_accessibility, color: Colors.orange[400], size: 24),
            const SizedBox(width: 8),
            const Text('患者详情'),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: () {
              // TODO: 创建MDT
            },
            icon: const Icon(Icons.add, color: Colors.white),
            label: const Text('MDT', style: TextStyle(color: Colors.white)),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(10),
          child: Column(
            children: [
              // Tab栏
              Container(
                height: 10,
                margin: const EdgeInsets.symmetric(horizontal: 2, vertical: 4),
                child: TabBar(
                  padding:EdgeInsetsGeometry.zero,
                  controller: _tabController,
                  indicator: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  dividerColor: Colors.transparent,
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.white70,
                  tabs: const [
                    Tab(text: '时间轴'),
                    Tab(text: '病历'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildTimelineView(),
          _buildMedicalRecordView(),
        ],
      ),
    );
  }
  
  Widget _buildTimelineView() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(5),
            itemCount: _timelineItems.length,
            itemBuilder: (context, index) {
              return _buildTimelineItem(_timelineItems[index], index);
            },
          ),
        ),
        // 底部筛选按钮
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Theme.of(context).cardColor,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.5),
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(child: _buildFilterButton('科室')),
              const SizedBox(width: 12),
              Expanded(child: _buildFilterButton('角色')),
              const SizedBox(width: 12),
              Expanded(child: _buildFilterButton('类型')),
            ],
          ),
        ),
      ],
    );
  }
  
  Widget _buildTimelineItem(TimelineItemModel item, int index) {
    final statusColor = _getStatusColor(item.status);
    
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 左侧圆圈序号
        Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: statusColor,
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text(
              '${item.id}',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        // 右侧内容卡片
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Theme.of(context).dividerColor,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 标题行
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.title,
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    if (item.isRequired)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.red[50],
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: const Text(
                          '必做',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: statusColor,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        _getStatusText(item.status),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                // 时间信息
                if (item.completedTime != null)
                  _buildTimeInfo('完成', item.completedTime!),
                if (item.predictTime != null)
                  _buildTimeInfo('预计', item.predictTime!),
                if (item.deadline != null)
                  _buildTimeInfo('截止', item.deadline!),
                // 操作提示
                if (item.operationTip != null) ...[
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.surface,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        const Text(
                          '操作提示：',
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Expanded(
                          child: Text(
                            item.operationTip!,
                            style: TextStyle(
                              fontSize: 13,
                              color: Theme.of(context).textTheme.bodySmall?.color,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                // 完成按钮
                if (item.status != 'completed') ...[
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        // TODO: 完成该步骤
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF10B981),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text('完成'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
  
  Widget _buildTimeInfo(String label, String time) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Row(
        children: [
          Text(
            '$label：',
            style: TextStyle(
              fontSize: 13,
              color: Theme.of(context).textTheme.bodySmall?.color,
            ),
          ),
          Text(
            time,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildFilterButton(String text) {
    final isSelected = _selectedFilter == text;
    return ElevatedButton(
      onPressed: () {
        setState(() {
          _selectedFilter = text;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected 
          ? Theme.of(context).colorScheme.primary
          : Theme.of(context).colorScheme.surface,
        foregroundColor: isSelected 
          ? Colors.white
          : Theme.of(context).textTheme.bodyMedium?.color,
        elevation: 0,
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
      child: Text(text),
    );
  }
  
  Widget _buildMedicalRecordView() {
    return const Center(
      child: Text('病历功能开发中...'),
    );
  }
}
