import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/presentation/screens/lead_detail_Screen.dart';
import 'package:lifeinfotech_ams/feaure/assigned_project/presentation/screens/assigned_project_detail_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../telecaller/data/model/lead_models.dart';
import '../../../../telecaller/logics/lead_bloc.dart';
import '../../../../telecaller/logics/lead_event.dart';
import '../../../../telecaller/logics/lead_state.dart';


class MyCurrentProjectWidget extends StatefulWidget {
  final VoidCallback onpress;
  final String role;

  const MyCurrentProjectWidget({
    super.key,
    required this.onpress,
    required this.role,
  });

  @override
  State<MyCurrentProjectWidget> createState() =>
      _MyCurrentProjectWidgetState();
}

class _MyCurrentProjectWidgetState
    extends State<MyCurrentProjectWidget> {

  // =============================================================
  // CHECK TELECALLER
  // =============================================================

  bool _isTelecaller(String role) {
    return role.toLowerCase().contains('telecaller');
  }

  // =============================================================
  // MAKE CALL
  // =============================================================

  Future<void> _makeCall(String? phoneNumber) async {
    if (phoneNumber == null || phoneNumber.trim().isEmpty) {
      Get.snackbar(
        'Phone Number',
        'Phone number not available',
        snackPosition: SnackPosition.BOTTOM,
        margin: const EdgeInsets.all(12),
      );
      return;
    }

    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber.trim(),
    );

    try {
      if (await canLaunchUrl(launchUri)) {
        await launchUrl(launchUri);
      } else {
        Get.snackbar(
          'Error',
          'Could not make call',
          snackPosition: SnackPosition.BOTTOM,
          margin: const EdgeInsets.all(12),
        );
      }
    } catch (e) {
      debugPrint('Could not launch $launchUri: $e');
    }
  }

  // =============================================================
  // INIT STATE
  // =============================================================

  @override
  void initState() {
    super.initState();

    // Only fetch leads for Telecaller
    if (_isTelecaller(widget.role)) {
      context.read<LeadBloc>().add(GetLeadsEvent());
    }
  }

  // =============================================================
  // BUILD
  // =============================================================

  @override
  Widget build(BuildContext context) {
    final bool isTelecaller = _isTelecaller(widget.role);

    // ===========================================================
    // TELECALLER
    // SHOW REAL ALL LEADS DATA
    // ===========================================================

    if (isTelecaller) {
      return _buildTelecallerLeads();
    }

    // ===========================================================
    // OTHER ROLES
    // SHOW PROJECTS
    // ===========================================================

    return _buildProjects();
  }

  // =============================================================
  // TELECALLER LEADS
  // =============================================================

  Widget _buildTelecallerLeads() {
    return BlocBuilder<LeadBloc, LeadState>(
      builder: (context, state) {

        // -------------------------------------------------------
        // LOADING
        // -------------------------------------------------------

        if (state is LeadLoading) {
          return SizedBox(
            height: 110,
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Color(0xFF4A6CF7),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Text(
                    'Loading leads...',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey.shade600,
                    ),
                  ),
                ],
              ),
            ),
          );
        }

        // -------------------------------------------------------
        // ERROR
        // -------------------------------------------------------

        if (state is LeadFailure) {
          return Container(
            height: 110,
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: Colors.red.withOpacity(0.15),
              ),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.red.withOpacity(0.08),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.error_outline,
                    color: Colors.red,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    state.error.toString(),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () {
                    context.read<LeadBloc>().add(GetLeadsEvent());
                  },
                  icon: const Icon(
                    Icons.refresh,
                    color: Color(0xFF4A6CF7),
                  ),
                ),
              ],
            ),
          );
        }

        // -------------------------------------------------------
        // SUCCESS
        // -------------------------------------------------------

        if (state is LeadsListSuccess) {
          final allLeads = state.leadsResponse.leads;

          // -----------------------------------------------------
          // EMPTY
          // -----------------------------------------------------

          if (allLeads.isEmpty) {
            return _buildEmptyLeads();
          }

          // -----------------------------------------------------
          // HORIZONTAL LEAD LIST
          // -----------------------------------------------------

          return SizedBox(
            height: 142,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: allLeads.length,
              itemBuilder: (context, index) {
                final lead = allLeads[index];

                return _buildLeadItem(
                  lead: lead,
                );
              },
            ),
          );
        }

        // -------------------------------------------------------
        // INITIAL / OTHER STATE
        // -------------------------------------------------------

        return const SizedBox(
          height: 110,
          child: Center(
            child: Text(
              'No leads available',
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey,
              ),
            ),
          ),
        );
      },
    );
  }

  // =============================================================
  // LEAD ITEM
  // =============================================================

  Widget _buildLeadItem({
    required Lead lead,
  }) {
    final String name =
    lead.name.trim().isNotEmpty ? lead.name : 'Unknown Lead';

    final String phone =
    lead.phone?.trim().isNotEmpty == true
        ? lead.phone!
        : 'N/A';

    final String service =
    lead.serviceCategory?.name?.trim().isNotEmpty == true
        ? lead.serviceCategory!.name!
        : 'General';

    final String status =
    lead.status?.name?.trim().isNotEmpty == true
        ? lead.status!.name!
        : 'New';

    final Color statusColor =
    _getStatusColor(lead.status?.color);

    return GestureDetector(
      onTap: () {
        Get.to(
              () => LeadDetailScreen(
            leadId: lead.id,
          ),
        );
      },
      child: Container(
        width: 285,
        margin: const EdgeInsets.only(
          right: 12,
          top: 4,
          bottom: 4,
        ),
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(
            color: const Color(0xFF4A6CF7).withOpacity(0.10),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.035),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ===================================================
            // TOP ROW
            // ===================================================

            Row(
              children: [

                // Avatar
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFF4A6CF7).withOpacity(0.10),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.person_outline_rounded,
                    color: Color(0xFF4A6CF7),
                    size: 22,
                  ),
                ),

                const SizedBox(width: 10),

                // Name
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF252525),
                        ),
                      ),

                      const SizedBox(height: 3),

                      Text(
                        service,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade500,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 5),

                // Status
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.09),
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Text(
                    status,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                      color: statusColor,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // ===================================================
            // PHONE + DATE
            // ===================================================

            Row(
              children: [

                // Phone
                Expanded(
                  child: Row(
                    children: [
                      Icon(
                        Icons.phone_outlined,
                        size: 14,
                        color: Colors.grey.shade500,
                      ),

                      const SizedBox(width: 5),

                      Expanded(
                        child: Text(
                          phone,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            color: Colors.grey.shade700,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Date
                if (lead.createdAt != null)
                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 13,
                        color: Colors.grey.shade500,
                      ),

                      const SizedBox(width: 4),

                      Text(
                        _formatDate(lead.createdAt),
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
              ],
            ),

            const Spacer(),

            // ===================================================
            // BOTTOM ROW
            // ===================================================

            Row(
              children: [

                // Lead Value
                Expanded(
                  child: Row(
                    children: [
                      Icon(
                        Icons.currency_rupee_rounded,
                        size: 15,
                        color: const Color(0xFF4A6CF7),
                      ),

                      const SizedBox(width: 2),

                      Text(
                        '${lead.leadValue ?? '0'}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF4A6CF7),
                        ),
                      ),
                    ],
                  ),
                ),

                // Call Button
                GestureDetector(
                  onTap: () {
                    _makeCall(lead.phone);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.09),
                      borderRadius: BorderRadius.circular(9),
                      border: Border.all(
                        color: Colors.green.withOpacity(0.12),
                      ),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.call_rounded,
                          size: 14,
                          color: Colors.green,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'Call',
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            color: Colors.green,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 7),

                // Arrow
                Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: const Color(0xFF4A6CF7).withOpacity(0.08),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    size: 11,
                    color: Color(0xFF4A6CF7),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // =============================================================
  // EMPTY LEADS
  // =============================================================

  Widget _buildEmptyLeads() {
    return Container(
      height: 110,
      width: double.infinity,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.grey.shade100,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.people_outline_rounded,
            size: 30,
            color: Colors.grey.shade400,
          ),
          const SizedBox(height: 7),
          Text(
            'No leads found',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // =============================================================
  // PROJECTS FOR OTHER ROLES
  // =============================================================

  Widget _buildProjects() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [

          _buildProjectItem(
            title: 'AMS Mobile App',
            subtitle: 'Task: UI Refactoring',
            icon: Icons.code_rounded,
            color: const Color(0xFF3949AB),
            onTap: () {
              Get.to(
                    () => const AssignedProjectDetailScreen(
                  projectId: 186,
                ),
              );
            },
          ),

          _buildProjectItem(
            title: 'Inventory CRM',
            subtitle: 'Task: API Integration',
            icon: Icons.storage_rounded,
            color: const Color(0xFF3949AB),
            onTap: () {
              Get.to(
                    () => const AssignedProjectDetailScreen(
                  projectId: 186,
                ),
              );
            },
          ),

          _buildProjectItem(
            title: 'E-learning Portal',
            subtitle: 'Task: Bug Fixing',
            icon: Icons.bug_report_outlined,
            color: const Color(0xFF3949AB),
            onTap: () {
              Get.to(
                    () => const AssignedProjectDetailScreen(
                  projectId: 186,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // =============================================================
  // PROJECT ITEM
  // =============================================================

  Widget _buildProjectItem({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 260,
        margin: const EdgeInsets.only(
          right: 12,
          top: 4,
          bottom: 4,
        ),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withOpacity(0.10),
          ),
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
              child: Icon(
                icon,
                size: 22,
                color: color,
              ),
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

                  const SizedBox(height: 3),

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

            Icon(
              Icons.arrow_forward_ios,
              size: 12,
              color: color,
            ),
          ],
        ),
      ),
    );
  }

  // =============================================================
  // STATUS COLOR
  // =============================================================

  Color _getStatusColor(String? colorName) {
    switch (colorName?.toLowerCase()) {
      case 'info':
        return const Color(0xFF2196F3);

      case 'warning':
        return const Color(0xFFFFA726);

      case 'success':
        return const Color(0xFF4CAF50);

      case 'danger':
        return const Color(0xFFF44336);

      default:
        return Colors.grey;
    }
  }

  // =============================================================
  // DATE FORMAT
  // =============================================================

  String _formatDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) {
      return '';
    }

    try {
      final date = DateTime.parse(dateStr);

      final String day = date.day.toString().padLeft(2, '0');

      const months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ];

      return '$day ${months[date.month - 1]}';
    } catch (_) {
      return dateStr;
    }
  }
}
