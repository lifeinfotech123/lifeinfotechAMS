import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../../../feaure/home/logics/attendance_bloc.dart';
import '../../../../feaure/home/logics/attendance_event.dart';
import '../../../../feaure/home/logics/attendance_state.dart';

class CheckinCheckoutScreen extends StatefulWidget {
  const CheckinCheckoutScreen({super.key});

  @override
  State<CheckinCheckoutScreen> createState() => _CheckinCheckoutScreenState();
}

class _CheckinCheckoutScreenState extends State<CheckinCheckoutScreen> {
  @override
  void initState() {
    super.initState();
    context.read<AttendanceBloc>().add(GetTodayStatusEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AttendanceBloc, AttendanceState>(
      listener: (context, state) {
        if (state is CheckInSuccess) {
          Get.snackbar(
            'Success',
            state.response.message ?? 'Punch-in successful!',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.green,
            colorText: Colors.white,
          );
        } else if (state is CheckOutSuccess) {
          Get.snackbar(
            'Success',
            state.response.message ?? 'Punch-out successful!',
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.blue,
            colorText: Colors.white,
          );
        } else if (state is AttendanceFailure) {
          Get.snackbar(
            'Error',
            state.error,
            snackPosition: SnackPosition.BOTTOM,
            backgroundColor: Colors.redAccent,
            colorText: Colors.white,
          );
        }
      },
      builder: (context, state) {
        // Determine current status
        String todayStatus = 'Not Checked In';
        String checkInTime = '00:00';
        String checkOutTime = '00:00';
        String totalHours = '00:00';

        if (state is TodayStatusSuccess) {
          todayStatus = state.todayStatus.status ?? 'Not Checked In';
          final att = state.todayStatus.attendance;
          if (att != null) {
            checkInTime = _formatTime(att.checkIn) ?? '00:00';
            checkOutTime = _formatTime(att.checkOut) ?? '00:00';
            totalHours = _calcTotalHours(att.checkIn, att.checkOut);
          }
        } else if (state is CheckInSuccess) {
          todayStatus = 'Checked In';
          final att = state.response.attendance;
          if (att != null) {
            checkInTime = _formatTime(att.checkIn) ?? '00:00';
            checkOutTime = _formatTime(att.checkOut) ?? '00:00';
            totalHours = _calcTotalHours(att.checkIn, att.checkOut);
          }
        } else if (state is CheckOutSuccess) {
          todayStatus = 'Checked Out';
          final att = state.response.attendance;
          if (att != null) {
            checkInTime = _formatTime(att.checkIn) ?? '00:00';
            checkOutTime = _formatTime(att.checkOut) ?? '00:00';
            totalHours = _calcTotalHours(att.checkIn, att.checkOut);
          }
        }

        bool isCheckedIn = todayStatus == 'Checked In';
        bool isCheckedOut = todayStatus == 'Checked Out';
        bool isLoading = state is AttendanceLoading;

        return Scaffold(
          backgroundColor: Colors.white,
          appBar: AppBar(
            backgroundColor: Colors.white,
            elevation: 0,
            leading: const BackButton(color: Colors.black),
            title: const Text(
              'Check In / Check Out',
              style: TextStyle(color: Colors.black),
            ),
            centerTitle: true,
          ),
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 24),

                  // Live clock
                  StreamBuilder<DateTime>(
                    stream: Stream.periodic(
                      const Duration(seconds: 1),
                      (_) => DateTime.now(),
                    ),
                    builder: (context, snapshot) {
                      final now = snapshot.data ?? DateTime.now();
                      return Column(
                        children: [
                          Text(
                            DateFormat('hh:mm:ss').format(now),
                            style: const TextStyle(
                              fontSize: 42,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            DateFormat('EEEE | MMM dd').format(now),
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      );
                    },
                  ),

                  const SizedBox(height: 40),

                  // Clock In / Clock Out Button
                  if (isLoading)
                    const SizedBox(
                      height: 150,
                      width: 150,
                      child: Center(child: CircularProgressIndicator()),
                    )
                  else
                    GestureDetector(
                      onTap: () {
                        if (isCheckedOut) {
                          // Already done for the day
                          Get.snackbar(
                            'Info',
                            'You have already checked out for today.',
                            snackPosition: SnackPosition.BOTTOM,
                            backgroundColor: Colors.blueGrey,
                            colorText: Colors.white,
                          );
                        } else if (isCheckedIn) {
                          // Punch out
                          context.read<AttendanceBloc>().add(CheckOutEvent());
                        } else {
                          // Punch in
                          context.read<AttendanceBloc>().add(CheckInEvent());
                        }
                      },
                      child: Container(
                        height: 150,
                        width: 150,
                        decoration: BoxDecoration(
                          color: isCheckedOut
                              ? Colors.grey
                              : isCheckedIn
                                  ? Colors.redAccent
                                  : const Color(0xFFFFC107),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: (isCheckedOut
                                      ? Colors.grey
                                      : isCheckedIn
                                          ? Colors.redAccent
                                          : const Color(0xFFFFC107))
                                  .withOpacity(0.4),
                              blurRadius: 20,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              isCheckedOut
                                  ? Icons.check_circle
                                  : isCheckedIn
                                      ? Icons.logout
                                      : Icons.touch_app,
                              size: 48,
                              color: Colors.white,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              isCheckedOut
                                  ? 'Done'
                                  : isCheckedIn
                                      ? 'Clock Out'
                                      : 'Clock In',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  const SizedBox(height: 24),

                  // Status text
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: _statusColor(todayStatus).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'Status: $todayStatus',
                      style: TextStyle(
                        color: _statusColor(todayStatus),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const Spacer(),

                  // Bottom Stats Card
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    margin: const EdgeInsets.only(bottom: 24),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.orange.shade200),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _BottomStat(
                          icon: Icons.login,
                          value: checkInTime,
                          label: 'Clock in',
                        ),
                        _BottomStat(
                          icon: Icons.logout,
                          value: checkOutTime,
                          label: 'Check out',
                        ),
                        _BottomStat(
                          icon: Icons.timer,
                          value: totalHours,
                          label: 'Total hours',
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Checked In':
        return Colors.green;
      case 'Checked Out':
        return Colors.blue;
      default:
        return Colors.orange;
    }
  }

  String? _formatTime(String? isoString) {
    if (isoString == null || isoString == 'null') return null;
    try {
      final dt = DateTime.parse(isoString).toLocal();
      return DateFormat('hh:mm a').format(dt);
    } catch (e) {
      return null;
    }
  }

  String _calcTotalHours(String? checkIn, String? checkOut) {
    if (checkIn == null || checkIn == 'null' ||
        checkOut == null || checkOut == 'null') return '00:00';
    try {
      final dtIn = DateTime.parse(checkIn);
      final dtOut = DateTime.parse(checkOut);
      final diff = dtOut.difference(dtIn);
      final hours = diff.inHours.toString().padLeft(2, '0');
      final minutes = (diff.inMinutes % 60).toString().padLeft(2, '0');
      return '$hours:$minutes';
    } catch (e) {
      return '00:00';
    }
  }
}

class _BottomStat extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _BottomStat({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: Colors.orange),
        const SizedBox(height: 6),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: Colors.grey,
          ),
        ),
      ],
    );
  }
}
