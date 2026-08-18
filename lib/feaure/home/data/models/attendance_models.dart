class AttendanceRecord {
  int? id;
  int? userId;
  String? workMode;
  String? imagePath;
  String? notes;
  String? checkInLocation;
  String? checkOutLocation;
  String? checkIn;
  String? checkOut;
  String? overtimeHours;
  String? status;
  String? approvedAt;
  int? approvedBy;
  String? createdAt;
  String? updatedAt;

  AttendanceRecord({
    this.id,
    this.userId,
    this.workMode,
    this.imagePath,
    this.notes,
    this.checkInLocation,
    this.checkOutLocation,
    this.checkIn,
    this.checkOut,
    this.overtimeHours,
    this.status,
    this.approvedAt,
    this.approvedBy,
    this.createdAt,
    this.updatedAt,
  });

  factory AttendanceRecord.fromJson(Map<String, dynamic> json) {
    return AttendanceRecord(
      id: _toInt(json['id']),
      userId: _toInt(json['user_id']),
      workMode: json['work_mode']?.toString(),
      imagePath: json['image_path']?.toString(),
      notes: json['notes']?.toString(),
      checkInLocation: json['check_in_location']?.toString(),
      checkOutLocation: json['check_out_location']?.toString(),
      checkIn: json['check_in']?.toString(),
      checkOut: json['check_out']?.toString(),
      overtimeHours: json['overtime_hours']?.toString(),
      status: json['status']?.toString(),
      approvedAt: json['approved_at']?.toString(),
      approvedBy: _toInt(json['approved_by']),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
    );
  }

  static int? _toInt(dynamic val) {
    if (val == null) return null;
    if (val is int) return val;
    return int.tryParse(val.toString());
  }
}

class TodayStatusResponse {
  bool? success;
  String? status;
  AttendanceRecord? attendance;

  TodayStatusResponse({this.success, this.status, this.attendance});

  factory TodayStatusResponse.fromJson(Map<String, dynamic> json) {
    return TodayStatusResponse(
      success: json['success'] is bool
          ? json['success']
          : (json['success']?.toString() == 'true'),
      status: json['status']?.toString(),
      attendance: json['attendance'] != null && json['attendance'] is Map<String, dynamic>
          ? AttendanceRecord.fromJson(json['attendance'])
          : null,
    );
  }
}

class CheckInOutResponse {
  bool? success;
  String? message;
  AttendanceRecord? attendance;

  CheckInOutResponse({this.success, this.message, this.attendance});

  factory CheckInOutResponse.fromJson(Map<String, dynamic> json) {
    return CheckInOutResponse(
      success: json['success'] is bool
          ? json['success']
          : (json['success']?.toString() == 'true'),
      message: json['message']?.toString(),
      attendance: json['attendance'] != null && json['attendance'] is Map<String, dynamic>
          ? AttendanceRecord.fromJson(json['attendance'])
          : null,
    );
  }
}

class AttendanceHistoryResponse {
  bool? success;
  List<AttendanceRecord>? history;

  AttendanceHistoryResponse({this.success, this.history});

  factory AttendanceHistoryResponse.fromJson(Map<String, dynamic> json) {
    List<AttendanceRecord>? historyList;
    if (json['history'] != null && json['history'] is List) {
      historyList = <AttendanceRecord>[];
      json['history'].forEach((v) {
        if (v is Map<String, dynamic>) {
          historyList!.add(AttendanceRecord.fromJson(v));
        }
      });
    }
    return AttendanceHistoryResponse(
      success: json['success'] is bool
          ? json['success']
          : (json['success']?.toString() == 'true'),
      history: historyList,
    );
  }
}
