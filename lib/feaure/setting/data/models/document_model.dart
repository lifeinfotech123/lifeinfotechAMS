class DocumentTypeModel {
  final int id;
  final String? shortname;
  final String? documentName;

  DocumentTypeModel({
    required this.id,
    this.shortname,
    this.documentName,
  });

  factory DocumentTypeModel.fromJson(Map<String, dynamic> json) {
    return DocumentTypeModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      shortname: json['shortname']?.toString(),
      documentName: json['document_name']?.toString(),
    );
  }
}

class DocumentModel {
  final int id;
  final int? userId;
  final dynamic documentTypeId;
  final String? filePath;
  final String? createdAt;
  final String? updatedAt;
  final DocumentTypeModel? documentType;

  DocumentModel({
    required this.id,
    this.userId,
    this.documentTypeId,
    this.filePath,
    this.createdAt,
    this.updatedAt,
    this.documentType,
  });

  factory DocumentModel.fromJson(Map<String, dynamic> json) {
    return DocumentModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()) ?? 0,
      userId: json['user_id'] != null
          ? (json['user_id'] is int ? json['user_id'] : int.tryParse(json['user_id'].toString()))
          : null,
      documentTypeId: json['document_type_id'],
      filePath: json['file_path']?.toString(),
      createdAt: json['created_at']?.toString(),
      updatedAt: json['updated_at']?.toString(),
      documentType: json['document_type'] != null 
          ? DocumentTypeModel.fromJson(json['document_type']) 
          : null,
    );
  }
}
