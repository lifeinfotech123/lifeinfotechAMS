class AdminLoginModel {
  final String status;
  final String message;
  final String adminId;

  AdminLoginModel({
    required this.status,
    required this.message,
    required this.adminId,
  });

  factory AdminLoginModel.fromJson(Map<String, dynamic> json) {
    return AdminLoginModel(
      status: json['status'] ?? '',
      message: json['message'] ?? '',
      adminId: json['admin_id'] ?? '',
    );
  }
}
