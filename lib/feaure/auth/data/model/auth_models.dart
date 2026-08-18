class ProfileResponse {
  bool? success;
  String? message;
  Data? data;

  ProfileResponse({this.success, this.message, this.data});

  ProfileResponse.fromJson(Map<String, dynamic> json) {
    // Sometimes success comes as a string "true" or "false" from API
    bool? parsedSuccess = json['success'] is bool 
        ? json['success'] 
        : (json['success']?.toString() == 'true');
        
    success = parsedSuccess;
    message = json['message'];
    data = json['data'] != null ? new Data.fromJson(json['data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['success'] = this.success;
    data['message'] = this.message;
    if (this.data != null) {
      data['data'] = this.data!.toJson();
    }
    return data;
  }
}

class LoginResponse {
  final bool? status;
  final String? message;
  final String? accessToken;
  final String? tokenType;
  final int? expiresIn;
  final Data? user;

  LoginResponse({
    this.status,
    this.message,
    this.accessToken,
    this.tokenType,
    this.expiresIn,
    this.user,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      status: json['status'] is bool ? json['status'] : (json['status']?.toString() == 'true'),
      message: json['message']?.toString(),
      accessToken: (json['token'] ?? json['access_token'])?.toString(),
      tokenType: json['token_type']?.toString(),
      expiresIn: json['expires_in'] is int ? json['expires_in'] : int.tryParse(json['expires_in']?.toString() ?? ''),
      user: json['user'] != null && json['user'] is Map<String, dynamic> 
          ? Data.fromJson(json['user']) 
          : null,
    );
  }
}

class Data {
  int? id;
  String? userEid;
  String? username;
  int? designationId;
  String? name;
  String? email;
  String? personalEmail;
  String? phone;
  String? dob;
  String? whatappNumber;
  String? officeNumber;
  String? parentNumber;
  String? aadharNumber;
  String? panNumber;
  String? companyGstNo;
  String? companyPanNo;
  String? companyWebsite;
  String? companyAddress;
  String? companyBillingAddres;
  String? address;
  String? permanentAddress;
  String? emailVerifiedAt;
  String? profilePicture;
  String? signature;
  int? isActive;
  String? lastLoginAt;
  String? lastLoginIp;
  String? currentLoginIp;
  String? lastDevice;
  String? currentDevice;
  String? probationLetter;
  String? idCard;
  String? expLetter;
  String? noticeLetter;
  String? terminationLetter;
  String? incrementLetter;
  String? offerLetter;
  String? joiningLetter;
  String? formLetter;
  String? createdAt;
  int? createdBy;
  int? updatedBy;
  String? updatedAt;
  String? deletedAt;
  Designation? designation;
  List<Roles>? roles;
  ActiveSalary? activeSalary;
  List<String>? activeProjects;
  List<String>? todayTasks;

  Data(
      {this.id,
        this.userEid,
        this.username,
        this.designationId,
        this.name,
        this.email,
        this.personalEmail,
        this.phone,
        this.dob,
        this.whatappNumber,
        this.officeNumber,
        this.parentNumber,
        this.aadharNumber,
        this.panNumber,
        this.companyGstNo,
        this.companyPanNo,
        this.companyWebsite,
        this.companyAddress,
        this.companyBillingAddres,
        this.address,
        this.permanentAddress,
        this.emailVerifiedAt,
        this.profilePicture,
        this.signature,
        this.isActive,
        this.lastLoginAt,
        this.lastLoginIp,
        this.currentLoginIp,
        this.lastDevice,
        this.currentDevice,
        this.probationLetter,
        this.idCard,
        this.expLetter,
        this.noticeLetter,
        this.terminationLetter,
        this.incrementLetter,
        this.offerLetter,
        this.joiningLetter,
        this.formLetter,
        this.createdAt,
        this.createdBy,
        this.updatedBy,
        this.updatedAt,
        this.deletedAt,
        this.designation,
        this.roles,
        this.activeSalary,
        this.activeProjects,
        this.todayTasks});

  Data.fromJson(Map<String, dynamic> json) {
    id = _toInt(json['id']);
    userEid = json['user_eid']?.toString();
    username = json['username']?.toString();
    designationId = _toInt(json['designation_id']);
    name = json['name']?.toString();
    email = json['email']?.toString();
    personalEmail = json['personal_email']?.toString();
    phone = json['phone']?.toString();
    dob = json['dob']?.toString();
    whatappNumber = json['whatapp_number']?.toString();
    officeNumber = json['office_number']?.toString();
    parentNumber = json['parent_number']?.toString();
    aadharNumber = json['aadhar_number']?.toString();
    panNumber = json['pan_number']?.toString();
    companyGstNo = json['company_gst_no']?.toString();
    companyPanNo = json['company_pan_no']?.toString();
    companyWebsite = json['company_website']?.toString();
    companyAddress = json['company_address']?.toString();
    companyBillingAddres = json['company_billing_addres']?.toString();
    address = json['address']?.toString();
    permanentAddress = json['permanent_address']?.toString();
    emailVerifiedAt = json['email_verified_at']?.toString();
    profilePicture = json['profile_picture']?.toString();
    signature = json['signature']?.toString();
    isActive = _toInt(json['is_active']);
    lastLoginAt = json['last_login_at']?.toString();
    lastLoginIp = json['last_login_ip']?.toString();
    currentLoginIp = json['current_login_ip']?.toString();
    lastDevice = json['last_device']?.toString();
    currentDevice = json['current_device']?.toString();
    probationLetter = json['probation_letter']?.toString();
    idCard = json['id_card']?.toString();
    expLetter = json['exp_letter']?.toString();
    noticeLetter = json['notice_letter']?.toString();
    terminationLetter = json['termination_letter']?.toString();
    incrementLetter = json['increment_letter']?.toString();
    offerLetter = json['offer_letter']?.toString();
    joiningLetter = json['joining_letter']?.toString();
    formLetter = json['form_letter']?.toString();
    createdAt = json['created_at']?.toString();
    createdBy = _toInt(json['created_by']);
    updatedBy = _toInt(json['updated_by']);
    updatedAt = json['updated_at']?.toString();
    deletedAt = json['deleted_at']?.toString();
    
    designation = json['designation'] != null && json['designation'] is Map<String, dynamic>
        ? new Designation.fromJson(json['designation'])
        : null;
        
    if (json['roles'] != null && json['roles'] is List) {
      roles = <Roles>[];
      json['roles'].forEach((v) {
        if (v is Map<String, dynamic>) {
          roles!.add(new Roles.fromJson(v));
        }
      });
    }
    
    activeSalary = json['active_salary'] != null && json['active_salary'] is Map<String, dynamic>
        ? new ActiveSalary.fromJson(json['active_salary'])
        : null;
        
    // Assuming active projects and todayTasks are properly typed lists. Let's just keep them empty for now.
    activeProjects = [];
    todayTasks = [];
  }

  int? _toInt(dynamic val) {
    if (val == null) return null;
    if (val is int) return val;
    return int.tryParse(val.toString());
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    // basic serialization skipped in toJson for brevity if not strictly needed now
    return data;
  }
}

class Designation {
  int? id;
  String? name;
  String? description;
  int? isActive;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  Designation(
      {this.id,
        this.name,
        this.description,
        this.isActive,
        this.createdAt,
        this.updatedAt,
        this.deletedAt});

  int? _toInt(dynamic val) {
    if (val == null) return null;
    if (val is int) return val;
    return int.tryParse(val.toString());
  }

  Designation.fromJson(Map<String, dynamic> json) {
    id = _toInt(json['id']);
    name = json['name']?.toString();
    description = json['description']?.toString();
    isActive = _toInt(json['is_active']);
    createdAt = json['created_at']?.toString();
    updatedAt = json['updated_at']?.toString();
    deletedAt = json['deleted_at']?.toString();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['name'] = this.name;
    data['description'] = this.description;
    data['is_active'] = this.isActive;
    data['created_at'] = this.createdAt;
    data['updated_at'] = this.updatedAt;
    data['deleted_at'] = this.deletedAt;
    return data;
  }
}

class Roles {
  int? id;
  String? name;
  int? isActive;
  String? createdAt;
  String? updatedAt;
  Pivot? pivot;
  // List<Null>? permissions; omitted for simplicity

  Roles(
      {this.id,
        this.name,
        this.isActive,
        this.createdAt,
        this.updatedAt,
        this.pivot});

  int? _toInt(dynamic val) {
    if (val == null) return null;
    if (val is int) return val;
    return int.tryParse(val.toString());
  }

  Roles.fromJson(Map<String, dynamic> json) {
    id = _toInt(json['id']);
    name = json['name']?.toString();
    isActive = _toInt(json['is_active']);
    createdAt = json['created_at']?.toString();
    updatedAt = json['updated_at']?.toString();
    pivot = json['pivot'] != null && json['pivot'] is Map<String, dynamic> 
        ? new Pivot.fromJson(json['pivot']) 
        : null;
  }

  Map<String, dynamic> toJson() {
    return {};
  }
}

class Pivot {
  int? userId;
  int? roleId;
  String? createdAt;
  String? updatedAt;

  Pivot({this.userId, this.roleId, this.createdAt, this.updatedAt});

  int? _toInt(dynamic val) {
    if (val == null) return null;
    if (val is int) return val;
    return int.tryParse(val.toString());
  }

  Pivot.fromJson(Map<String, dynamic> json) {
    userId = _toInt(json['user_id']);
    roleId = _toInt(json['role_id']);
    createdAt = json['created_at']?.toString();
    updatedAt = json['updated_at']?.toString();
  }

  Map<String, dynamic> toJson() { return {}; }
}

class ActiveSalary {
  int? id;
  int? userId;
  String? salaryAmount;
  int? isActive;
  String? effectiveFrom;
  String? effectiveTo;
  String? notes;
  String? createdAt;
  String? updatedAt;

  ActiveSalary(
      {this.id,
        this.userId,
        this.salaryAmount,
        this.isActive,
        this.effectiveFrom,
        this.effectiveTo,
        this.notes,
        this.createdAt,
        this.updatedAt});

  int? _toInt(dynamic val) {
    if (val == null) return null;
    if (val is int) return val;
    return int.tryParse(val.toString());
  }

  ActiveSalary.fromJson(Map<String, dynamic> json) {
    id = _toInt(json['id']);
    userId = _toInt(json['user_id']);
    salaryAmount = json['salary_amount']?.toString();
    isActive = _toInt(json['is_active']);
    effectiveFrom = json['effective_from']?.toString();
    effectiveTo = json['effective_to']?.toString();
    notes = json['notes']?.toString();
    createdAt = json['created_at']?.toString();
    updatedAt = json['updated_at']?.toString();
  }

  Map<String, dynamic> toJson() { return {}; }
}
