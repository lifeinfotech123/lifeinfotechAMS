import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/data/model/lead_models.dart' hide LeadRemarkItem;
import 'package:lifeinfotech_ams/feaure/telecaller/logics/lead_event.dart' hide GetLeadRemarksEvent;
import 'package:lifeinfotech_ams/feaure/telecaller/logics/lead_state.dart' hide LeadLoading, LeadState, LeadFailure, LeadRemarksSuccess;

import '../../logics/lead_bloc.dart';
import '../../logics/lead_event.dart';
import '../../logics/lead_state.dart';
import '../../data/model/lead_models.dart';
import 'add_remark_screen.dart';

class RemarkScreen extends StatefulWidget {
  final int leadId;
  const RemarkScreen({super.key, required this.leadId});

  @override
  State<RemarkScreen> createState() => _RemarkScreenState();
}

class _RemarkScreenState extends State<RemarkScreen> {
  @override
  void initState() {
    super.initState();
    _fetchRemarks();
  }

  void _fetchRemarks() {
    context.read<LeadBloc>().add(GetLeadRemarksEvent(leadId: widget.leadId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text('Lead Remarks', style: TextStyle(color: Colors.black)),
        elevation: 0,
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: BlocConsumer<LeadBloc, LeadState>(
        listener: (context, state) {
          if (state is LeadFailure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          if (state is LeadLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF6C63FF)),
            );
          }
          if (state is LeadRemarksSuccess) {
            final remarks = state.response.data;
            if (remarks.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.speaker_notes_off, size: 48, color: Colors.grey.shade400),
                    const SizedBox(height: 16),
                    Text('No remarks found', style: TextStyle(color: Colors.grey.shade600)),
                  ],
                ),
              );
            }
            return RefreshIndicator(
              onRefresh: () async => _fetchRemarks(),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: remarks.length,
                itemBuilder: (context, index) {
                  return _buildRemarkCard(remarks[index]);
                },
              ),
            );
          }
          return const SizedBox.shrink();
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFF6C63FF),
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddRemarkScreen(leadId: widget.leadId),
            ),
          ).then((_) {
            _fetchRemarks();
          });
        },
      ),
    );
  }

  Widget _buildRemarkCard(LeadRemarkItem remark) {
    String formattedDate = remark.date;
    try {
      final dt = DateTime.parse(remark.date);
      formattedDate = DateFormat('dd MMM yyyy').format(dt);
    } catch (_) {}

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.06),
            blurRadius: 8,
            offset: const Offset(0, 2),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF6C63FF).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'Tag: ${remark.leadTagId}',
                  style: const TextStyle(
                    color: Color(0xFF6C63FF),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              Row(
                children: [
                  const Icon(Icons.access_time, size: 14, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    '${remark.time}',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              )
            ],
          ),
          const SizedBox(height: 12),
          Text(
            remark.remark,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w500,
              color: Color(0xFF2D3436),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Icon(Icons.calendar_today, size: 14, color: Colors.grey),
              const SizedBox(width: 4),
              Text(
                formattedDate,
                style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
              ),
            ],
          )
        ],
      ),
    );
  }
}
