class AnnouncementResponse {
  bool? status;
  String? message;
  AnnouncementData? data;

  AnnouncementResponse({this.status, this.message, this.data});

  AnnouncementResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? AnnouncementData.fromJson(json['data']) : null;
  }
}

class AnnouncementData {
  List<Announcement>? announcements;

  AnnouncementData({this.announcements});

  AnnouncementData.fromJson(Map<String, dynamic> json) {
    if (json['data'] != null) {
      announcements = <Announcement>[];
      json['data'].forEach((v) {
        announcements!.add(Announcement.fromJson(v));
      });
    }
  }
}

class Announcement {
  int? id;
  int? employeeId;
  String? title;
  String? description;
  String? message;
  bool? isRead;
  String? createdAt;
  String? updatedAt;
  Employee? employee;

  Announcement({
    this.id,
    this.employeeId,
    this.title,
    this.description,
    this.message,
    this.isRead,
    this.createdAt,
    this.updatedAt,
    this.employee,
  });

  Announcement.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employeeId = json['employee_id'];
    title = json['title'];
    description = json['description'];
    message = json['message'];
    isRead = json['is_read'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    employee = json['employee'] != null
        ? Employee.fromJson(json['employee'])
        : null;
  }
}

class Employee {
  int? id;
  String? name;
  String? email;
  String? phone;
  String? userEid;

  Employee({this.id, this.name, this.email, this.phone, this.userEid});

  Employee.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    userEid = json['user_eid'];
  }
}
