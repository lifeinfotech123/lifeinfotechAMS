import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../logics/assigned_project_bloc.dart';
import '../../logics/assigned_project_event.dart';
import '../../logics/assigned_project_state.dart';

class AssignedProjectDetailScreen extends StatefulWidget {
  final int projectId;
  const AssignedProjectDetailScreen({super.key, required this.projectId});

  @override
  State<AssignedProjectDetailScreen> createState() => _AssignedProjectDetailScreenState();
}

class _AssignedProjectDetailScreenState extends State<AssignedProjectDetailScreen> {
  String? selectedStatus;

  @override
  void initState() {
    super.initState();
    context.read<AssignedProjectBloc>().add(FetchProjectDetails(widget.projectId));
  }

  @override
  Widget build(BuildContext context) {
    double progress = 0.65;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Project Details'),
      ),
      body: BlocConsumer<AssignedProjectBloc, AssignedProjectState>(
        listener: (context, state) {
          if (state is AssignedProjectStatusUpdated) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message), backgroundColor: Colors.green),
            );
          } else if (state is AssignedProjectError) {
             ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.error), backgroundColor: Colors.red),
            );
          }
        },
        builder: (context, state) {
          if (state is AssignedProjectLoading || state is AssignedProjectInitial) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is AssignedProjectDetailLoaded) {
            final assignment = state.projectDetail.assignment;
            final activities = state.activities;
            final statusOptions = state.statusOptions;

            if (assignment == null) {
              return const Center(child: Text("Project not found."));
            }

            final String projectName = assignment.project?.name ?? 'Project ID: ${assignment.customerProjectId}';
            final double progress = (assignment.percentComplete ?? 0) / 100.0;
            final String status = assignment.status ?? 'Unknown';
            final String remark = assignment.notes ?? 'No notes available.';

            // Build valid options and safely initialize the local selectedStatus
            List<String> validOptions = List.from(statusOptions);

            // If the current backend status is not null but is somehow missing from validOptions, append it to avoid breaks.
            bool exactMatchExists = validOptions.any((e) => e == status);
            bool caseMatchExists = validOptions.any((e) => e.toLowerCase().replaceAll('-', ' ') == status.toLowerCase().replaceAll('-', ' '));

            if (!exactMatchExists) {
               if (caseMatchExists) {
                  // Use the matched case from validOptions instead
                  if (selectedStatus == null) {
                     selectedStatus = validOptions.firstWhere((e) => e.toLowerCase().replaceAll('-', ' ') == status.toLowerCase().replaceAll('-', ' '));
                  }
               } else {
                  // Fallback: forcefully add the current status to the validOptions to make Dropdown work
                  validOptions.insert(0, status);
               }
            }

            if (selectedStatus == null) {
              selectedStatus = validOptions.firstWhere((e) => e == status, orElse: () => validOptions.first);
            }

            // Also double check in case selectedStatus somehow isn't in validOptions after manual selection changes
            if (!validOptions.contains(selectedStatus)) {
               validOptions.add(selectedStatus!);
            }

            return RefreshIndicator(
              onRefresh: () async {
                 context.read<AssignedProjectBloc>().add(FetchProjectDetails(widget.projectId));
              },
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _sectionTitle('Project Name'),
                  _infoCard(
                    child: Text(
                      projectName,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  _sectionTitle('Project Duration'),
                  _infoCard(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _dateColumn('Start Date', assignment.startDate),
                        _dateColumn('End Date', assignment.endDate),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  _sectionTitle('Project Progress'),
                  _infoCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Project Progress',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '${(progress * 100).toInt()}%',
                              style: const TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        LinearProgressIndicator(
                          value: progress,
                          minHeight: 10,
                          borderRadius: BorderRadius.circular(6),
                          backgroundColor: Colors.grey.shade300,
                          color: progress >= 1.0 ? Colors.green : Colors.blue,
                        ),

                        const SizedBox(height: 5),


                    Slider(
                    value: progress,
                    min: 0.0,
                    max: 1.0,
                    divisions: 100,
                    label: '${(progress * 100).toInt()}%',
                    activeColor: progress >= 1.0
                        ? Colors.green
                        : Colors.blue,
                    inactiveColor: Colors.grey.shade300,
                    onChanged: (value) {
                      setState(() {

                      });
                    },
                  ),

                        const SizedBox(height: 4),

                        Text(
                          '${(progress * 100).toInt()}% Completed',
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  _sectionTitle('Status Update'),
                  _infoCard(
                    child: Row(
                      children: [
                        _statusIndicator(selectedStatus ?? status),

                        const SizedBox(width: 12),

                        Expanded(
                          child: DropdownButton<String>(
                            value: selectedStatus,
                            isExpanded: true,

                            items: [
                              const DropdownMenuItem(
                                value: 'work-progress-10%',
                                child: Text('Work Progress 10%'),
                              ),
                              const DropdownMenuItem(
                                value: 'work-progress-50%',
                                child: Text('Work Progress 50%'),
                              ),
                              const DropdownMenuItem(
                                value: 'work-progress-75%',
                                child: Text('Work Progress 75%'),
                              ),
                              const DropdownMenuItem(
                                value: 'project-done-by-developer',
                                child: Text('Project Done by Developer'),
                              ),
                              const DropdownMenuItem(
                                value: 'completed-done-by-officeadmin',
                                child: Text('Project Done by OfficeAdmin'),
                              ),
                              const DropdownMenuItem(
                                value: 'client-side-data-pending',
                                child: Text('Client side Data pending'),
                              ),
                              const DropdownMenuItem(
                                value: 'payment-pending',
                                child: Text('Payment Pending'),
                              ),
                              const DropdownMenuItem(
                                value: 'payment-pending-client-close',
                                child: Text('Payment Pending Client Close'),
                              ),
                              const DropdownMenuItem(
                                value: 'client-for-testing',
                                child: Text('Testing For Client'),
                              ),
                            ],

                            onChanged: (val) {
                              if (val != null) {
                                setState(() {
                                  selectedStatus = val;
                                });
                              }
                            },
                          ),
                        ),

                        const SizedBox(width: 8),

                        ElevatedButton(
                          onPressed: () {
                            if (selectedStatus != null) {
                              context.read<AssignedProjectBloc>().add(
                                UpdateProjectStatus(
                                  widget.projectId,
                                  selectedStatus!,
                                ),
                              );
                            }
                          },
                          child: const Text("Save"),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  _sectionTitle('Notes'),
                  _infoCard(
                    child: Text(
                      remark,
                      style: const TextStyle(fontSize: 15),
                    ),
                  ),
                  const SizedBox(height: 24),

                  _sectionTitle('Recent Activities'),
                  if (activities.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 8.0),
                      child: Text("No recent activities."),
                    )
                  else
                    ...activities.map((activity) => Card(
                      margin: const EdgeInsets.only(bottom: 8),
                      child: ListTile(
                        leading: const Icon(Icons.history, color: Colors.blue),
                        title: Text(activity.activityType ?? 'Activity'),
                        subtitle: Text(activity.description ?? ''),
                      ),
                    )).toList(),
                ],
              ),
            );
          }

          return const Center(child: Text("Something went wrong"));
        },
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget _infoCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  Widget _dateColumn(String label, String? valueStr) {
    String formattedDate = 'N/A';
    if (valueStr != null) {
       try {
         final dt = DateTime.parse(valueStr);
         formattedDate = DateFormat('dd MMM yyyy').format(dt);
       } catch(e) {
         formattedDate = valueStr;
       }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            color: Colors.grey,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          formattedDate,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _statusIndicator(String status) {
    Color color;
    switch (status.toLowerCase().replaceAll('-', ' ')) {
      case 'completed':
        color = Colors.green;
        break;
      case 'in progress':
        color = Colors.orange;
        break;
      case 'on hold':
        color = Colors.red;
        break;
      case 'planning':
        color = Colors.blue;
        break;
      default:
        color = Colors.grey;
    }

    return Container(
      width: 12,
      height: 12,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}
