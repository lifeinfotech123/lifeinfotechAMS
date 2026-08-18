import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/repositories/setting_repository.dart';
import 'document_event.dart';
import 'document_state.dart';

class DocumentBloc extends Bloc<DocumentEvent, DocumentState> {
  final SettingRepository repository;

  DocumentBloc(this.repository) : super(DocumentInitial()) {
    on<FetchDocumentTypesEvent>(_onFetchDocumentTypes);
    on<FetchDocumentsEvent>(_onFetchDocuments);
    on<UploadDocumentEvent>(_onUploadDocument);
  }

  Future<String?> _getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('access_token');
  }

  Future<void> _onFetchDocumentTypes(
      FetchDocumentTypesEvent event, Emitter<DocumentState> emit) async {
    emit(DocumentLoading());
    try {
      final token = await _getToken();
      if (token == null || token.isEmpty) {
        emit(DocumentError('No token found. Please login again.'));
        return;
      }
      final documentTypes = await repository.fetchDocumentTypes(token);
      emit(DocumentTypesLoaded(documentTypes));
    } catch (e) {
      emit(DocumentError(e.toString()));
    }
  }

  Future<void> _onFetchDocuments(
      FetchDocumentsEvent event, Emitter<DocumentState> emit) async {
    emit(DocumentLoading());
    try {
      final token = await _getToken();
      if (token == null || token.isEmpty) {
        emit(DocumentError('No token found. Please login again.'));
        return;
      }
      final documents = await repository.fetchDocuments(token);
      emit(DocumentsLoaded(documents));
    } catch (e) {
      emit(DocumentError(e.toString()));
    }
  }

  Future<void> _onUploadDocument(
      UploadDocumentEvent event, Emitter<DocumentState> emit) async {
    emit(DocumentLoading());
    try {
      final token = await _getToken();
      if (token == null || token.isEmpty) {
        emit(DocumentError('No token found. Please login again.'));
        return;
      }
      final document = await repository.uploadDocument(token, event.documentTypeId, event.file);
      emit(DocumentUploadSuccess(document));
    } catch (e) {
      emit(DocumentError(e.toString()));
    }
  }
}
