/// Response for GET /api/salary/history
class SalaryHistoryResponse {
  final bool? success;
  final String? message;
  final List<SalaryHistoryItem> data;

  SalaryHistoryResponse({this.success, this.message, this.data = const []});

  factory SalaryHistoryResponse.fromJson(Map<String, dynamic> json) {
    List<SalaryHistoryItem> items = [];
    if (json['data'] != null && json['data'] is List) {
      items = (json['data'] as List)
          .where((e) => e is Map<String, dynamic>)
          .map((e) => SalaryHistoryItem.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    return SalaryHistoryResponse(
      success: json['success'] is bool
          ? json['success']
          : (json['success']?.toString() == 'true'),
      message: json['message']?.toString(),
      data: items,
    );
  }
}

class SalaryHistoryItem {
  final int? id;
  final int? userId;
  final String? salaryAmount;
  final bool? isActive;
  final String? effectiveFrom;
  final String? effectiveTo;
  final String? notes;
  final String? createdAt;
  final String? updatedAt;

  SalaryHistoryItem({
    this.id,
    this.userId,
    this.salaryAmount,
    this.isActive,
    this.effectiveFrom,
    this.effectiveTo,
    this.notes,
    this.createdAt,
    this.updatedAt,
  });

  factory SalaryHistoryItem.fromJson(Map<String, dynamic> json) {
    return SalaryHistoryItem(
      id: _toInt(json['id']),
      userId: _toInt(json['user_id']),
      salaryAmount: json['salary_amount']?.toString(),
      isActive: json['is_active'] is bool
          ? json['is_active']
          : (json['is_active']?.toString() == '1' ||
              json['is_active']?.toString() == 'true'),
      effectiveFrom: json['effective_from']?.toString(),
      effectiveTo: json['effective_to']?.toString(),
      notes: json['notes']?.toString(),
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

/// Response for GET /api/salary/month/{month}?year={year}
/// and GET /api/salary/{id}
/// and PUT /api/salary/{id}/accept
class MonthlySalaryResponse {
  final bool? success;
  final String? message;
  final MonthlySalaryData? data;

  MonthlySalaryResponse({this.success, this.message, this.data});

  factory MonthlySalaryResponse.fromJson(Map<String, dynamic> json) {
    return MonthlySalaryResponse(
      success: json['success'] is bool
          ? json['success']
          : (json['success']?.toString() == 'true'),
      message: json['message']?.toString(),
      data: json['data'] != null && json['data'] is Map<String, dynamic>
          ? MonthlySalaryData.fromJson(json['data'])
          : null,
    );
  }
}

class MonthlySalaryData {
  final int? id;
  final String? period;
  final String? basicSalary;
  final String? attendanceBonus;
  final String? incentive;
  final String? deductions;
  final String? netSalary;
  final String? overtimeHours;
  final int? workingDays;
  final int? presentDays;
  final int? absentDays;
  final int? lateDays;
  final int? halfDays;
  final int? leaveDays;
  final int? holidayDays;
  final String? status;
  final String? releasedAt;
  final String? paidAt;
  final bool? isUserAccepted;
  final List<dynamic> payments;
  final num? totalPaid;
  final num? remaining;

  MonthlySalaryData({
    this.id,
    this.period,
    this.basicSalary,
    this.attendanceBonus,
    this.incentive,
    this.deductions,
    this.netSalary,
    this.overtimeHours,
    this.workingDays,
    this.presentDays,
    this.absentDays,
    this.lateDays,
    this.halfDays,
    this.leaveDays,
    this.holidayDays,
    this.status,
    this.releasedAt,
    this.paidAt,
    this.isUserAccepted,
    this.payments = const [],
    this.totalPaid,
    this.remaining,
  });

  factory MonthlySalaryData.fromJson(Map<String, dynamic> json) {
    return MonthlySalaryData(
      id: _toInt(json['id']),
      period: json['period']?.toString(),
      basicSalary: json['basic_salary']?.toString(),
      attendanceBonus: json['attendance_bonus']?.toString(),
      incentive: json['incentive']?.toString(),
      deductions: json['deductions']?.toString(),
      netSalary: json['net_salary']?.toString(),
      overtimeHours: json['overtime_hours']?.toString(),
      workingDays: _toInt(json['working_days']),
      presentDays: _toInt(json['present_days']),
      absentDays: _toInt(json['absent_days']),
      lateDays: _toInt(json['late_days']),
      halfDays: _toInt(json['half_days']),
      leaveDays: _toInt(json['leave_days']),
      holidayDays: _toInt(json['holiday_days']),
      status: json['status']?.toString(),
      releasedAt: json['released_at']?.toString(),
      paidAt: json['paid_at']?.toString(),
      isUserAccepted: json['is_user_accepted'] is bool
          ? json['is_user_accepted']
          : (json['is_user_accepted']?.toString() == '1' ||
              json['is_user_accepted']?.toString() == 'true'),
      payments: json['payments'] is List ? json['payments'] : [],
      totalPaid: json['total_paid'] is num ? json['total_paid'] : num.tryParse(json['total_paid']?.toString() ?? ''),
      remaining: json['remaining'] is num ? json['remaining'] : num.tryParse(json['remaining']?.toString() ?? ''),
    );
  }

  static int? _toInt(dynamic val) {
    if (val == null) return null;
    if (val is int) return val;
    return int.tryParse(val.toString());
  }
}
