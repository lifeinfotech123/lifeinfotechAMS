import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../logics/leave_bloc.dart';
import '../../logics/leave_event.dart';
import '../../logics/leave_state.dart';
import 'apply_leave_screen.dart';

class LeaveHistoryScreen extends StatefulWidget {
  const LeaveHistoryScreen({super.key});

  @override
  State<LeaveHistoryScreen> createState() => _LeaveHistoryScreenState();
}

class _LeaveHistoryScreenState extends State<LeaveHistoryScreen> {
  String _selectedStatus = '';
  int _selectedYear = DateTime.now().year;

  final List<String> _statusOptions = ['', 'pending', 'approved', 'rejected'];

  @override
  void initState() {
    super.initState();
    _fetchHistory();
  }

  void _fetchHistory() {
    context.read<LeaveBloc>().add(
          GetLeaveHistoryEvent(
            status: _selectedStatus.isNotEmpty ? _selectedStatus : null,
            year: _selectedYear,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        title: const Text('Leave History'),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF6C63FF), Color(0xFF48C6EF)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        children: [
          _buildFilters(),
          Expanded(
            child: BlocBuilder<LeaveBloc, LeaveState>(
              builder: (context, state) {
                if (state is LeaveLoading) {
                  return const Center(
                      child: CircularProgressIndicator(color: Color(0xFF6C63FF)));
                } else if (state is LeaveFailure) {
                  return _buildErrorWidget(state.error);
                } else if (state is LeaveHistorySuccess) {
                  final data = state.historyResponse.data?.data ?? [];
                  if (data.isEmpty) {
                    return _buildEmptyWidget();
                  }
                  return RefreshIndicator(
                    onRefresh: () async {
                      _fetchHistory();
                    },
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                        final item = data[index];
                        return _buildLeaveCard(item);
                      },
                    ),
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: const Color(0xFF6C63FF),
        icon: const Icon(Icons.add, color: Colors.white,),
        label: const Text("Apply Leave", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const ApplyLeaveScreen()),
          ).then((_) {
            // refresh on return
            _fetchHistory();
          });
        },
      ),
    );
  }

  Widget _buildFilters() {
    final currentYear = DateTime.now().year;
    final years = List.generate(5, (index) => currentYear - 2 + index);

    return Container(
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedStatus,
                  isExpanded: true,
                  hint: const Text('Status'),
                  icon: const Icon(Icons.arrow_drop_down, color: Color(0xFF6C63FF)),
                  items: _statusOptions.map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(value.isEmpty ? 'All Status' : value.toUpperCase()),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    if (newValue != null) {
                      setState(() {
                        _selectedStatus = newValue;
                      });
                      _fetchHistory();
                    }
                  },
                ),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<int>(
                  value: _selectedYear,
                  isExpanded: true,
                  icon: const Icon(Icons.arrow_drop_down, color: Color(0xFF6C63FF)),
                  items: years.map((int year) {
                    return DropdownMenuItem<int>(
                      value: year,
                      child: Text(year.toString()),
                    );
                  }).toList(),
                  onChanged: (newValue) {
                    if (newValue != null) {
                      setState(() {
                        _selectedYear = newValue;
                      });
                      _fetchHistory();
                    }
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaveCard(dynamic item) {
    Color statusColor;
    String statusStr = item.status?.toString().toLowerCase() ?? '';
    if (statusStr == 'approved') {
      statusColor = const Color(0xFF43E97B);
    } else if (statusStr == 'rejected') {
      statusColor = const Color(0xFFFA709A);
    } else {
      statusColor = const Color(0xFFFEE140); // pending
    }

    String dates = '';
    if (item.startDate != null && item.endDate != null) {
      try {
        DateTime sd = DateTime.parse(item.startDate);
        DateTime ed = DateTime.parse(item.endDate);
        dates = '${DateFormat('MMM dd, yyyy').format(sd)} - ${DateFormat('MMM dd, yyyy').format(ed)}';
      } catch (e) {
        dates = '${item.startDate} - ${item.endDate}';
      }
    }

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    item.subject ?? 'No Subject',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2D3436),
                    ),
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    statusStr.toUpperCase(),
                    style: TextStyle(
                      color: statusStr == 'pending' ? Colors.orange.shade800 : statusColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.calendar_month, size: 16, color: Colors.grey.shade500),
                const SizedBox(width: 8),
                Text(
                  dates,
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade700),
                ),
                const Spacer(),
                Text(
                  '${item.totalDays ?? 0} Days',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                )
              ],
            ),
            if (item.remark != null && item.remark!.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                'Remark: ${item.remark}',
                style: TextStyle(fontSize: 13, color: Colors.grey.shade600, fontStyle: FontStyle.italic),
              ),
            ]
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyWidget() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
           Icon(Icons.inbox, size: 50, color: Colors.grey.shade400,),
           const SizedBox(height: 10),
           Text("No leave history found", style: TextStyle(color: Colors.grey.shade600),)
        ],
      ),
    );
  }

  Widget _buildErrorWidget(String error) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.error_outline, size: 40, color: Colors.red),
            const SizedBox(height: 10),
            Text(error, textAlign: TextAlign.center, style: TextStyle(color: Colors.grey.shade800)),
            const SizedBox(height: 10),
            ElevatedButton(onPressed: _fetchHistory, child: const Text("Retry"))
          ],
        ),
      ),
    );
  }
}
