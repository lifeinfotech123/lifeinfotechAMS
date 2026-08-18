import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:lifeinfotech_ams/feaure/assigned_project/logics/assigned_project_bloc.dart';
import 'package:lifeinfotech_ams/feaure/assigned_project/logics/assigned_project_event.dart';
import 'package:lifeinfotech_ams/feaure/assigned_project/logics/assigned_project_state.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/widget/home_widgets/common_home_widgets.dart';
import 'package:get/get.dart';
import '../../screens/lead_and_projec_tabar_screen.dart';

class AllProjectsTabList extends StatefulWidget {
  final int? limit;
  const AllProjectsTabList({super.key, this.limit});

  @override
  State<AllProjectsTabList> createState() => _AllProjectsTabListState();
}

class _AllProjectsTabListState extends State<AllProjectsTabList> {
  @override
  void initState() {
    super.initState();
    context.read<AssignedProjectBloc>().add(FetchAssignedProjects());
  }

  @override
  Widget build(BuildContext context) {
    return BuildProjectList(statusFilter: null, limit: widget.limit);
  }
}

class PendingProjectsTabList extends StatefulWidget {
  final int? limit;
  const PendingProjectsTabList({super.key, this.limit});

  @override
  State<PendingProjectsTabList> createState() => _PendingProjectsTabListState();
}

class _PendingProjectsTabListState extends State<PendingProjectsTabList> {
  @override
  void initState() {
    super.initState();
    context.read<AssignedProjectBloc>().add(FetchAssignedProjects(status: 'in-progress'));
  }

  @override
  Widget build(BuildContext context) {
    return BuildProjectList(statusFilter: 'in-progress', limit: widget.limit);
  }
}

class CompletedProjectsTabList extends StatefulWidget {
  final int? limit;
  const CompletedProjectsTabList({super.key, this.limit});

  @override
  State<CompletedProjectsTabList> createState() => _CompletedProjectsTabListState();
}

class _CompletedProjectsTabListState extends State<CompletedProjectsTabList> {
  @override
  void initState() {
    super.initState();
    context.read<AssignedProjectBloc>().add(FetchAssignedProjects(status: 'completed'));
  }

  @override
  Widget build(BuildContext context) {
    return BuildProjectList(statusFilter: 'completed', limit: widget.limit);
  }
}

class BuildProjectList extends StatelessWidget {
  final String? statusFilter;
  final int? limit;
  const BuildProjectList({super.key, this.statusFilter, this.limit});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AssignedProjectBloc, AssignedProjectState>(
      builder: (context, state) {
        if (state is AssignedProjectLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is AssignedProjectError) {
          return ErrorDisplayWidget(error: state.error, onRetry: () {
            context.read<AssignedProjectBloc>().add(FetchAssignedProjects(status: statusFilter));
          });
        }
        if (state is AssignedProjectListLoaded) {
          final allProjects = state.projects;
          if (allProjects.isEmpty) {
            return const EmptyStateWidget(message: 'No projects found');
          }

          final projects = limit != null
              ? allProjects.take(limit!).toList()
              : allProjects;

          return RefreshIndicator(
            onRefresh: () async {
              context.read<AssignedProjectBloc>().add(FetchAssignedProjects(status: statusFilter));
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ...projects.map((project) {
                  final title = project.project?.name ?? 'Project ID: ${project.customerProjectId}';
                  return ProjectCardWidget(
                    title: title,
                    status: project.status ?? 'Unknown',
                    percentComplete: project.percentComplete ?? 0,
                    endDate: project.endDate,
                  );
                }).toList(),
                if (limit != null && allProjects.length > limit!)
                  SeeMoreButton(
                    onPressed: () => Get.to(() => const LeadAndProjecTabarScreen()),
                  ),
                const BottomSection(),
              ],
            ),
          );
        }
        return const Center(child: Text('Pull to refresh'));
      },
    );
  }
}

class ProjectCardWidget extends StatelessWidget {
  final String title;
  final String status;
  final int percentComplete;
  final String? endDate;

  const ProjectCardWidget({
    super.key,
    required this.title,
    required this.status,
    required this.percentComplete,
    this.endDate,
  });

  @override
  Widget build(BuildContext context) {
    String formattedDate = '';
    if (endDate != null) {
      try {
        DateTime dt = DateTime.parse(endDate!);
        formattedDate = DateFormat('dd MMM').format(dt);
      } catch (_) { formattedDate = endDate!; }
    }

    Color statusColor = status.toLowerCase() == 'completed' ? Colors.green : Colors.orange;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2)),
        ],
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
              ),
              if (formattedDate.isNotEmpty)
                Text(formattedDate, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(color: statusColor, shape: BoxShape.circle),
              ),
              const SizedBox(width: 6),
              Text(
                status.toUpperCase(),
                style: TextStyle(color: statusColor, fontWeight: FontWeight.bold, fontSize: 11, letterSpacing: 0.5),
              ),
              const Spacer(),
              Text('$percentComplete%', style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
            ],
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: percentComplete / 100,
              minHeight: 5,
              backgroundColor: Colors.grey.shade100,
              color: percentComplete == 100 ? Colors.green : Colors.blueAccent,
            ),
          ),
        ],
      ),
    );
  }
}
