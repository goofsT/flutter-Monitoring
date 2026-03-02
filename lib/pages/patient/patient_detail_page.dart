import 'package:flutter/material.dart';
import '../../models/timeline_item_model.dart';
import '../../widgets/common/custom_app_bar.dart';
import 'tabs/handover_tab.dart';
import 'tabs/patient_timeline.dart';
import 'tabs/mdt_in_hospital_tab.dart';
import 'tabs/mdt_pre_hospital_tab.dart';
import 'tabs/medical_record_tab.dart';
import 'tabs/patient_info_tab.dart';
import 'tabs/scene_tab.dart';

/// 患者详情页面 - 默认显示时间轴
class PatientDetailPage extends StatefulWidget {
  final String id;

  const PatientDetailPage({super.key, required this.id});

  @override
  State<PatientDetailPage> createState() => _PatientDetailPageState();
}

class _PatientDetailPageState extends State<PatientDetailPage>
    with SingleTickerProviderStateMixin {
  late TabController _mainTabController;
  // 时间轴筛选：科室 / 角色 / 类型
  String _selectedDept = '全部科室';
  String _selectedRole = '全部角色';
  String _selectedType = '全部类型';

  final List<String> _departments = const [
    '全部科室',
    '急诊内科',
    '急诊外科',
    '神经内科',
    '神经外科',
    'ICU',
  ];

  final List<String> _roles = const [
    '全部角色',
    '分诊护士',
    '接诊医生',
    '责任护士',
    '放射科医生',
    '麻醉医生',
  ];

  final List<String> _types = const [
    '全部类型',
    '评估',
    '检查',
    '治疗',
    '沟通',
    '转运',
  ];

  final List<_TabItem> _tabItems = const [
    _TabItem(label: '患者信息', icon: Icons.person),
    _TabItem(label: '院前时间轴', icon: Icons.timeline),
    _TabItem(label: '现场', icon: Icons.place),
    _TabItem(label: '交接', icon: Icons.swap_horiz),
    _TabItem(label: '院内时间轴', icon: Icons.event_note),
    _TabItem(label: '病历', icon: Icons.description),
    _TabItem(label: 'MDT', icon: Icons.chat_bubble),
  ];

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
    // 下面是一些补充的模拟时间线数据
    TimelineItemModel(
      id: 5,
      title: '血压监测',
      status: 'completed',
      isRequired: false,
      completedTime: '2025-10-21 08:32:00',
      operationTip: '记录三次连续血压',
    ),
    TimelineItemModel(
      id: 6,
      title: '抽血化验',
      status: 'ongoing',
      isRequired: true,
      predictTime: '2025-10-21 08:45:00',
      deadline: '2025-10-21 09:00:00',
      operationTip: '完善血常规、生化及凝血功能',
    ),
    TimelineItemModel(
      id: 7,
      title: '与家属沟通病情',
      status: 'pending',
      isRequired: false,
      predictTime: '2025-10-21 08:55:00',
      deadline: '2025-10-21 09:10:00',
      operationTip: '解释病情及下一步治疗方案',
    ),
    TimelineItemModel(
      id: 8,
      title: '影像会诊',
      status: 'pending',
      isRequired: true,
      predictTime: '2025-10-21 09:10:00',
      deadline: '2025-10-21 09:20:00',
      operationTip: '放射科医生远程或现场会诊',
    ),
    TimelineItemModel(
      id: 9,
      title: '溶栓效果再评估',
      status: 'pending',
      isRequired: true,
      predictTime: '2025-10-21 09:40:00',
      deadline: '2025-10-21 10:00:00',
      operationTip: '复查NIHSS并评估不良反应',
    ),
    TimelineItemModel(
      id: 10,
      title: '转入卒中单元',
      status: 'pending',
      isRequired: true,
      predictTime: '2025-10-21 10:10:00',
      deadline: '2025-10-21 10:30:00',
      operationTip: '与病房交接并完善医嘱',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _mainTabController = TabController(length: _tabItems.length, vsync: this);
  }

  @override
  void dispose() {
    _mainTabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: TabBarView(
        controller: _mainTabController,
        children: _buildTabViews(),
      ),
      bottomNavigationBar: _buildAnimatedBottomBar(),
    );
  }

  // 构建AppBar
  PreferredSizeWidget _buildAppBar() {
    return CustomAppBar(
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () => Navigator.pop(context),
      ),
      title: AppBarTitleWithIcon(
        icon: Icons.person,
        title: '患者详情',
        iconColor: Colors.orange[400],
      ),
      actions: [
        TextButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.add, color: Colors.white),
          label: const Text(
            'MDT',
            style: TextStyle(color: Colors.white, fontSize: 12),
          ),
        ),
      ],
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(64),
        child: _buildScrollableTabs(),
      ),
    );
  }

  Widget _buildScrollableTabs() {
    return TabBar(
      controller: _mainTabController,
      isScrollable: true,
      labelStyle: TextStyle(fontSize: 12),
      tabAlignment: TabAlignment.start,
      labelColor: Colors.white,
      indicator: BoxDecoration(
        color: Colors.white.withOpacity(0.3),
        borderRadius: BorderRadius.circular(10),
      ),
      indicatorColor: Colors.white,
      unselectedLabelColor: Colors.white60,
      dividerHeight: 0,
      padding: EdgeInsets.zero,
      labelPadding: const EdgeInsets.symmetric(horizontal: 2,vertical: 0),
      tabs: _tabItems
          .map(
            (tab) => SizedBox(
              width: 80,
              child: Tab(
                icon: Icon(tab.icon, size: 16),
                text: tab.label,

                height: 50,
              ),
            ),
          )
          .toList(),
    );
  }

  List<Widget> _buildTabViews() {
    return [
      const PatientInfoTab(),
      PatientTimeline(timelineItems: _timelineItems),
      const SceneTab(),
      const HandoverTab(),
      const MdtPreHospitalTab(),
      PatientTimeline(timelineItems: _timelineItems),
      const MedicalRecordTab(),
      const MdtInHospitalTab(),
    ];
  }

  Widget _buildAnimatedBottomBar() {
    return AnimatedBuilder(
      animation: _mainTabController,
      builder: (context, _) {
        final bar = _buildBottomBarForIndex(_mainTabController.index);
        return bar ?? const SizedBox.shrink();
      },
    );
  }

  Widget? _buildBottomBarForIndex(int index) {
    if (index == 1 || index == 5) {
      return _buildTimelineBottomBar();
    }
    if (index == 6) {
      return _buildMedicalRecordBottomBar();
    }
    return null;
  }

  Widget _buildTimelineBottomBar() {
    return Container(
      // 不限制固定高度，避免内部按钮内容溢出
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(12),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: _buildFilterButton(
              label: '科室',
              value: _selectedDept,
              onTap: () => _showFilterBottomSheet(
                title: '选择科室',
                options: _departments,
                currentValue: _selectedDept,
                onSelected: (v) => setState(() => _selectedDept = v),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildFilterButton(
              label: '角色',
              value: _selectedRole,
              onTap: () => _showFilterBottomSheet(
                title: '选择角色',
                options: _roles,
                currentValue: _selectedRole,
                onSelected: (v) => setState(() => _selectedRole = v),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildFilterButton(
              label: '类型',
              value: _selectedType,
              onTap: () => _showFilterBottomSheet(
                title: '选择类型',
                options: _types,
                currentValue: _selectedType,
                onSelected: (v) => setState(() => _selectedType = v),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterButton({
    required String label,
    required String value,
    required VoidCallback onTap,
  }) {
    final bool isSelected = !value.startsWith('全部');
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        alignment: Alignment.center,
        backgroundColor: Theme.of(context).colorScheme.surface,
        foregroundColor: Theme.of(context).textTheme.bodyMedium?.color,
        elevation: 0,
        // 略微减小内部垂直留白，配合底部栏高度更紧凑
        padding: const EdgeInsets.symmetric(vertical: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: Theme.of(context).textTheme.bodyMedium?.color,
            ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              Expanded(
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13),
                ),
              ),
              const SizedBox(width: 4),
              Icon(
                Icons.keyboard_arrow_down,
                size: 16,
                color: isSelected ? Colors.white : Colors.grey[500],
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showFilterBottomSheet({
    required String title,
    required List<String> options,
    required String currentValue,
    required ValueChanged<String> onSelected,
  }) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    TextButton(
                      onPressed: () => Navigator.of(context).pop(),
                      child: const Text('关闭'),
                    ),
                  ],
                ),
              ),
              const Divider(height: 1),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: options.length,
                  itemBuilder: (context, index) {
                    final option = options[index];
                    final selected = option == currentValue;
                    return ListTile(
                      title: Text(option),
                      trailing: selected
                          ? Icon(Icons.check,
                              color: Theme.of(context).colorScheme.primary)
                          : null,
                      onTap: () {
                        Navigator.of(context).pop();
                        onSelected(option);
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildMedicalRecordBottomBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(12),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: () {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text('保存成功')));
        },
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
        ),
        child: const Text(
          '保存',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

class _TabItem {
  final String label;
  final IconData icon;

  const _TabItem({required this.label, required this.icon});
}
