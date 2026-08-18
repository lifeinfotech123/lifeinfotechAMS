import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/data/model/lead_models.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/logics/lead_state.dart' hide LeadState, LeadFailure, LeadLoading;

import '../../logics/lead_bloc.dart';
import '../../logics/lead_event.dart';
import '../../logics/lead_state.dart';
import '../../data/model/lead_models.dart';
import 'add_activity_screen.dart';

class LeadActivitiesScreen extends StatefulWidget {
  final int leadId;
  const LeadActivitiesScreen({super.key, required this.leadId});

  @override
  State<LeadActivitiesScreen> createState() => _LeadActivitiesScreenState();
}

class _LeadActivitiesScreenState extends State<LeadActivitiesScreen> {
  @override
  void initState() {
    super.initState();
    _fetchActivities();
  }

  void _fetchActivities() {
    context.read<LeadBloc>().add(GetLeadActivitiesEvent(leadId: widget.leadId));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),
      appBar: AppBar(
        title: const Text('Lead Activities', style: TextStyle(color: Colors.black)),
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
          if (state is LeadActivitiesSuccess) {
            final activities = state.response.data;
            if (activities.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.history, size: 48, color: Colors.grey.shade400),
                    const SizedBox(height: 16),
                    Text('No activities found', style: TextStyle(color: Colors.grey.shade600)),
                  ],
                ),
              );
            }
            return RefreshIndicator(
              onRefresh: () async => _fetchActivities(),
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: activities.length,
                itemBuilder: (context, index) {
                  return _buildActivityCard(activities[index]);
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
              builder: (context) => AddActivityScreen(leadId: widget.leadId),
            ),
          ).then((_) {
            _fetchActivities();
          });
        },
      ),
    );
  }

  Widget _buildActivityCard(LeadActivityItem activity) {
    String formattedDate = activity.createdAt;
    try {
      final dt = DateTime.parse(activity.createdAt).toLocal();
      formattedDate = DateFormat('dd MMM yyyy, hh:mm a').format(dt);
    } catch (_) {}

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(
          left: BorderSide(
            color: _getActivityColor(activity.activityType),
            width: 4,
          ),
        ),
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
                  color: _getActivityColor(activity.activityType).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  activity.activityType.toUpperCase(),
                  style: TextStyle(
                    color: _getActivityColor(activity.activityType),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (activity.userName != null)
                Row(
                  children: [
                    const Icon(Icons.person_outline, size: 14, color: Colors.grey),
                    const SizedBox(width: 4),
                    Text(
                      activity.userName!,
                      style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                    ),
                  ],
                )
            ],
          ),
          const SizedBox(height: 12),
          Text(
            activity.description,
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
              const Icon(Icons.access_time, size: 14, color: Colors.grey),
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

  Color _getActivityColor(String type) {
    if (type.toLowerCase().contains('call')) return Colors.green;
    if (type.toLowerCase().contains('email')) return Colors.blue;
    if (type.toLowerCase().contains('meeting')) return Colors.purple;
    return const Color(0xFF6C63FF);
  }
}
