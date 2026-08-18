/// Safe integer parsing helper
int _parseInt(dynamic value) {
  if (value == null) return 0;
  if (value is int) return value;
  if (value is String) return int.tryParse(value) ?? 0;
  if (value is double) return value.toInt();
  return 0;
}

/// Safe nullable integer parsing helper
int? _parseIntNullable(dynamic value) {
  if (value == null) return null;
  if (value is int) return value;
  if (value is String) return int.tryParse(value);
  if (value is double) return value.toInt();
  return null;
}

/// Model for Lead Status
class LeadStatus {
  final int id;
  final String name;
  final String color;
  final String? description;

  LeadStatus({
    required this.id,
    required this.name,
    required this.color,
    this.description,
  });

  factory LeadStatus.fromJson(Map<String, dynamic> json) {
    return LeadStatus(
      id: _parseInt(json['id']),
      name: json['name']?.toString() ?? '',
      color: json['color']?.toString() ?? '',
      description: json['description']?.toString(),
    );
  }
}

/// Model for Lead Source
class LeadSource {
  final int id;
  final String name;
  final String? icon;

  LeadSource({
    required this.id,
    required this.name,
    this.icon,
  });

  factory LeadSource.fromJson(Map<String, dynamic> json) {
    return LeadSource(
      id: _parseInt(json['id']),
      name: json['name']?.toString() ?? '',
      icon: json['icon']?.toString(),
    );
  }
}

/// Model for Lead Tag
class LeadTag {
  final int id;
  final String name;
  final String color;

  LeadTag({
    required this.id,
    required this.name,
    required this.color,
  });

  factory LeadTag.fromJson(Map<String, dynamic> json) {
    return LeadTag(
      id: _parseInt(json['id']),
      name: json['name']?.toString() ?? '',
      color: json['color']?.toString() ?? '',
    );
  }
}

/// Model for Service Category
class ServiceCategory {
  final int id;
  final String name;
  final String? description;
  final int isActive;

  ServiceCategory({
    required this.id,
    required this.name,
    this.description,
    required this.isActive,
  });

  factory ServiceCategory.fromJson(Map<String, dynamic> json) {
    return ServiceCategory(
      id: _parseInt(json['id']),
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString(),
      isActive: _parseInt(json['is_active']),
    );
  }
}

/// Model for Service Sub Category
class ServiceSubCategory {
  final int id;
  final int serviceCategoryId;
  final String name;
  final String? description;
  final int isActive;

  ServiceSubCategory({
    required this.id,
    required this.serviceCategoryId,
    required this.name,
    this.description,
    required this.isActive,
  });

  factory ServiceSubCategory.fromJson(Map<String, dynamic> json) {
    return ServiceSubCategory(
      id: _parseInt(json['id']),
      serviceCategoryId: _parseInt(json['service_category_id']),
      name: json['name']?.toString() ?? '',
      description: json['description']?.toString(),
      isActive: _parseInt(json['is_active']),
    );
  }
}

/// Model for Latest Remark (only in detail response)
class LatestRemark {
  final int id;
  final int leadId;
  final String date;
  final String time;
  final String leadTagId;
  final String remark;

  LatestRemark({
    required this.id,
    required this.leadId,
    required this.date,
    required this.time,
    required this.leadTagId,
    required this.remark,
  });

  factory LatestRemark.fromJson(Map<String, dynamic> json) {
    return LatestRemark(
      id: _parseInt(json['id']),
      leadId: _parseInt(json['lead_id']),
      date: json['date']?.toString() ?? '',
      time: json['time']?.toString() ?? '',
      leadTagId: json['lead_tag_id']?.toString() ?? '',
      remark: json['remark']?.toString() ?? '',
    );
  }
}

/// Model for a single Lead
class Lead {
  final int id;
  final String name;
  final String? email;
  final String? phone;
  final String? company;
  final String? website;
  final String? leadValue;
  final String? message;
  final int statusId;
  final int sourceId;
  final int serviceCategoryId;
  final int serviceSubCategoryId;
  final int? assignedTo;
  final int? createdBy;
  final int? updatedBy;
  final String? createdAt;
  final String? updatedAt;
  final int? leadTagId;
  final LeadStatus? status;
  final LeadSource? source;
  final LeadTag? tag;
  final ServiceCategory? serviceCategory;
  final ServiceSubCategory? serviceSubCategory;
  final LatestRemark? latestRemark;

  Lead({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    this.company,
    this.website,
    this.leadValue,
    this.message,
    required this.statusId,
    required this.sourceId,
    required this.serviceCategoryId,
    required this.serviceSubCategoryId,
    this.assignedTo,
    this.createdBy,
    this.updatedBy,
    this.createdAt,
    this.updatedAt,
    this.leadTagId,
    this.status,
    this.source,
    this.tag,
    this.serviceCategory,
    this.serviceSubCategory,
    this.latestRemark,
  });

  factory Lead.fromJson(Map<String, dynamic> json) {
    return Lead(
      id: _parseInt(json['id']),
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString(),
      phone: json['phone']?.toString(),
      company: json['company']?.toString(),
      website: json['website']?.toString(),
      leadValue: json['lead_value']?.toString(),
      message: json['message']?.toString(),
      statusId: _parseInt(json['status_id']),
      sourceId: _parseInt(json['source_id']),
      serviceCategoryId: _parseInt(json['service_category_id']),
      serviceSubCategoryId: _parseInt(json['service_sub_category_id']),
      assignedTo: _parseIntNullable(json['assigned_to']),
      createdBy: _parseIntNullable(json['created_by']),
      updatedBy: _parseIntNullable(json['updated_by']),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
      leadTagId: _parseIntNullable(json['lead_tag_id']),
      status: json['status'] != null ? LeadStatus.fromJson(json['status']) : null,
      source: json['source'] != null ? LeadSource.fromJson(json['source']) : null,
      tag: json['tag'] != null ? LeadTag.fromJson(json['tag']) : null,
      serviceCategory: json['service_category'] != null
          ? ServiceCategory.fromJson(json['service_category'])
          : null,
      serviceSubCategory: json['service_sub_category'] != null
          ? ServiceSubCategory.fromJson(json['service_sub_category'])
          : null,
      latestRemark: json['latest_remark'] != null
          ? LatestRemark.fromJson(json['latest_remark'])
          : null,
    );
  }
}

/// Response for GET /api/leads (paginated list)
class LeadsListResponse {
  final bool success;
  final String message;
  final int currentPage;
  final int lastPage;
  final int total;
  final int perPage;
  final List<Lead> leads;

  LeadsListResponse({
    required this.success,
    required this.message,
    required this.currentPage,
    required this.lastPage,
    required this.total,
    required this.perPage,
    required this.leads,
  });

  factory LeadsListResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>? ?? {};
    final leadsList = (data['data'] as List<dynamic>?)
            ?.map((e) => Lead.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [];

    return LeadsListResponse(
      success: json['success'] ?? false,
      message: json['message']?.toString() ?? '',
      currentPage: _parseInt(data['current_page']),
      lastPage: _parseInt(data['last_page']),
      total: _parseInt(data['total']),
      perPage: _parseInt(data['per_page']),
      leads: leadsList,
    );
  }
}

/// Response for POST /api/leads (create lead)
class CreateLeadResponse {
  final bool success;
  final String message;
  final Lead? lead;

  CreateLeadResponse({
    required this.success,
    required this.message,
    this.lead,
  });

  factory CreateLeadResponse.fromJson(Map<String, dynamic> json) {
    return CreateLeadResponse(
      success: json['success'] ?? false,
      message: json['message']?.toString() ?? '',
      lead: json['data'] != null ? Lead.fromJson(json['data']) : null,
    );
  }
}

/// Response for GET /api/leads/today
class TodayLeadsResponse {
  final bool success;
  final String message;
  final List<Lead> leads;

  TodayLeadsResponse({
    required this.success,
    required this.message,
    required this.leads,
  });

  factory TodayLeadsResponse.fromJson(Map<String, dynamic> json) {
    final data = json['data'];
    List<Lead> leadsList = [];

    if (data is List) {
      leadsList = data
          .map((e) => Lead.fromJson(e as Map<String, dynamic>))
          .toList();
    }

    return TodayLeadsResponse(
      success: json['success'] ?? false,
      message: json['message']?.toString() ?? '',
      leads: leadsList,
    );
  }
}

/// Response for GET /api/leads/{id} (single lead detail)
class LeadDetailResponse {
  final bool success;
  final Lead? lead;

  LeadDetailResponse({
    required this.success,
    this.lead,
  });

  factory LeadDetailResponse.fromJson(Map<String, dynamic> json) {
    return LeadDetailResponse(
      success: json['success'] ?? false,
      lead: json['data'] != null ? Lead.fromJson(json['data']) : null,
    );
  }
}

/// Model for a Single Lead Remark
class LeadRemarkItem {
  final int id;
  final int leadId;
  final String date;
  final String time;
  final String leadTagId;
  final String remark;

  LeadRemarkItem({
    required this.id,
    required this.leadId,
    required this.date,
    required this.time,
    required this.leadTagId,
    required this.remark,
  });

  factory LeadRemarkItem.fromJson(Map<String, dynamic> json) {
    return LeadRemarkItem(
      id: _parseInt(json['id']),
      leadId: _parseInt(json['lead_id']),
      date: json['date']?.toString() ?? '',
      time: json['time']?.toString() ?? '',
      leadTagId: json['lead_tag_id']?.toString() ?? '',
      remark: json['remark']?.toString() ?? '',
    );
  }
}

/// Response for GET /api/leads/{id}/Remarks
class LeadRemarksResponse {
  final bool success;
  final List<LeadRemarkItem> data;

  LeadRemarksResponse({
    required this.success,
    required this.data,
  });

  factory LeadRemarksResponse.fromJson(Map<String, dynamic> json) {
    List<LeadRemarkItem> remarks = [];
    if (json['data'] is List) {
      remarks = (json['data'] as List)
          .map((e) => LeadRemarkItem.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    return LeadRemarksResponse(
      success: json['success'] ?? false,
      data: remarks,
    );
  }
}

/// Response for POST /api/leads/{id}/Remarks
class AddLeadRemarkResponse {
  final bool success;
  final String message;
  final LeadRemarkItem? data;

  AddLeadRemarkResponse({
    required this.success,
    required this.message,
    this.data,
  });

  factory AddLeadRemarkResponse.fromJson(Map<String, dynamic> json) {
    return AddLeadRemarkResponse(
      success: json['success'] ?? false,
      message: json['message']?.toString() ?? '',
      data: json['data'] != null ? LeadRemarkItem.fromJson(json['data']) : null,
    );
  }
}

/// Model for a Single Lead Activity
class LeadActivityItem {
  final int id;
  final int leadId;
  final int userId;
  final String activityType;
  final String description;
  final String createdAt;
  final String updatedAt;
  final String? userName;

  LeadActivityItem({
    required this.id,
    required this.leadId,
    required this.userId,
    required this.activityType,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
    this.userName,
  });

  factory LeadActivityItem.fromJson(Map<String, dynamic> json) {
    return LeadActivityItem(
      id: _parseInt(json['id']),
      leadId: _parseInt(json['lead_id']),
      userId: _parseInt(json['user_id']),
      activityType: json['activity_type']?.toString() ?? '',
      description: json['description']?.toString() ?? '',
      createdAt: json['created_at']?.toString() ?? '',
      updatedAt: json['updated_at']?.toString() ?? '',
      userName: json['user'] != null ? json['user']['name'] : null,
    );
  }
}

/// Response for GET /api/leads/{id}/activities
class LeadActivitiesResponse {
  final bool success;
  final List<LeadActivityItem> data;

  LeadActivitiesResponse({
    required this.success,
    required this.data,
  });

  factory LeadActivitiesResponse.fromJson(Map<String, dynamic> json) {
    List<LeadActivityItem> activities = [];
    if (json['data'] is List) {
      activities = (json['data'] as List)
          .map((e) => LeadActivityItem.fromJson(e as Map<String, dynamic>))
          .toList();
    }
    return LeadActivitiesResponse(
      success: json['success'] ?? false,
      data: activities,
    );
  }
}

/// Response for POST /api/leads/{id}/activities
class AddLeadActivityResponse {
  final bool success;
  final String message;
  final LeadActivityItem? data;

  AddLeadActivityResponse({
    required this.success,
    required this.message,
    this.data,
  });

  factory AddLeadActivityResponse.fromJson(Map<String, dynamic> json) {
    return AddLeadActivityResponse(
      success: json['success'] ?? false,
      message: json['message']?.toString() ?? '',
      data: json['data'] != null ? LeadActivityItem.fromJson(json['data']) : null,
    );
  }
}
