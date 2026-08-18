import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/logics/lead_state.dart' hide LeadState, LeadLoading, LeadFailure;

import '../../logics/lead_bloc.dart';
import '../../logics/lead_event.dart';
import '../../logics/lead_state.dart';

class AddActivityScreen extends StatefulWidget {
  final int leadId;
  const AddActivityScreen({super.key, required this.leadId});

  @override
  State<AddActivityScreen> createState() => _AddActivityScreenState();
}

class _AddActivityScreenState extends State<AddActivityScreen> {
  final _formKey = GlobalKey<FormState>();
  final _descController = TextEditingController();
  
  String? _selectedActivityType;

  // Mirroring the dropdown options provided in the screenshot
  final List<String> _activityTypes = [
    "Lead Created",
    "Lead Updated",
    "Status Changed",
    "Lead Assigned",
    "Note Added",
    "Call Made",
    "Email Sent",
    "Meeting Scheduled",
    "Document Uploaded",
    "Custom Activity"
  ];

  @override
  void dispose() {
    _descController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate() && _selectedActivityType != null) {
      // Per API: "activity_type": "call", "description": "..."
      // Transform full string to simple key if necessary, or just send the string.
      // Let's assume sending the literal string is fine OR parsing first word to lower for basic like call/email
      
      String actTypeStr = _selectedActivityType!;
      // Special override mirroring example
      if (actTypeStr == "Call Made") actTypeStr = "call";
      if (actTypeStr == "Email Sent") actTypeStr = "email";
      if (actTypeStr == "Meeting Scheduled") actTypeStr = "meeting";

      context.read<LeadBloc>().add(AddLeadActivityEvent(
        leadId: widget.leadId,
        body: {
          "activity_type": actTypeStr,
          "description": _descController.text.trim(),
        },
      ));
    } else if (_selectedActivityType == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select an Activity Type'), backgroundColor: Colors.orange),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text('Add New Activity', style: TextStyle(color: Colors.black)),
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: BlocConsumer<LeadBloc, LeadState>(
        listener: (context, state) {
          if (state is AddLeadActivitySuccess) {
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
                  _buildLabel('Activity Type *'),
                  DropdownButtonFormField<String>(
                    value: _selectedActivityType,
                    hint: const Text('Select Activity Type'),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                    validator: (val) => val == null ? 'Activity Type is required' : null,
                    items: _activityTypes.map((type) {
                      return DropdownMenuItem<String>(
                        value: type,
                        child: Text(type),
                      );
                    }).toList(),
                    onChanged: (val) {
                      setState(() {
                        _selectedActivityType = val;
                      });
                    },
                  ),
                  const SizedBox(height: 24),

                  _buildLabel('Description *'),
                  TextFormField(
                    controller: _descController,
                    maxLines: 5,
                    decoration: InputDecoration(
                      hintText: 'Enter detailed description...',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                        borderSide: BorderSide(color: Colors.grey.shade300),
                      ),
                    ),
                    validator: (val) => val == null || val.isEmpty ? 'Description is required' : null,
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
                          borderRadius: BorderRadius.circular(8),
                        ),
                        elevation: 0,
                      ),
                      child: state is LeadLoading
                          ? const Center(child: CircularProgressIndicator(color: Colors.white))
                          : const Text(
                              'Save Activity',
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
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(text, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF2D3436))),
    );
  }
}
