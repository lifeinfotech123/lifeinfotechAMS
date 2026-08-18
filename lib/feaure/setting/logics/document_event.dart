import 'dart:io';
import 'package:equatable/equatable.dart';

abstract class DocumentEvent extends Equatable {
  const DocumentEvent();
  @override
  List<Object?> get props => [];
}

class FetchDocumentTypesEvent extends DocumentEvent {}

class FetchDocumentsEvent extends DocumentEvent {}

class UploadDocumentEvent extends DocumentEvent {
  final int documentTypeId;
  final File file;

  const UploadDocumentEvent(this.documentTypeId, this.file);

  @override
  List<Object?> get props => [documentTypeId, file];
}
