class PatientModel {
  final String id;
  final String name;
  final String gender;
  final int age;
  final String status;
  final String statusText;
  final String registerNo;
  final String diagnosis;
  final String registerTime;
  
  PatientModel({
    required this.id,
    required this.name,
    required this.gender,
    required this.age,
    required this.status,
    required this.statusText,
    required this.registerNo,
    required this.diagnosis,
    required this.registerTime,
  });
  
  factory PatientModel.fromJson(Map<String, dynamic> json) {
    return PatientModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      gender: json['gender'] ?? '',
      age: json['age'] ?? 0,
      status: json['status'] ?? '',
      statusText: json['statusText'] ?? '',
      registerNo: json['registerNo'] ?? '',
      diagnosis: json['diagnosis'] ?? '',
      registerTime: json['registerTime'] ?? '',
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'gender': gender,
      'age': age,
      'status': status,
      'statusText': statusText,
      'registerNo': registerNo,
      'diagnosis': diagnosis,
      'registerTime': registerTime,
    };
  }
}
