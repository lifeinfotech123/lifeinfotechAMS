class IdCardModel {
  final bool success;
  final String message;
  final IdCardData data;

  IdCardModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory IdCardModel.fromJson(Map<String, dynamic> json) {
    return IdCardModel(
      success: json['success'] == true,
      message: json['message']?.toString() ?? '',
      data: IdCardData.fromJson(
        json['data'] ?? {},
      ),
    );
  }
}

class IdCardData {
  final int userId;
  final String employeeCode;
  final String employeeName;
  final String designation;
  final String email;
  final String phone;
  final String profilePicture;
  final CompanyInfo companyInfo;
  final CardAssets cardAssets;
  final String htmlPreview;
  final String downloadUrl;

  IdCardData({
    required this.userId,
    required this.employeeCode,
    required this.employeeName,
    required this.designation,
    required this.email,
    required this.phone,
    required this.profilePicture,
    required this.companyInfo,
    required this.cardAssets,
    required this.htmlPreview,
    required this.downloadUrl,
  });

  factory IdCardData.fromJson(
      Map<String, dynamic> json,
      ) {
    return IdCardData(
      userId: int.tryParse(
        json['user_id']?.toString() ?? '0',
      ) ??
          0,

      employeeCode:
      json['employee_code']?.toString() ?? '',

      employeeName:
      json['employee_name']?.toString() ?? '',

      designation:
      json['designation']?.toString() ?? '',

      email:
      json['email']?.toString() ?? '',

      phone:
      json['phone']?.toString() ?? '',

      profilePicture:
      json['profile_picture']?.toString() ?? '',

      companyInfo: CompanyInfo.fromJson(
        json['company_info'] ?? {},
      ),

      cardAssets: CardAssets.fromJson(
        json['card_assets'] ?? {},
      ),

      htmlPreview:
      json['html_preview']?.toString() ?? '',

      downloadUrl:
      json['download_url']?.toString() ?? '',
    );
  }
}

class CompanyInfo {
  final String companyName;
  final String companyAddress;
  final String companyPhone;
  final String companyEmail;
  final String companyWebsite;
  final String companyLogo;

  CompanyInfo({
    required this.companyName,
    required this.companyAddress,
    required this.companyPhone,
    required this.companyEmail,
    required this.companyWebsite,
    required this.companyLogo,
  });

  factory CompanyInfo.fromJson(
      Map<String, dynamic> json,
      ) {
    return CompanyInfo(
      companyName:
      json['company_name']?.toString() ?? '',

      companyAddress:
      json['company_address']?.toString() ?? '',

      companyPhone:
      json['company_phone']?.toString() ?? '',

      companyEmail:
      json['company_email']?.toString() ?? '',

      companyWebsite:
      json['company_website']?.toString() ?? '',

      companyLogo:
      json['company_logo']?.toString() ?? '',
    );
  }
}

class CardAssets {
  final String frontBg;
  final String backBg;

  CardAssets({
    required this.frontBg,
    required this.backBg,
  });

  factory CardAssets.fromJson(
      Map<String, dynamic> json,
      ) {
    return CardAssets(
      frontBg:
      json['front_bg']?.toString() ?? '',

      backBg:
      json['back_bg']?.toString() ?? '',
    );
  }
}