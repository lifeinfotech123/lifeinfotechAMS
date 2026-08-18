import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../logics/salary_bloc.dart';
import '../../logics/salary_event.dart';
import '../../logics/salary_state.dart';
import '../../data/model/salary_models.dart';
import 'salary_detail_screen.dart';

class SalaryScreen extends StatefulWidget {
  const SalaryScreen({super.key});

  @override
  State<SalaryScreen> createState() => _SalaryScreenState();
}

class _SalaryScreenState extends State<SalaryScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedMonth = DateTime.now().month;
  int _selectedYear = DateTime.now().year;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    // Fetch salary history on load
    context.read<SalaryBloc>().add(GetSalaryHistoryEvent());
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void _fetchMonthlySalary() {
    context.read<SalaryBloc>().add(
          GetMonthlySalaryEvent(month: _selectedMonth, year: _selectedYear),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6C63FF), Color(0xFF48C6EF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: const Text(
          'Salary',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 20,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: Colors.white,
          indicatorWeight: 3,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.white60,
          labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          onTap: (index) {
            if (index == 0) {
              context.read<SalaryBloc>().add(GetSalaryHistoryEvent());
            } else {
              _fetchMonthlySalary();
            }
          },
          tabs: const [
            Tab(text: 'History', icon: Icon(Icons.history, size: 20)),
            Tab(text: 'Monthly', icon: Icon(Icons.calendar_month, size: 20)),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildHistoryTab(),
          _buildMonthlyTab(),
        ],
      ),
    );
  }

  // ─── HISTORY TAB ──────────────────────────────────────────────
  Widget _buildHistoryTab() {
    return BlocBuilder<SalaryBloc, SalaryState>(
      builder: (context, state) {
        if (state is SalaryLoading) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF6C63FF)),
          );
        }
        if (state is SalaryFailure) {
          return _buildErrorWidget(state.error, () {
            context.read<SalaryBloc>().add(GetSalaryHistoryEvent());
          });
        }
        if (state is SalaryHistorySuccess) {
          final items = state.historyResponse.data;
          if (items.isEmpty) {
            return _buildEmptyWidget('No salary history found');
          }
          return RefreshIndicator(
            color: const Color(0xFF6C63FF),
            onRefresh: () async {
              context.read<SalaryBloc>().add(GetSalaryHistoryEvent());
            },
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: items.length,
              itemBuilder: (context, index) {
                return _buildHistoryCard(items[index]);
              },
            ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildHistoryCard(SalaryHistoryItem item) {
    String effectiveDate = '';
    if (item.effectiveFrom != null) {
      try {
        final dt = DateTime.parse(item.effectiveFrom!);
        effectiveDate = DateFormat('dd MMM yyyy').format(dt);
      } catch (_) {
        effectiveDate = item.effectiveFrom ?? '';
      }
    }

    return GestureDetector(
      onTap: () {
        if (item.id != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SalaryDetailScreen(salaryId: item.id!),
            ),
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF6C63FF).withOpacity(0.08),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Icon
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: item.isActive == true
                        ? [const Color(0xFF43E97B), const Color(0xFF38F9D7)]
                        : [const Color(0xFFFA709A), const Color(0xFFFEE140)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  item.isActive == true
                      ? Icons.check_circle_outline
                      : Icons.history,
                  color: Colors.white,
                  size: 26,
                ),
              ),
              const SizedBox(width: 14),
              // Info
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '₹ ${item.salaryAmount ?? '0.00'}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF2D3436),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Effective from: $effectiveDate',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              // Status chip
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: item.isActive == true
                      ? const Color(0xFF43E97B).withOpacity(0.15)
                      : Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  item.isActive == true ? 'Active' : 'Inactive',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: item.isActive == true
                        ? const Color(0xFF00B894)
                        : Colors.grey.shade600,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Icon(Icons.chevron_right, color: Colors.grey.shade400),
            ],
          ),
        ),
      ),
    );
  }

  // ─── MONTHLY TAB ──────────────────────────────────────────────
  Widget _buildMonthlyTab() {
    return Column(
      children: [
        _buildMonthYearPicker(),
        Expanded(
          child: BlocBuilder<SalaryBloc, SalaryState>(
            builder: (context, state) {
              if (state is SalaryLoading) {
                return const Center(
                  child: CircularProgressIndicator(color: Color(0xFF6C63FF)),
                );
              }
              if (state is SalaryFailure) {
                return _buildErrorWidget(state.error, _fetchMonthlySalary);
              }
              if (state is MonthlySalarySuccess) {
                final data = state.monthlySalary.data;
                if (data == null) {
                  return _buildEmptyWidget('No salary data for this month');
                }
                return _buildMonthlySalaryDetail(data);
              }
              return _buildEmptyWidget(
                  'Select month & year, then tap Search');
            },
          ),
        ),
      ],
    );
  }

  Widget _buildMonthYearPicker() {
    final months = List.generate(12, (i) => i + 1);
    final currentYear = DateTime.now().year;
    final years = List.generate(5, (i) => currentYear - 2 + i);

    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF6C63FF).withOpacity(0.08),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Month dropdown
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFE0E0E0)),
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  value: _selectedMonth,
                  isExpanded: true,
                  icon: const Icon(Icons.keyboard_arrow_down,
                      color: Color(0xFF6C63FF)),
                  items: months.map((m) {
                    return DropdownMenuItem<int>(
                      value: m,
                      child: Text(
                        DateFormat('MMMM').format(DateTime(2025, m)),
                        style: const TextStyle(fontSize: 14),
                      ),
                    );
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) setState(() => _selectedMonth = val);
                  },
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Year dropdown
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: const Color(0xFFE0E0E0)),
              borderRadius: BorderRadius.circular(12),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<int>(
                value: _selectedYear,
                icon: const Icon(Icons.keyboard_arrow_down,
                    color: Color(0xFF6C63FF)),
                items: years.map((y) {
                  return DropdownMenuItem<int>(
                    value: y,
                    child: Text('$y', style: const TextStyle(fontSize: 14)),
                  );
                }).toList(),
                onChanged: (val) {
                  if (val != null) setState(() => _selectedYear = val);
                },
              ),
            ),
          ),
          const SizedBox(width: 10),
          // Search button
          InkWell(
            onTap: _fetchMonthlySalary,
            borderRadius: BorderRadius.circular(12),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6C63FF), Color(0xFF48C6EF)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child:
                  const Icon(Icons.search, color: Colors.white, size: 22),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthlySalaryDetail(MonthlySalaryData data) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          // Net Salary Header Card
          _buildNetSalaryCard(data),
          const SizedBox(height: 16),
          // Earnings Section
          _buildSectionTitle('Earnings'),
          const SizedBox(height: 8),
          _buildInfoRow('Basic Salary', '₹ ${data.basicSalary ?? '0.00'}',
              const Color(0xFF6C63FF)),
          _buildInfoRow(
              'Attendance Bonus',
              '₹ ${data.attendanceBonus ?? '0.00'}',
              const Color(0xFF43E97B)),
          _buildInfoRow('Incentive', '₹ ${data.incentive ?? '0.00'}',
              const Color(0xFF48C6EF)),
          const SizedBox(height: 16),
          // Deductions Section
          _buildSectionTitle('Deductions'),
          const SizedBox(height: 8),
          _buildInfoRow('Deductions', '₹ ${data.deductions ?? '0.00'}',
              const Color(0xFFFA709A)),
          const SizedBox(height: 16),
          // Attendance Section
          _buildSectionTitle('Attendance Summary'),
          const SizedBox(height: 8),
          _buildAttendanceGrid(data),
          const SizedBox(height: 16),
          // Payment Info
          _buildSectionTitle('Payment Info'),
          const SizedBox(height: 8),
          _buildPaymentInfoCard(data),
          const SizedBox(height: 16),
          // Accept Salary Button
          if (data.isUserAccepted == false && data.status == 'released')
            _buildAcceptButton(data),
          const SizedBox(height: 24),
        ],
      ),
    );
  }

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
          Text(
            data.period ?? 'N/A',
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '₹ ${data.netSalary ?? '0.00'}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Net Salary',
            style: TextStyle(
              color: Colors.white60,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildStatusChip(data.status ?? 'N/A'),
              const SizedBox(width: 8),
              if (data.isUserAccepted == true)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.check, color: Colors.white, size: 14),
                      SizedBox(width: 4),
                      Text(
                        'Accepted',
                        style: TextStyle(color: Colors.white, fontSize: 12),
                      ),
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
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.toUpperCase(),
        style: TextStyle(
            color: textColor, fontSize: 12, fontWeight: FontWeight.w600),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: Color(0xFF2D3436),
        ),
      ),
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
          BoxShadow(
            color: Colors.grey.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 24,
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Color(0xFF2D3436),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAttendanceGrid(MonthlySalaryData data) {
    final items = [
      _AttendanceItem('Working Days', '${data.workingDays ?? 0}',
          Icons.work_outline, const Color(0xFF6C63FF)),
      _AttendanceItem('Present', '${data.presentDays ?? 0}',
          Icons.check_circle_outline, const Color(0xFF43E97B)),
      _AttendanceItem('Absent', '${data.absentDays ?? 0}',
          Icons.cancel_outlined, const Color(0xFFFA709A)),
      _AttendanceItem('Late', '${data.lateDays ?? 0}', Icons.access_time,
          const Color(0xFFFFA726)),
      _AttendanceItem('Half Day', '${data.halfDays ?? 0}',
          Icons.timelapse, const Color(0xFF48C6EF)),
      _AttendanceItem('Leave', '${data.leaveDays ?? 0}',
          Icons.event_busy, const Color(0xFFAB47BC)),
      _AttendanceItem('Holiday', '${data.holidayDays ?? 0}',
          Icons.celebration, const Color(0xFFEF5350)),
      _AttendanceItem('Overtime', '${data.overtimeHours ?? '0.00'} hrs',
          Icons.more_time, const Color(0xFF26A69A)),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        childAspectRatio: 0.85,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: item.color.withOpacity(0.1),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item.icon, color: item.color, size: 22),
              const SizedBox(height: 6),
              Text(
                item.value,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: item.color,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                item.label,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 10,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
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
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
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
        Text(
          label,
          style: TextStyle(
            fontSize: 14,
            color: Colors.grey.shade600,
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: Color(0xFF2D3436),
          ),
        ),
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
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 0,
        ),
        child: Ink(
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF43E97B), Color(0xFF38F9D7)],
            ),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Container(
            alignment: Alignment.center,
            child: const Text(
              'Accept Salary',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }



  // ─── COMMON WIDGETS ───────────────────────────────────────────
  Widget _buildErrorWidget(String error, VoidCallback onRetry) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 56, color: Color(0xFFFA709A)),
            const SizedBox(height: 16),
            Text(
              error,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey.shade700, fontSize: 14),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh, size: 18),
              label: const Text('Retry'),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF6C63FF),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyWidget(String message) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.inbox_outlined, size: 56, color: Colors.grey.shade400),
          const SizedBox(height: 12),
          Text(
            message,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
          ),
        ],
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
