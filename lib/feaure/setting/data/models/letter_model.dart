class LetterModel {
  final int id;
  final String? source;
  final String? letterType;
  final String? status;
  final String? filePath;
  final String? createdAt;
  final int? userId;
  final String? htmlContent;
  final String? updatedAt;

  LetterModel({
    required this.id,
    this.source,
    this.letterType,
    this.status,
    this.filePath,
    this.createdAt,
    this.userId,
    this.htmlContent,
    this.updatedAt,
  });

  factory LetterModel.fromJson(Map<String, dynamic> json) {
    return LetterModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      source: json['source']?.toString(),
      letterType: json['letter_type']?.toString(),
      status: json['status']?.toString(),
      filePath: json['file_path']?.toString(),
      createdAt: json['created_at']?.toString(),
      userId: json['user_id'] != null
          ? (json['user_id'] is int ? json['user_id'] : int.tryParse(json['user_id'].toString()))
          : null,
      htmlContent: json['html_content']?.toString(),
      updatedAt: json['updated_at']?.toString(),
    );
  }
}
