import 'package:flutter/material.dart';
import 'package:lifeinfotech_ams/feaure/leave/presentation/screens/apply_leave_screen.dart';
import 'package:lifeinfotech_ams/feaure/leave/presentation/screens/leave_history_screen.dart';
import 'package:get/get.dart';

class LeaveCardWidgetCard extends StatelessWidget {
  const LeaveCardWidgetCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF1A237E).withOpacity(0.06),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Actions
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => Get.to(() => const ApplyLeaveScreen()),
                    child: _LeaveAction(
                      icon: Icons.edit_calendar_outlined,
                      title: 'Apply Leave',
                      color: Colors.teal.shade600,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => Get.to(() => const LeaveHistoryScreen()),
                    child: _LeaveAction(
                      icon: Icons.history,
                      title: 'Leave History',
                      color: Colors.deepPurple.shade500,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _LeaveAction extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const _LeaveAction({
    required this.icon,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.06),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Icon(icon, size: 24, color: color),
          const SizedBox(height: 6),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}