import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import '../../logics/announcement_bloc.dart';
import '../../logics/announcement_event.dart';
import '../../logics/announcement_state.dart';

class AnouncementScreen extends StatefulWidget {
  const AnouncementScreen({super.key});

  @override
  State<AnouncementScreen> createState() => _AnouncementScreenState();
}

class _AnouncementScreenState extends State<AnouncementScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AnnouncementBloc>().add(FetchAnnouncementsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text("Announcements"),
        backgroundColor: const Color(0xFF1A237E),
        elevation: 0,
      ),
      body: BlocBuilder<AnnouncementBloc, AnnouncementState>(
        builder: (context, state) {
          if (state is AnnouncementLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is AnnouncementError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(state.message),
                  ElevatedButton(
                    onPressed: () {
                      context.read<AnnouncementBloc>().add(FetchAnnouncementsEvent());
                    },
                    child: const Text("Retry"),
                  )
                ],
              ),
            );
          } else if (state is AnnouncementLoaded) {
            if (state.announcements.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.notifications_off_outlined,
                        size: 64, color: Colors.grey.shade400),
                    const SizedBox(height: 16),
                    Text(
                      "No announcements found",
                      style: TextStyle(
                          fontSize: 18,
                          color: Colors.grey.shade600,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.announcements.length,
              itemBuilder: (context, index) {
                final item = state.announcements[index];
                String dateStr = "N/A";
                if (item.createdAt != null) {
                  try {
                    final date = DateTime.parse(item.createdAt!);
                    dateStr = DateFormat('dd MMM yyyy, hh:mm a').format(date);
                  } catch (_) {}
                }

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Theme(
                    data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                    child: ExpansionTile(
                      leading: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1A237E).withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.campaign, color: Color(0xFF1A237E)),
                      ),
                      title: Text(
                        item.title ?? "No Title",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Color(0xFF1A237E),
                        ),
                      ),
                      subtitle: Text(
                        dateStr,
                        style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              item.description ?? "No details available",
                              style: TextStyle(
                                fontSize: 14,
                                height: 1.5,
                                color: Colors.grey.shade800,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}
