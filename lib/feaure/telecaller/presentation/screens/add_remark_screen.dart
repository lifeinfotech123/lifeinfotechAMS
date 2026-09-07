import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../logics/lead_bloc.dart';
import '../../logics/lead_event.dart';
import '../../logics/lead_state.dart';
import '../../logics/lead_status_bloc.dart';
import '../../logics/lead_status_events.dart';
import '../../logics/lead_status_state.dart';

// Apne actual imports lagao
// import 'lead_bloc.dart';
// import 'lead_status_bloc.dart';
// import 'lead_status_model.dart';
// import 'auth_service.dart';

class AddRemarkScreen extends StatefulWidget {
  final int leadId;

  const AddRemarkScreen({
    super.key,
    required this.leadId,
  });

  @override
  State<AddRemarkScreen> createState() =>
      _AddRemarkScreenState();
}

class _AddRemarkScreenState
    extends State<AddRemarkScreen> {

  final _formKey = GlobalKey<FormState>();

  final _remarkController =
  TextEditingController();

  final _tagController =
  TextEditingController(text: 'hot');

  DateTime _selectedDate = DateTime.now();

  TimeOfDay _selectedTime =
  TimeOfDay.now();

  int? _selectedStatusId;

  @override
  void initState() {
    super.initState();

    // Status API call
    context.read<LeadStatusBloc>().add(
      GetLeadStatusesEvent(),
    );
  }

  @override
  void dispose() {
    _remarkController.dispose();
    _tagController.dispose();

    super.dispose();
  }

  // =========================================================
  // DATE PICKER
  // =========================================================

  Future<void> _pickDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime.now()
          .subtract(
        const Duration(days: 365),
      ),
      lastDate: DateTime.now()
          .add(
        const Duration(days: 365),
      ),
    );

    if (picked != null) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  // =========================================================
  // TIME PICKER
  // =========================================================

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
    );

    if (picked != null) {
      setState(() {
        _selectedTime = picked;
      });
    }
  }

  // =========================================================
  // SUBMIT
  // =========================================================

  void _submit() {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (_selectedStatusId == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Please select a Status',
          ),
          backgroundColor: Colors.orange,
        ),
      );

      return;
    }

    final dateStr =
    DateFormat('yyyy-MM-dd')
        .format(_selectedDate);

    final hourStr =
    _selectedTime.hour
        .toString()
        .padLeft(2, '0');

    final minuteStr =
    _selectedTime.minute
        .toString()
        .padLeft(2, '0');

    final timeStr =
        "$hourStr:$minuteStr";

    context.read<LeadBloc>().add(
      AddLeadRemarkEvent(
        leadId: widget.leadId,
        body: {
          "status_id":
          _selectedStatusId.toString(),

          "remark":
          _remarkController.text.trim(),

          "lead_tag_id":
          _tagController.text.trim(),

          "date":
          dateStr,

          "time":
          timeStr,
        },
      ),
    );
  }

  // =========================================================
  // BUILD
  // =========================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xFFF5F6FA),

      // =====================================================
      // APP BAR
      // =====================================================

      appBar: AppBar(
        title: const Text(
          'Add Remark',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
        elevation: 0,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        iconTheme: const IconThemeData(
          color: Colors.black,
        ),
      ),

      // =====================================================
      // LEAD BLOC
      // =====================================================

      body: BlocConsumer<LeadBloc, LeadState>(
        listener: (context, state) {

          // SUCCESS
          if (state is AddLeadRemarkSuccess) {

            ScaffoldMessenger.of(context)
                .showSnackBar(
              SnackBar(
                content: Text(
                  state.response.message,
                ),
                backgroundColor:
                Colors.green,
              ),
            );

            Navigator.pop(context);
          }

          // ERROR
          else if (state is LeadFailure) {

            ScaffoldMessenger.of(context)
                .showSnackBar(
              SnackBar(
                content: Text(
                  state.error,
                ),
                backgroundColor:
                Colors.red,
              ),
            );
          }
        },

        builder: (context, leadState) {

          return SingleChildScrollView(
            padding:
            const EdgeInsets.all(16),

            child: Form(
              key: _formKey,

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  // =================================================
                  // STATUS
                  // =================================================

                  _buildLabel('Status'),

                  BlocBuilder<
                      LeadStatusBloc,
                      LeadStatusState>(
                    builder:
                        (context, statusState) {

                      // LOADING
                      if (statusState
                      is LeadStatusLoading) {

                        return Container(
                          height: 56,
                          width: double.infinity,
                          alignment:
                          Alignment.center,

                          decoration:
                          BoxDecoration(
                            color: Colors.white,
                            borderRadius:
                            BorderRadius.circular(
                              12,
                            ),
                          ),

                          child:
                          const SizedBox(
                            height: 22,
                            width: 22,
                            child:
                            CircularProgressIndicator(
                              strokeWidth: 2,
                              color:
                              Color(0xFF6C63FF),
                            ),
                          ),
                        );
                      }

                      // ERROR
                      if (statusState
                      is LeadStatusFailure) {

                        return Container(
                          width: double.infinity,
                          padding:
                          const EdgeInsets.all(
                            16,
                          ),

                          decoration:
                          BoxDecoration(
                            color:
                            Colors.red.shade50,
                            borderRadius:
                            BorderRadius.circular(
                              12,
                            ),
                          ),

                          child: Row(
                            children: [

                              const Icon(
                                Icons.error_outline,
                                color: Colors.red,
                              ),

                              const SizedBox(
                                width: 10,
                              ),

                              Expanded(
                                child: Text(
                                  statusState.error,
                                  style:
                                  const TextStyle(
                                    color: Colors.red,
                                  ),
                                ),
                              ),

                              IconButton(
                                onPressed: () {
                                  context
                                      .read<
                                      LeadStatusBloc>()
                                      .add(
                                    GetLeadStatusesEvent(),
                                  );
                                },

                                icon:
                                const Icon(
                                  Icons.refresh,
                                  color:
                                  Colors.red,
                                ),
                              ),
                            ],
                          ),
                        );
                      }

                      // SUCCESS
                      if (statusState
                      is LeadStatusSuccess) {

                        final statuses =
                            statusState
                                .response
                                .data ?? [];

                        if (statuses.isEmpty) {
                          return Container(
                            width:
                            double.infinity,
                            padding:
                            const EdgeInsets
                                .all(16),

                            decoration:
                            BoxDecoration(
                              color: Colors.white,
                              borderRadius:
                              BorderRadius
                                  .circular(
                                12,
                              ),
                            ),

                            child: const Text(
                              'No status found',
                              style: TextStyle(
                                color:
                                Colors.grey,
                              ),
                            ),
                          );
                        }

                        return DropdownButtonFormField<
                            int>(
                          value:
                          _selectedStatusId,

                          isExpanded: true,

                          hint: const Text(
                            '-- Select Status --',
                          ),

                          decoration:
                          _inputDecoration(''),

                          validator: (value) {

                            if (value == null) {
                              return 'Status is required';
                            }

                            return null;
                          },

                          items: statuses
                              .where((status) => status.id != null && status.name != null)
                              .map(
                                (status) {

                              return DropdownMenuItem<
                                  int>(
                                value:
                                status.id!,

                                child: Text(
                                  status.name!,
                                  overflow:
                                  TextOverflow
                                      .ellipsis,

                                  style:
                                  const TextStyle(
                                    fontSize: 14,
                                    fontWeight:
                                    FontWeight
                                        .w500,
                                  ),
                                ),
                              );
                            },
                          ).toList(),

                          onChanged: (value) {

                            setState(() {
                              _selectedStatusId =
                                  value;
                            });
                          },
                        );
                      }

                      // INITIAL
                      return const SizedBox();
                    },
                  ),

                  const SizedBox(
                    height: 18,
                  ),

                  // =================================================
                  // REMARK
                  // =================================================

                  _buildLabel('Remark'),

                  TextFormField(
                    controller:
                    _remarkController,

                    maxLines: 4,

                    decoration:
                    _inputDecoration(
                      'Add remark summary...',
                    ),

                    validator: (value) {

                      if (value == null ||
                          value.trim().isEmpty) {
                        return 'Remark is required';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(
                    height: 18,
                  ),

                  // =================================================
                  // LEAD TAG
                  // =================================================

                  _buildLabel(
                    'Lead Tag ID',
                  ),

                  TextFormField(
                    controller:
                    _tagController,

                    decoration:
                    _inputDecoration(
                      'e.g. hot, cold, 3',
                    ),

                    validator: (value) {

                      if (value == null ||
                          value.trim().isEmpty) {
                        return 'Required';
                      }

                      return null;
                    },
                  ),

                  const SizedBox(
                    height: 18,
                  ),

                  // =================================================
                  // DATE + TIME
                  // =================================================

                  Row(
                    children: [

                      // DATE
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                          children: [

                            _buildLabel(
                              'Date',
                            ),

                            InkWell(
                              onTap: _pickDate,

                              borderRadius:
                              BorderRadius
                                  .circular(
                                12,
                              ),

                              child: Container(
                                padding:
                                const EdgeInsets
                                    .symmetric(
                                  horizontal: 14,
                                  vertical: 16,
                                ),

                                decoration:
                                BoxDecoration(
                                  color:
                                  Colors.white,

                                  borderRadius:
                                  BorderRadius
                                      .circular(
                                    12,
                                  ),
                                ),

                                child: Row(
                                  children: [

                                    Expanded(
                                      child: Text(
                                        DateFormat(
                                          'dd MMM yyyy',
                                        ).format(
                                          _selectedDate,
                                        ),

                                        overflow:
                                        TextOverflow
                                            .ellipsis,
                                      ),
                                    ),

                                    const Icon(
                                      Icons
                                          .calendar_today,
                                      size: 18,
                                      color:
                                      Color(
                                        0xFF6C63FF,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(
                        width: 12,
                      ),

                      // TIME
                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                          children: [

                            _buildLabel(
                              'Time',
                            ),

                            InkWell(
                              onTap: _pickTime,

                              borderRadius:
                              BorderRadius
                                  .circular(
                                12,
                              ),

                              child: Container(
                                padding:
                                const EdgeInsets
                                    .symmetric(
                                  horizontal: 14,
                                  vertical: 16,
                                ),

                                decoration:
                                BoxDecoration(
                                  color:
                                  Colors.white,

                                  borderRadius:
                                  BorderRadius
                                      .circular(
                                    12,
                                  ),
                                ),

                                child: Row(
                                  children: [

                                    Expanded(
                                      child: Text(
                                        _selectedTime
                                            .format(
                                          context,
                                        ),

                                        overflow:
                                        TextOverflow
                                            .ellipsis,
                                      ),
                                    ),

                                    const Icon(
                                      Icons
                                          .access_time,
                                      size: 18,
                                      color:
                                      Color(
                                        0xFF6C63FF,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 32,
                  ),

                  // =================================================
                  // SAVE BUTTON
                  // =================================================

                  SizedBox(
                    width:
                    double.infinity,

                    height: 52,

                    child:
                    ElevatedButton(
                      onPressed:
                      leadState
                      is LeadLoading
                          ? null
                          : _submit,

                      style:
                      ElevatedButton.styleFrom(
                        backgroundColor:
                        const Color(
                          0xFF6C63FF,
                        ),

                        disabledBackgroundColor:
                        Colors.grey.shade400,

                        shape:
                        RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius
                              .circular(
                            12,
                          ),
                        ),

                        elevation: 0,
                      ),

                      child:
                      leadState
                      is LeadLoading
                          ? const SizedBox(
                        height: 22,
                        width: 22,
                        child:
                        CircularProgressIndicator(
                          color:
                          Colors.white,
                          strokeWidth:
                          2,
                        ),
                      )
                          : const Text(
                        'Save Remark',

                        style:
                        TextStyle(
                          fontSize: 16,
                          fontWeight:
                          FontWeight
                              .bold,
                          color:
                          Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // ===========================================================
  // LABEL
  // ===========================================================

  Widget _buildLabel(
      String text,
      ) {
    return Padding(
      padding:
      const EdgeInsets.only(
        bottom: 8,
        left: 4,
      ),

      child: Text(
        text,

        style:
        const TextStyle(
          fontWeight:
          FontWeight.w600,

          color:
          Color(0xFF2D3436),
        ),
      ),
    );
  }

  // ===========================================================
  // INPUT DECORATION
  // ===========================================================

  InputDecoration _inputDecoration(
      String hint,
      ) {
    return InputDecoration(
      hintText: hint,

      filled: true,

      fillColor:
      Colors.white,

      contentPadding:
      const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 16,
      ),

      border:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(
          12,
        ),

        borderSide:
        BorderSide.none,
      ),

      enabledBorder:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(
          12,
        ),

        borderSide:
        BorderSide.none,
      ),

      focusedBorder:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(
          12,
        ),

        borderSide:
        const BorderSide(
          color:
          Color(0xFF6C63FF),
          width: 1.2,
        ),
      ),

      errorBorder:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(
          12,
        ),

        borderSide:
        const BorderSide(
          color: Colors.red,
        ),
      ),

      focusedErrorBorder:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(
          12,
        ),

        borderSide:
        const BorderSide(
          color: Colors.red,
        ),
      ),
    );
  }
}
