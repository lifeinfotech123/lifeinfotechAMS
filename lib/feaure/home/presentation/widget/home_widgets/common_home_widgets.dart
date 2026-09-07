import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:lifeinfotech_ams/feaure/auth/logics/auth_bloc.dart';
import 'package:lifeinfotech_ams/feaure/auth/logics/auth_state.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/widget/home_widgets/attendance_card.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/widget/home_widgets/leave_card_widget.dart';
import 'package:lifeinfotech_ams/feaure/salary/presentation/screens/salary_screen.dart';
import 'package:lifeinfotech_ams/feaure/assigned_project/presentation/screens/assigned_projects_screen.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/presentation/screens/add_new_leads_screen.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/presentation/screens/telecaller_leads_screen.dart';

class ErrorDisplayWidget extends StatelessWidget {
  final String error;
  final VoidCallback onRetry;

  const ErrorDisplayWidget({super.key, required this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 50, color: Colors.red.shade300),
          const SizedBox(height: 12),
          Text('Failed to load data',
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade700)),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Text(error,
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh, size: 18),
            label: const Text('Retry'),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4A6CF7),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
    );
  }
}

class EmptyStateWidget extends StatelessWidget {
  final String message;

  const EmptyStateWidget({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SizedBox(
          height: 200,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.inbox_outlined, size: 60, color: Colors.grey.shade400),
                const SizedBox(height: 12),
                Text(message,
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey.shade600)),
              ],
            ),
          ),
        ),
        const BottomSection(),
      ],
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget? trailing;

  const SectionHeader({
    super.key,
    required this.title,
    required this.icon,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    const gradientColors = [
      Color(0xFF818CF8), // Light Indigo
      Color(0xFFA78BFA), // Light Purple
      Color(0xFFF472B6), // Pink
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
      child: Row(
        children: [
          // =========================
          // TITLE CONTAINER
          // =========================
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: gradientColors,
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF8B5CF6).withOpacity(0.18),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 16,
                  color: Colors.white,
                ),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 10),

          // =========================
          // CENTER LINE
          // =========================
          Expanded(
            child: Container(
              height: 1.5,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: gradientColors,
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
            ),
          ),

          // =========================
          // RIGHT SIDE BUTTON
          // =========================
          if (trailing != null) ...[
            const SizedBox(width: 10),
            trailing!,
          ],
        ],
      ),
    );
  }
}

class SeeMoreButton extends StatelessWidget {
  final VoidCallback onPressed;

  const SeeMoreButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(12),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF818CF8),
                  Color(0xFFA78BFA),
                  Color(0xFFF472B6),
                ],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF8B5CF6).withOpacity(0.2),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'See More',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                SizedBox(width: 8),
                Icon(
                  Icons.arrow_forward_rounded,
                  color: Colors.white,
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BottomSection extends StatelessWidget {
  const BottomSection({super.key});

  bool _isTelecaller(String role) => role.toLowerCase().contains('telecaller');

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        String roleName = '';
        if (state is AuthProfileSuccess) {
          final roles = state.profileResponse.data?.roles;
          if (roles != null && roles.isNotEmpty) {
            roleName = roles.first.name ?? '';
          }
        }

        final isTele = _isTelecaller(roleName);

        return Column(
          children: [
            const SectionHeader(
              title: 'ATTENDANCE',
              icon: Icons.calendar_today_outlined,
              // color: Color(0xFF2196F3),
            ),
            const AttendanceCard(),
            const SectionHeader(
              title: 'LEAVE DETAILS',
              icon: Icons.event_note_outlined,
              // color: Color(0xFF009688),
            ),
            const LeaveCardWidgetCard(),
            const SizedBox(height: 16),
            
            if (!isTele) ...[
              const SectionHeader(
                title: 'EMPLOYEES',
                icon: Icons.people_outline,
                // color: Color(0xFF4CAF50),
              ),
              _actionRow(
                InkWell(
                  onTap: () => Get.to(() => const SalaryScreen()),
                  child: const ActionPill(
                      icon: Icons.receipt_long,
                      title: 'Salary Slip',
                      color: Color(0xFF4CAF50)),
                ),
                InkWell(
                  onTap: () => Get.to(() => const SalaryScreen()),
                  child: const ActionPill(
                      icon: Icons.account_balance_wallet,
                      title: 'Payslip History',
                      color: Color(0xFF2196F3)),
                ),
              ),
              _actionRow(
                InkWell(
                  onTap: () => Get.to(() => const AssignedProjectsScreen()),
                  child: const ActionPill(
                      icon: Icons.work,
                      title: 'My Projects',
                      color: Color(0xFF114798)),
                ),
                const ActionPill(
                    icon: Icons.settings,
                    title: 'System Details',
                    color: Color(0xFFF34870)),
              ),
            ],

            if (isTele) ...[
              // const SectionHeader(
              //   title: 'TELECALLER',
              //   icon: Icons.support_agent,
              //   // color: Color(0xFF48197A),
              // ),
              // _actionRow(
              //   InkWell(
              //     onTap: () => Get.to(() => const AddNewLeadsScreen()),
              //     child: const ActionPill(
              //         icon: Icons.add,
              //         title: 'Add New Leads',
              //         color: Color(0xFF48197A)),
              //   ),
              //   InkWell(
              //     onTap: () => Get.to(() => const TelecallerLeadsScreen()),
              //     child: const ActionPill(
              //         icon: Icons.list,
              //         title: 'All Leads',
              //         color: Color(0xFF6DA609)),
              //   ),
              // ),
            ],
            const SizedBox(height: 24),
          ],
        );
      },
    );
  }

  Widget _actionRow(Widget left, Widget right) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      child: Row(
        children: [
          Expanded(child: left),
          const SizedBox(width: 16),
          Expanded(child: right),
        ],
      ),
    );
  }
}

class ActionPill extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const ActionPill({
    super.key,
    required this.icon,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
        border: Border.all(color: color.withOpacity(0.08)),
      ),
      child: Row(
        children: [
          Container(
            height: 34,
            width: 34,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [color, color.withOpacity(0.7)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.grey.shade800,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.08),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(Icons.arrow_forward_ios, size: 12, color: color),
          ),
        ],
      ),
    );
  }
}
