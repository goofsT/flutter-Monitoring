import 'package:flutter/material.dart';

/// 介入治疗表单组件
class InterventionTreatmentForm extends StatefulWidget {
  const InterventionTreatmentForm({super.key});

  @override
  State<InterventionTreatmentForm> createState() => _InterventionTreatmentFormState();
}

class _InterventionTreatmentFormState extends State<InterventionTreatmentForm> {
  final _formData = <String, dynamic>{};
  final List<String> _interventionMethodOptions = ['机械取栓', '动脉溶栓', '机械取栓+动脉溶栓', '其他'];
  final List<String> _ticiGradeOptions = ['0级', '1级', '2a级', '2b级', '3级'];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // AIS数据流程
        _buildSection(
          title: 'AIS数据流程',
          children: [
            // 时间节点 - 第一行
            _buildRow([
              _buildDateTimePicker('发病时间', 'onsetTime', '请选择发病时间', flex: 1),
              _buildDateTimePicker('到院时间', 'arrivalTime', '请选择到院时间', flex: 1),
              _buildDateTimePicker('首次医疗接触时间', 'firstContactTime', '请选择时间', flex: 1),
            ]),
            
            // 时间节点 - 第二行
            _buildRow([
              _buildDateTimePicker('CT检查时间', 'ctTime', '请选择CT检查时间'),
              _buildDateTimePicker('静脉溶栓开始时间', 'thrombolysisStartTime', '请选择时间'),
              _buildDateTimePicker('静脉溶栓结束时间', 'thrombolysisEndTime', '请选择时间'),
            ]),
            
            // DNT和其他时间指标
            _buildRow([
              _buildTextField('DNT时间(分钟)', 'dntTime', '自动计算', readonly: true),
              _buildDateTimePicker('介入手术开始时间', 'interventionStartTime', '请选择时间', flex: 1),
              _buildDateTimePicker('介入手术结束时间', 'interventionEndTime', '请选择时间', flex: 1),
            ]),
            
            _buildRow([
              _buildDateTimePicker('血管再通时间', 'recanalizationTime', '请选择时间', flex: 1),
              _buildTextField('OTD时间(分钟)', 'otdTime', '自动计算', readonly: true),
              _buildTextField('流程记录人', 'recorder', '请输入记录人'),
            ]),
            
            // 评分
            _buildRow([
              _buildTextField('入院时NIHSS评分', 'admissionNIHSS', '0-42分'),
              _buildTextField('溶栓后NIHSS评分', 'postThrombolysisNIHSS', '0-42分'),
            ]),
          ],
        ),
        
        // AIS介入血栓
        _buildSection(
          title: 'AIS介入血栓',
          children: [
            // 介入适应症
            _buildTextArea('介入适应症', 'interventionIndication', '请输入介入适应症'),
            const SizedBox(height: 16),
            
            // 闭塞血管
            _buildTextField('闭塞血管', 'occludedVessel', '请输入闭塞血管'),
            const SizedBox(height: 16),
            
            // 评分
            _buildRow([
              _buildTextField('侧支循环评分', 'collateralScore', '0-5分'),
              _buildTextField('ASPECTS评分', 'aspectsScore', '0-10分'),
              _buildTextField('取栓次数', 'retrievalAttempts', '请输入次数'),
            ]),
            
            // 介入方式和分级
            _buildRow([
              _buildDropdown('介入方式', 'interventionMethod', _interventionMethodOptions, '请选择介入方式'),
              _buildDropdown('术后TICI分级', 'postTiciGrade', _ticiGradeOptions, '请选择TICI分级'),
            ]),
            
            // 术中并发症
            _buildTextArea('术中并发症', 'intraoperativeComplications', '请输入术中并发症'),
            const SizedBox(height: 16),
            
            // 术后处理
            _buildTextArea('术后处理', 'postoperativeTreatment', '请输入术后处理'),
            const SizedBox(height: 16),
            
            // 手术医生和时间
            _buildRow([
              _buildTextField('手术医生', 'surgeon', '请输入手术医生'),
              _buildDatePicker('手术时间', 'surgeryTime', '请选择手术时间'),
            ]),
          ],
        ),
      ],
    );
  }
  
  Widget _buildSection({required String title, required List<Widget> children}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }
  
  Widget _buildRow(List<Widget> children) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        children: children.map((child) {
          return Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: 8),
              child: child,
            ),
          );
        }).toList(),
      ),
    );
  }
  
  Widget _buildTextField(
    String label,
    String key,
    String hint, {
    bool readonly = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 13)),
        const SizedBox(height: 4),
        TextField(
          readOnly: readonly,
          decoration: InputDecoration(
            hintText: hint,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            filled: readonly,
            fillColor: readonly ? Colors.grey[100] : null,
          ),
          onChanged: (value) => _formData[key] = value,
        ),
      ],
    );
  }
  
  Widget _buildDropdown(
    String label,
    String key,
    List<String> options,
    String hint, {
    int flex = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 13)),
        const SizedBox(height: 4),
        DropdownButtonFormField<String>(
          decoration: InputDecoration(
            hintText: hint,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          ),
          items: options.map((option) {
            return DropdownMenuItem(value: option, child: Text(option, style: const TextStyle(fontSize: 13)));
          }).toList(),
          onChanged: (value) => _formData[key] = value,
        ),
      ],
    );
  }
  
  Widget _buildDatePicker(String label, String key, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 13)),
        const SizedBox(height: 4),
        TextField(
          readOnly: true,
          decoration: InputDecoration(
            hintText: hint,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            suffixIcon: const Icon(Icons.calendar_today, size: 16),
          ),
          onTap: () async {
            final date = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime.now().add(const Duration(days: 365)),
            );
            if (date != null) {
              setState(() {
                _formData[key] = date.toString().split(' ')[0];
              });
            }
          },
        ),
      ],
    );
  }
  
  Widget _buildDateTimePicker(String label, String key, String hint, {int flex = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 13)),
        const SizedBox(height: 4),
        TextField(
          readOnly: true,
          decoration: InputDecoration(
            hintText: hint,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            suffixIcon: const Icon(Icons.access_time, size: 16),
          ),
          onTap: () async {
            final date = await showDatePicker(
              context: context,
              initialDate: DateTime.now(),
              firstDate: DateTime(2000),
              lastDate: DateTime.now().add(const Duration(days: 365)),
            );
            if (date != null) {
              if (mounted) {
                final time = await showTimePicker(
                  context: context,
                  initialTime: TimeOfDay.now(),
                );
                if (time != null) {
                  setState(() {
                    final dateStr = date.toString().split(' ')[0];
                    final timeStr = time.format(context);
                    _formData[key] = '$dateStr $timeStr';
                  });
                }
              }
            }
          },
        ),
      ],
    );
  }
  
  Widget _buildTextArea(String label, String key, String hint) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 13)),
        const SizedBox(height: 4),
        TextField(
          maxLines: 3,
          decoration: InputDecoration(
            hintText: hint,
            isDense: true,
            contentPadding: const EdgeInsets.all(12),
          ),
          onChanged: (value) => _formData[key] = value,
        ),
      ],
    );
  }
}
