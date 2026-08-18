import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/logics/lead_event.dart' hide AddLeadRemarkEvent;
import 'package:lifeinfotech_ams/feaure/telecaller/logics/lead_state.dart' hide LeadState, LeadFailure, LeadLoading, AddLeadRemarkSuccess;

import '../../logics/lead_bloc.dart';
import '../../logics/lead_event.dart';
import '../../logics/lead_state.dart';

class AddRemarkScreen extends StatefulWidget {
  final int leadId;
  const AddRemarkScreen({super.key, required this.leadId});

  @override
  State<AddRemarkScreen> createState() => _AddRemarkScreenState();
}

class _AddRemarkScreenState extends State<AddRemarkScreen> {
  final _formKey = GlobalKey<FormState>();
  final _remarkController = TextEditingController();
  final _tagController = TextEditingController(text: 'hot'); // Default per API
  
  DateTime _selectedDate = DateTime.now();
  TimeOfDay _selectedTime = TimeOfDay.now();
  int? _selectedStatusId;

  final List<Map<String, dynamic>> _statuses = [
    {"id": 1, "name": "New"},
    {"id": 2, "name": "Contacted"},
    {"id": 3, "name": "Proposal Sent"},
    {"id": 4, "name": "Qualified"},
    {"id": 5, "name": "Converted"},
    {"id": 6, "name": "Close"},
    {"id": 7, "name": "Follow up"},
  ];

  @override
  void dispose() {
    _remarkController.dispose();
    _tagController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now().subtract(const Duration(days: 365)),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );
    if (picked != null) {
      setState(() => _selectedTime = picked);
    }
  }

  void _submit() {
    if (_formKey.currentState!.validate() && _selectedStatusId != null) {
      final dateStr = DateFormat('yyyy-MM-dd').format(_selectedDate);
      
      final hourStr = _selectedTime.hour.toString().padLeft(2, '0');
      final minuteStr = _selectedTime.minute.toString().padLeft(2, '0');
      final timeStr = "$hourStr:$minuteStr";

      context.read<LeadBloc>().add(AddLeadRemarkEvent(
        leadId: widget.leadId,
        body: {
          "status_id": _selectedStatusId.toString(),
          "remark": _remarkController.text.trim(),
          "lead_tag_id": _tagController.text.trim(),
          "date": dateStr,
          "time": timeStr
        },
      ));
    } else if (_selectedStatusId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a Status'), backgroundColor: Colors.orange),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text('Add Remark', style: TextStyle(color: Colors.black)),
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: BlocConsumer<LeadBloc, LeadState>(
        listener: (context, state) {
          if (state is AddLeadRemarkSuccess) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.response.message),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.pop(context);
          } else if (state is LeadFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.error),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Status'),
                  DropdownButtonFormField<int>(
                    value: _selectedStatusId,
                    hint: const Text('-- Select Status --'),
                    decoration: _inputDecoration(''),
                    validator: (val) => val == null ? 'Status is required' : null,
                    items: _statuses.map((status) {
                      return DropdownMenuItem<int>(
                        value: status['id'],
                        child: Text(status['name']),
                      );
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        _selectedStatusId = val;
                      });
                    },
                  ),
                  const SizedBox(height: 16),

                  _buildLabel('Remark'),
                  TextFormField(
                    controller: _remarkController,
                    maxLines: 4,
                    decoration: _inputDecoration('Add remark summary...'),
                    validator: (val) => val == null || val.isEmpty ? 'Required' : null,
                  ),
                  const SizedBox(height: 16),
                  
                  _buildLabel('Lead Tag ID'),
                  TextFormField(
                    controller: _tagController,
                    decoration: _inputDecoration('e.g. hot, cold, 3'),
                    validator: (val) => val == null || val.isEmpty ? 'Required' : null,
                  ),
                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel('Date'),
                            InkWell(
                              onTap: _pickDate,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(DateFormat('dd MMM yyyy').format(_selectedDate)),
                                    const Icon(Icons.calendar_today, size: 18, color: Color(0xFF6C63FF)),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel('Time'),
                            InkWell(
                              onTap: _pickTime,
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(_selectedTime.format(context)),
                                    const Icon(Icons.access_time, size: 18, color: Color(0xFF6C63FF)),
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  
                  SizedBox(
                    width: double.infinity,
                    height: 52,
                    child: ElevatedButton(
                      onPressed: state is LeadLoading ? null : _submit,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6C63FF),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 0,
                      ),
                      child: state is LeadLoading
                          ? const Center(child: CircularProgressIndicator(color: Colors.white))
                          : const Text(
                              'Save Remark',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                    ),
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0, left: 4),
      child: Text(text, style: const TextStyle(fontWeight: FontWeight.w600, color: Color(0xFF2D3436))),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
    );
  }
}
