import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../logics/document_bloc.dart';
import '../../logics/document_event.dart';
import '../../logics/document_state.dart';
import '../../data/repositories/setting_repository.dart';
import '../../../auth/data/services/auth_service.dart';
import 'upload_document_screen.dart';

class DocumentsListScreen extends StatelessWidget {
  const DocumentsListScreen({super.key});

  void _downloadDocument(String? filePath) async {
    if (filePath == null) return;
    final Uri url = Uri.parse("https://office.lifeinfotechinstitute.com/api/$filePath");
    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
      debugPrint('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DocumentBloc(SettingRepository(AuthService()))..add(FetchDocumentsEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('My Documents'),
          backgroundColor: Colors.teal,
          elevation: 0,
        ),
        body: BlocBuilder<DocumentBloc, DocumentState>(
          builder: (context, state) {
            if (state is DocumentLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is DocumentError) {
              return Center(child: Text(state.message, style: const TextStyle(color: Colors.red)));
            } else if (state is DocumentsLoaded) {
              final docs = state.documents;
              if (docs.isEmpty) {
                return const Center(child: Text("No documents found."));
              }
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: docs.length,
                itemBuilder: (context, index) {
                  final doc = docs[index];
                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.only(bottom: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    child: ListTile(
                      leading: const CircleAvatar(
                        backgroundColor: Colors.teal,
                        child: Icon(Icons.description, color: Colors.white),
                      ),
                      title: Text(doc.documentType?.documentName ?? 'Document', style: const TextStyle(fontWeight: FontWeight.bold)),
                      subtitle: Text("Uploaded: ${doc.createdAt?.split('T').first ?? 'N/A'}"),
                      trailing: IconButton(
                        icon: const Icon(Icons.download, color: Colors.teal),
                        onPressed: () => _downloadDocument(doc.filePath),
                      ),
                    ),
                  );
                },
              );
            }
            return const SizedBox();
          },
        ),
        floatingActionButton: Builder(
          builder: (context) {
            return FloatingActionButton.extended(
              onPressed: () async {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const UploadDocumentScreen()),
                );
                if (result == true) {
                  context.read<DocumentBloc>().add(FetchDocumentsEvent());
                }
              },
              label: const Text('Upload'),
              icon: const Icon(Icons.upload_file),
              backgroundColor: Colors.teal,
            );
          }
        ),
      ),
    );
  }
}
