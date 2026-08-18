import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:lifeinfotech_ams/feaure/home/logics/attendance_bloc.dart';
import 'package:lifeinfotech_ams/feaure/home/logics/attendance_event.dart';
import 'package:lifeinfotech_ams/feaure/home/logics/attendance_state.dart';

class MyPunchInWidget extends StatefulWidget {
  const MyPunchInWidget({super.key});

  @override
  State<MyPunchInWidget> createState() => _MyPunchInWidgetState();
}

class _MyPunchInWidgetState extends State<MyPunchInWidget> {
  @override
  void initState() {
    super.initState();
    context.read<AttendanceBloc>().add(GetTodayStatusEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AttendanceBloc, AttendanceState>(
      builder: (context, state) {
        String statusText = 'Not Checked In';
        String? checkInTime;
        String? checkOutTime;
        Color statusColor = const Color(0xFFF59E0B);

        if (state is TodayStatusSuccess) {
          statusText = state.todayStatus.status ?? 'Not Checked In';
          final attendance = state.todayStatus.attendance;
          if (attendance != null) {
            checkInTime = _formatTimeFromISO(attendance.checkIn);
            checkOutTime = _formatTimeFromISO(attendance.checkOut);
          }
          if (statusText.toLowerCase() == 'checked in') {
            statusColor = const Color(0xFF16A34A);
          } else if (statusText.toLowerCase() == 'checked out') {
            statusColor = const Color(0xFF2563EB);
          }
        } else if (state is CheckInSuccess) {
          statusText = 'Checked In';
          statusColor = const Color(0xFF16A34A);
          checkInTime = _formatTimeFromISO(state.response.attendance?.checkIn);
        } else if (state is CheckOutSuccess) {
          statusText = 'Checked Out';
          statusColor = const Color(0xFF2563EB);
          checkInTime = _formatTimeFromISO(state.response.attendance?.checkIn);
          checkOutTime = _formatTimeFromISO(state.response.attendance?.checkOut);
        }

        return StreamBuilder<DateTime>(
          stream: Stream.periodic(const Duration(seconds: 1), (_) => DateTime.now()),
          builder: (context, snapshot) {
            final now = snapshot.data ?? DateTime.now();
            final formattedTime = DateFormat('hh:mm a').format(now);
            final formattedDate = DateFormat('EEE, dd MMM yyyy').format(now);

            return Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFE1E5EC), width: 0.8),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF1A237E).withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEEF2FF),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFFE0E7FF)),
                        ),
                        child: const Icon(Icons.access_time_rounded, size: 18, color: Color(0xFF3949AB)),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              formattedTime,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF172554),
                                letterSpacing: -0.2,
                              ),
                            ),
                            Text(
                              formattedDate,
                              style: TextStyle(
                                fontSize: 9.5,
                                color: Colors.grey.shade600,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: statusColor.withOpacity(0.08),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: statusColor.withOpacity(0.18)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(width: 5, height: 5, decoration: BoxDecoration(color: statusColor, shape: BoxShape.circle)),
                            const SizedBox(width: 4),
                            Text(
                              statusText,
                              style: TextStyle(color: statusColor, fontSize: 9, fontWeight: FontWeight.w700),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Container(height: 0.5, color: const Color(0xFFF0F1F4)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Expanded(
                        child: _TimeChip(
                          label: 'Check In',
                          time: checkInTime ?? '--:--',
                          color: const Color(0xFF16A34A),
                          icon: Icons.login_rounded,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _TimeChip(
                          label: 'Check Out',
                          time: checkOutTime ?? '--:--',
                          color: const Color(0xFFEF4444),
                          icon: Icons.logout_rounded,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  String? _formatTimeFromISO(String? isoString) {
    if (isoString == null || isoString.isEmpty || isoString == 'null') return null;
    try {
      final dt = DateTime.parse(isoString).toLocal();
      return DateFormat('hh:mm a').format(dt);
    } catch (e) {
      return null;
    }
  }
}

class _TimeChip extends StatelessWidget {
  final String label;
  final String time;
  final Color color;
  final IconData icon;

  const _TimeChip({required this.label, required this.time, required this.color, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.04),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.12), width: 0.8),
      ),
      child: Row(
        children: [
          Container(
            width: 26,
            height: 26,
            decoration: BoxDecoration(color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(6)),
            child: Icon(icon, size: 14, color: color),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 9, color: Colors.grey.shade600, fontWeight: FontWeight.w600),
                ),
                Text(
                  time,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 11, color: color, fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
