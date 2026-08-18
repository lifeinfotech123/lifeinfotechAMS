import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart';
import '../../logics/document_bloc.dart';
import '../../logics/document_event.dart';
import '../../logics/document_state.dart';
import '../../data/models/document_model.dart';
import '../../data/repositories/setting_repository.dart';
import '../../../auth/data/services/auth_service.dart';

class UploadDocumentScreen extends StatefulWidget {
  const UploadDocumentScreen({super.key});

  @override
  State<UploadDocumentScreen> createState() => _UploadDocumentScreenState();
}

class _UploadDocumentScreenState extends State<UploadDocumentScreen> {
  DocumentTypeModel? _selectedType;
  File? _selectedFile;

  void _pickFile() async {
    FilePickerResult? result = await FilePicker.pickFiles();
    if (result != null) {
      setState(() {
        _selectedFile = File(result.files.single.path!);
      });
    }
  }

  void _upload() {
    if (_selectedType == null || _selectedFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Select type and file")));
      return;
    }
    context.read<DocumentBloc>().add(UploadDocumentEvent(_selectedType!.id, _selectedFile!));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DocumentBloc(SettingRepository(AuthService()))..add(FetchDocumentTypesEvent()),
      child: BlocListener<DocumentBloc, DocumentState>(
        listener: (context, state) {
          if (state is DocumentUploadSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Upload Successful")));
            Navigator.pop(context, true);
          } else if (state is DocumentError) {
             ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        child: Scaffold(
          appBar: AppBar(
            title: const Text('Upload Document'),
            backgroundColor: Colors.teal,
          ),
          body: BlocBuilder<DocumentBloc, DocumentState>(
            buildWhen: (previous, current) => current is DocumentTypesLoaded || current is DocumentLoading,
            builder: (context, state) {
              if (state is DocumentLoading) {
                return const Center(child: CircularProgressIndicator());
              } else if (state is DocumentTypesLoaded) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      DropdownButtonFormField<DocumentTypeModel>(
                        decoration: InputDecoration(
                          labelText: 'Document Type',
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        value: _selectedType,
                        items: state.documentTypes.map((type) {
                          return DropdownMenuItem(
                            value: type,
                            child: Text(type.documentName ?? type.shortname ?? ''),
                          );
                        }).toList(),
                        onChanged: (val) => setState(() => _selectedType = val),
                      ),
                      const SizedBox(height: 20),
                      InkWell(
                        onTap: _pickFile,
                        child: Container(
                          height: 150,
                          decoration: BoxDecoration(
                            border: Border.all(color: Colors.teal, style: BorderStyle.solid),
                            borderRadius: BorderRadius.circular(12),
                            color: Colors.teal.shade50,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.cloud_upload, size: 50, color: Colors.teal),
                              const SizedBox(height: 10),
                              Text(_selectedFile == null ? 'Tap to select file' : _selectedFile!.path.split('\\').last.split('/').last),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 30),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))
                        ),
                        onPressed: _upload,
                        child: const Text('Upload', style: TextStyle(fontSize: 16)),
                      )
                    ],
                  ),
                );
              }
              return const SizedBox();
            },
          ),
        ),
      ),
    );
  }
}
