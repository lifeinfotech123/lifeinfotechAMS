import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart';

import '../../../../../telecaller/logics/lead_bloc.dart';
import '../../../../../telecaller/logics/lead_event.dart';
import '../../../../../telecaller/logics/lead_state.dart';
import '../common_home_widgets.dart';
import 'lead_tab_widgets.dart';

class TodayLeadsTabList extends StatefulWidget {
  const TodayLeadsTabList({super.key});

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
          final leads = state.response.leads;
          if (leads.isEmpty) {
            return const EmptyStateWidget(message: 'No leads for today');
          }
          return RefreshIndicator(
            onRefresh: () async {
              context.read<LeadBloc>().add(GetTodayLeadsEvent());
            },
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                ...leads.map((l) => LeadCardWidget(lead: l)).toList(),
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