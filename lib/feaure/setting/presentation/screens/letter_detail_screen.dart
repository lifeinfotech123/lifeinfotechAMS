import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import '../../logics/letter_bloc.dart';
import '../../logics/letter_event.dart';
import '../../logics/letter_state.dart';
import '../../data/repositories/setting_repository.dart';
import '../../../auth/data/services/auth_service.dart';

class LetterDetailScreen extends StatelessWidget {
  final int letterId;

  const LetterDetailScreen({super.key, required this.letterId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LetterBloc(SettingRepository(AuthService()))..add(FetchLetterDetailEvent(letterId)),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Letter Details'),
          backgroundColor: Colors.blueAccent,
          elevation: 0,
        ),
        body: BlocBuilder<LetterBloc, LetterState>(
          builder: (context, state) {
            if (state is LetterLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is LetterError) {
              return Center(child: Text(state.message, style: const TextStyle(color: Colors.red)));
            } else if (state is LetterDetailLoaded) {
              final letter = state.letter;
              return SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Card(
                      elevation: 2,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      color: Colors.blue.shade50,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Type: ${letter.letterType?.toUpperCase() ?? 'N/A'}",
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueAccent),
                            ),
                            const SizedBox(height: 8),
                            Text("Status: ${letter.status ?? 'N/A'}"),
                            const SizedBox(height: 8),
                            Text("Created: ${letter.createdAt?.split('T').first ?? 'N/A'}"),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text("Content", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                    const Divider(),
                    if (letter.htmlContent != null)
                      Html(data: letter.htmlContent!)
                    else
                      const Text("No content available."),
                  ],
                ),
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
