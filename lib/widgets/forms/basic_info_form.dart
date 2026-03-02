import 'package:flutter/material.dart';

/// 患者信息展示组件（静态示例，可后续接入真实数据）
class BasicInfoForm extends StatelessWidget {
  const BasicInfoForm({super.key});

  @override
  Widget build(BuildContext context) {
    // 示例数据，后续可替换为接口返回的数据
    const basicInfo = {
      '姓名': '王勇',
      '性别': '男',
      '身份证': '440***********1234',
      '联系电话': '138****5678',
      '地址': '广州市天河区珠江新城XX路XX号',
    };

    const medicalInfo = {
      '车辆编号': '粤A-120-001',
      '初步诊断': '疑似脑卒中',
      '过敏史': '无',
      '既往史': '高血压3年',
    };

    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      children: [
        _buildSection(
          context,
          title: '基本信息',
          children: [
            _buildInfoGrid([
              _InfoItem(label: '姓名', value: basicInfo['姓名']!),
              _InfoItem(label: '性别', value: basicInfo['性别']!),
            ]),
            _buildInfoGrid([
              _InfoItem(label: '身份证', value: basicInfo['身份证']!),
              _InfoItem(label: '联系电话', value: basicInfo['联系电话']!),
            ]),
            _buildInfoGrid([
              _InfoItem(label: '地址', value: basicInfo['地址']!, span: 2),
            ]),
          ],
        ),
        const SizedBox(height: 16),
        _buildSection(
          context,
          title: '医疗信息',
          children: [
            _buildInfoGrid([
              _InfoItem(label: '车辆编号', value: medicalInfo['车辆编号']!),
              _InfoItem(
                label: '初步诊断',
                value: medicalInfo['初步诊断']!,
                valueColor: Colors.red,
              ),
            ]),
            _buildInfoGrid([
              _InfoItem(label: '过敏史', value: medicalInfo['过敏史']!),
              _InfoItem(label: '既往史', value: medicalInfo['既往史']!),
            ]),
          ],
        ),
      ],
    );
  }

  Widget _buildSection(
    BuildContext context, {
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 8),
        ...children,
      ],
    );
  }

  Widget _buildInfoGrid(List<_InfoItem> items) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: items.map((item) {
        final widthFactor = item.span == 2 ? 1.0 : 0.48;
        return FractionallySizedBox(
          widthFactor: widthFactor,
          child: _InfoCard(item: item),
        );
      }).toList(),
    );
  }
}

class _InfoItem {
  final String label;
  final String value;
  final int span;
  final Color? valueColor;

  const _InfoItem({
    required this.label,
    required this.value,
    this.span = 1,
    this.valueColor,
  });
}

class _InfoCard extends StatelessWidget {
  final _InfoItem item;

  const _InfoCard({required this.item});

  @override
  Widget build(BuildContext context) {
    final borderColor = Colors.grey.shade300;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: borderColor),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.label,
            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
          ),
          const SizedBox(height: 8),
          Text(
            item.value,
            style: TextStyle(
              fontSize: 12,
              color: item.valueColor ?? Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}
