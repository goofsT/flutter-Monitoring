import 'package:flutter/material.dart';

/// 入院概况表单组件
class AdmissionInfoForm extends StatefulWidget {
  const AdmissionInfoForm({super.key});

  @override
  State<AdmissionInfoForm> createState() => _AdmissionInfoFormState();
}

class _AdmissionInfoFormState extends State<AdmissionInfoForm> {
  final _formData = <String, dynamic>{};
  final List<String> _admissionRouteOptions = ['急诊', '门诊', '其他医疗机构转入', '其他'];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _buildSection(
          title: '入院概况',
          children: [
            // 入院基本信息
            _buildRow([
              _buildDatePicker('入院日期', 'admissionDate', '选择入院日期', required: true, flex: 1),
              _buildTimePicker('入院时间', 'admissionTime', '选择入院时间', required: true, flex: 1),
              _buildTextField('入院科室', 'admissionDepartment', '输入入院科室', required: true, flex: 1),
            ]),
            
            _buildRow([
              _buildDropdown('入院途径', 'admissionRoute', _admissionRouteOptions, '选择入院途径'),
              _buildTextField('经办人', 'handler', '输入经办人'),
            ]),
            
            // 诊断和病史
            _buildTextArea('入院诊断', 'admissionDiagnosis', '输入入院诊断'),
            const SizedBox(height: 16),
            _buildTextArea('主诉', 'chiefComplaint', '输入主诉'),
            const SizedBox(height: 16),
            _buildTextArea('现病史', 'presentIllness', '输入现病史'),
            const SizedBox(height: 16),
            _buildTextArea('既往史', 'pastHistory', '输入既往史'),
            const SizedBox(height: 16),
            _buildTextArea('家族史', 'familyHistory', '输入家族史'),
            const SizedBox(height: 16),
            _buildTextArea('过敏史', 'allergyHistory', '输入过敏史'),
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
    bool required = false,
    int flex = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (required) const Text('*', style: TextStyle(color: Colors.red)),
            Text(label, style: const TextStyle(fontSize: 13)),
          ],
        ),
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
    bool required = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (required) const Text('*', style: TextStyle(color: Colors.red)),
            Text(label, style: const TextStyle(fontSize: 13)),
          ],
        ),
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
  
  Widget _buildDatePicker(
    String label,
    String key,
    String hint, {
    bool required = false,
    int flex = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (required) const Text('*', style: TextStyle(color: Colors.red)),
            Text(label, style: const TextStyle(fontSize: 13)),
          ],
        ),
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
  
  Widget _buildTimePicker(
    String label,
    String key,
    String hint, {
    bool required = false,
    int flex = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (required) const Text('*', style: TextStyle(color: Colors.red)),
            Text(label, style: const TextStyle(fontSize: 13)),
          ],
        ),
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
            final time = await showTimePicker(
              context: context,
              initialTime: TimeOfDay.now(),
            );
            if (time != null) {
              setState(() {
                _formData[key] = time.format(context);
              });
            }
          },
        ),
      ],
    );
  }
  
  Widget _buildTextArea(String label, String key, String hint, {bool required = false}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            if (required) const Text('*', style: TextStyle(color: Colors.red)),
            Text(label, style: const TextStyle(fontSize: 13)),
          ],
        ),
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
