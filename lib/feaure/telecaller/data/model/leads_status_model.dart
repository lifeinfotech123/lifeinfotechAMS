class FollowUpLeadResponse {
  final bool success;
  final String message;
  final LeadPagination data;

  FollowUpLeadResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory FollowUpLeadResponse.fromJson(Map<String, dynamic> json) {
    return FollowUpLeadResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      data: LeadPagination.fromJson(json['data'] ?? {}),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'data': data.toJson(),
    };
  }
}

// =============================================================
// PAGINATION MODEL
// =============================================================

class LeadPagination {
  final int currentPage;
  final List<Lead> data;
  final String? firstPageUrl;
  final int? from;
  final int? lastPage;
  final String? lastPageUrl;
  final List<PaginationLink> links;
  final String? nextPageUrl;
  final String? path;
  final int? perPage;
  final String? prevPageUrl;
  final int? to;
  final int? total;

  LeadPagination({
    required this.currentPage,
    required this.data,
    this.firstPageUrl,
    this.from,
    this.lastPage,
    this.lastPageUrl,
    required this.links,
    this.nextPageUrl,
    this.path,
    this.perPage,
    this.prevPageUrl,
    this.to,
    this.total,
  });

  factory LeadPagination.fromJson(Map<String, dynamic> json) {
    return LeadPagination(
      currentPage: json['current_page'] ?? 1,
      data: (json['data'] as List? ?? [])
          .map((e) => Lead.fromJson(e))
          .toList(),
      firstPageUrl: json['first_page_url'],
      from: json['from'],
      lastPage: json['last_page'],
      lastPageUrl: json['last_page_url'],
      links: (json['links'] as List? ?? [])
          .map((e) => PaginationLink.fromJson(e))
          .toList(),
      nextPageUrl: json['next_page_url'],
      path: json['path'],
      perPage: json['per_page'],
      prevPageUrl: json['prev_page_url'],
      to: json['to'],
      total: json['total'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'current_page': currentPage,
      'data': data.map((e) => e.toJson()).toList(),
      'first_page_url': firstPageUrl,
      'from': from,
      'last_page': lastPage,
      'last_page_url': lastPageUrl,
      'links': links.map((e) => e.toJson()).toList(),
      'next_page_url': nextPageUrl,
      'path': path,
      'per_page': perPage,
      'prev_page_url': prevPageUrl,
      'to': to,
      'total': total,
    };
  }
}

// =============================================================
// LEAD MODEL
// =============================================================

class Lead {
  final int id;
  final String name;
  final String? email;
  final String? phone;
  final String? company;
  final String? website;
  final String? leadValue;
  final String? message;

  final int? statusId;
  final int? sourceId;
  final int? serviceCategoryId;
  final int? serviceSubCategoryId;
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

  Lead({
    required this.id,
    required this.name,
    this.email,
    this.phone,
    this.company,
    this.website,
    this.leadValue,
    this.message,
    this.statusId,
    this.sourceId,
    this.serviceCategoryId,
    this.serviceSubCategoryId,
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
  });

  factory Lead.fromJson(Map<String, dynamic> json) {
    return Lead(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'],
      phone: json['phone'],
      company: json['company'],
      website: json['website'],
      leadValue: json['lead_value']?.toString(),
      message: json['message'],
      statusId: json['status_id'],
      sourceId: json['source_id'],
      serviceCategoryId: json['service_category_id'],
      serviceSubCategoryId: json['service_sub_category_id'],
      assignedTo: json['assigned_to'],
      createdBy: json['created_by'],
      updatedBy: json['updated_by'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
      leadTagId: json['lead_tag_id'],

      status: json['status'] != null
          ? LeadStatus.fromJson(json['status'])
          : null,

      source: json['source'] != null
          ? LeadSource.fromJson(json['source'])
          : null,

      tag: json['tag'] != null
          ? LeadTag.fromJson(json['tag'])
          : null,

      serviceCategory: json['service_category'] != null
          ? ServiceCategory.fromJson(json['service_category'])
          : null,

      serviceSubCategory: json['service_sub_category'] != null
          ? ServiceSubCategory.fromJson(json['service_sub_category'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'company': company,
      'website': website,
      'lead_value': leadValue,
      'message': message,
      'status_id': statusId,
      'source_id': sourceId,
      'service_category_id': serviceCategoryId,
      'service_sub_category_id': serviceSubCategoryId,
      'assigned_to': assignedTo,
      'created_by': createdBy,
      'updated_by': updatedBy,
      'created_at': createdAt,
      'updated_at': updatedAt,
      'lead_tag_id': leadTagId,
      'status': status?.toJson(),
      'source': source?.toJson(),
      'tag': tag?.toJson(),
      'service_category': serviceCategory?.toJson(),
      'service_sub_category': serviceSubCategory?.toJson(),
    };
  }
}

// =============================================================
// STATUS MODEL
// =============================================================

class LeadStatus {
  final int id;
  final String name;
  final String? color;
  final String? description;
  final String? createdAt;
  final String? updatedAt;

  LeadStatus({
    required this.id,
    required this.name,
    this.color,
    this.description,
    this.createdAt,
    this.updatedAt,
  });

  factory LeadStatus.fromJson(Map<String, dynamic> json) {
    return LeadStatus(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      color: json['color'],
      description: json['description'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'color': color,
      'description': description,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

// =============================================================
// SOURCE MODEL
// =============================================================

class LeadSource {
  final int id;
  final String name;
  final String? icon;
  final String? createdAt;
  final String? updatedAt;

  LeadSource({
    required this.id,
    required this.name,
    this.icon,
    this.createdAt,
    this.updatedAt,
  });

  factory LeadSource.fromJson(Map<String, dynamic> json) {
    return LeadSource(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      icon: json['icon'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

// =============================================================
// TAG MODEL
// =============================================================

class LeadTag {
  final int id;
  final String name;
  final String? color;
  final String? createdAt;
  final String? updatedAt;

  LeadTag({
    required this.id,
    required this.name,
    this.color,
    this.createdAt,
    this.updatedAt,
  });

  factory LeadTag.fromJson(Map<String, dynamic> json) {
    return LeadTag(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      color: json['color'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'color': color,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

// =============================================================
// SERVICE CATEGORY MODEL
// =============================================================

class ServiceCategory {
  final int id;
  final String name;
  final String? hsnCode;
  final String? description;
  final int? isActive;
  final String? createdAt;
  final String? updatedAt;

  ServiceCategory({
    required this.id,
    required this.name,
    this.hsnCode,
    this.description,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory ServiceCategory.fromJson(Map<String, dynamic> json) {
    return ServiceCategory(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      hsnCode: json['hsn_code'],
      description: json['description'],
      isActive: json['is_active'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'hsn_code': hsnCode,
      'description': description,
      'is_active': isActive,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

// =============================================================
// SERVICE SUB CATEGORY MODEL
// =============================================================

class ServiceSubCategory {
  final int id;
  final int? serviceCategoryId;
  final String name;
  final String? description;
  final int? isActive;
  final String? createdAt;
  final String? updatedAt;

  ServiceSubCategory({
    required this.id,
    this.serviceCategoryId,
    required this.name,
    this.description,
    this.isActive,
    this.createdAt,
    this.updatedAt,
  });

  factory ServiceSubCategory.fromJson(Map<String, dynamic> json) {
    return ServiceSubCategory(
      id: json['id'] ?? 0,
      serviceCategoryId: json['service_category_id'],
      name: json['name'] ?? '',
      description: json['description'],
      isActive: json['is_active'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'service_category_id': serviceCategoryId,
      'name': name,
      'description': description,
      'is_active': isActive,
      'created_at': createdAt,
      'updated_at': updatedAt,
    };
  }
}

// =============================================================
// PAGINATION LINK MODEL
// =============================================================

class PaginationLink {
  final String? url;
  final String? label;
  final int? page;
  final bool active;

  PaginationLink({
    this.url,
    this.label,
    this.page,
    required this.active,
  });

  factory PaginationLink.fromJson(Map<String, dynamic> json) {
    return PaginationLink(
      url: json['url'],
      label: json['label'],
      page: json['page'],
      active: json['active'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'url': url,
      'label': label,
      'page': page,
      'active': active,
    };
  }
}///  Amrita Kumari

