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
  // meta and links can be added if needed for pagination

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
  String? title;
  String? description;
  String? createdAt;

  Announcement({this.id, this.title, this.description, this.createdAt});

  Announcement.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    description = json['description'];
    createdAt = json['created_at'];
  }
}
