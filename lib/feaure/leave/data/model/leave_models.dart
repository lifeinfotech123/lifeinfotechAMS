class ApplyLeaveResponse {
  final bool? success;
  final String? message;
  final LeaveItem? data;

  ApplyLeaveResponse({this.success, this.message, this.data});

  factory ApplyLeaveResponse.fromJson(Map<String, dynamic> json) {
    return ApplyLeaveResponse(
      success: json['success'] is bool
          ? json['success']
          : (json['success']?.toString() == 'true'),
      message: json['message']?.toString(),
      data: json['data'] != null && json['data'] is Map<String, dynamic>
          ? LeaveItem.fromJson(json['data'])
          : null,
    );
  }
}

class LeaveHistoryResponse {
  final bool? success;
  final String? message;
  final LeaveHistoryData? data;

  LeaveHistoryResponse({this.success, this.message, this.data});

  factory LeaveHistoryResponse.fromJson(Map<String, dynamic> json) {
    return LeaveHistoryResponse(
      success: json['success'] is bool
          ? json['success']
          : (json['success']?.toString() == 'true'),
      message: json['message']?.toString(),
      data: json['data'] != null && json['data'] is Map<String, dynamic>
          ? LeaveHistoryData.fromJson(json['data'])
          : null,
    );
  }
}

class LeaveHistoryData {
  final int? currentPage;
  final List<LeaveItem> data;
  final int? total;

  LeaveHistoryData({
    this.currentPage,
    this.data = const [],
    this.total,
  });

  factory LeaveHistoryData.fromJson(Map<String, dynamic> json) {
    List<LeaveItem> items = [];
    if (json['data'] != null && json['data'] is List) {
      items = (json['data'] as List)
          .where((e) => e is Map<String, dynamic>)
          .map((e) => LeaveItem.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    return LeaveHistoryData(
      currentPage: _toInt(json['current_page']),
      data: items,
      total: _toInt(json['total']),
    );
  }

  static int? _toInt(dynamic val) {
    if (val == null) return null;
    if (val is int) return val;
    return int.tryParse(val.toString());
  }
}

class LeaveItem {
  final int? id;
  final int? employeeId;
  final String? subject;
  final String? startDate;
  final String? endDate;
  final num? totalDays;
  final String? remark;
  final String? status;
  final String? createdAt;
  final String? updatedAt;

  LeaveItem({
    this.id,
    this.employeeId,
    this.subject,
    this.startDate,
    this.endDate,
    this.totalDays,
    this.remark,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory LeaveItem.fromJson(Map<String, dynamic> json) {
    return LeaveItem(
      id: _toInt(json['id']),
      employeeId: _toInt(json['employee_id']),
      subject: json['subject']?.toString(),
      startDate: json['start_date']?.toString(),
      endDate: json['end_date']?.toString(),
      totalDays: json['total_days'] is num 
          ? json['total_days'] 
          : num.tryParse(json['total_days']?.toString() ?? ''),
      remark: json['remark']?.toString(),
      status: json['status']?.toString(),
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
