import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/presentation/screens/lead_detail_Screen.dart';
import 'package:lifeinfotech_ams/feaure/assigned_project/presentation/screens/assigned_project_detail_screen.dart';

class MyCurrentProjectWidget extends StatelessWidget {
  final VoidCallback onpress;
  final String role;
  
  const MyCurrentProjectWidget({
    super.key, 
    required this.onpress, 
    required this.role
  });

  bool _isTelecaller(String r) => r.toLowerCase().contains('telecaller');

  Future<void> _makeCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    try {
      if (await canLaunchUrl(launchUri)) {
        await launchUrl(launchUri);
      }
    } catch (e) {
      debugPrint('Could not launch $launchUri');
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isTele = _isTelecaller(role);

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [
          if (isTele) ...[
            // Static Client List for Telecallers
            _buildListItem(
              title: 'Amit Kumar',
              subtitle: 'Client - Web Dev',
              icon: Icons.person_outline,
              color: Colors.green,
              onTap: () => Get.to(() => const LeadDetailScreen(leadId: 72)),
              trailing: IconButton(
                onPressed: () => _makeCall('9876543210'),
                icon: const Icon(Icons.call, color: Colors.green, size: 18),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.green.withOpacity(0.1),
                  padding: const EdgeInsets.all(8),
                ),
              ),
            ),
            _buildListItem(
              title: 'Sagar Singh',
              subtitle: 'Client - App Design',
              icon: Icons.person_outline,
              color: Colors.green,
              onTap: () => Get.to(() => const LeadDetailScreen(leadId: 73)),
              trailing: IconButton(
                onPressed: () => _makeCall('8877665544'),
                icon: const Icon(Icons.call, color: Colors.green, size: 18),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.green.withOpacity(0.1),
                  padding: const EdgeInsets.all(8),
                ),
              ),
            ),
            _buildListItem(
              title: 'Rahul Sharma',
              subtitle: 'Client - SEO Service',
              icon: Icons.person_outline,
              color: Colors.green,
              onTap: () => Get.to(() => const LeadDetailScreen(leadId: 74)),
              trailing: IconButton(
                onPressed: () => _makeCall('7766554433'),
                icon: const Icon(Icons.call, color: Colors.green, size: 18),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.green.withOpacity(0.1),
                  padding: const EdgeInsets.all(8),
                ),
              ),
            ),
          ] else ...[
            // Static Project List for Developers
            _buildListItem(
              title: 'AMS Mobile App',
              subtitle: 'Task: UI Refactoring',
              icon: Icons.code_rounded,
              color: const Color(0xFF3949AB),
              onTap: () => Get.to(() => const AssignedProjectDetailScreen(projectId: 186)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 12, color: Color(0xFF3949AB)),
            ),
            _buildListItem(
              title: 'Inventory CRM',
              subtitle: 'Task: API Integration',
              icon: Icons.storage_rounded,
              color: const Color(0xFF3949AB),
              onTap: () => Get.to(() => const AssignedProjectDetailScreen(projectId: 186)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 12, color: Color(0xFF3949AB)),
            ),
            _buildListItem(
              title: 'E-learning Portal',
              subtitle: 'Task: Bug Fixing',
              icon: Icons.bug_report_outlined,
              color: const Color(0xFF3949AB),
              onTap: () => Get.to(() => const AssignedProjectDetailScreen(projectId: 186)),
              trailing: const Icon(Icons.arrow_forward_ios, size: 12, color: Color(0xFF3949AB)),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildListItem({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Widget trailing,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 260,
        margin: const EdgeInsets.only(right: 12, bottom: 4, top: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.1)),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, size: 22, color: color),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      color: Colors.grey.shade800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            trailing,
          ],
        ),
      ),
    );
  }
}
