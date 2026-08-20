import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lifeinfotech_ams/feaure/auth/logics/auth_bloc.dart';
import 'package:lifeinfotech_ams/feaure/auth/logics/auth_state.dart';
import '../../../telecaller/logics/lead_bloc.dart';
import '../../../telecaller/logics/lead_event.dart';
import '../widget/home_widgets/tab_bar/lead_tab_widgets.dart';
import '../widget/home_widgets/project_tab_widgets.dart';

class LeadAndProjecTabarScreen extends StatefulWidget {
  const LeadAndProjecTabarScreen({super.key});

  @override
  State<LeadAndProjecTabarScreen> createState() =>
      _LeadAndProjecTabarScreenState();
}

class _LeadAndProjecTabarScreenState extends State<LeadAndProjecTabarScreen> {
  // ===========================================================
  // STATUS VALUES USED BY API
  // ===========================================================

  static const String followUpStatus = "follow up";
  static const String closedStatus = "closed";
  static const String finalProjectStatus = "final project";

  // ===========================================================
  // ROLE CHECK
  // ===========================================================

  bool _isTelecaller(String role) {
    return role.toLowerCase().contains('telecaller');
  }

  // ===========================================================
  // GET ROLE
  // ===========================================================

  String _getRoleName(AuthState state) {
    if (state is AuthProfileSuccess) {
      final roles = state.profileResponse.data?.roles;

      if (roles != null && roles.isNotEmpty) {
        return roles.first.name ?? '';
      }
    }

    return '';
  }

  // ===========================================================
  // LOAD FOLLOW UP
  // ===========================================================

  void _loadFollowUpLeads() {
    context.read<LeadBloc>().add(GetLeadsByStatusEvent(status: followUpStatus));
  }

  // ===========================================================
  // LOAD CLOSED
  // ===========================================================

  void _loadClosedLeads() {
    context.read<LeadBloc>().add(GetLeadsByStatusEvent(status: closedStatus));
  }

  // ===========================================================
  // LOAD FINAL PROJECT
  // ===========================================================

  void _loadFinalProjectLeads() {
    context.read<LeadBloc>().add(
      GetLeadsByStatusEvent(status: finalProjectStatus),
    );
  }

  // ===========================================================
  // TAB CHANGE
  // ===========================================================

  void _onTabChanged(int index, bool isTele) {
    if (!isTele) {
      return;
    }

    switch (index) {
      case 0:
        // ALL LEADS
        context.read<LeadBloc>().add(GetLeadsEvent());
        break;

      case 1:
        // TODAY LEADS
        context.read<LeadBloc>().add(GetTodayLeadsEvent());
        break;

      case 2:
        // FINAL PROJECT / CONVERTED
        _loadFinalProjectLeads();
        break;

      case 3:
        // CLOSED
        _loadClosedLeads();
        break;

      case 4:
        // FOLLOW UP
        _loadFollowUpLeads();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, authState) {
        final roleName = _getRoleName(authState);

        final isTele = _isTelecaller(roleName);

        final tabCount = isTele ? 5 : 3;

        return DefaultTabController(
          length: tabCount,

          child: Builder(
            builder: (tabContext) {
              final tabController = DefaultTabController.of(tabContext);

              // Listen for tab changes
              tabController.addListener(() {
                if (!tabController.indexIsChanging) {
                  _onTabChanged(tabController.index, isTele);
                }
              });

              return Scaffold(
                backgroundColor: const Color(0xFFF8F8FC),

                // =================================================
                // APP BAR
                // =================================================
                appBar: AppBar(
                  backgroundColor: Colors.white,
                  elevation: 0,
                  surfaceTintColor: Colors.white,

                  leading: IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 20,
                      color: Color(0xFF374151),
                    ),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),

                  title: Text(
                    isTele ? 'Leads Management' : 'Projects Management',

                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1F2937),
                    ),
                  ),
                ),

                // =================================================
                // BODY
                // =================================================
                body: Column(
                  children: [
                    const SizedBox(height: 14),

                    // =================================================
                    // TAB BAR CARD
                    // =================================================
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 14),

                      padding: const EdgeInsets.all(7),

                      decoration: BoxDecoration(
                        color: Colors.white,

                        borderRadius: BorderRadius.circular(20),

                        border: Border.all(
                          color: const Color(0xFFF472B6).withOpacity(0.25),

                          width: 0.8,
                        ),

                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFF8B5CF6).withOpacity(0.08),

                            blurRadius: 15,

                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),

                      child: TabBar(
                        isScrollable: true,

                        tabAlignment: TabAlignment.start,

                        dividerColor: Colors.transparent,

                        indicator: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFF818CF8),
                              Color(0xFFA78BFA),
                              Color(0xFFF472B6),
                            ],

                            begin: Alignment.centerLeft,

                            end: Alignment.centerRight,
                          ),

                          borderRadius: BorderRadius.circular(13),
                        ),

                        indicatorSize: TabBarIndicatorSize.tab,

                        labelColor: Colors.white,

                        unselectedLabelColor: const Color(0xFF6B7280),

                        labelStyle: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),

                        unselectedLabelStyle: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),

                        labelPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                        ),

                        tabs:
                            isTele
                                ? const [
                                  // ==========================
                                  // ALL LEADS
                                  // ==========================
                                  Tab(
                                    icon: Icon(
                                      Icons.people_alt_rounded,
                                      size: 16,
                                    ),
                                    text: 'All Leads',
                                  ),

                                  // ==========================
                                  // TODAY
                                  // ==========================
                                  Tab(
                                    icon: Icon(Icons.today_rounded, size: 16),
                                    text: 'Today Leads',
                                  ),

                                  // ==========================
                                  // FINAL PROJECT
                                  // ==========================

                                  // Tab(
                                  //   icon: Icon(
                                  //     Icons
                                  //         .check_circle_rounded,
                                  //     size: 16,
                                  //   ),
                                  //   text: 'Converted',
                                  // ),

                                  // ==========================
                                  // CLOSED
                                  // ==========================
                                  Tab(
                                    icon: Icon(Icons.cancel_rounded, size: 16),
                                    text: 'Closed',
                                  ),

                                  // ==========================
                                  // FOLLOW UP
                                  // ==========================
                                  Tab(
                                    icon: Icon(
                                      Icons.notifications_active_rounded,
                                      size: 16,
                                    ),
                                    text: 'Follow Up',
                                  ),
                                ]
                                : const [
                                  Tab(
                                    icon: Icon(
                                      Icons.assignment_rounded,
                                      size: 16,
                                    ),
                                    text: 'All Projects',
                                  ),

                                  Tab(
                                    icon: Icon(
                                      Icons.pending_actions_rounded,
                                      size: 16,
                                    ),
                                    text: 'Pending',
                                  ),

                                  Tab(
                                    icon: Icon(
                                      Icons.check_circle_rounded,
                                      size: 16,
                                    ),
                                    text: 'Completed',
                                  ),
                                ],
                      ),
                    ),

                    const SizedBox(height: 14),

                    // =================================================
                    // TAB VIEW
                    // =================================================
                    Expanded(
                      child: TabBarView(
                        children:
                            isTele
                                ? [
                                  // ==============================
                                  // ALL LEADS
                                  // ==============================
                                  const AllLeadsTabList(),

                                  // ==============================
                                  // TODAY LEADS
                                  // ==============================
                                  const TodayLeadsTabList(),

                                  // ==============================
                                  // FINAL PROJECT
                                  // ==============================

                                  // const ConvertedLeadsTabList(),

                                  // ==============================
                                  // CLOSED
                                  // ==============================
                                  const ClosedLeadsTabList(),

                                  // ==============================
                                  // FOLLOW UP
                                  // ==============================
                                  const FollowUpLeadsTabList(),
                                ]
                                : const [
                                  AllProjectsTabList(),

                                  PendingProjectsTabList(),

                                  CompletedProjectsTabList(),
                                ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
