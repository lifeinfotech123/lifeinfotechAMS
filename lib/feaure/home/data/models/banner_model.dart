class BannerModel {
  final bool status;
  final String message;
  final List<BannerData> data;

  BannerModel({
    required this.status,
    required this.message,
    required this.data,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      status: json['status'] ?? false,
      message: json['message'] ?? '',
      data: json['data'] != null
          ? List<BannerData>.from(
        (json['data'] as List).map(
              (x) => BannerData.fromJson(x),
        ),
      )
          : [],
    );
  }
}

class BannerData {
  final int? id;
  final String? title;
  final String? image;
  final String? imageUrl;
  final int? sortOrder;
  final bool? status;
  final String? createdAt;
  final String? updatedAt;

  BannerData({
    this.id,
    this.title,
    this.image,
    this.imageUrl,
    this.sortOrder,
    this.status,
    this.createdAt,
    this.updatedAt,
  });

  factory BannerData.fromJson(Map<String, dynamic> json) {
    return BannerData(
      id: json['id'],
      title: json['title'],
      image: json['image'],
      imageUrl: json['image_url'],
      sortOrder: json['sort_order'],
      status: json['status'],
      createdAt: json['created_at'],
      updatedAt: json['updated_at'],
    );
  }
}