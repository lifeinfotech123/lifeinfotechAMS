import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/screens/attendace_detail_screen.dart';
import 'package:get/get.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/screens/checkin_checkout_screen.dart';
class AttendanceCard extends StatelessWidget {
  const AttendanceCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Container(
        width: double.infinity,

        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Heading
            const Text(
              'Attendance',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Manage attendance and history',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 20),

            /// Actions Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children:  [
                InkWell(
                  onTap: (){
                    Get.to(CheckinCheckoutScreen());
                  },
                  child: _AttendanceItem(
                    icon: Icons.fact_check_outlined,
                    title: 'Attendance',
                    color: Colors.blue,
                  ),
                ),
                InkWell(
                  onTap: (){
                    Get.to(AttendanceDetailScreen());
                  },
                  child: _AttendanceItem(

                    icon: Icons.history,
                    title: 'Attendance Detail',
                    color: Colors.deepPurple,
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

class _AttendanceItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;

  const _AttendanceItem({
    required this.icon,
    required this.title,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            icon,
            size: 26,
            color: color,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          title,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
