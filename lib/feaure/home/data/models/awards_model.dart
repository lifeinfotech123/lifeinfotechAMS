class AwardsResponse {
  bool? status;
  String? message;
  AwardsData? data;

  AwardsResponse({this.status, this.message, this.data});

  AwardsResponse.fromJson(Map<String, dynamic> json) {
    status = json['status'];
    message = json['message'];
    data = json['data'] != null ? AwardsData.fromJson(json['data']) : null;
  }
}

class AwardsData {
  int? currentPage;
  List<AwardItem>? data;
  String? firstPageUrl;
  int? from;
  int? lastPage;
  String? lastPageUrl;
  List<Links>? links;
  String? nextPageUrl;
  String? path;
  int? perPage;
  String? prevPageUrl;
  int? to;
  int? total;

  AwardsData(
      {this.currentPage,
      this.data,
      this.firstPageUrl,
      this.from,
      this.lastPage,
      this.lastPageUrl,
      this.links,
      this.nextPageUrl,
      this.path,
      this.perPage,
      this.prevPageUrl,
      this.to,
      this.total});

  AwardsData.fromJson(Map<String, dynamic> json) {
    currentPage = json['current_page'];
    if (json['data'] != null) {
      data = <AwardItem>[];
      json['data'].forEach((v) {
        data!.add(AwardItem.fromJson(v));
      });
    }
    firstPageUrl = json['first_page_url'];
    from = json['from'];
    lastPage = json['last_page'];
    lastPageUrl = json['last_page_url'];
    if (json['links'] != null) {
      links = <Links>[];
      json['links'].forEach((v) {
        links!.add(Links.fromJson(v));
      });
    }
    nextPageUrl = json['next_page_url'];
    path = json['path'];
    perPage = json['per_page'];
    prevPageUrl = json['prev_page_url'];
    to = json['to'];
    total = json['total'];
  }
}

class AwardItem {
  int? id;
  int? employeeId;
  String? awardName;
  String? awardType;
  String? awardPhoto;
  String? awardPhotoUrl;
  String? awardDate;
  String? formattedDate;
  String? description;
  bool? status;
  Employee? employee;
  String? createdAt;
  String? updatedAt;

  AwardItem(
      {this.id,
      this.employeeId,
      this.awardName,
      this.awardType,
      this.awardPhoto,
      this.awardPhotoUrl,
      this.awardDate,
      this.formattedDate,
      this.description,
      this.status,
      this.employee,
      this.createdAt,
      this.updatedAt});

  AwardItem.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    employeeId = json['employee_id'];
    awardName = json['award_name'];
    awardType = json['award_type'];
    awardPhoto = json['award_photo'];
    awardPhotoUrl = json['award_photo_url'];
    awardDate = json['award_date'];
    formattedDate = json['formatted_date'];
    description = json['description'];
    status = json['status'];
    employee = json['employee'] != null
        ? Employee.fromJson(json['employee'])
        : null;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }
}

class Employee {
  int? id;
  String? userEid;
  String? name;
  String? email;
  String? phone;
  String? profilePicture;
  Designation? designation;

  Employee(
      {this.id,
      this.userEid,
      this.name,
      this.email,
      this.phone,
      this.profilePicture,
      this.designation});

  Employee.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userEid = json['user_eid'];
    name = json['name'];
    email = json['email'];
    phone = json['phone'];
    profilePicture = json['profile_picture'];
    designation = json['designation'] != null
        ? Designation.fromJson(json['designation'])
        : null;
  }
}

class Designation {
  int? id;
  String? name;

  Designation({this.id, this.name});

  Designation.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
  }
}

class Links {
  String? url;
  String? label;
  bool? active;

  Links({this.url, this.label, this.active});

  Links.fromJson(Map<String, dynamic> json) {
    url = json['url'];
    label = json['label'];
    active = json['active'];
  }
}
