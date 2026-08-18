import 'package:flutter/material.dart';
import 'package:lifeinfotech_ams/feaure/setting/presentation/screens/documents_list_screen.dart';
import 'package:lifeinfotech_ams/feaure/setting/presentation/screens/letters_list_screen.dart';
import 'package:lifeinfotech_ams/feaure/setting/presentation/screens/office_timing_screen.dart';


class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.indigo,
        elevation: 0,
      ),
      backgroundColor: Colors.grey.shade100,
      body: ListView(
        padding: const EdgeInsets.all(16.0),
        children: [
          const Text(
            "General",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 10),
          _buildSettingsTile(
            context,
            icon: Icons.mark_email_read,
            color: Colors.blueAccent,
            title: 'My Letters',
            subtitle: 'View and download letters (Offer, Joining)',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const LettersListScreen()),
              );
            },
          ),
          _buildSettingsTile(
            context,
            icon: Icons.description,
            color: Colors.teal,
            title: 'My Documents',
            subtitle: 'Upload and manage KYC documents',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const DocumentsListScreen()),
              );
            },
          ),
          _buildSettingsTile(
            context,
            icon: Icons.access_time_filled,
            color: Colors.deepPurple,
            title: 'Office Timings',
            subtitle: 'Check current and monthly office timings',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const OfficeTimingScreen()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile(BuildContext context, {
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 28),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
        ),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black26),
        onTap: onTap,
      ),
    );
  }
}
