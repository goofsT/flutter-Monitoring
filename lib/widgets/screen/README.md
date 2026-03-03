# 大屏监控组件

这是一套用于急诊监护大屏的组件库，用于实时显示多个患者的生命体征和波形数据。

## 组件结构

```
screen/
├── index.dart                    # 组件导出文件
├── patient_monitor_card.dart     # 患者监控卡片（主容器）
├── vital_display.dart            # 生命体征显示组件
├── waveform_display.dart         # 波形显示组件
└── mini_waveform_chart.dart      # 迷你波形图表组件
```

## 组件说明

### PatientMonitorCard
患者监控卡片，整合显示单个患者的所有信息。

**功能：**
- 显示患者基本信息（床位号、姓名、性别、年龄）
- 显示患者状态标签（卒中、胸痛、创伤等）
- 左侧显示生命体征数据
- 右侧显示实时波形图

**使用示例：**
```dart
PatientMonitorCard(
  patient: patientModel,
  vitalSigns: vitalSignsModel,
  waveformData: waveformDataModel,
  bedNumber: 'M02',
)
```

### VitalDisplay
生命体征显示组件，垂直排列显示各项生命体征。

**显示项目：**
- HR (心率) - 绿色
- SpO₂ (血氧饱和度) - 蓝色
- Resp (呼吸频率) - 橙色
- NIBP (无创血压) - 红色

### WaveformDisplay
波形显示组件，垂直排列显示三条波形。

**显示波形：**
- ECG (心电图) - 绿色，占2倍高度
- PLETH (脉搏波) - 蓝色
- PLETH (呼吸波) - 橙色

### MiniWaveformChart
迷你波形图表组件，负责绘制单条波形。

**特性：**
- 自动归一化数据
- 深色背景
- 显示中心参考线
- 平滑曲线绘制

## 页面使用

在 `lib/pages/screen/screen_page.dart` 中使用这些组件：

```dart
import '../../widgets/screen/index.dart';

// 在GridView中使用
PatientMonitorCard(
  patient: data.patient,
  vitalSigns: data.vitalSigns,
  waveformData: data.waveformData,
  bedNumber: data.bedNumber,
)
```

## 布局特性

- 响应式网格布局
- 宽度 > 1600px: 3列
- 宽度 > 2400px: 4列
- 默认: 2列
- 卡片宽高比: 2.2:1

## 数据模型

需要以下数据模型：
- `PatientModel` - 患者基本信息
- `VitalSignsModel` - 生命体征数据
- `WaveformDataModel` - 波形数据

## 样式定制

各组件使用主题颜色，可通过修改主题来统一调整样式：
- 主色调：`Theme.of(context).colorScheme.primary`
- 卡片背景：`Theme.of(context).cardColor`
- 文字颜色：自动适配明暗主题
