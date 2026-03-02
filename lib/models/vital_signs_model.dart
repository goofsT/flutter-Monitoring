class VitalSignsModel {
  final int heartRate;
  final int systolicBP;
  final int diastolicBP;
  final int respiratoryRate;
  final double temperature;
  final int spo2;
  final DateTime timestamp;

  VitalSignsModel({
    required this.heartRate,
    required this.systolicBP,
    required this.diastolicBP,
    required this.respiratoryRate,
    required this.temperature,
    required this.spo2,
    required this.timestamp,
  });

  factory VitalSignsModel.mock() {
    return VitalSignsModel(
      heartRate: 75,
      systolicBP: 120,
      diastolicBP: 80,
      respiratoryRate: 18,
      temperature: 36.5,
      spo2: 98,
      timestamp: DateTime.now(),
    );
  }
}
