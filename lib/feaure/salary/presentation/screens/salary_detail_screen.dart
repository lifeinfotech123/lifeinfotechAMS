import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../logics/salary_bloc.dart';
import '../../logics/salary_event.dart';
import '../../logics/salary_state.dart';
import '../../data/model/salary_models.dart';

class SalaryDetailScreen extends StatefulWidget {
  final int salaryId;
  const SalaryDetailScreen({super.key, required this.salaryId});

  @override
  State<SalaryDetailScreen> createState() => _SalaryDetailScreenState();
}

class _SalaryDetailScreenState extends State<SalaryDetailScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch details
    context.read<SalaryBloc>().add(GetSalaryByIdEvent(id: widget.salaryId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text('Salary Detail', style: TextStyle(color: Colors.black)),
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: BlocConsumer<SalaryBloc, SalaryState>(
        listener: (context, state) {
          if (state is AcceptSalarySuccess) {
             ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Salary accepted successfully!'),
                backgroundColor: Colors.green,
              ),
            );
            // Re-fetch detail to update status label or UI
            context.read<SalaryBloc>().add(GetSalaryByIdEvent(id: widget.salaryId));
          } else if (state is SalaryFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is SalaryLoading) {
            return const Center(child: CircularProgressIndicator(color: Color(0xFF6C63FF)));
          } else if (state is SalaryByIdSuccess || state is AcceptSalarySuccess) {
            final data = (state is SalaryByIdSuccess) 
                ? state.salaryDetail.data 
                : (state as AcceptSalarySuccess).acceptedSalary.data;

            if (data == null) {
              return const Center(child: Text("No data found"));
            }
            return _buildContent(data);
          } else if (state is SalaryFailure) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 48, color: Colors.red),
                  const SizedBox(height: 16),
                  Text(state.error),
                  TextButton(
                    onPressed: () {
                      context.read<SalaryBloc>().add(GetSalaryByIdEvent(id: widget.salaryId));
                    },
                    child: const Text('Retry'),
                  )
                ],
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildContent(MonthlySalaryData data) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          _buildNetSalaryCard(data),
          const SizedBox(height: 16),
          _buildSectionTitle('Earnings'),
          const SizedBox(height: 8),
          _buildInfoRow('Basic Salary', '₹ ${data.basicSalary ?? '0.00'}', const Color(0xFF6C63FF)),
          _buildInfoRow('Attendance Bonus', '₹ ${data.attendanceBonus ?? '0.00'}', const Color(0xFF43E97B)),
          _buildInfoRow('Incentive', '₹ ${data.incentive ?? '0.00'}', const Color(0xFF48C6EF)),
          const SizedBox(height: 16),
          _buildSectionTitle('Deductions'),
          const SizedBox(height: 8),
          _buildInfoRow('Deductions', '₹ ${data.deductions ?? '0.00'}', const Color(0xFFFA709A)),
          const SizedBox(height: 16),
          _buildSectionTitle('Attendance Summary'),
          const SizedBox(height: 8),
          _buildAttendanceGrid(data),
          const SizedBox(height: 16),
          _buildSectionTitle('Payment Info'),
          const SizedBox(height: 8),
          _buildPaymentInfoCard(data),
          const SizedBox(height: 24),
          if (data.isUserAccepted == false && data.status == 'released')
            _buildAcceptButton(data),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  // --- COPIED UI COMPONENTS FROM salary_screen.dart ---
  Widget _buildNetSalaryCard(MonthlySalaryData data) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF6C63FF), Color(0xFF48C6EF)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6C63FF).withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(data.period ?? 'N/A', style: const TextStyle(color: Colors.white70, fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          Text('₹ ${data.netSalary ?? '0.00'}', style: const TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w800)),
          const SizedBox(height: 4),
          const Text('Net Salary', style: TextStyle(color: Colors.white60, fontSize: 13)),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildStatusChip(data.status ?? 'N/A'),
              const SizedBox(width: 8),
              if (data.isUserAccepted == true)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check, color: Colors.white, size: 14),
                      SizedBox(width: 4),
                      Text('Accepted', style: TextStyle(color: Colors.white, fontSize: 12)),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatusChip(String status) {
    Color bgColor;
    Color textColor;
    switch (status.toLowerCase()) {
      case 'released':
        bgColor = const Color(0xFF43E97B).withOpacity(0.2);
        textColor = Colors.white;
        break;
      case 'generated':
        bgColor = const Color(0xFFFEE140).withOpacity(0.2);
        textColor = Colors.white;
        break;
      case 'paid':
        bgColor = Colors.white.withOpacity(0.25);
        textColor = Colors.white;
        break;
      default:
        bgColor = Colors.white.withOpacity(0.15);
        textColor = Colors.white;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(color: bgColor, borderRadius: BorderRadius.circular(20)),
      child: Text(status.toUpperCase(), style: TextStyle(color: textColor, fontSize: 12, fontWeight: FontWeight.w600)),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Color(0xFF2D3436))),
    );
  }

  Widget _buildInfoRow(String label, String value, Color accentColor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.06), blurRadius: 8, offset: const Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Container(width: 4, height: 24, decoration: BoxDecoration(color: accentColor, borderRadius: BorderRadius.circular(2))),
          const SizedBox(width: 12),
          Expanded(child: Text(label, style: TextStyle(fontSize: 14, color: Colors.grey.shade700, fontWeight: FontWeight.w500))),
          Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF2D3436))),
        ],
      ),
    );
  }

  Widget _buildAttendanceGrid(MonthlySalaryData data) {
    final items = [
      _AttendanceItem('Working Days', '${data.workingDays ?? 0}', Icons.work_outline, const Color(0xFF6C63FF)),
      _AttendanceItem('Present', '${data.presentDays ?? 0}', Icons.check_circle_outline, const Color(0xFF43E97B)),
      _AttendanceItem('Absent', '${data.absentDays ?? 0}', Icons.cancel_outlined, const Color(0xFFFA709A)),
      _AttendanceItem('Late', '${data.lateDays ?? 0}', Icons.access_time, const Color(0xFFFFA726)),
      _AttendanceItem('Half Day', '${data.halfDays ?? 0}', Icons.timelapse, const Color(0xFF48C6EF)),
      _AttendanceItem('Leave', '${data.leaveDays ?? 0}', Icons.event_busy, const Color(0xFFAB47BC)),
      _AttendanceItem('Holiday', '${data.holidayDays ?? 0}', Icons.celebration, const Color(0xFFEF5350)),
      _AttendanceItem('Overtime', '${data.overtimeHours ?? '0.00'} hrs', Icons.more_time, const Color(0xFF26A69A)),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4, childAspectRatio: 0.85, crossAxisSpacing: 10, mainAxisSpacing: 10,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [BoxShadow(color: item.color.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 2))],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item.icon, color: item.color, size: 22),
              const SizedBox(height: 6),
              Text(item.value, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800, color: item.color)),
              const SizedBox(height: 2),
              Text(item.label, textAlign: TextAlign.center, style: TextStyle(fontSize: 10, color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPaymentInfoCard(MonthlySalaryData data) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.06), blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        children: [
          _buildPaymentRow('Total Paid', '₹ ${data.totalPaid ?? 0}'),
          const Divider(height: 20),
          _buildPaymentRow('Remaining', '₹ ${data.remaining ?? 0}'),
          if (data.paidAt != null) ...[
            const Divider(height: 20),
            _buildPaymentRow('Paid At', _formatDate(data.paidAt)),
          ],
          if (data.releasedAt != null) ...[
            const Divider(height: 20),
            _buildPaymentRow('Released At', _formatDate(data.releasedAt)),
          ],
        ],
      ),
    );
  }

  Widget _buildPaymentRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 14, color: Colors.grey.shade600, fontWeight: FontWeight.w500)),
        Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: Color(0xFF2D3436))),
      ],
    );
  }

  Widget _buildAcceptButton(MonthlySalaryData data) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: () {
          if (data.id != null) {
            context.read<SalaryBloc>().add(AcceptSalaryEvent(id: data.id!));
          }
        },
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          elevation: 0,
        ),
        child: Ink(
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF43E97B), Color(0xFF38F9D7)]),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Container(
            alignment: Alignment.center,
            child: const Text('Accept Salary', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white)),
          ),
        ),
      ),
    );
  }

  String _formatDate(String? dateStr) {
    if (dateStr == null || dateStr == 'null') return 'N/A';
    try {
      final dt = DateTime.parse(dateStr);
      return DateFormat('dd MMM yyyy, hh:mm a').format(dt);
    } catch (_) {
      return dateStr;
    }
  }
}

class _AttendanceItem {
  final String label;
  final String value;
  final IconData icon;
  final Color color;

  _AttendanceItem(this.label, this.value, this.icon, this.color);
}
