class LeadStatusResponse {
  final bool? success;
  final String? message;
  final List<LeadStatus>? data;

  LeadStatusResponse({
    this.success,
    this.message,
    this.data,
  });

  factory LeadStatusResponse.fromJson(Map<String, dynamic> json) {
    return LeadStatusResponse(
      success: json['success'],
      message: json['message'],
      data: json['data'] != null
          ? List<LeadStatus>.from(
        json['data'].map(
              (x) => LeadStatus.fromJson(x),
        ),
      )
          : [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data?.map((x) => x.toJson()).toList(),
    };
  }
}

class LeadStatus {
  final int? id;
  final String? name;
  final String? color;
  final String? description;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  LeadStatus({
    this.id,
    this.name,
    this.color,
    this.description,
    this.createdAt,
    this.updatedAt,
  });

  factory LeadStatus.fromJson(Map<String, dynamic> json) {
    return LeadStatus(
      id: json['id'],
      name: json['name']?.toString().trim(),
      color: json['color'],
      description: json['description'],
      createdAt: json['created_at'] != null
          ? DateTime.tryParse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'color': color,
      'description': description,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}
 ///  Amrita Kumari

