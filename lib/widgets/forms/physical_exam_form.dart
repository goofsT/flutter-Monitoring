import 'package:flutter/material.dart';

/// 体格检查表单组件
class PhysicalExamForm extends StatefulWidget {
  const PhysicalExamForm({super.key});

  @override
  State<PhysicalExamForm> createState() => _PhysicalExamFormState();
}

class _PhysicalExamFormState extends State<PhysicalExamForm> {
  final _formData = <String, dynamic>{};
  final List<String> _consciousnessOptions = ['清醒', '嗜睡', '昏睡', '浅昏迷', '深昏迷'];
  final List<String> _pupilReflexOptions = ['存在', '迟钝', '消失'];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildSection(
          title: '体格检查',
          children: [
            // 生命体征 - 第一行
            _buildRow([
              _buildTextField('体温(℃)', 'temperature', '35-42', flex: 1),
              _buildTextField('脉搏(次/分)', 'pulse', '40-200', flex: 1),
              _buildTextField('呼吸(次/分)', 'respiration', '10-60', flex: 1),
            ]),
            
            // 生命体征 - 第二行
            _buildRow([
              _buildTextField('血氧饱和度(%)', 'oxygenSaturation', '50-100', flex: 1),
              _buildTextField('收缩压(mmHg)', 'systolicPressure', '60-250', flex: 1),
              _buildTextField('舒张压(mmHg)', 'diastolicPressure', '40-150', flex: 1),
            ]),
            
            // 意识状态
            _buildRow([
              _buildDropdown('意识状态', 'consciousness', _consciousnessOptions, '请选择意识状态'),
              const SizedBox.shrink(), // 占位
            ]),
            
            // 瞳孔检查
            _buildRow([
              _buildTextField('左侧瞳孔大小(mm)', 'leftPupilSize', '1-9', flex: 1),
              _buildTextField('右侧瞳孔大小(mm)', 'rightPupilSize', '1-9', flex: 1),
              _buildDropdown('瞳孔对光反射', 'pupilLightReflex', _pupilReflexOptions, '请选择对光反射', flex: 1),
            ]),
            
            // 神经系统检查
            _buildTextArea('神经系统检查', 'neurologicalExam', '请输入神经系统检查结果'),
            const SizedBox(height: 16),
            
            // 心肺检查
            _buildTextArea('心肺检查', 'cardiopulmonaryExam', '请输入心肺检查结果'),
            const SizedBox(height: 16),
            
            // 腹部检查
            _buildTextArea('腹部检查', 'abdominalExam', '请输入腹部检查结果'),
            const SizedBox(height: 16),
            
            // 四肢检查
            _buildTextArea('四肢检查', 'limbExam', '请输入四肢检查结果'),
            const SizedBox(height: 16),
            
            // 检查医生和时间
            _buildRow([
              _buildTextField('检查医生', 'examDoctor', '请输入检查医生'),
              _buildDatePicker('检查时间', 'examTime', '请选择检查时间'),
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
  
  Widget _buildTextField(String label, String key, String hint, {int flex = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontSize: 13)),
        const SizedBox(height: 4),
        TextField(
          decoration: InputDecoration(
            hintText: hint,
            isDense: true,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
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
