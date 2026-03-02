import 'package:flutter/material.dart';

/// 治疗类型表单组件
class TreatmentTypeForm extends StatefulWidget {
  const TreatmentTypeForm({super.key});

  @override
  State<TreatmentTypeForm> createState() => _TreatmentTypeFormState();
}

class _TreatmentTypeFormState extends State<TreatmentTypeForm> {
  final Set<String> _selectedTreatments = {};
  final _formData = <String, dynamic>{};
  
  final List<Map<String, String>> _treatmentOptions = [
    {'value': 'AIS_THROMBOLYSIS', 'label': 'AIS静脉溶栓'},
    {'value': 'AIS_INTERVENTION', 'label': 'AIS血管内介入治疗'},
    {'value': 'CEREBRAL_HEMORRHAGE', 'label': '脑出血'},
    {'value': 'CEREBRAL_INFARCTION', 'label': '脑梗/中性脑梗塞'},
    {'value': 'CEA_CAS', 'label': 'CEA-CAS'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // 治疗类型选择
        _buildSection(
          title: '治疗类型',
          children: [
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: _treatmentOptions.map((option) {
                final isSelected = _selectedTreatments.contains(option['value']);
                return FilterChip(
                  label: Text(option['label']!),
                  selected: isSelected,
                  onSelected: (selected) {
                    setState(() {
                      if (selected) {
                        _selectedTreatments.add(option['value']!);
                      } else {
                        _selectedTreatments.remove(option['value']);
                      }
                    });
                  },
                );
              }).toList(),
            ),
          ],
        ),
        
        // 出院评估
        _buildSection(
          title: '出院评估',
          children: [
            // 评估指标行
            _buildRow([
              _buildTextField('出院时mRS评分', 'dischargeMRS', '0-6分'),
              _buildTextField('出院时NIHSS评分', 'dischargeNIHSS', '0-42分'),
            ]),
            _buildRow([
              _buildTextField('出院时Barthel指数', 'dischargeBarthel', '0-100分'),
              _buildTextField('出院时GCS评分', 'dischargeGCS', '3-15分'),
            ]),
            
            // 诊断信息
            _buildTextArea('出院诊断', 'dischargeDiagnosis', '请输入出院诊断'),
            const SizedBox(height: 16),
            _buildTextArea('出院医嘱', 'dischargeOrders', '请输入出院医嘱'),
            const SizedBox(height: 16),
            _buildTextArea('出院带药', 'dischargeMedication', '请输入出院带药'),
            const SizedBox(height: 16),
            _buildTextArea('复查建议', 'followUpAdvice', '请输入复查建议'),
            const SizedBox(height: 16),
            
            // 医生和时间
            _buildRow([
              _buildTextField('评估医生', 'assessmentDoctor', '请输入评估医生'),
              _buildDatePicker('评估时间', 'assessmentTime', '请选择评估时间'),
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
  
  Widget _buildTextField(String label, String key, String hint) {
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
}
