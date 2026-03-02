class TimelineItemModel {
  final int id;
  final String title;
  final String status; // 'completed', 'ongoing', 'pending'
  final bool isRequired;
  final String? predictTime;
  final String? deadline;
  final String? operationTip;
  final String? completedTime;
  
  TimelineItemModel({
    required this.id,
    required this.title,
    required this.status,
    required this.isRequired,
    this.predictTime,
    this.deadline,
    this.operationTip,
    this.completedTime,
  });
  
  factory TimelineItemModel.fromJson(Map<String, dynamic> json) {
    return TimelineItemModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      status: json['status'] ?? 'pending',
      isRequired: json['isRequired'] ?? false,
      predictTime: json['predictTime'],
      deadline: json['deadline'],
      operationTip: json['operationTip'],
      completedTime: json['completedTime'],
    );
  }
  
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'status': status,
      'isRequired': isRequired,
      'predictTime': predictTime,
      'deadline': deadline,
      'operationTip': operationTip,
      'completedTime': completedTime,
    };
  }
}
