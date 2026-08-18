import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../logics/office_timing_bloc.dart';
import '../../logics/office_timing_event.dart';
import '../../logics/office_timing_state.dart';
import '../../data/repositories/setting_repository.dart';
import '../../../auth/data/services/auth_service.dart';

class OfficeTimingScreen extends StatefulWidget {
  const OfficeTimingScreen({super.key});

  @override
  State<OfficeTimingScreen> createState() => _OfficeTimingScreenState();
}

class _OfficeTimingScreenState extends State<OfficeTimingScreen> {
  String? _selectedMonth;
  final List<String> _months = [
    'january', 'february', 'march', 'april', 'may', 'june', 
    'july', 'august', 'september', 'october', 'november', 'december'
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OfficeTimingBloc(SettingRepository(AuthService()))..add(FetchCurrentTimingEvent()),
      child: Builder(
        builder: (context) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('Office Timings'),
              backgroundColor: Colors.deepPurple,
              elevation: 0,
            ),
            body: Column(
              children: [
                Container(
                  color: Colors.deepPurple.shade50,
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          decoration: const InputDecoration(labelText: 'Select Month'),
                          value: _selectedMonth,
                          items: _months.map((m) => DropdownMenuItem(value: m, child: Text(m.toUpperCase()))).toList(),
                          onChanged: (val) {
                            setState(() => _selectedMonth = val);
                          },
                        ),
                      ),
                      const SizedBox(width: 16),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
                        onPressed: () {
                          if (_selectedMonth != null) {
                            context.read<OfficeTimingBloc>().add(FetchMonthWiseTimingEvent(_selectedMonth!, DateTime.now().year));
                          } else {
                            context.read<OfficeTimingBloc>().add(FetchCurrentTimingEvent());
                          }
                        },
                        child: const Text('Fetch'),
                      )
                    ],
                  ),
                ),
                Expanded(
                  child: BlocBuilder<OfficeTimingBloc, OfficeTimingState>(
                    builder: (context, state) {
                      if (state is OfficeTimingLoading) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (state is OfficeTimingError) {
                        return Center(child: Text(state.message, style: const TextStyle(color: Colors.red)));
                      } else if (state is OfficeTimingLoaded) {
                        final timing = state.timing;
                        return Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Card(
                            elevation: 4,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                            child: Padding(
                              padding: const EdgeInsets.all(24.0),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(Icons.access_time_filled, size: 60, color: Colors.deepPurple),
                                  const SizedBox(height: 20),
                                  _buildTimingRow('Start Time', timing.startTime ?? 'N/A'),
                                  const Divider(height: 30),
                                  _buildTimingRow('End Time', timing.endTime ?? 'N/A'),
                                  const Divider(height: 30),
                                  _buildTimingRow('Late Time', timing.lateTime ?? 'N/A', isLate: true),
                                ],
                              ),
                            ),
                          ),
                        );
                      }
                      return const SizedBox();
                    },
                  ),
                ),
              ],
            ),
          );
        }
      ),
    );
  }

  Widget _buildTimingRow(String label, String time, {bool isLate = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black54)),
        Text(time, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isLate ? Colors.red : Colors.deepPurple)),
      ],
    );
  }
}
