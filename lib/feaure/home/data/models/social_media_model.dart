
///  Amrita Kumari
class SocialMediaResponse {
  final bool success;
  final String message;
  final EmployeeInfo? employeeInfo;
  final SocialMediaPagination data;

  SocialMediaResponse({
    required this.success,
    required this.message,
    this.employeeInfo,
    required this.data,
  });

  factory SocialMediaResponse.fromJson(Map<String, dynamic> json) {
    return SocialMediaResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      employeeInfo: json['employee_info'] != null
          ? EmployeeInfo.fromJson(json['employee_info'])
          : null,
      data: SocialMediaPagination.fromJson(
        json['data'] ?? {},
      ),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'employee_info': employeeInfo?.toJson(),
      'data': data.toJson(),
    };
  }
}

// =============================================================
// EMPLOYEE INFO MODEL
// =============================================================

class EmployeeInfo {
  final int id;
  final String name;
  final String designation;
  final String profilePicture;

  EmployeeInfo({
    required this.id,
    required this.name,
    required this.designation,
    required this.profilePicture,
  });

  factory EmployeeInfo.fromJson(Map<String, dynamic> json) {
    return EmployeeInfo(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      designation: json['designation'] ?? '',
      profilePicture: json['profile_picture'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'designation': designation,
      'profile_picture': profilePicture,
    };
  }
}

// =============================================================
// PAGINATION MODEL
// =============================================================

class SocialMediaPagination {
  final int currentPage;
  final List<SocialMediaPoster> data;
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

  SocialMediaPagination({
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

  factory SocialMediaPagination.fromJson(
      Map<String, dynamic> json,
      ) {
    return SocialMediaPagination(
      currentPage: json['current_page'] ?? 1,

      data: (json['data'] as List? ?? [])
          .map(
            (e) => SocialMediaPoster.fromJson(
          e,
        ),
      )
          .toList(),

      firstPageUrl: json['first_page_url'],
      from: json['from'],
      lastPage: json['last_page'],
      lastPageUrl: json['last_page_url'],

      links: (json['links'] as List? ?? [])
          .map(
            (e) => PaginationLink.fromJson(
          e,
        ),
      )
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
// SOCIAL MEDIA POSTER MODEL
// =============================================================

class SocialMediaPoster {
  final int id;
  final String title;
  final String type;
  final String? festivalName;
  final int? year;
  final String? companyName;
  final String? image;
  final String? logo;
  final String? video;
  final String? videoUrl;
  final String? youtubeUrl;
  final String? description;
  final String? startDate;
  final String? endDate;
  final bool isActive;
  final CreatedBy? createdBy;
  final String? createdAt;

  SocialMediaPoster({
    required this.id,
    required this.title,
    required this.type,
    this.festivalName,
    this.year,
    this.companyName,
    this.image,
    this.logo,
    this.video,
    this.videoUrl,
    this.youtubeUrl,
    this.description,
    this.startDate,
    this.endDate,
    required this.isActive,
    this.createdBy,
    this.createdAt,
  });

  factory SocialMediaPoster.fromJson(
      Map<String, dynamic> json,
      ) {
    return SocialMediaPoster(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      type: json['type'] ?? '',
      festivalName: json['festival_name'],
      year: json['year'],
      companyName: json['company_name'],
      image: json['image'],
      logo: json['logo'],
      video: json['video'],
      videoUrl: json['video_url'],
      youtubeUrl: json['youtube_url'],
      description: json['description'],
      startDate: json['start_date'],
      endDate: json['end_date'],
      isActive: json['is_active'] ?? false,

      createdBy: json['created_by'] != null
          ? CreatedBy.fromJson(
        json['created_by'],
      )
          : null,

      createdAt: json['created_at'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'type': type,
      'festival_name': festivalName,
      'year': year,
      'company_name': companyName,
      'image': image,
      'logo': logo,
      'video': video,
      'video_url': videoUrl,
      'youtube_url': youtubeUrl,
      'description': description,
      'start_date': startDate,
      'end_date': endDate,
      'is_active': isActive,
      'created_by': createdBy?.toJson(),
      'created_at': createdAt,
    };
  }
}

// =============================================================
// CREATED BY MODEL
// =============================================================

class CreatedBy {
  final int id;
  final String name;
  final String email;
  final String profilePicture;

  CreatedBy({
    required this.id,
    required this.name,
    required this.email,
    required this.profilePicture,
  });

  factory CreatedBy.fromJson(
      Map<String, dynamic> json,
      ) {
    return CreatedBy(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      profilePicture: json['profile_picture'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'profile_picture': profilePicture,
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

  factory PaginationLink.fromJson(
      Map<String, dynamic> json,
      ) {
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
}
