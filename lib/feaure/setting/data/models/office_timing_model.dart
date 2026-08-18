class OfficeTimingModel {
  final String? startTime;
  final String? endTime;
  final String? lateTime;
  final String? month;
  final int? year;

  OfficeTimingModel({
    this.startTime,
    this.endTime,
    this.lateTime,
    this.month,
    this.year,
  });

  factory OfficeTimingModel.fromJson(Map<String, dynamic> json) {
    return OfficeTimingModel(
      startTime: json['start_time'] ?? json['office_time'],
      endTime: json['end_time'] ?? json['closing_time'],
      lateTime: json['late_time'],
      month: json['month'],
      year: json['year'] != null ? int.tryParse(json['year'].toString()) : null,
    );
  }
}
