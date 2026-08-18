import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../logics/assigned_project_bloc.dart';
import '../../logics/assigned_project_event.dart';
import '../../logics/assigned_project_state.dart';
import 'assigned_project_detail_screen.dart';

class AssignedProjectsScreen extends StatefulWidget {
  const AssignedProjectsScreen({super.key});

  @override
  State<AssignedProjectsScreen> createState() => _AssignedProjectsScreenState();
}

class _AssignedProjectsScreenState extends State<AssignedProjectsScreen> {
  String selectedStatus = 'All';

  @override
  void initState() {
    super.initState();
    _fetchProjects();
  }

  void _fetchProjects() {
    context.read<AssignedProjectBloc>().add(
          FetchAssignedProjects(status: selectedStatus == 'All' ? null : selectedStatus.toLowerCase().replaceAll(' ', '-')),
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Assigned Projects")),
      body: Column(
        children: [
          const SizedBox(height: 12),
          // 🔹 Search + Filters
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search projects...",
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.grey.shade100,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                _dropdown(
                  value: selectedStatus,
                  items: const ["All", "In Progress", "Completed", "Planning"],
                  onChanged: (val) {
                    if (val != null) {
                      setState(() {
                        selectedStatus = val;
                      });
                      _fetchProjects();
                    }
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          // 🔹 Project List
          Expanded(
            child: BlocBuilder<AssignedProjectBloc, AssignedProjectState>(
              builder: (context, state) {
                if (state is AssignedProjectLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is AssignedProjectError) {
                  return Center(child: Text("Error: ${state.error}"));
                } else if (state is AssignedProjectListLoaded) {
                  final projects = state.projects;
                  if (projects.isEmpty) {
                    return const Center(child: Text("No projects found."));
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: projects.length,
                    itemBuilder: (context, index) {
                      final project = projects[index];
                      // Prefer project name over Customer Project ID explicitly handled in data layer
                      final title = project.project?.name ?? "Project ID: ${project.customerProjectId}";
                      
                      return GestureDetector(
                        onTap: () {
                          if (project.id != null) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => AssignedProjectDetailScreen(projectId: project.id!),
                              ),
                            );
                          }
                        },
                        child: _projectItem(
                          title: title,
                          status: project.status ?? "Unknown",
                          percentComplete: project.percentComplete ?? 0,
                          endDate: project.endDate,
                        ),
                      );
                    },
                  );
                }
                return const Center(child: Text("No data available"));
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _fetchProjects,
        child: const Icon(Icons.refresh),
      ),
    );
  }

  Widget _dropdown({
    required String value,
    required List<String> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          items: items
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _projectItem({
    required String title,
    required String status,
    required int percentComplete,
    String? endDate,
  }) {
    String formattedDate = '';
    if (endDate != null) {
      try {
        DateTime dt = DateTime.parse(endDate);
        formattedDate = DateFormat('dd MMM yyyy').format(dt);
      } catch (e) {
        formattedDate = endDate;
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                status.toUpperCase(),
                style: TextStyle(
                  color: status.toLowerCase() == 'completed' ? Colors.green : Colors.orange,
                  fontWeight: FontWeight.bold,
                  fontSize: 12
                ),
              ),
              if (formattedDate.isNotEmpty)
                Text(
                  "Due: $formattedDate",
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: percentComplete / 100,
            minHeight: 6,
            borderRadius: BorderRadius.circular(3),
            backgroundColor: Colors.grey.shade300,
            color: percentComplete == 100 ? Colors.green : Colors.blue,
          ),
        ],
      ),
    );
  }
}
