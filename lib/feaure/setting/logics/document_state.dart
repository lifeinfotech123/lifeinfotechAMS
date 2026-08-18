import 'package:equatable/equatable.dart';
import '../data/models/document_model.dart';

abstract class DocumentState extends Equatable {
  const DocumentState();
  @override
  List<Object?> get props => [];
}

class DocumentInitial extends DocumentState {}

class DocumentLoading extends DocumentState {}

class DocumentTypesLoaded extends DocumentState {
  final List<DocumentTypeModel> documentTypes;
  const DocumentTypesLoaded(this.documentTypes);

  @override
  List<Object?> get props => [documentTypes];
}

class DocumentsLoaded extends DocumentState {
  final List<DocumentModel> documents;
  const DocumentsLoaded(this.documents);

  @override
  List<Object?> get props => [documents];
}

class DocumentUploadSuccess extends DocumentState {
  final DocumentModel document;
  const DocumentUploadSuccess(this.document);

  @override
  List<Object?> get props => [document];
}

class DocumentError extends DocumentState {
  final String message;
  const DocumentError(this.message);

  @override
  List<Object?> get props => [message];
}
