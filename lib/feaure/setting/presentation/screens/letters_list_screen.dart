import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logics/letter_bloc.dart';
import '../../logics/letter_event.dart';
import '../../logics/letter_state.dart';
import '../../data/repositories/setting_repository.dart';
import '../../../auth/data/services/auth_service.dart';
import 'letter_detail_screen.dart';

class LettersListScreen extends StatelessWidget {
  const LettersListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LetterBloc(SettingRepository(AuthService()))..add(FetchLettersEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Letters'),
          backgroundColor: Colors.blueAccent,
          elevation: 0,
        ),
        body: BlocBuilder<LetterBloc, LetterState>(
          builder: (context, state) {
            if (state is LetterLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is LetterError) {
              return Center(child: Text(state.message, style: const TextStyle(color: Colors.red)));
            } else if (state is LettersLoaded) {
              final letters = state.letters;
              if (letters.isEmpty) {
                return const Center(child: Text("No letters found"));
              }
              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: letters.length,
                itemBuilder: (context, index) {
                  final letter = letters[index];
                  return Card(
                    elevation: 3,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      leading: const CircleAvatar(
                        backgroundColor: Colors.blueAccent,
                        child: Icon(Icons.mark_email_read, color: Colors.white),
                      ),
                      title: Text(
                        letter.letterType?.toUpperCase() ?? "UNKNOWN",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(height: 4),
                          Text("Status: ${letter.status ?? 'N/A'}"),
                          const SizedBox(height: 4),
                          Text("Date: ${letter.createdAt?.split('T').first ?? ''}"),
                        ],
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LetterDetailScreen(letterId: letter.id),
                          ),
                        );
                      },
                    ),
                  );
                },
              );
            }
            return const SizedBox();
          },
        ),
      ),
    );
  }
}
