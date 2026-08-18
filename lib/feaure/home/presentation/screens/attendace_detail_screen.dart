import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../feaure/home/data/models/attendance_models.dart';
import '../../../../feaure/home/logics/attendance_bloc.dart';
import '../../../../feaure/home/logics/attendance_event.dart';
import '../../../../feaure/home/logics/attendance_state.dart';

class AttendanceDetailScreen extends StatefulWidget {
  const AttendanceDetailScreen({super.key});

  @override
  State<AttendanceDetailScreen> createState() => _AttendanceDetailScreenState();
}

class _AttendanceDetailScreenState extends State<AttendanceDetailScreen> {
  late int _selectedMonth;
  late int _selectedYear;

  final List<String> _monthNames = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedMonth = now.month;
    _selectedYear = now.year;
    _fetchHistory();
  }

  void _fetchHistory() {
    context.read<AttendanceBloc>().add(
          GetHistoryEvent(month: _selectedMonth, year: _selectedYear),
        );
  }

  void _goToPreviousMonth() {
    setState(() {
      if (_selectedMonth == 1) {
        _selectedMonth = 12;
        _selectedYear--;
      } else {
        _selectedMonth--;
      }
    });
    _fetchHistory();
  }

  void _goToNextMonth() {
    final now = DateTime.now();
    // Don't allow going beyond current month
    if (_selectedYear == now.year && _selectedMonth >= now.month) return;

    setState(() {
      if (_selectedMonth == 12) {
        _selectedMonth = 1;
        _selectedYear++;
      } else {
        _selectedMonth++;
      }
    });
    _fetchHistory();
  }

  void _selectMonth(int month) {
    final now = DateTime.now();
    if (_selectedYear == now.year && month > now.month) return;

    setState(() {
      _selectedMonth = month;
    });
    _fetchHistory();
  }

  @override
  Widget build(BuildContext context) {
    final String monthYearTitle =
        '${_monthNames[_selectedMonth - 1]} $_selectedYear';

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const Text(
          'Attendance Record',
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Column(
          children: [
            // Month header with arrows
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    monthYearTitle,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      GestureDetector(
                        onTap: _goToPreviousMonth,
                        child: const Icon(Icons.chevron_left),
                      ),
                      const SizedBox(width: 8),
                      GestureDetector(
                        onTap: _goToNextMonth,
                        child: const Icon(Icons.chevron_right),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Month chips (horizontal scroll)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SizedBox(
                height: 42,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 12,
                  itemBuilder: (context, index) {
                    final month = index + 1;
                    final isSelected = month == _selectedMonth;
                    return GestureDetector(
                      onTap: () => _selectMonth(month),
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 10),
                        decoration: BoxDecoration(
                          color: isSelected ? Colors.indigo : Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(color: Colors.grey.shade300),
                        ),
                        child: Text(
                          _monthNames[index],
                          style: TextStyle(
                            color: isSelected ? Colors.white : Colors.grey,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Body content from BLoC
            Expanded(
              child: BlocBuilder<AttendanceBloc, AttendanceState>(
                builder: (context, state) {
                  if (state is AttendanceLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (state is AttendanceFailure) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.error_outline,
                                size: 48, color: Colors.red),
                            const SizedBox(height: 16),
                            Text(
                              state.error,
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Colors.red),
                            ),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: _fetchHistory,
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  List<AttendanceRecord> records = [];
                  if (state is HistorySuccess) {
                    records = state.historyResponse.history ?? [];
                  }

                  // Calculate stats
                  int totalDays = records.length;
                  int presentDays = records
                      .where(
                          (r) => r.checkOut != null && r.checkOut != 'null')
                      .length;
                  int absentDays = totalDays - presentDays;
                  String attendancePercent = totalDays > 0
                      ? '${((presentDays / totalDays) * 100).toStringAsFixed(0)}%'
                      : '0%';

                  return ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    children: [
                      // Stats row
                      _StatsRow(
                        totalDays: totalDays.toString(),
                        present: presentDays.toString(),
                        absent: absentDays.toString(),
                        percentage: attendancePercent,
                      ),

                      const SizedBox(height: 16),

                      if (records.isEmpty)
                        const Padding(
                          padding: EdgeInsets.only(top: 40),
                          child: Center(
                            child: Text(
                              'No attendance records found for this month.',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                            ),
                          ),
                        )
                      else
                        ...records.map((record) {
                          final checkInDt = _parseDate(record.checkIn);
                          final checkOutDt = _parseDate(record.checkOut);
                          final dateStr = checkInDt != null
                              ? DateFormat('EEE, MMM dd').format(checkInDt)
                              : 'Unknown';
                          final checkInStr = checkInDt != null
                              ? DateFormat('HH:mm:ss').format(checkInDt)
                              : '--:--';
                          final checkOutStr = checkOutDt != null
                              ? DateFormat('HH:mm:ss').format(checkOutDt)
                              : null;

                          String status = record.status ?? 'unknown';
                          bool isPresent = checkOutDt != null;

                          return _AttendanceTile(
                            date: dateStr,
                            status: _capitalizeStatus(status),
                            checkIn: checkInStr,
                            checkOut: checkOutStr,
                            isPresent: isPresent,
                          );
                        }).toList(),
                    ],
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  DateTime? _parseDate(String? isoString) {
    if (isoString == null || isoString == 'null') return null;
    try {
      return DateTime.parse(isoString).toLocal();
    } catch (e) {
      return null;
    }
  }

  String _capitalizeStatus(String status) {
    if (status.isEmpty) return status;
    return status.replaceAll('_', ' ').split(' ').map((word) {
      if (word.isEmpty) return word;
      return word[0].toUpperCase() + word.substring(1);
    }).join(' ');
  }
}

// ================= STATS ROW =================
class _StatsRow extends StatelessWidget {
  final String totalDays;
  final String present;
  final String absent;
  final String percentage;

  const _StatsRow({
    required this.totalDays,
    required this.present,
    required this.absent,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _StatItem(title: 'Total Days', value: totalDays),
          _StatItem(title: 'Present', value: present),
          _StatItem(title: 'Absent', value: absent),
          _StatItem(title: 'Attendance %', value: percentage),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String title;
  final String value;

  const _StatItem({required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          title,
          style: const TextStyle(fontSize: 11, color: Colors.grey),
        ),
      ],
    );
  }
}

// ================= ATTENDANCE TILE =================
class _AttendanceTile extends StatelessWidget {
  final String date;
  final String status;
  final String checkIn;
  final String? checkOut;
  final bool isPresent;

  const _AttendanceTile({
    required this.date,
    required this.status,
    required this.checkIn,
    this.checkOut,
    required this.isPresent,
  });

  @override
  Widget build(BuildContext context) {
    final color = isPresent ? Colors.green : Colors.red;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 80,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    date,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      status,
                      style: TextStyle(
                        color: color,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '→ $checkIn',
                  style: TextStyle(color: Colors.green.shade700),
                ),
                if (checkOut != null)
                  Text(
                    '← $checkOut',
                    style: TextStyle(color: Colors.red.shade700),
                  ),
              ],
            ),
          )
        ],
      ),
    );
  }
}
