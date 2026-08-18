import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/logics/lead_bloc.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/logics/lead_event.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/logics/lead_state.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/data/model/lead_models.dart';
import 'package:lifeinfotech_ams/feaure/telecaller/presentation/screens/lead_detail_Screen.dart';
import 'package:lifeinfotech_ams/feaure/home/presentation/widget/home_widgets/common_home_widgets.dart';
import '../../../screens/lead_and_projec_tabar_screen.dart';
// import '../../screens/lead_and_projec_tabar_screen.dart';

class AllLeadsTabList extends StatefulWidget {
  final int? limit;
  const AllLeadsTabList({super.key, this.limit});

  @override
  State<AllLeadsTabList> createState() => _AllLeadsTabListState();
}

class _AllLeadsTabListState extends State<AllLeadsTabList> {
  @override
  void initState() {
    super.initState();
    context.read<LeadBloc>().add(GetLeadsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LeadBloc, LeadState>(
      builder: (context, state) {
        if (state is LeadLoading) {
          return const Center(child: CircularProgressIndicator(color: Color(0xFF4A6CF7)));
        }
        if (state is LeadFailure) {
          return ErrorDisplayWidget(error: state.error, onRetry: () {
            context.read<LeadBloc>().add(GetLeadsEvent());
          });
        }
        if (state is LeadsListSuccess) {
          final allLeads = state.leadsResponse.leads;
          if (allLeads.isEmpty) {
            return const EmptyStateWidget(message: 'No leads found');
          }

          final leads = widget.limit != null
              ? allLeads.take(widget.limit!).toList()
              : allLeads;

          return RefreshIndicator(
            onRefresh: () async {
              context.read<LeadBloc>().add(GetLeadsEvent());
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ...leads.map((l) => LeadCardWidget(lead: l)).toList(),
                if (widget.limit != null && allLeads.length > widget.limit!)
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

class TodayLeadsTabList extends StatefulWidget {
  final int? limit;
  const TodayLeadsTabList({super.key, this.limit});

  @override
  State<TodayLeadsTabList> createState() => _TodayLeadsTabListState();
}

class _TodayLeadsTabListState extends State<TodayLeadsTabList> {
  @override
  void initState() {
    super.initState();
    context.read<LeadBloc>().add(GetTodayLeadsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LeadBloc, LeadState>(
      builder: (context, state) {
        if (state is LeadLoading) {
          return const Center(child: CircularProgressIndicator(color: Color(0xFF4A6CF7)));
        }
        if (state is LeadFailure) {
          return ErrorDisplayWidget(error: state.error, onRetry: () {
            context.read<LeadBloc>().add(GetTodayLeadsEvent());
          });
        }
        if (state is TodayLeadsSuccess) {
          final allLeads = state.response.leads;
          if (allLeads.isEmpty) {
            return const EmptyStateWidget(message: 'No leads for today');
          }

          final leads = widget.limit != null
              ? allLeads.take(widget.limit!).toList()
              : allLeads;

          return RefreshIndicator(
            onRefresh: () async {
              context.read<LeadBloc>().add(GetTodayLeadsEvent());
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ...leads.map((l) => LeadCardWidget(lead: l)).toList(),
                if (widget.limit != null && allLeads.length > widget.limit!)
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

class ConvertedLeadsTabList extends StatefulWidget {
  final int? limit;
  const ConvertedLeadsTabList({super.key, this.limit});

  @override
  State<ConvertedLeadsTabList> createState() => _ConvertedLeadsTabListState();
}

class _ConvertedLeadsTabListState extends State<ConvertedLeadsTabList> {
  @override
  void initState() {
    super.initState();
    context.read<LeadBloc>().add(GetLeadsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LeadBloc, LeadState>(
      builder: (context, state) {
        if (state is LeadLoading) {
          return const Center(child: CircularProgressIndicator(color: Color(0xFF4A6CF7)));
        }
        if (state is LeadsListSuccess) {
          final filteredLeads = state.leadsResponse.leads.where((l) =>
          (l.status?.name ?? '').toLowerCase().contains('converted')
          ).toList();

          if (filteredLeads.isEmpty) {
            return const EmptyStateWidget(message: 'No converted leads found');
          }

          final leads = widget.limit != null
              ? filteredLeads.take(widget.limit!).toList()
              : filteredLeads;

          return RefreshIndicator(
            onRefresh: () async {
              context.read<LeadBloc>().add(GetLeadsEvent());
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ...leads.map((l) => LeadCardWidget(lead: l)).toList(),
                if (widget.limit != null && filteredLeads.length > widget.limit!)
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

class ClosedLeadsTabList extends StatefulWidget {
  final int? limit;
  const ClosedLeadsTabList({super.key, this.limit});

  @override
  State<ClosedLeadsTabList> createState() => _ClosedLeadsTabListState();
}

class _ClosedLeadsTabListState extends State<ClosedLeadsTabList> {
  @override
  void initState() {
    super.initState();
    context.read<LeadBloc>().add(GetLeadsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LeadBloc, LeadState>(
      builder: (context, state) {
        if (state is LeadLoading) {
          return const Center(child: CircularProgressIndicator(color: Color(0xFF4A6CF7)));
        }
        if (state is LeadsListSuccess) {
          final filteredLeads = state.leadsResponse.leads.where((l) =>
          (l.status?.name ?? '').toLowerCase().contains('closed')
          ).toList();

          if (filteredLeads.isEmpty) {
            return const EmptyStateWidget(message: 'No closed leads found');
          }

          final leads = widget.limit != null
              ? filteredLeads.take(widget.limit!).toList()
              : filteredLeads;

          return RefreshIndicator(
            onRefresh: () async {
              context.read<LeadBloc>().add(GetLeadsEvent());
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ...leads.map((l) => LeadCardWidget(lead: l)).toList(),
                if (widget.limit != null && filteredLeads.length > widget.limit!)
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

class FollowUpLeadsTabList extends StatefulWidget {
  final int? limit;
  const FollowUpLeadsTabList({super.key, this.limit});

  @override
  State<FollowUpLeadsTabList> createState() => _FollowUpLeadsTabListState();
}

class _FollowUpLeadsTabListState extends State<FollowUpLeadsTabList> {
  @override
  void initState() {
    super.initState();
    context.read<LeadBloc>().add(GetLeadsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LeadBloc, LeadState>(
      builder: (context, state) {
        if (state is LeadLoading) {
          return const Center(child: CircularProgressIndicator(color: Color(0xFF4A6CF7)));
        }
        if (state is LeadsListSuccess) {
          final filteredLeads = state.leadsResponse.leads.where((l) =>
          (l.status?.name ?? '').toLowerCase().contains('follow')
          ).toList();

          if (filteredLeads.isEmpty) {
            return const EmptyStateWidget(message: 'No follow up leads found');
          }

          final leads = widget.limit != null
              ? filteredLeads.take(widget.limit!).toList()
              : filteredLeads;

          return RefreshIndicator(
            onRefresh: () async {
              context.read<LeadBloc>().add(GetLeadsEvent());
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ...leads.map((l) => LeadCardWidget(lead: l)).toList(),
                if (widget.limit != null && filteredLeads.length > widget.limit!)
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

class TodayLeadsPreview extends StatefulWidget {
  const TodayLeadsPreview({super.key});

  @override
  State<TodayLeadsPreview> createState() => _TodayLeadsPreviewState();
}

class _TodayLeadsPreviewState extends State<TodayLeadsPreview> {
  @override
  void initState() {
    super.initState();
    context.read<LeadBloc>().add(GetTodayLeadsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LeadBloc, LeadState>(
      builder: (context, state) {
        if (state is LeadLoading) {
          return const Center(child: Padding(
            padding: EdgeInsets.all(20.0),
            child: CircularProgressIndicator(strokeWidth: 2),
          ));
        }
        if (state is TodayLeadsSuccess) {
          final leads = state.response.leads;
          if (leads.isEmpty) {
            return Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(child: Text('No leads for today')),
            );
          }
          // Show only the top 2 leads as a preview
          return Column(
            children: leads.take(2).map((l) => LeadCardWidget(lead: l)).toList(),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}

class LeadCardWidget extends StatelessWidget {
  final Lead lead;
  const LeadCardWidget({super.key, required this.lead});

  Color getStatusColor(String? colorName) {
    switch (colorName) {
      case 'info': return const Color(0xFF2196F3);
      case 'warning': return const Color(0xFFFFA726);
      case 'success': return const Color(0xFF4CAF50);
      case 'danger': return const Color(0xFFF44336);
      default: return Colors.grey;
    }
  }

  String formatDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return '';
    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('dd MMM').format(date);
    } catch (_) { return dateStr ?? ''; }
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = getStatusColor(lead.status?.color);

    return GestureDetector(
      onTap: () => Get.to(() => LeadDetailScreen(leadId: lead.id)),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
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
                  child: Text(
                    lead.name,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                _statusBadge(lead.status?.name ?? 'New', statusColor),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Icon(Icons.phone_outlined, size: 14, color: Colors.grey.shade500),
                const SizedBox(width: 4),
                Text(lead.phone ?? 'N/A', style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
                const Spacer(),
                Icon(Icons.calendar_today_outlined, size: 14, color: Colors.grey.shade500),
                const SizedBox(width: 4),
                Text(formatDate(lead.createdAt), style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.category_outlined, size: 14, color: Colors.grey.shade500),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    lead.serviceCategory?.name ?? 'General',
                    style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Text(
                  '₹${lead.leadValue ?? '0'}',
                  style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blueAccent, fontSize: 13),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _statusBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Text(
        text,
        style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold),
      ),
    );
  }
}
